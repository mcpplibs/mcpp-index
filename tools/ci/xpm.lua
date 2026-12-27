-- The xpm table of a descriptor, as its readers read it.
--
-- One reading for the checks of this index: the form lint
-- (tests/lint/check_xpm_form.lua), the autoupdate audit (tools/ci/autoupdate/ci.py)
-- and the selection of what a change installs (tools/ci/install_every_version.py).
--
-- A platform reference -- `macosx = { ref = "linux" }`, or `inherits = "linux"`
-- (xpackage V1; libxpkg 0.0.64) -- is resolved as the installer resolves it:
-- the referring platform holds what it does not state itself, the versions it
-- lacks and its `deps` when it states none; the chain is followed, and a
-- platform it passed, or one xpm has no table for, ends it.
--
-- Usage as a program, for callers in another language:
--   lua5.4 tools/ci/xpm.lua values <file.lua>     every key of every platform,
--                                              resolved: `<platform>\t<key>\t<value>`
--                                              (a version, `deps`, ...)
--   lua5.4 tools/ci/xpm.lua prebuilts <file.lua>  the versions that name a library package (`mcpp_prebuilt`)
--   lua5.4 tools/ci/xpm.lua archives <file.lua>   the archives of each version, by platform and architecture
--   lua5.4 tools/ci/xpm.lua downloads <file.lua>  what each version downloads (tools/ci/check_binaries.py)
--   lua5.4 tools/ci/xpm.lua references <file.lua> the package's identity and the references it states
--   lua5.4 tools/ci/xpm.lua outside <file.lua>    the code (comments dropped) with the xpm table cut out

local M = {}

