-- `-lpthread` and `-lrt` in a descriptor's linux link flags.
--
-- WHY THIS EXISTS
--
-- An Android row (`*-linux-android`) reads a descriptor's `linux` block: the
-- vocabulary is `linux`, `macosx`, `windows`, and mcpp has no `android` block.
-- bionic carries pthreads and the realtime clock/semaphore calls in libc and
-- ships neither libpthread nor librt, so a `linux` block that names them makes
-- every Android link fail with
--
--     ld.lld: error: unable to find library -lpthread
--
-- (mcpp-index#750; compat.harfbuzz and compat.libwebp). The compiler's own
-- `-pthread` links libpthread on glibc and musl and nothing extra on bionic,
-- so it is the spelling a descriptor that threads writes. `-lrt` has no such
-- spelling: on glibc it is a separate library, and a descriptor that needs it
-- states it for the platforms that have it.
--
-- The index has no Android leg, so nothing else sees this defect until a
-- consumer's Android build fails. This lint is the guard, written as a ratchet
-- the way tests/known-red.tsv is: descriptors that still carry the flags are
-- listed in tests/android-ldflags-baseline.tsv, each with its reason; a
-- descriptor not listed that carries one fails, and a listed descriptor that no
-- longer does fails too, so the list only shrinks.
--
-- WHAT IS CHECKED
--
-- Every `ldflags` list of the loaded descriptor reached through a key that is
-- `linux` or a `cfg(...)` selector naming linux (`cfg(linux)`,
-- `cfg(os = "linux")`), at any depth. A selector that leaves Android out
-- (`cfg(all(linux, not(env = "android")))`) is not checked: it is how a
-- descriptor states `-lpthread` for the Linux rows that have one, and it is
-- not read by an Android row. `macosx` is not checked: macOS has both
-- libraries and no Android row reads it.
--
-- Why not `-pthread` in the linux block, which links on bionic too: Emscripten
-- reads that block as well, and there `-pthread` turns threads on (shared
-- memory), which fails every link whose objects were built without atomics
-- (measured with compat.harfbuzz, emsdk 6.0.9). `-lpthread` is ignored there.
--
-- Usage: lua5.4 tests/check_android_ldflags.lua <baseline.tsv> <file.lua> [...]
-- Exits non-zero, with ::error lines naming the file.

local here = arg[0]:match("^(.*)[/\\]") or "."
local xpm = dofile(here .. "/xpm.lua")

local FLAGS = { ["-lpthread"] = true, ["-lrt"] = true }

local failed = false
local function report(path, message)
    io.stderr:write(("::error file=%s::%s\n"):format(path, message))
    failed = true
end

-- A selector that leaves Android out (`cfg(all(linux, not(env = "android")))`)
-- is where `-lpthread` belongs: the Linux rows that have a libpthread.
local function names_linux(key)
    if key == "linux" then return true end
    return type(key) == "string" and key:match("^cfg%(") ~= nil
        and key:match("linux") ~= nil
        and key:find('not(env = "android")', 1, true) == nil
end

-- Flags named by the linux link flags of `node`, as a sorted list without
-- repeats.
local function findings(package)
    local found, seen = {}, {}
    local function walk(node, in_linux)
        if type(node) ~= "table" or seen[node] and seen[node][in_linux] then return end
        seen[node] = seen[node] or {}
        seen[node][in_linux] = true
        for key, value in pairs(node) do
            if key == "ldflags" and in_linux and type(value) == "table" then
                for _, flag in ipairs(value) do
                    if FLAGS[flag] then found[flag] = true end
                end
            else
                walk(value, in_linux or names_linux(key))
            end
        end
    end
    walk(package, false)
    local list = {}
    for flag in pairs(found) do list[#list + 1] = flag end
    table.sort(list)
    return list
end

if #arg < 2 then
    io.stderr:write("usage: check_android_ldflags.lua <baseline.tsv> <file.lua> [...]\n")
    os.exit(2)
end

local baseline = {}
local handle = assert(io.open(arg[1], "r"), "cannot read " .. arg[1])
for line in handle:lines() do
    if line:match("%S") and not line:match("^%s*#") then
        local path, reason = line:match("^([^\t]+)\t?(.*)$")
        baseline[path] = reason
    end
end
handle:close()

local checked = {}
for i = 2, #arg do
    local path = arg[i]
    checked[path] = true
    local package, err = xpm.evaluate(path)
    if not package then
        report(path, "the descriptor does not load: " .. tostring(err))
    else
        local flags = findings(package)
        if #flags > 0 and baseline[path] == nil then
            report(path, ("the linux link flags name %s, which an Android row cannot link (bionic has no such library). "
                .. "State `-pthread` for threads; for another library, state it where the platform has it. "
                .. "A descriptor that cannot serve Android goes in tests/android-ldflags-baseline.tsv with its reason."):format(table.concat(flags, " ")))
        elseif #flags == 0 and baseline[path] ~= nil then
            report(path, "no longer names -lpthread or -lrt in its linux link flags: remove its line from tests/android-ldflags-baseline.tsv")
        end
    end
end
for path in pairs(baseline) do
    if checked[path] == nil then
        local file = io.open(path, "r")
        if file then file:close() else
            report(path, "is in tests/android-ldflags-baseline.tsv but is not a file: remove its line")
        end
    end
end
os.exit(failed and 1 or 0)
