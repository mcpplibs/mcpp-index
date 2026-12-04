-- A version's value in `xpm` is an inline table.
--
-- WHY THIS EXISTS
--
-- mcpp does not run a descriptor; it reads a declarative subset of it, and that
-- subset is the contract between the index and every mcpp release that reads
-- it (docs/51 of mcpp lists the releases still supported). Up to mcpp
-- 2026.11.27.1 the reader takes a version's `revision` only when the version's
-- value is a table written in place. A value written as a reference to a local
-- table -- `["1.2.1"] = versions["1.2.1"]` -- reads as revision 0, while the
-- installer, which runs the descriptor, records the revision the table states.
--
-- Measured 2026-12-04: for each such package with `revision = 1`, every build
-- of a project that depends on it reinstalled the package (one installer start
-- and one hold of the home's install lock per package per build) and printed
-- `Downloading` for a package already installed. A release that cannot read the
-- form cannot be repaired after the fact, so the index writes the form every
-- supported release reads.
--
-- THE RULE
--
--   Inside `xpm`, a platform's value is a table written in place, and each
--   version's value is a table written in place.
--
-- The check is textual: the subset mcpp reads is textual, and a loaded
-- descriptor no longer shows how a value was written.
--
-- Usage: lua5.4 tests/check_inline_versions.lua <file.lua> [...]
-- Exits non-zero, with ::error lines naming the file, the line and the key.

local failed = false

-- Index of the `}` that closes the `{` at `open`, skipping strings and comments.
local function close_of(text, open)
    local depth, i, n = 0, open, #text
    while i <= n do
        local c = text:sub(i, i)
        if text:sub(i, i + 1) == "--" then
            local eq = text:match("^%-%-%[(=*)%[", i)
            if eq then
                local _, stop = text:find("]" .. eq .. "]", i, true)
                i = (stop or n) + 1
            else
                i = (text:find("\n", i, true) or n) + 1
            end
        elseif text:match("^%[=*%[", i) then
            local eq = text:match("^%[(=*)%[", i)
            local _, stop = text:find("]" .. eq .. "]", i, true)
            i = (stop or n) + 1
        elseif c == '"' or c == "'" then
            local j = i + 1
            while j <= n and text:sub(j, j) ~= c do
                j = j + (text:sub(j, j) == "\\" and 2 or 1)
            end
            i = j + 1
        else
            if c == "{" then
                depth = depth + 1
            elseif c == "}" then
                depth = depth - 1
                if depth == 0 then return i end
            end
            i = i + 1
        end
    end
    return nil
end

-- The text with every comment replaced by spaces, newlines kept, so that a
-- position still names the same line and a comment never reads as a key.
local function without_comments(text)
    local out, i, n = {}, 1, #text
    local function blank(s) return (s:gsub("[^\n]", " ")) end
    while i <= n do
        local c = text:sub(i, i)
        if text:sub(i, i + 1) == "--" then
            local eq = text:match("^%-%-%[(=*)%[", i)
            local stop
            if eq then
                local _, e = text:find("]" .. eq .. "]", i, true)
                stop = e or n
            else
                stop = (text:find("\n", i, true) or (n + 1)) - 1
            end
            out[#out + 1] = blank(text:sub(i, stop))
            i = stop + 1
        elseif c == '"' or c == "'" then
            local j = i + 1
            while j <= n and text:sub(j, j) ~= c do
                j = j + (text:sub(j, j) == "\\" and 2 or 1)
            end
            out[#out + 1] = text:sub(i, j)
            i = j + 1
        elseif text:match("^%[=*%[", i) then
            local eq = text:match("^%[(=*)%[", i)
            local _, e = text:find("]" .. eq .. "]", i, true)
            out[#out + 1] = text:sub(i, e or n)
            i = (e or n) + 1
        else
            out[#out + 1] = c
            i = i + 1
        end
    end
    return table.concat(out)
end

local function line_of(text, pos)
    local _, count = text:sub(1, pos):gsub("\n", "")
    return count + 1
end

local function report(path, text, pos, message)
    io.stderr:write(("::error file=%s,line=%d::%s\n"):format(path, line_of(text, pos), message))
    failed = true
end

local function check(path)
    local handle = io.open(path, "r")
    if not handle then
        io.stderr:write(("::error file=%s::cannot be read\n"):format(path))
        failed = true
        return
    end
    local text = without_comments(handle:read("a"))
    handle:close()

    local start = text:find("%f[%w_]xpm%s*=%s*{")
    if not start then return end
    local open = text:find("{", start, true)
    local close = close_of(text, open)
    if not close then
        report(path, text, start, "the xpm table is not closed")
        return
    end

    -- Platforms: `<name> = <value>` at the first level of xpm.
    local i = open + 1
    while i < close do
        local s, e, platform = text:find("([%a_][%w_]*)%s*=%s*", i)
        if not s or s > close then break end
        local value = e + 1
        if text:sub(value, value) ~= "{" then
            report(path, text, s, ("platform '%s' is not a table written in place; write its versions inside xpm"):format(platform))
            i = e + 1
        else
            local pclose = close_of(text, value)
            -- Versions: `["<key>"] = <value>` at the first level of the platform.
            local j = value + 1
            while j < pclose do
                local ks, ke, key = text:find('%[%s*"([^"]+)"%s*%]%s*=%s*', j)
                if not ks or ks > pclose then break end
                local v = ke + 1
                if text:sub(v, v) ~= "{" then
                    report(path, text, ks, ("version '%s' of '%s' is not a table written in place (mcpp reads a version's revision only from a table written in place)"):format(key, platform))
                    j = ke + 1
                else
                    j = close_of(text, v) + 1
                end
            end
            i = pclose + 1
        end
    end
end

if #arg == 0 then
    io.stderr:write("usage: check_inline_versions.lua <file.lua> [...]\n")
    os.exit(2)
end
for _, path in ipairs(arg) do check(path) end
os.exit(failed and 1 or 0)