-- Keys of a platform table that are not versions (libxpkg's reading).
M.PLATFORM_KEYS = { deps = true, ref = true, inherits = true, exports = true, source = true, strip = true }
M.PLATFORMS = { "linux", "macosx", "windows" }

-- Index of the `}` that closes the `{` at `open`, skipping strings and comments.
function M.close_of(text, open)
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
function M.without_comments(text)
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

-- The code of the text: a line that holds a comment keeps what is left of it, or
-- goes when nothing is; every other line (inside a string too) stays as it is.
function M.code(text)
    local blanked = M.without_comments(text)
    local out, at = {}, 1
    while at <= #text do
        local stop = text:find("\n", at, true) or #text
        local line, code = text:sub(at, stop), blanked:sub(at, stop)
        if line == code then
            out[#out + 1] = line
        elseif code:find("%S") then
            out[#out + 1] = (code:gsub("%s+$", "")) .. "\n"
        end
        at = stop + 1
    end
    return table.concat(out)
end

-- The span of `xpm = { ... }` in `text` (comments blanked): first and last
-- position of the whole assignment, and of its braces; nil when absent.
function M.xpm_span(text)
    local start = text:find("%f[%w_]xpm%s*=%s*{")
    if not start then return nil end
    local open = text:find("{", start, true)
    local close = M.close_of(text, open)
    if not close then return nil end
    return start, close, open
end

-- The descriptor's `package` table, its top level run in a sandbox where
-- `import` answers stubs; hooks are not called.
function M.evaluate(path)
    local stub = setmetatable({}, { __index = function() return function() end end })
    local env = setmetatable({ import = function() return stub end }, { __index = _G })
    local chunk, err = loadfile(path, "t", env)
    if not chunk then return nil, err end
    local ok, run = pcall(chunk)
    if not ok then return nil, run end
    if type(env.package) ~= "table" then return nil, "no package table" end
    return env.package
end

-- The platform a platform table refers to, or nil; `inherits` first.
function M.referred(block)
    if type(block) ~= "table" then return nil end
    if type(block.inherits) == "string" then return block.inherits end
    if type(block.ref) == "string" then return block.ref end
    return nil
end

-- Every platform of `xpm` resolved through its references.
function M.resolve(xpm)
    local out = {}
    for name, block in pairs(xpm) do
        if type(block) == "table" then
            local own = {}
            for k, v in pairs(block) do
                if k ~= "ref" and k ~= "inherits" then own[k] = v end
            end
            local seen = { [name] = true }
            local parent = M.referred(block)
            while parent and not seen[parent] and type(xpm[parent]) == "table" do
                seen[parent] = true
                for k, v in pairs(xpm[parent]) do
                    if k ~= "ref" and k ~= "inherits" and own[k] == nil then own[k] = v end
                end
                parent = M.referred(xpm[parent])
            end
            -- `deps = {}` states none, as no `deps` does once nothing is
            -- inherited: the installer reads both as an empty list.
            if type(own.deps) == "table" and next(own.deps) == nil then own.deps = nil end
            out[name] = own
        else
            out[name] = block
        end
    end
    return out
end

-- A value as one line of text, keys sorted.
function M.serialize(v)
    if type(v) ~= "table" then return type(v) .. ":" .. tostring(v) end
    local keys = {}
    for k in pairs(v) do keys[#keys + 1] = k end
    table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
    local parts = {}
    for _, k in ipairs(keys) do parts[#parts + 1] = tostring(k) .. "=" .. M.serialize(v[k]) end
    return "{" .. table.concat(parts, ",") .. "}"
end

-- The versions a platform table states itself, by key.
function M.own_versions(block)
    local out = {}
    if type(block) ~= "table" then return out end
    for k, v in pairs(block) do
        if not M.PLATFORM_KEYS[k] then out[k] = v end
    end
    return out
end

if arg and arg[0] and arg[0]:match("xpm%.lua$") then
    local mode, path = arg[1], arg[2]
    if mode == "values" then
        local package, err = M.evaluate(path)
        if not package then
            io.stderr:write(tostring(err), "\n")
            os.exit(1)
        end
        local lines = {}
        for plat, block in pairs(M.resolve(package.xpm or {})) do
            if type(block) == "table" then
                for key, value in pairs(block) do
                    lines[#lines + 1] = plat .. "\t" .. tostring(key) .. "\t" .. M.serialize(value)
                end
            end
        end
        table.sort(lines)
        for _, line in ipairs(lines) do io.write(line, "\n") end
    elseif mode == "prebuilts" then
        -- The versions that name a library package (`mcpp_prebuilt`), one line a platform:
        -- `<namespace>\t<name>\t<platform>\t<version>\t<reference>\t<sha256>` (tools/ci/check_prebuilt.py).
        local package, err = M.evaluate(path)
        if not package then
            io.stderr:write(tostring(err), "\n")
            os.exit(1)
        end
        local lines = {}
        for plat, block in pairs(M.resolve(package.xpm or {})) do
            for version, entry in pairs(M.own_versions(block)) do
                if type(entry) == "table" and entry.mcpp_prebuilt ~= nil then
                    lines[#lines + 1] = table.concat({ package.namespace or "", package.name or "", plat,
                        version, tostring(entry.mcpp_prebuilt),
                        type(entry.sha256) == "string" and entry.sha256 or "" }, "\t")
                end
            end
        end
        table.sort(lines)
        for _, line in ipairs(lines) do io.write(line, "\n") end
    elseif mode == "archives" then
        -- What an index entry installs at a version, one line a platform and architecture:
        -- `<platform>\t<version>\t<arch or *>\t<sha256>`; a `{ ref = ... }` entry is followed.
        local package, err = M.evaluate(path)
        if not package then
            io.stderr:write(tostring(err), "\n")
            os.exit(1)
        end
        local lines = {}
        for plat, block in pairs(M.resolve(package.xpm or {})) do
            local versions = M.own_versions(block)
            for version, entry in pairs(versions) do
                local seen = {}
                while type(entry) == "table" and type(entry.ref) == "string" and not seen[entry.ref] do
                    seen[entry.ref] = true
                    entry = versions[entry.ref]
                end
                if type(entry) == "table" then
                    local digests = type(entry.sha256) == "table" and entry.sha256 or { ["*"] = entry.sha256 }
                    for arch, digest in pairs(digests) do
                        lines[#lines + 1] = table.concat({ plat, version, arch, tostring(digest) }, "\t")
                    end
                    if next(digests) == nil then
                        lines[#lines + 1] = table.concat({ plat, version, "*", "" }, "\t")
                    end
                end
            end
        end
        table.sort(lines)
        for _, line in ipairs(lines) do io.write(line, "\n") end
    elseif mode == "downloads" then
        -- What this index downloads for each version, one line a platform and architecture:
        -- `<namespace>\t<name>\t<platform>\t<version>\t<arch or *>\t<sha256>\t<url>\t<CN url>`.
        local package, err = M.evaluate(path)
        if not package then
            io.stderr:write(tostring(err), "\n")
            os.exit(1)
        end
        local lines = {}
        local function add(plat, version, arch, entry)
            local url, cn = entry.url, ""
            if type(url) == "table" then url, cn = url.GLOBAL, url.CN or "" end
            if type(url) ~= "string" then return false end
            local sha256 = type(entry.sha256) == "table" and entry.sha256[arch] or entry.sha256
            lines[#lines + 1] = table.concat({ package.namespace or "", package.name or "", plat, version, arch,
                type(sha256) == "string" and sha256 or "", url, cn }, "\t")
            return true
        end
        for plat, block in pairs(M.resolve(package.xpm or {})) do
            for version, entry in pairs(M.own_versions(block)) do
                if type(entry) == "table" and entry.ref == nil and not add(plat, version, "*", entry) then
                    for arch, per_arch in pairs(entry) do
                        if type(per_arch) == "table" then add(plat, version, arch, per_arch) end
                    end
                end
            end
        end
        table.sort(lines)
        for _, line in ipairs(lines) do io.write(line, "\n") end
    elseif mode == "references" then
        -- `package\t<namespace>\t<name>`, then every package the descriptor names in another index or in this
        -- one: `deps\t<platform>[ <version>]\t<reference>` (a platform's `deps` or a version entry's own) and `mcpp_prebuilt\t<platform> <version>\t<reference>`.
        local package, err = M.evaluate(path)
        if not package then
            io.stderr:write(tostring(err), "\n")
            os.exit(1)
        end
        local lines = {}
        local function walk(plat, value)
            if type(value) == "string" then
                lines[#lines + 1] = "deps\t" .. plat .. "\t" .. value
            elseif type(value) == "table" then
                for _, v in pairs(value) do walk(plat, v) end
            end
        end
        for plat, block in pairs(M.resolve(package.xpm or {})) do
            if type(block) == "table" then
                walk(plat, block.deps)
                for version, entry in pairs(M.own_versions(block)) do
                    if type(entry) == "table" then
                        walk(plat .. " " .. version, entry.deps)
                        if entry.mcpp_prebuilt ~= nil then
                            lines[#lines + 1] = "mcpp_prebuilt\t" .. plat .. " " .. version .. "\t"
                                .. tostring(entry.mcpp_prebuilt)
                        end
                    end
                end
            end
        end
        table.sort(lines)
        io.write("package\t", package.namespace or "", "\t", package.name or "", "\n")
        for _, line in ipairs(lines) do io.write(line, "\n") end
    elseif mode == "outside" then
        local handle = assert(io.open(path, "r"))
        local text = M.code(handle:read("a"))
        handle:close()
        local start, close = M.xpm_span(M.without_comments(text))
        io.write(start and (text:sub(1, start - 1) .. text:sub(close + 1)) or text)
    else
        io.stderr:write("usage: xpm.lua values|prebuilts|archives|downloads|references|outside <file.lua>\n")
        os.exit(2)
    end
end

return M
