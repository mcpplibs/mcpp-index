-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.sfml -- SFML 3.0.2 (System, Window, Network, Graphics, Audio) as a static library.
--
-- Pinned to 3.0.2 rather than 3.1.0 because 3.1.0 unconditionally requires Mbed TLS built with
-- MBEDTLS_THREADING_C + MBEDTLS_THREADING_ALT (and libssh2 for SFTP), whereas the collection's
-- shared compat.mbedtls@3.6.8 is built without MBEDTLS_THREADING_C.
--
-- One implementation per program: SFML's bundled copies of stb_image, stb_image_write and miniaudio
-- are replaced by compat.stb and compat.miniaudio (extlibs/headers/stb_image and
-- extlibs/headers/miniaudio are left off include_dirs, Audio/Miniaudio.cpp is left out of sources,
-- and install() strips STB_IMAGE_IMPLEMENTATION / STB_IMAGE_WRITE_IMPLEMENTATION from Image.cpp).
-- No MA_NO_* defines are passed so miniaudio struct layouts match compat.miniaudio.
-- SFML's glad loader keeps all global symbols prefixed with sf_glad_, so it does not collide with
-- compat.glad. minimp3 is header-only and has no counterpart in the collection.
--
-- License: Zlib (license.md).
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sfml",
    description = "Simple and Fast Multimedia Library (System, Window, Network, Graphics, Audio; static)",
    licenses    = { "Zlib" },
    repo        = "https://github.com/SFML/SFML",
    type        = "package",

    xpm = {
        linux = {
            ["3.0.2"] = {
                url    = "https://github.com/SFML/SFML/archive/refs/tags/3.0.2.tar.gz",
                sha256 = "0034e05f95509e5d3fb81b1625713e06da7b068f210288ce3fd67106f8f46995",
            },
        },
        macosx  = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language             = "c++23",
        import_std           = false,
        c_standard           = "c11",
        license_files        = { "*/license.md" },
        include_dirs         = {
            "*/include",
            "*/src",
            "*/extlibs/headers/glad/include",
            "*/extlibs/headers/vulkan",
            "*/extlibs/headers/minimp3",
        },
        private_include_dirs = {
            "*/src",
            "*/extlibs/headers/glad/include",
            "*/extlibs/headers/vulkan",
            "*/extlibs/headers/minimp3",
        },
        defines              = {
            "SFML_STATIC",
            -- SFML Audio's callbacks use std::uint64_t, which is unsigned long on LP64 Linux.
            "MA_USE_STDINT",
            "FLAC__NO_DLL",
            "OV_EXCLUDE_STATIC_CALLBACKS",
            "STBI_FAILURE_USERMSG",
            "SFML_IS_BIG_ENDIAN=0",
        },
        sources              = {
            -- System
            "*/src/SFML/System/Clock.cpp",
            "*/src/SFML/System/Err.cpp",
            "*/src/SFML/System/FileInputStream.cpp",
            "*/src/SFML/System/MemoryInputStream.cpp",
            "*/src/SFML/System/Sleep.cpp",
            "*/src/SFML/System/String.cpp",
            "*/src/SFML/System/Utils.cpp",
            "*/src/SFML/System/Vector2.cpp",
            "*/src/SFML/System/Vector3.cpp",
            -- Network
            "*/src/SFML/Network/Ftp.cpp",
            "*/src/SFML/Network/Http.cpp",
            "*/src/SFML/Network/IpAddress.cpp",
            "*/src/SFML/Network/Packet.cpp",
            "*/src/SFML/Network/Socket.cpp",
            "*/src/SFML/Network/SocketSelector.cpp",
            "*/src/SFML/Network/TcpListener.cpp",
            "*/src/SFML/Network/TcpSocket.cpp",
            "*/src/SFML/Network/UdpSocket.cpp",
            -- Window
            "*/src/SFML/Window/Clipboard.cpp",
            "*/src/SFML/Window/Context.cpp",
            "*/src/SFML/Window/Cursor.cpp",
            "*/src/SFML/Window/GlContext.cpp",
            "*/src/SFML/Window/GlResource.cpp",
            "*/src/SFML/Window/Joystick.cpp",
            "*/src/SFML/Window/JoystickManager.cpp",
            "*/src/SFML/Window/Keyboard.cpp",
            "*/src/SFML/Window/Mouse.cpp",
            "*/src/SFML/Window/Sensor.cpp",
            "*/src/SFML/Window/SensorManager.cpp",
            "*/src/SFML/Window/Touch.cpp",
            "*/src/SFML/Window/VideoMode.cpp",
            "*/src/SFML/Window/Vulkan.cpp",
            "*/src/SFML/Window/Window.cpp",
            "*/src/SFML/Window/WindowBase.cpp",
            "*/src/SFML/Window/WindowImpl.cpp",
            -- Graphics
            "*/src/SFML/Graphics/BlendMode.cpp",
            "*/src/SFML/Graphics/CircleShape.cpp",
            "*/src/SFML/Graphics/ConvexShape.cpp",
            "*/src/SFML/Graphics/Font.cpp",
            "*/src/SFML/Graphics/GLCheck.cpp",
            "*/src/SFML/Graphics/GLExtensions.cpp",
            "*/src/SFML/Graphics/Glsl.cpp",
            "*/src/SFML/Graphics/Image.cpp",
            "*/src/SFML/Graphics/RectangleShape.cpp",
            "*/src/SFML/Graphics/RenderStates.cpp",
            "*/src/SFML/Graphics/RenderTarget.cpp",
            "*/src/SFML/Graphics/RenderTexture.cpp",
            "*/src/SFML/Graphics/RenderTextureImplDefault.cpp",
            "*/src/SFML/Graphics/RenderTextureImplFBO.cpp",
            "*/src/SFML/Graphics/RenderWindow.cpp",
            "*/src/SFML/Graphics/Shader.cpp",
            "*/src/SFML/Graphics/Shape.cpp",
            "*/src/SFML/Graphics/Sprite.cpp",
            "*/src/SFML/Graphics/StencilMode.cpp",
            "*/src/SFML/Graphics/Text.cpp",
            "*/src/SFML/Graphics/Texture.cpp",
            "*/src/SFML/Graphics/TextureSaver.cpp",
            "*/src/SFML/Graphics/Transform.cpp",
            "*/src/SFML/Graphics/Transformable.cpp",
            "*/src/SFML/Graphics/VertexArray.cpp",
            "*/src/SFML/Graphics/VertexBuffer.cpp",
            "*/src/SFML/Graphics/View.cpp",
            -- Audio (Miniaudio.cpp omitted: compat.miniaudio supplies the single implementation)
            "*/src/SFML/Audio/AudioDevice.cpp",
            "*/src/SFML/Audio/AudioResource.cpp",
            "*/src/SFML/Audio/InputSoundFile.cpp",
            "*/src/SFML/Audio/Listener.cpp",
            "*/src/SFML/Audio/MiniaudioUtils.cpp",
            "*/src/SFML/Audio/Music.cpp",
            "*/src/SFML/Audio/OutputSoundFile.cpp",
            "*/src/SFML/Audio/PlaybackDevice.cpp",
            "*/src/SFML/Audio/Sound.cpp",
            "*/src/SFML/Audio/SoundBuffer.cpp",
            "*/src/SFML/Audio/SoundBufferRecorder.cpp",
            "*/src/SFML/Audio/SoundFileFactory.cpp",
            "*/src/SFML/Audio/SoundFileReaderFlac.cpp",
            "*/src/SFML/Audio/SoundFileReaderMp3.cpp",
            "*/src/SFML/Audio/SoundFileReaderOgg.cpp",
            "*/src/SFML/Audio/SoundFileReaderWav.cpp",
            "*/src/SFML/Audio/SoundFileWriterFlac.cpp",
            "*/src/SFML/Audio/SoundFileWriterOgg.cpp",
            "*/src/SFML/Audio/SoundFileWriterWav.cpp",
            "*/src/SFML/Audio/SoundRecorder.cpp",
            "*/src/SFML/Audio/SoundSource.cpp",
            "*/src/SFML/Audio/SoundStream.cpp",
        },
        targets              = { sfml = { kind = "lib" } },
        -- SFML 3.0.2's OutputSoundFile.cpp uses std::ostream << and std::endl without including
        -- <ostream>, which libc++ 23 no longer brings in transitively.
        target_cfg           = {
            ["cfg(not(compiler = \"msvc\"))"] = { cxxflags = { "-include", "ostream" } },
            ["cfg(compiler = \"msvc\")"]      = { cxxflags = { "/FIostream" } },
        },
        deps                 = {
            ["compat.freetype"]  = "^2.13.3",
            ["compat.flac"]      = "^1.5.0",
            ["compat.vorbis"]    = "^1.3.7",
            ["compat.ogg"]       = "^1.3.6",
            ["compat.miniaudio"] = "^0.11.25",
            ["compat.stb"]       = "^2026.12.11",
            ["compat.opengl"]    = "^2026.05.31",
        },
        linux                = {
            requires = { "mcpp:c-abi=glibc" },
            runtime  = {
                dlopen_libs  = { "libGLX.so.0", "libGL.so.1", "libGL.so" },
                capabilities = { "x11.display", "opengl.glx.driver" },
            },
            sources  = {
                "*/src/SFML/System/Unix/SleepImpl.cpp",
                "*/src/SFML/Network/Unix/SocketImpl.cpp",
                "*/src/SFML/Window/Unix/ClipboardImpl.cpp",
                "*/src/SFML/Window/Unix/CursorImpl.cpp",
                "*/src/SFML/Window/Unix/Display.cpp",
                "*/src/SFML/Window/Unix/GlxContext.cpp",
                "*/src/SFML/Window/Unix/InputImpl.cpp",
                "*/src/SFML/Window/Unix/JoystickImpl.cpp",
                "*/src/SFML/Window/Unix/KeySymToKeyMapping.cpp",
                "*/src/SFML/Window/Unix/KeySymToUnicodeMapping.cpp",
                "*/src/SFML/Window/Unix/KeyboardImpl.cpp",
                "*/src/SFML/Window/Unix/SensorImpl.cpp",
                "*/src/SFML/Window/Unix/VideoModeImpl.cpp",
                "*/src/SFML/Window/Unix/VulkanImplX11.cpp",
                "*/src/SFML/Window/Unix/WindowImplX11.cpp",
            },
            cxxflags = { "-fPIC" },
            ldflags  = { "-lpthread", "-lrt", "-ldl" },
            deps     = {
                ["compat.glx-runtime"] = "^2026.09.11",
                ["compat.x11"]         = "^1.8.13",
                ["compat.xcursor"]     = "^1.2.3",
                ["compat.xi"]          = "^1.8.3",
                ["compat.xorgproto"]   = "^2025.1",
                ["compat.xrandr"]      = "^1.5.5",
                ["compat.libudev"]     = "^1.0.5",
            },
        },
        macosx               = {
            sources  = {
                "*/src/SFML/System/Unix/SleepImpl.cpp",
                "*/src/SFML/Network/Unix/SocketImpl.cpp",
                "*/src/SFML/Window/macOS/AutoreleasePoolWrapper.mm",
                "*/src/SFML/Window/macOS/ClipboardImpl.mm",
                "*/src/SFML/Window/macOS/CursorImpl.mm",
                "*/src/SFML/Window/macOS/HIDInputManager.mm",
                "*/src/SFML/Window/macOS/HIDJoystickManager.cpp",
                "*/src/SFML/Window/macOS/InputImpl.mm",
                "*/src/SFML/Window/macOS/JoystickImpl.cpp",
                "*/src/SFML/Window/macOS/NSImage+raw.mm",
                "*/src/SFML/Window/macOS/SFApplication.m",
                "*/src/SFML/Window/macOS/SFApplicationDelegate.m",
                "*/src/SFML/Window/macOS/SFContext.mm",
                "*/src/SFML/Window/macOS/SFKeyboardModifiersHelper.mm",
                "*/src/SFML/Window/macOS/SFOpenGLView+keyboard.mm",
                "*/src/SFML/Window/macOS/SFOpenGLView+mouse.mm",
                "*/src/SFML/Window/macOS/SFOpenGLView.mm",
                "*/src/SFML/Window/macOS/SFSilentResponder.m",
                "*/src/SFML/Window/macOS/SFViewController.mm",
                "*/src/SFML/Window/macOS/SFWindow.m",
                "*/src/SFML/Window/macOS/SFWindowController.mm",
                "*/src/SFML/Window/macOS/SensorImpl.cpp",
                "*/src/SFML/Window/macOS/VideoModeImpl.cpp",
                "*/src/SFML/Window/macOS/WindowImplCocoa.mm",
                "*/src/SFML/Window/macOS/cg_sf_conversion.mm",
            },
            cxxflags = { "-fPIC", "-Wno-error=incompatible-pointer-types" },
            ldflags  = {
                "-ObjC",
                "-lpthread",
                "-framework", "Foundation",
                "-framework", "AppKit",
                "-framework", "IOKit",
                "-framework", "Carbon",
                "-framework", "OpenGL",
                "-framework", "CoreFoundation",
                "-framework", "CoreGraphics",
            },
        },
        windows              = {
            -- MSVC and MinGW both provide UCRT, including when mtest brings in openkal-windows.
            requires = { "mcpp:c-abi=ucrt" },
            sources  = {
                "*/src/SFML/System/Win32/SleepImpl.cpp",
                "*/src/SFML/Network/Win32/SocketImpl.cpp",
                "*/src/SFML/Window/Win32/ClipboardImpl.cpp",
                "*/src/SFML/Window/Win32/CursorImpl.cpp",
                "*/src/SFML/Window/Win32/InputImpl.cpp",
                "*/src/SFML/Window/Win32/JoystickImpl.cpp",
                "*/src/SFML/Window/Win32/SensorImpl.cpp",
                "*/src/SFML/Window/Win32/VideoModeImpl.cpp",
                "*/src/SFML/Window/Win32/VulkanImplWin32.cpp",
                "*/src/SFML/Window/Win32/WglContext.cpp",
                "*/src/SFML/Window/Win32/WindowImplWin32.cpp",
            },
            defines  = { "_CRT_SECURE_NO_WARNINGS" },
            runtime  = {
                libraries = { "winmm", "gdi32", "user32", "advapi32", "ws2_32", "opengl32" },
            },
        },
    },
}

import("xim.libxpkg.pkginfo")

function install()
    local wrap = "SFML-" .. pkginfo.version()
    local image_cpp = path.join(wrap, "src/SFML/Graphics/Image.cpp")
    local content = io.readfile(image_cpp)
    if not content then
        log.error("compat.sfml: cannot read %s", image_cpp)
        return false
    end
    local patched, c1 = content:gsub("#define STB_IMAGE_IMPLEMENTATION\r?\n", "")
    local patched2, c2 = patched:gsub("#define STB_IMAGE_WRITE_IMPLEMENTATION\r?\n", "")
    if c1 ~= 1 or c2 ~= 1 then
        log.error("compat.sfml: expected 1 match each for STB_IMAGE[_WRITE]_IMPLEMENTATION, found %d/%d", c1, c2)
        return false
    end
    io.writefile(image_cpp, patched2)

    local prefix = pkginfo.install_dir()
    os.tryrm(prefix)
    os.mkdir(prefix)
    os.mv(wrap, path.join(prefix, wrap))
    return true
end
