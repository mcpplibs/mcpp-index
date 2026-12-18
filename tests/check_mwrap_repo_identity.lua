-- Lint mwrap identities against official-keyword squatting
-- (docs/mwrap.md, "Official and personal mwrap repositories").
--
-- `mcpplibs.mwrap.<lib>` names OFFICIAL wrappers of the mcpp-community, and
-- the official keywords (the `mcpplibs.mwrap` namespace, the repo and
-- download URLs under the mcpplibs org) are exclusive to wrappers actually
-- hosted there. A wrapper claiming the official prefix while its repo and
-- GLOBAL sources live on a personal account would make the index vouch for
-- code the org does not host. That is the enforced rule:
--
--   namespace = "mcpplibs.mwrap"  →  HARD requirements
--     - descriptor lives in pkgs/mwrap/<name>.lua (flat, one file per lib)
--     - standalone repo is https://github.com/mcpplibs/<...>-m
--     - built-ins forward the matching feature and reuse an indexed collection archive
--     - every standalone GLOBAL / bare-string download URL is under
--       https://github.com/mcpplibs/<...>-m/ (CN mirrors on gitcode mcpp-res
--       are exempt)
--
-- Personal-style wrappers use their own namespace `<owner>.mwrap.<lib>`
-- (owner = their account/org, lower case) so they can never collide with the
-- official keywords. The rest of the personal naming shape is a
-- RECOMMENDATION, reported as `::warning` and never failing lint:
--
--     - descriptor pkgs/mwrap/<owner>.<name>.lua
--     - repo https://github.com/<owner>/<...>-m
--     - GLOBAL URLs under https://github.com/<owner>/<...>-m/
--
-- Ownership binds, not the repo slug: legacy pairings like `llamacpp` ↔
-- `llama.cpp-m` and `basis_universal` ↔ `basis-universal-m` stay valid
-- (GitHub account names are case-insensitive, so repo comparisons are too).
--
-- Whole-repo: the pkgs/mwrap/ membership and file naming are only visible
-- with the path in hand. Usage:
--
--   lua5.4 tests/check_mwrap_repo_identity.lua pkgs/*/*.lua

function import(...)
    return setmetatable({}, {__index = function() return function() end end})
end

local fail = 0

local function basename(path) return path:match("([^/]+)$") end

local function collect_urls(p)
    local urls = {}
    local function add(v)
        if type(v) == "string" then
            urls[#urls + 1] = v
        elseif type(v) == "table" then
            if v.GLOBAL ~= nil then
                add(v.GLOBAL)  -- CN mirrors live on gitcode mcpp-res; exempt
            else
                for _, vv in pairs(v) do add(vv) end
            end
        end
    end
    if type(p.xpm) == "table" then
        for _, plat in pairs(p.xpm) do
            if type(plat) == "table" then
                for _, ver in pairs(plat) do
                    if type(ver) == "table" then add(ver.url) end
                end
            end
        end
    end
    if type(p.extensions) == "table" and type(p.extensions.autoupdate) == "table" then
        add(p.extensions.autoupdate.url)
    end
    return urls
end

-- `host`/`slug` of a github URL, lower-cased; nil when not a repo URL.
local function github_repo(url)
    return url:lower():match("^https://github%.com/([^/]+)/([^/]+)/")
end

-- A built-in forwards its own feature and uses a release already published
-- by the collection. Check the archive even in a single-descriptor PR scan.
local collection = "https://github.com/mcpplibs/mwrap"
local function check_builtin(p)
    local m = type(p.mcpp) == "table" and p.mcpp or {}
    local feature = (m.features or {})[p.name] or {}
    if not (m.deps and m.deps["mcpplibs.mwrap"])
        or not (feature.implies and feature.implies[1] == "mcpplibs.mwrap/" .. p.name) then
        return "a built-in must depend on mcpplibs.mwrap and forward its own feature"
    end
    local env = {import = import}
    assert(loadfile("pkgs/mwrap/mwrap.lua", "t", env))()
    local archives = {}
    for _, release in pairs(env.package.xpm.linux) do
        archives[release.sha256] = release.url
    end
    for _, platform in pairs(p.xpm) do
        for version, entry in pairs(platform) do
            if version ~= "ref" and version ~= "deps" then
                local source = type(entry) == "table" and archives[entry.sha256]
                if type(source) ~= "table" or type(entry.url) ~= "table"
                    or entry.url.GLOBAL ~= source.GLOBAL or entry.url.CN ~= source.CN then
                    return "a built-in must reuse an indexed mcpplibs/mwrap archive and its mirrors"
                end
            end
        end
    end
end

for _, path in ipairs(arg) do
    package = nil
    local chunk = loadfile(path, "t")
    if not chunk then
        io.stderr:write(string.format("::error file=%s::cannot load descriptor\n", path))
        fail = 1
    else
        chunk()
        local p = package
        if type(p) ~= "table" then goto continue end
        local ns = p.namespace
        if type(ns) ~= "string" then goto continue end
        local in_mwrap_dir = path:match("^pkgs/mwrap/") ~= nil
        local owner = ns:match("^([^.]+)%.mwrap$")

        if owner == nil then
            -- Not the two-segment mwrap shape.
            if ns == "mwrap" or ns:match("^mwrap%.")
                or (ns:find(".", 1, true) and ns:match("%.mwrap%.")) then
                io.stderr:write(string.format(
                    "::warning file=%s::namespace %q is not the mwrap shape <owner>.mwrap " ..
                    "(docs/mwrap.md); the kind segment .mwrap is the second segment\n", path, ns))
            elseif in_mwrap_dir and not (ns == "mcpplibs" and p.name == "mwrap") then
                -- (the collection's own package, mcpplibs:mwrap, is the one thing that is not a wrapper and lives here)
                io.stderr:write(string.format(
                    "::warning file=%s::descriptor in pkgs/mwrap/ declares namespace %q, " ..
                    "not <owner>.mwrap — the mwrap category holds mwrap identities\n", path, ns))
            end
            goto continue
        end

        local name = p.name
        local name_ok = type(name) == "string" and name ~= "" and not name:find(".", 1, true)

        if owner == "mcpplibs" then
            ------------------------------------------------------ enforced
            local msgs = {}
            if not in_mwrap_dir then
                msgs[#msgs + 1] = "official mwrap descriptors live in pkgs/mwrap/ (flat)"
            elseif not name_ok then
                msgs[#msgs + 1] = "name must be a non-empty single atomic segment"
            elseif basename(path) ~= name .. ".lua" then
                msgs[#msgs + 1] = string.format(
                    "official wrapper descriptors are named <name>.lua (%q); got %q",
                    name .. ".lua", basename(path))
            end

            local repo = p.repo
            if repo == collection and name_ok then
                local err = check_builtin(p)
                if err then msgs[#msgs + 1] = err end
            elseif type(repo) ~= "string" then
                msgs[#msgs + 1] = "repo must be a string"
            else
                local host, slug = github_repo(repo .. "/")
                if host ~= "mcpplibs" or not slug or not slug:match("%-m$") then
                    msgs[#msgs + 1] = string.format(
                        "repo %q is not hosted under the mcpplibs org (<...>-m): the official " ..
                        "keywords mcpplibs.mwrap.<lib> are exclusive to wrappers the org hosts — " ..
                        "host this wrapper in mcpplibs/ or use your own namespace <owner>.mwrap.<lib> " ..
                        "(docs/mwrap.md)", repo)
                end
            end

            for _, u in ipairs(collect_urls(p)) do
                local host, slug = github_repo(u)
                local builtin = repo == collection and slug == "mwrap"
                if host ~= "mcpplibs" or not slug or not (builtin or slug:match("%-m$")) then
                    msgs[#msgs + 1] = string.format(
                        "download URL %q is not under the mcpplibs org (<...>-m/): an official " ..
                        "mcpplibs.mwrap.<lib> wrapper's GLOBAL sources must be published by the org " ..
                        "itself (docs/mwrap.md)", u)
                end
            end

            for _, m in ipairs(msgs) do
                io.stderr:write(string.format("::error file=%s::%s\n", path, m))
                fail = 1
            end
        else
        --------------------------------------------------- recommendation
            -- The file-name owner prefix IS enforced for personal-style
            -- descriptors in pkgs/mwrap/: it is the visible marker that
            -- separates them from official <name>.lua files and keeps the
            -- flat directory collision-free.
            local msgs = {}
            local warns = {}
            if not in_mwrap_dir then
                warns[#warns + 1] = "mwrap-style wrappers are registered in pkgs/mwrap/ (flat)"
            elseif not name_ok then
                msgs[#msgs + 1] = "name must be a non-empty single atomic segment"
            elseif basename(path) ~= owner .. "." .. name .. ".lua" then
                msgs[#msgs + 1] = string.format(
                    "personal-style descriptor files must carry the owner prefix: %q; got %q — " ..
                    "the prefix marks the package as non-official in the flat pkgs/mwrap/ directory",
                    owner .. "." .. name .. ".lua", basename(path))
            end
            if not owner:match("^[a-z0-9][a-z0-9-]*$") then
                warns[#warns + 1] = string.format(
                    "namespace owner %q should be lower-case letters, digits or hyphens " ..
                    "(your account/org name, so the identity never collides with official keywords)", owner)
            end
            local repo = p.repo
            if type(repo) == "string" then
                local host, slug = github_repo(repo .. "/")
                if host ~= owner:lower() or not slug or not slug:match("%-m$") then
                    warns[#warns + 1] = string.format(
                        "repo %q is not under your own account/org (<owner>/<...>-m); recommended " ..
                        "personal mwrap layout is https://github.com/%s/<...>-m (docs/mwrap.md)",
                        repo, owner)
                end
            end
            for _, u in ipairs(collect_urls(p)) do
                local host, slug = github_repo(u)
                if host ~= owner:lower() or not slug or not slug:match("%-m$") then
                    warns[#warns + 1] = string.format(
                        "download URL %q is not under your own account/org (<owner>/<...>-m/); " ..
                        "recommended personal mwrap hosting (docs/mwrap.md)", u)
                end
            end
            for _, w in ipairs(warns) do
                io.stderr:write(string.format("::warning file=%s::%s\n", path, w))
            end
            for _, m in ipairs(msgs) do
                io.stderr:write(string.format("::error file=%s::%s\n", path, m))
                fail = 1
            end
        end
    end
    ::continue::
end
os.exit(fail)
