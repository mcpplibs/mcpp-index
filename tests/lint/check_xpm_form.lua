-- The form of a descriptor's `xpm` table.
--
-- WHY THIS EXISTS
--
-- mcpp does not run a descriptor; it reads a declarative subset of it, and that
-- subset is the contract between the index and every mcpp release that reads
-- it (docs/51 of mcpp lists the releases still supported). Two forms are
-- outside what every supported release reads the way the installer does:
--
-- * A version whose value is a reference to a local table --
--   `["1.2.1"] = versions["1.2.1"]`. Up to mcpp 2026.11.27.1 it reads as
--   revision 0, while the installer, which runs the descriptor, records the
--   revision the table states. Measured 2026-12-04: for each such package with
--   `revision = 1`, every build of a project that depends on it reinstalled the
--   package and printed `Downloading` for a package already installed.
-- * A platform that refers to another (`macosx = { ref = "linux" }`) while a
--   third platform states other versions. Up to mcpp 2026.11.27.1 a referring
--   platform takes the versions every platform with a table shares, which is
--   then none.
--
-- A release that reads a form wrongly cannot be repaired after the fact, so the
-- index writes the forms every supported release reads -- and writes a version
-- once: what every platform shares is stated under one platform and referred
-- to by the others, which every supported release reads.
--
-- THE RULES
--
--   1. Inside `xpm`, a platform's value is a table written in place, and each
--      version's value is a table written in place.
--   2. When every platform that states versions states the same versions, one
--      platform states them and each other platform refers to it
--      (`macosx = { ref = "linux" }`), stating beside the reference only what
--      is its own (`deps`).
--   3. A platform refers to a platform xpm has a table for, and no chain of
--      references returns to a platform it passed.
--
-- Rule 1 is textual: a loaded descriptor no longer shows how a value was
-- written. Rules 2 and 3 read the values, as tools/ci/xpm.lua evaluates them.
--
-- Usage: lua5.4 tests/lint/check_xpm_form.lua <file.lua> [...]
-- Exits non-zero, with ::error lines naming the file, the line and the key.

local here = arg[0]:match("^(.*)[/\\]") or "."
local xpm = dofile(here .. "/../../tools/ci/xpm.lua")

local failed = false

local function line_of(text, pos)
    local _, count = text:sub(1, pos):gsub("\n", "")
    return count + 1
end

local function report(path, line, message)
    io.stderr:write(("::error file=%s,line=%d::%s\n"):format(path, line, message))
    failed = true
end

-- Rule 1, on the text with comments blanked.
local function check_written_in_place(path, text)
    local start, close, open = xpm.xpm_span(text)
    if not start then return end
    -- Platforms: `<name> = <value>` at the first level of xpm.
    local i = open + 1
    while i < close do
        local s, e, platform = text:find("([%a_][%w_]*)%s*=%s*", i)
        if not s or s > close then break end
        local value = e + 1
        if text:sub(value, value) ~= "{" then
            report(path, line_of(text, s), ("platform '%s' is not a table written in place; write its versions inside xpm"):format(platform))
            i = e + 1
        else
            local pclose = xpm.close_of(text, value)
            -- Versions: `["<key>"] = <value>` at the first level of the platform.
            local j = value + 1
            while j < pclose do
                local ks, ke, key = text:find('%[%s*"([^"]+)"%s*%]%s*=%s*', j)
                if not ks or ks > pclose then break end
                local v = ke + 1
                if text:sub(v, v) ~= "{" then
                    report(path, line_of(text, ks), ("version '%s' of '%s' is not a table written in place (mcpp up to 2026.11.27.1 reads a version's revision only from a table written in place)"):format(key, platform))
                    j = ke + 1
                else
                    j = xpm.close_of(text, v) + 1
                end
            end
            i = pclose + 1
        end
    end
end

-- Rules 2 and 3, on the values.
local function check_written_once(path, text)
    local package, err = xpm.evaluate(path)
    if not package then
        report(path, 1, "the descriptor does not load: " .. tostring(err))
        return
    end
    local tables = package.xpm or {}
    local line = line_of(text, (xpm.xpm_span(text)) or 1)
    for _, name in ipairs(xpm.PLATFORMS) do
        local seen, at = { [name] = true }, name
        local parent = xpm.referred(tables[name])
        while parent do
            if seen[parent] then
                report(path, line, ("platform '%s' refers to '%s', which refers back to it"):format(at, parent))
                break
            elseif type(tables[parent]) ~= "table" then
                report(path, line, ("platform '%s' refers to '%s', which xpm has no table for"):format(at, parent))
                break
            end
            seen[parent], at = true, parent
            parent = xpm.referred(tables[parent])
        end
    end
    local stating = {}
    for _, name in ipairs(xpm.PLATFORMS) do
        if next(xpm.own_versions(tables[name])) ~= nil then stating[#stating + 1] = name end
    end
    if #stating < 2 then return end
    local first = xpm.serialize(xpm.own_versions(tables[stating[1]]))
    for k = 2, #stating do
        if xpm.serialize(xpm.own_versions(tables[stating[k]])) ~= first then return end
    end
    report(path, line, ("every platform states the same versions (%s); state them once and refer to that platform: `%s = { ref = \"%s\" }`"):format(
        table.concat(stating, ", "), stating[2], stating[1]))
end

if #arg == 0 then
    io.stderr:write("usage: check_xpm_form.lua <file.lua> [...]\n")
    os.exit(2)
end
for _, path in ipairs(arg) do
    local handle = io.open(path, "r")
    if not handle then
        report(path, 1, "cannot be read")
    else
        local text = xpm.without_comments(handle:read("a"))
        handle:close()
        check_written_in_place(path, text)
        check_written_once(path, text)
    end
end
os.exit(failed and 1 or 0)
