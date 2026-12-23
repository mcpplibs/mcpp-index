package = {
    spec        = "1",
    namespace   = "compat",
    name        = "icu",
    description = "ICU4C Unicode and internationalization libraries with embedded data",
    licenses    = { "Unicode-3.0" },
    repo        = "https://github.com/unicode-org/icu",
    type        = "package",

    extensions = {
        autoupdate = {
            tag = "release-${version}",
            url = "https://github.com/unicode-org/icu/releases/download/${tag}/icu4c-${version}-sources.tgz",
        },
    },

    xpm = {
        linux = {
            ["78.3"] = {
                url = {
                    GLOBAL = "https://github.com/unicode-org/icu/releases/download/release-78.3/icu4c-78.3-sources.tgz",
                    CN = "https://gitcode.com/mcpp-res/icu/releases/download/78.3/icu-78.3.tgz",
                },
                sha256 = "3a2e7a47604ba702f345878308e6fefeca612ee895cf4a5f222e7955fabfe0c0",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language     = "c++23",
        import_std   = false,
        include_dirs = { "icu/source/common", "icu/source/i18n" },
        sources = {
            "icu/source/common/*.cpp",
            "icu/source/i18n/*.cpp",
            "mcpp_generated/icu_static_data.c",
        },
        targets = { ["icu"] = { kind = "lib" } },

        defines = {
            "U_STATIC_IMPLEMENTATION",
            "U_COMMON_IMPLEMENTATION",
            "U_I18N_IMPLEMENTATION",
        },
        -- Public headers also need the static ABI, especially on Windows
        -- where the default ICU declarations use dllimport.
        features = {
            ["default"] = { implies = { "static" } },
            ["static"] = { defines = { "U_STATIC_IMPLEMENTATION" } },
        },

        linux = { ldflags = { "-pthread", "-lm" } },
        windows = {
            -- ICU's time zone discovery reads the Windows registry.
            runtime = { libraries = { "advapi32" } },
        },
    },
}

import("xim.libxpkg.pkginfo")

function install()
    local major = assert(pkginfo.version():match("^(%d+)%."), "invalid ICU version")
    local input_path = path.join("icu", "source", "data", "in", "icudt" .. major .. "l.dat")
    local input = assert(io.open(input_path, "rb"))

    local prefix = pkginfo.install_dir()
    local generated = path.join(prefix, "mcpp_generated")
    os.mkdir(prefix)
    os.mkdir(generated)
    local output_path = path.join(generated, "icu_static_data.c")
    local temporary = output_path .. ".tmp"
    local output = assert(io.open(temporary, "wb"))

    -- Each row holds one data block. C drops the string terminator when a row
    -- is full, so the bytes remain contiguous. Short literals also work with
    -- cl.exe; the final row can be zero-padded after the end of the data.
    local symbol = "icudt" .. major .. "_dat"
    local chunk_size = 2048
    assert(output:write([[
#if defined(__has_attribute)
#if __has_attribute(nonstring)
#define ICU_DATA_BYTES __attribute__((nonstring))
#endif
#endif
#ifndef ICU_DATA_BYTES
#define ICU_DATA_BYTES
#endif

#ifdef _MSC_VER
#pragma warning(disable : 4295)
__declspec(align(16))
#else
_Alignas(16)
#endif
]], ("const unsigned char %s[][%d] ICU_DATA_BYTES = {\n"):format(symbol, chunk_size)))

    local escapes = {}
    for byte = 0, 255 do
        escapes[string.char(byte)] = ("\\x%02x"):format(byte)
    end

    local chunk = assert(input:read(chunk_size), "empty ICU data package")
    repeat
        local literals = {}
        for start = 1, #chunk, 256 do
            local escaped = chunk:sub(start, start + 255):gsub(".", escapes)
            literals[#literals + 1] = '    "' .. escaped .. '"'
        end
        assert(output:write(table.concat(literals, "\n"), ",\n"))

        local read_error
        chunk, read_error = input:read(chunk_size)
        assert(not read_error, read_error)
    until not chunk

    assert(input:close())
    assert(output:write("};\n"))
    assert(output:close())
    os.mv("icu", path.join(prefix, "icu"))
    os.mv(temporary, output_path)
    return true
end
