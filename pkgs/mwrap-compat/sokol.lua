-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- compat.sokol -- the single headers of floooh/sokol (Zlib): sokol_gfx, sokol_app, sokol_glue, sokol_audio,
-- sokol_time, sokol_log, sokol_fetch and sokol_args, built. Upstream makes no releases: this is commit 9319c728
-- (2026-12-23), under the date as version.
--
-- The implementations are generated units that define the *_IMPL macros. A consumer includes the headers and does
-- NOT define SOKOL_IMPL: the functions would be defined twice.
--
-- The 3D backend is fixed per platform: D3D11 on Windows, Metal on macOS (where sokol_gfx.h and sokol_app.h are
-- compiled as Objective-C), OpenGL 4.x core with GLX on Linux. sokol_app.h is built with SOKOL_NO_ENTRY: it defines
-- no main(), a program calls sapp_run().
--
-- Linux: upstream links libGL. Here mcpp_sokol_gl.h looks the functions up in libGL.so.1 (compat.glx-runtime) at
-- run time, privately to the units that call them. sokol_audio.h is built with SAUDIO_USE_ALSA (compat.alsa-lib):
-- upstream's default on Linux is PulseAudio, which the collection does not ship, and it calls its ALSA backend
-- deprecated. A PulseAudio or PipeWire system is reached through the system's ALSA plugin.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "sokol",
    description = "sokol single headers: 3D graphics, application window, audio, time, logging, file streaming, arguments",
    licenses    = { "Zlib" },
    repo        = "https://github.com/floooh/sokol",
    type        = "package",

    xpm = {
        linux = {
            ["2026.12.23"] = {
                url    = {
                    GLOBAL = "https://github.com/floooh/sokol/archive/9319c728a4eb46123c1f2ad16932e7b2693ba540.tar.gz",
                    CN = "https://gitcode.com/mcpp-res-1/sokol/releases/download/2026.12.23/sokol-2026.12.23.tar.gz",
                },
                sha256 = "18a2697b5ed9b562e50eeeb681aa950623135b42eddd189abb57ca002b97b5ec",
                -- 1: added CN mirror (gitcode mcpp-res-1); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu11",
        license_files = { "*/LICENSE" },
        -- One forwarding header each in mcpp_generated/public; the source root is for this package's own units.
        include_dirs  = { "mcpp_generated/public", "*" },
        private_include_dirs = { "*" },
        generated_files = {
            ["mcpp_generated/mcpp_sokol_gl.h"] = [==[
/* The OpenGL functions of sokol_gfx.h and sokol_app.h on Linux, for this package's implementation units only.
 *
 * Upstream links libGL. The collection's GL libraries are run-time directories (compat.glx-runtime) with nothing to
 * link against, so each function is a `static` one of the same name that finds its entry point in libGL.so.1 when it
 * is first called, as sokol_app.h does for GLX itself. No symbol of this file is visible outside its unit. The list
 * is _SG_GL_FUNCS of sokol_gfx.h; the types are the Khronos registry's (compat.opengl), without prototypes. */
#ifndef MCPP_SOKOL_GL_H
#define MCPP_SOKOL_GL_H

#include <GL/glcorearb.h>
#include <dlfcn.h>
#include <stdio.h>
#include <stdlib.h>

typedef void (*mcpp_sokol_glfunc)(void);
typedef mcpp_sokol_glfunc (*mcpp_sokol_glxgetprocaddress)(const GLubyte*);

static inline mcpp_sokol_glfunc mcpp_sokol_gl_proc(const char* name) {
    static void* libgl;
    static mcpp_sokol_glxgetprocaddress get_proc_address;
    mcpp_sokol_glfunc proc = 0;
    if (!libgl) {
        libgl = dlopen("libGL.so.1", RTLD_LAZY | RTLD_GLOBAL);
        if (!libgl) libgl = dlopen("libGL.so", RTLD_LAZY | RTLD_GLOBAL);
        if (libgl) *(void**)&get_proc_address = dlsym(libgl, "glXGetProcAddressARB");
    }
    if (get_proc_address) proc = get_proc_address((const GLubyte*)name);
    if (!proc && libgl) *(void**)&proc = dlsym(libgl, name);
    if (!proc) {
        fprintf(stderr, "sokol: the OpenGL function %s was not found in libGL.so.1\n", name);
        abort();
    }
    return proc;
}

static inline void glBindVertexArray(GLuint array) {
    static PFNGLBINDVERTEXARRAYPROC proc;
    if (!proc) proc = (PFNGLBINDVERTEXARRAYPROC) mcpp_sokol_gl_proc("glBindVertexArray");
    proc(array);
}

static inline void glFramebufferTextureLayer(GLenum target, GLenum attachment, GLuint texture, GLint level, GLint layer) {
    static PFNGLFRAMEBUFFERTEXTURELAYERPROC proc;
    if (!proc) proc = (PFNGLFRAMEBUFFERTEXTURELAYERPROC) mcpp_sokol_gl_proc("glFramebufferTextureLayer");
    proc(target, attachment, texture, level, layer);
}

static inline void glGenFramebuffers(GLsizei n, GLuint * framebuffers) {
    static PFNGLGENFRAMEBUFFERSPROC proc;
    if (!proc) proc = (PFNGLGENFRAMEBUFFERSPROC) mcpp_sokol_gl_proc("glGenFramebuffers");
    proc(n, framebuffers);
}

static inline void glBindFramebuffer(GLenum target, GLuint framebuffer) {
    static PFNGLBINDFRAMEBUFFERPROC proc;
    if (!proc) proc = (PFNGLBINDFRAMEBUFFERPROC) mcpp_sokol_gl_proc("glBindFramebuffer");
    proc(target, framebuffer);
}

static inline void glBindRenderbuffer(GLenum target, GLuint renderbuffer) {
    static PFNGLBINDRENDERBUFFERPROC proc;
    if (!proc) proc = (PFNGLBINDRENDERBUFFERPROC) mcpp_sokol_gl_proc("glBindRenderbuffer");
    proc(target, renderbuffer);
}

static inline const GLubyte * glGetStringi(GLenum name, GLuint index) {
    static PFNGLGETSTRINGIPROC proc;
    if (!proc) proc = (PFNGLGETSTRINGIPROC) mcpp_sokol_gl_proc("glGetStringi");
    return proc(name, index);
}

static inline void glClearBufferfi(GLenum buffer, GLint drawbuffer, GLfloat depth, GLint stencil) {
    static PFNGLCLEARBUFFERFIPROC proc;
    if (!proc) proc = (PFNGLCLEARBUFFERFIPROC) mcpp_sokol_gl_proc("glClearBufferfi");
    proc(buffer, drawbuffer, depth, stencil);
}

static inline void glClearBufferfv(GLenum buffer, GLint drawbuffer, const GLfloat * value) {
    static PFNGLCLEARBUFFERFVPROC proc;
    if (!proc) proc = (PFNGLCLEARBUFFERFVPROC) mcpp_sokol_gl_proc("glClearBufferfv");
    proc(buffer, drawbuffer, value);
}

static inline void glClearBufferuiv(GLenum buffer, GLint drawbuffer, const GLuint * value) {
    static PFNGLCLEARBUFFERUIVPROC proc;
    if (!proc) proc = (PFNGLCLEARBUFFERUIVPROC) mcpp_sokol_gl_proc("glClearBufferuiv");
    proc(buffer, drawbuffer, value);
}

static inline void glClearBufferiv(GLenum buffer, GLint drawbuffer, const GLint * value) {
    static PFNGLCLEARBUFFERIVPROC proc;
    if (!proc) proc = (PFNGLCLEARBUFFERIVPROC) mcpp_sokol_gl_proc("glClearBufferiv");
    proc(buffer, drawbuffer, value);
}

static inline void glDeleteRenderbuffers(GLsizei n, const GLuint * renderbuffers) {
    static PFNGLDELETERENDERBUFFERSPROC proc;
    if (!proc) proc = (PFNGLDELETERENDERBUFFERSPROC) mcpp_sokol_gl_proc("glDeleteRenderbuffers");
    proc(n, renderbuffers);
}

static inline void glUniform1fv(GLint location, GLsizei count, const GLfloat * value) {
    static PFNGLUNIFORM1FVPROC proc;
    if (!proc) proc = (PFNGLUNIFORM1FVPROC) mcpp_sokol_gl_proc("glUniform1fv");
    proc(location, count, value);
}

static inline void glUniform2fv(GLint location, GLsizei count, const GLfloat * value) {
    static PFNGLUNIFORM2FVPROC proc;
    if (!proc) proc = (PFNGLUNIFORM2FVPROC) mcpp_sokol_gl_proc("glUniform2fv");
    proc(location, count, value);
}

static inline void glUniform3fv(GLint location, GLsizei count, const GLfloat * value) {
    static PFNGLUNIFORM3FVPROC proc;
    if (!proc) proc = (PFNGLUNIFORM3FVPROC) mcpp_sokol_gl_proc("glUniform3fv");
    proc(location, count, value);
}

static inline void glUniform4fv(GLint location, GLsizei count, const GLfloat * value) {
    static PFNGLUNIFORM4FVPROC proc;
    if (!proc) proc = (PFNGLUNIFORM4FVPROC) mcpp_sokol_gl_proc("glUniform4fv");
    proc(location, count, value);
}

static inline void glUniform1iv(GLint location, GLsizei count, const GLint * value) {
    static PFNGLUNIFORM1IVPROC proc;
    if (!proc) proc = (PFNGLUNIFORM1IVPROC) mcpp_sokol_gl_proc("glUniform1iv");
    proc(location, count, value);
}

static inline void glUniform2iv(GLint location, GLsizei count, const GLint * value) {
    static PFNGLUNIFORM2IVPROC proc;
    if (!proc) proc = (PFNGLUNIFORM2IVPROC) mcpp_sokol_gl_proc("glUniform2iv");
    proc(location, count, value);
}

static inline void glUniform3iv(GLint location, GLsizei count, const GLint * value) {
    static PFNGLUNIFORM3IVPROC proc;
    if (!proc) proc = (PFNGLUNIFORM3IVPROC) mcpp_sokol_gl_proc("glUniform3iv");
    proc(location, count, value);
}

static inline void glUniform4iv(GLint location, GLsizei count, const GLint * value) {
    static PFNGLUNIFORM4IVPROC proc;
    if (!proc) proc = (PFNGLUNIFORM4IVPROC) mcpp_sokol_gl_proc("glUniform4iv");
    proc(location, count, value);
}

static inline void glUniformMatrix4fv(GLint location, GLsizei count, GLboolean transpose, const GLfloat * value) {
    static PFNGLUNIFORMMATRIX4FVPROC proc;
    if (!proc) proc = (PFNGLUNIFORMMATRIX4FVPROC) mcpp_sokol_gl_proc("glUniformMatrix4fv");
    proc(location, count, transpose, value);
}

static inline void glUseProgram(GLuint program) {
    static PFNGLUSEPROGRAMPROC proc;
    if (!proc) proc = (PFNGLUSEPROGRAMPROC) mcpp_sokol_gl_proc("glUseProgram");
    proc(program);
}

static inline void glShaderSource(GLuint shader, GLsizei count, const GLchar *const* string, const GLint * length) {
    static PFNGLSHADERSOURCEPROC proc;
    if (!proc) proc = (PFNGLSHADERSOURCEPROC) mcpp_sokol_gl_proc("glShaderSource");
    proc(shader, count, string, length);
}

static inline void glLinkProgram(GLuint program) {
    static PFNGLLINKPROGRAMPROC proc;
    if (!proc) proc = (PFNGLLINKPROGRAMPROC) mcpp_sokol_gl_proc("glLinkProgram");
    proc(program);
}

static inline GLint glGetUniformLocation(GLuint program, const GLchar * name) {
    static PFNGLGETUNIFORMLOCATIONPROC proc;
    if (!proc) proc = (PFNGLGETUNIFORMLOCATIONPROC) mcpp_sokol_gl_proc("glGetUniformLocation");
    return proc(program, name);
}

static inline void glGetShaderiv(GLuint shader, GLenum pname, GLint * params) {
    static PFNGLGETSHADERIVPROC proc;
    if (!proc) proc = (PFNGLGETSHADERIVPROC) mcpp_sokol_gl_proc("glGetShaderiv");
    proc(shader, pname, params);
}

static inline void glGetProgramInfoLog(GLuint program, GLsizei bufSize, GLsizei * length, GLchar * infoLog) {
    static PFNGLGETPROGRAMINFOLOGPROC proc;
    if (!proc) proc = (PFNGLGETPROGRAMINFOLOGPROC) mcpp_sokol_gl_proc("glGetProgramInfoLog");
    proc(program, bufSize, length, infoLog);
}

static inline GLint glGetAttribLocation(GLuint program, const GLchar * name) {
    static PFNGLGETATTRIBLOCATIONPROC proc;
    if (!proc) proc = (PFNGLGETATTRIBLOCATIONPROC) mcpp_sokol_gl_proc("glGetAttribLocation");
    return proc(program, name);
}

static inline void glDisableVertexAttribArray(GLuint index) {
    static PFNGLDISABLEVERTEXATTRIBARRAYPROC proc;
    if (!proc) proc = (PFNGLDISABLEVERTEXATTRIBARRAYPROC) mcpp_sokol_gl_proc("glDisableVertexAttribArray");
    proc(index);
}

static inline void glDeleteShader(GLuint shader) {
    static PFNGLDELETESHADERPROC proc;
    if (!proc) proc = (PFNGLDELETESHADERPROC) mcpp_sokol_gl_proc("glDeleteShader");
    proc(shader);
}

static inline void glDeleteProgram(GLuint program) {
    static PFNGLDELETEPROGRAMPROC proc;
    if (!proc) proc = (PFNGLDELETEPROGRAMPROC) mcpp_sokol_gl_proc("glDeleteProgram");
    proc(program);
}

static inline void glCompileShader(GLuint shader) {
    static PFNGLCOMPILESHADERPROC proc;
    if (!proc) proc = (PFNGLCOMPILESHADERPROC) mcpp_sokol_gl_proc("glCompileShader");
    proc(shader);
}

static inline void glStencilFuncSeparate(GLenum face, GLenum func, GLint ref, GLuint mask) {
    static PFNGLSTENCILFUNCSEPARATEPROC proc;
    if (!proc) proc = (PFNGLSTENCILFUNCSEPARATEPROC) mcpp_sokol_gl_proc("glStencilFuncSeparate");
    proc(face, func, ref, mask);
}

static inline void glStencilOpSeparate(GLenum face, GLenum sfail, GLenum dpfail, GLenum dppass) {
    static PFNGLSTENCILOPSEPARATEPROC proc;
    if (!proc) proc = (PFNGLSTENCILOPSEPARATEPROC) mcpp_sokol_gl_proc("glStencilOpSeparate");
    proc(face, sfail, dpfail, dppass);
}

static inline void glRenderbufferStorageMultisample(GLenum target, GLsizei samples, GLenum internalformat, GLsizei width, GLsizei height) {
    static PFNGLRENDERBUFFERSTORAGEMULTISAMPLEPROC proc;
    if (!proc) proc = (PFNGLRENDERBUFFERSTORAGEMULTISAMPLEPROC) mcpp_sokol_gl_proc("glRenderbufferStorageMultisample");
    proc(target, samples, internalformat, width, height);
}

static inline void glDrawBuffers(GLsizei n, const GLenum * bufs) {
    static PFNGLDRAWBUFFERSPROC proc;
    if (!proc) proc = (PFNGLDRAWBUFFERSPROC) mcpp_sokol_gl_proc("glDrawBuffers");
    proc(n, bufs);
}

static inline void glVertexAttribDivisor(GLuint index, GLuint divisor) {
    static PFNGLVERTEXATTRIBDIVISORPROC proc;
    if (!proc) proc = (PFNGLVERTEXATTRIBDIVISORPROC) mcpp_sokol_gl_proc("glVertexAttribDivisor");
    proc(index, divisor);
}

static inline void glBufferSubData(GLenum target, GLintptr offset, GLsizeiptr size, const void * data) {
    static PFNGLBUFFERSUBDATAPROC proc;
    if (!proc) proc = (PFNGLBUFFERSUBDATAPROC) mcpp_sokol_gl_proc("glBufferSubData");
    proc(target, offset, size, data);
}

static inline void glGenBuffers(GLsizei n, GLuint * buffers) {
    static PFNGLGENBUFFERSPROC proc;
    if (!proc) proc = (PFNGLGENBUFFERSPROC) mcpp_sokol_gl_proc("glGenBuffers");
    proc(n, buffers);
}

static inline GLenum glCheckFramebufferStatus(GLenum target) {
    static PFNGLCHECKFRAMEBUFFERSTATUSPROC proc;
    if (!proc) proc = (PFNGLCHECKFRAMEBUFFERSTATUSPROC) mcpp_sokol_gl_proc("glCheckFramebufferStatus");
    return proc(target);
}

static inline void glFramebufferRenderbuffer(GLenum target, GLenum attachment, GLenum renderbuffertarget, GLuint renderbuffer) {
    static PFNGLFRAMEBUFFERRENDERBUFFERPROC proc;
    if (!proc) proc = (PFNGLFRAMEBUFFERRENDERBUFFERPROC) mcpp_sokol_gl_proc("glFramebufferRenderbuffer");
    proc(target, attachment, renderbuffertarget, renderbuffer);
}

static inline void glCompressedTexImage2D(GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLint border, GLsizei imageSize, const void * data) {
    static PFNGLCOMPRESSEDTEXIMAGE2DPROC proc;
    if (!proc) proc = (PFNGLCOMPRESSEDTEXIMAGE2DPROC) mcpp_sokol_gl_proc("glCompressedTexImage2D");
    proc(target, level, internalformat, width, height, border, imageSize, data);
}

static inline void glCompressedTexImage3D(GLenum target, GLint level, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLsizei imageSize, const void * data) {
    static PFNGLCOMPRESSEDTEXIMAGE3DPROC proc;
    if (!proc) proc = (PFNGLCOMPRESSEDTEXIMAGE3DPROC) mcpp_sokol_gl_proc("glCompressedTexImage3D");
    proc(target, level, internalformat, width, height, depth, border, imageSize, data);
}

static inline void glActiveTexture(GLenum texture) {
    static PFNGLACTIVETEXTUREPROC proc;
    if (!proc) proc = (PFNGLACTIVETEXTUREPROC) mcpp_sokol_gl_proc("glActiveTexture");
    proc(texture);
}

static inline void glTexSubImage3D(GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLenum type, const void * pixels) {
    static PFNGLTEXSUBIMAGE3DPROC proc;
    if (!proc) proc = (PFNGLTEXSUBIMAGE3DPROC) mcpp_sokol_gl_proc("glTexSubImage3D");
    proc(target, level, xoffset, yoffset, zoffset, width, height, depth, format, type, pixels);
}

static inline void glRenderbufferStorage(GLenum target, GLenum internalformat, GLsizei width, GLsizei height) {
    static PFNGLRENDERBUFFERSTORAGEPROC proc;
    if (!proc) proc = (PFNGLRENDERBUFFERSTORAGEPROC) mcpp_sokol_gl_proc("glRenderbufferStorage");
    proc(target, internalformat, width, height);
}

static inline void glGenTextures(GLsizei n, GLuint * textures) {
    static PFNGLGENTEXTURESPROC proc;
    if (!proc) proc = (PFNGLGENTEXTURESPROC) mcpp_sokol_gl_proc("glGenTextures");
    proc(n, textures);
}

static inline void glPolygonOffset(GLfloat factor, GLfloat units) {
    static PFNGLPOLYGONOFFSETPROC proc;
    if (!proc) proc = (PFNGLPOLYGONOFFSETPROC) mcpp_sokol_gl_proc("glPolygonOffset");
    proc(factor, units);
}

static inline void glDrawElements(GLenum mode, GLsizei count, GLenum type, const void * indices) {
    static PFNGLDRAWELEMENTSPROC proc;
    if (!proc) proc = (PFNGLDRAWELEMENTSPROC) mcpp_sokol_gl_proc("glDrawElements");
    proc(mode, count, type, indices);
}

static inline void glDeleteFramebuffers(GLsizei n, const GLuint * framebuffers) {
    static PFNGLDELETEFRAMEBUFFERSPROC proc;
    if (!proc) proc = (PFNGLDELETEFRAMEBUFFERSPROC) mcpp_sokol_gl_proc("glDeleteFramebuffers");
    proc(n, framebuffers);
}

static inline void glBlendEquationSeparate(GLenum modeRGB, GLenum modeAlpha) {
    static PFNGLBLENDEQUATIONSEPARATEPROC proc;
    if (!proc) proc = (PFNGLBLENDEQUATIONSEPARATEPROC) mcpp_sokol_gl_proc("glBlendEquationSeparate");
    proc(modeRGB, modeAlpha);
}

static inline void glDeleteTextures(GLsizei n, const GLuint * textures) {
    static PFNGLDELETETEXTURESPROC proc;
    if (!proc) proc = (PFNGLDELETETEXTURESPROC) mcpp_sokol_gl_proc("glDeleteTextures");
    proc(n, textures);
}

static inline void glGetProgramiv(GLuint program, GLenum pname, GLint * params) {
    static PFNGLGETPROGRAMIVPROC proc;
    if (!proc) proc = (PFNGLGETPROGRAMIVPROC) mcpp_sokol_gl_proc("glGetProgramiv");
    proc(program, pname, params);
}

static inline void glBindTexture(GLenum target, GLuint texture) {
    static PFNGLBINDTEXTUREPROC proc;
    if (!proc) proc = (PFNGLBINDTEXTUREPROC) mcpp_sokol_gl_proc("glBindTexture");
    proc(target, texture);
}

static inline void glTexImage3D(GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLsizei depth, GLint border, GLenum format, GLenum type, const void * pixels) {
    static PFNGLTEXIMAGE3DPROC proc;
    if (!proc) proc = (PFNGLTEXIMAGE3DPROC) mcpp_sokol_gl_proc("glTexImage3D");
    proc(target, level, internalformat, width, height, depth, border, format, type, pixels);
}

static inline GLuint glCreateShader(GLenum type) {
    static PFNGLCREATESHADERPROC proc;
    if (!proc) proc = (PFNGLCREATESHADERPROC) mcpp_sokol_gl_proc("glCreateShader");
    return proc(type);
}

static inline void glTexSubImage2D(GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLenum type, const void * pixels) {
    static PFNGLTEXSUBIMAGE2DPROC proc;
    if (!proc) proc = (PFNGLTEXSUBIMAGE2DPROC) mcpp_sokol_gl_proc("glTexSubImage2D");
    proc(target, level, xoffset, yoffset, width, height, format, type, pixels);
}

static inline void glFramebufferTexture2D(GLenum target, GLenum attachment, GLenum textarget, GLuint texture, GLint level) {
    static PFNGLFRAMEBUFFERTEXTURE2DPROC proc;
    if (!proc) proc = (PFNGLFRAMEBUFFERTEXTURE2DPROC) mcpp_sokol_gl_proc("glFramebufferTexture2D");
    proc(target, attachment, textarget, texture, level);
}

static inline GLuint glCreateProgram(void) {
    static PFNGLCREATEPROGRAMPROC proc;
    if (!proc) proc = (PFNGLCREATEPROGRAMPROC) mcpp_sokol_gl_proc("glCreateProgram");
    return proc();
}

static inline void glViewport(GLint x, GLint y, GLsizei width, GLsizei height) {
    static PFNGLVIEWPORTPROC proc;
    if (!proc) proc = (PFNGLVIEWPORTPROC) mcpp_sokol_gl_proc("glViewport");
    proc(x, y, width, height);
}

static inline void glDeleteBuffers(GLsizei n, const GLuint * buffers) {
    static PFNGLDELETEBUFFERSPROC proc;
    if (!proc) proc = (PFNGLDELETEBUFFERSPROC) mcpp_sokol_gl_proc("glDeleteBuffers");
    proc(n, buffers);
}

static inline void glDrawArrays(GLenum mode, GLint first, GLsizei count) {
    static PFNGLDRAWARRAYSPROC proc;
    if (!proc) proc = (PFNGLDRAWARRAYSPROC) mcpp_sokol_gl_proc("glDrawArrays");
    proc(mode, first, count);
}

static inline void glDrawElementsInstanced(GLenum mode, GLsizei count, GLenum type, const void * indices, GLsizei instancecount) {
    static PFNGLDRAWELEMENTSINSTANCEDPROC proc;
    if (!proc) proc = (PFNGLDRAWELEMENTSINSTANCEDPROC) mcpp_sokol_gl_proc("glDrawElementsInstanced");
    proc(mode, count, type, indices, instancecount);
}

static inline void glVertexAttribPointer(GLuint index, GLint size, GLenum type, GLboolean normalized, GLsizei stride, const void * pointer) {
    static PFNGLVERTEXATTRIBPOINTERPROC proc;
    if (!proc) proc = (PFNGLVERTEXATTRIBPOINTERPROC) mcpp_sokol_gl_proc("glVertexAttribPointer");
    proc(index, size, type, normalized, stride, pointer);
}

static inline void glVertexAttribIPointer(GLuint index, GLint size, GLenum type, GLsizei stride, const void * pointer) {
    static PFNGLVERTEXATTRIBIPOINTERPROC proc;
    if (!proc) proc = (PFNGLVERTEXATTRIBIPOINTERPROC) mcpp_sokol_gl_proc("glVertexAttribIPointer");
    proc(index, size, type, stride, pointer);
}

static inline void glUniform1i(GLint location, GLint v0) {
    static PFNGLUNIFORM1IPROC proc;
    if (!proc) proc = (PFNGLUNIFORM1IPROC) mcpp_sokol_gl_proc("glUniform1i");
    proc(location, v0);
}

static inline void glDisable(GLenum cap) {
    static PFNGLDISABLEPROC proc;
    if (!proc) proc = (PFNGLDISABLEPROC) mcpp_sokol_gl_proc("glDisable");
    proc(cap);
}

static inline void glColorMask(GLboolean red, GLboolean green, GLboolean blue, GLboolean alpha) {
    static PFNGLCOLORMASKPROC proc;
    if (!proc) proc = (PFNGLCOLORMASKPROC) mcpp_sokol_gl_proc("glColorMask");
    proc(red, green, blue, alpha);
}

static inline void glColorMaski(GLuint buf, GLboolean red, GLboolean green, GLboolean blue, GLboolean alpha) {
    static PFNGLCOLORMASKIPROC proc;
    if (!proc) proc = (PFNGLCOLORMASKIPROC) mcpp_sokol_gl_proc("glColorMaski");
    proc(buf, red, green, blue, alpha);
}

static inline void glBindBuffer(GLenum target, GLuint buffer) {
    static PFNGLBINDBUFFERPROC proc;
    if (!proc) proc = (PFNGLBINDBUFFERPROC) mcpp_sokol_gl_proc("glBindBuffer");
    proc(target, buffer);
}

static inline void glDeleteVertexArrays(GLsizei n, const GLuint * arrays) {
    static PFNGLDELETEVERTEXARRAYSPROC proc;
    if (!proc) proc = (PFNGLDELETEVERTEXARRAYSPROC) mcpp_sokol_gl_proc("glDeleteVertexArrays");
    proc(n, arrays);
}

static inline void glDepthMask(GLboolean flag) {
    static PFNGLDEPTHMASKPROC proc;
    if (!proc) proc = (PFNGLDEPTHMASKPROC) mcpp_sokol_gl_proc("glDepthMask");
    proc(flag);
}

static inline void glDrawArraysInstanced(GLenum mode, GLint first, GLsizei count, GLsizei instancecount) {
    static PFNGLDRAWARRAYSINSTANCEDPROC proc;
    if (!proc) proc = (PFNGLDRAWARRAYSINSTANCEDPROC) mcpp_sokol_gl_proc("glDrawArraysInstanced");
    proc(mode, first, count, instancecount);
}

static inline void glScissor(GLint x, GLint y, GLsizei width, GLsizei height) {
    static PFNGLSCISSORPROC proc;
    if (!proc) proc = (PFNGLSCISSORPROC) mcpp_sokol_gl_proc("glScissor");
    proc(x, y, width, height);
}

static inline void glGenRenderbuffers(GLsizei n, GLuint * renderbuffers) {
    static PFNGLGENRENDERBUFFERSPROC proc;
    if (!proc) proc = (PFNGLGENRENDERBUFFERSPROC) mcpp_sokol_gl_proc("glGenRenderbuffers");
    proc(n, renderbuffers);
}

static inline void glBufferData(GLenum target, GLsizeiptr size, const void * data, GLenum usage) {
    static PFNGLBUFFERDATAPROC proc;
    if (!proc) proc = (PFNGLBUFFERDATAPROC) mcpp_sokol_gl_proc("glBufferData");
    proc(target, size, data, usage);
}

static inline void glBlendFuncSeparate(GLenum sfactorRGB, GLenum dfactorRGB, GLenum sfactorAlpha, GLenum dfactorAlpha) {
    static PFNGLBLENDFUNCSEPARATEPROC proc;
    if (!proc) proc = (PFNGLBLENDFUNCSEPARATEPROC) mcpp_sokol_gl_proc("glBlendFuncSeparate");
    proc(sfactorRGB, dfactorRGB, sfactorAlpha, dfactorAlpha);
}

static inline void glTexParameteri(GLenum target, GLenum pname, GLint param) {
    static PFNGLTEXPARAMETERIPROC proc;
    if (!proc) proc = (PFNGLTEXPARAMETERIPROC) mcpp_sokol_gl_proc("glTexParameteri");
    proc(target, pname, param);
}

static inline void glGetIntegerv(GLenum pname, GLint * data) {
    static PFNGLGETINTEGERVPROC proc;
    if (!proc) proc = (PFNGLGETINTEGERVPROC) mcpp_sokol_gl_proc("glGetIntegerv");
    proc(pname, data);
}

static inline void glEnable(GLenum cap) {
    static PFNGLENABLEPROC proc;
    if (!proc) proc = (PFNGLENABLEPROC) mcpp_sokol_gl_proc("glEnable");
    proc(cap);
}

static inline void glBlitFramebuffer(GLint srcX0, GLint srcY0, GLint srcX1, GLint srcY1, GLint dstX0, GLint dstY0, GLint dstX1, GLint dstY1, GLbitfield mask, GLenum filter) {
    static PFNGLBLITFRAMEBUFFERPROC proc;
    if (!proc) proc = (PFNGLBLITFRAMEBUFFERPROC) mcpp_sokol_gl_proc("glBlitFramebuffer");
    proc(srcX0, srcY0, srcX1, srcY1, dstX0, dstY0, dstX1, dstY1, mask, filter);
}

static inline void glStencilMask(GLuint mask) {
    static PFNGLSTENCILMASKPROC proc;
    if (!proc) proc = (PFNGLSTENCILMASKPROC) mcpp_sokol_gl_proc("glStencilMask");
    proc(mask);
}

static inline void glAttachShader(GLuint program, GLuint shader) {
    static PFNGLATTACHSHADERPROC proc;
    if (!proc) proc = (PFNGLATTACHSHADERPROC) mcpp_sokol_gl_proc("glAttachShader");
    proc(program, shader);
}

static inline GLenum glGetError(void) {
    static PFNGLGETERRORPROC proc;
    if (!proc) proc = (PFNGLGETERRORPROC) mcpp_sokol_gl_proc("glGetError");
    return proc();
}

static inline void glBlendColor(GLfloat red, GLfloat green, GLfloat blue, GLfloat alpha) {
    static PFNGLBLENDCOLORPROC proc;
    if (!proc) proc = (PFNGLBLENDCOLORPROC) mcpp_sokol_gl_proc("glBlendColor");
    proc(red, green, blue, alpha);
}

static inline void glTexParameterf(GLenum target, GLenum pname, GLfloat param) {
    static PFNGLTEXPARAMETERFPROC proc;
    if (!proc) proc = (PFNGLTEXPARAMETERFPROC) mcpp_sokol_gl_proc("glTexParameterf");
    proc(target, pname, param);
}

static inline void glTexParameterfv(GLenum target, GLenum pname, const GLfloat* params) {
    static PFNGLTEXPARAMETERFVPROC proc;
    if (!proc) proc = (PFNGLTEXPARAMETERFVPROC) mcpp_sokol_gl_proc("glTexParameterfv");
    proc(target, pname, params);
}

static inline void glGetShaderInfoLog(GLuint shader, GLsizei bufSize, GLsizei * length, GLchar * infoLog) {
    static PFNGLGETSHADERINFOLOGPROC proc;
    if (!proc) proc = (PFNGLGETSHADERINFOLOGPROC) mcpp_sokol_gl_proc("glGetShaderInfoLog");
    proc(shader, bufSize, length, infoLog);
}

static inline void glDepthFunc(GLenum func) {
    static PFNGLDEPTHFUNCPROC proc;
    if (!proc) proc = (PFNGLDEPTHFUNCPROC) mcpp_sokol_gl_proc("glDepthFunc");
    proc(func);
}

static inline void glStencilOp(GLenum fail, GLenum zfail, GLenum zpass) {
    static PFNGLSTENCILOPPROC proc;
    if (!proc) proc = (PFNGLSTENCILOPPROC) mcpp_sokol_gl_proc("glStencilOp");
    proc(fail, zfail, zpass);
}

static inline void glStencilFunc(GLenum func, GLint ref, GLuint mask) {
    static PFNGLSTENCILFUNCPROC proc;
    if (!proc) proc = (PFNGLSTENCILFUNCPROC) mcpp_sokol_gl_proc("glStencilFunc");
    proc(func, ref, mask);
}

static inline void glEnableVertexAttribArray(GLuint index) {
    static PFNGLENABLEVERTEXATTRIBARRAYPROC proc;
    if (!proc) proc = (PFNGLENABLEVERTEXATTRIBARRAYPROC) mcpp_sokol_gl_proc("glEnableVertexAttribArray");
    proc(index);
}

static inline void glBlendFunc(GLenum sfactor, GLenum dfactor) {
    static PFNGLBLENDFUNCPROC proc;
    if (!proc) proc = (PFNGLBLENDFUNCPROC) mcpp_sokol_gl_proc("glBlendFunc");
    proc(sfactor, dfactor);
}

static inline void glReadBuffer(GLenum src) {
    static PFNGLREADBUFFERPROC proc;
    if (!proc) proc = (PFNGLREADBUFFERPROC) mcpp_sokol_gl_proc("glReadBuffer");
    proc(src);
}

static inline void glTexImage2D(GLenum target, GLint level, GLint internalformat, GLsizei width, GLsizei height, GLint border, GLenum format, GLenum type, const void * pixels) {
    static PFNGLTEXIMAGE2DPROC proc;
    if (!proc) proc = (PFNGLTEXIMAGE2DPROC) mcpp_sokol_gl_proc("glTexImage2D");
    proc(target, level, internalformat, width, height, border, format, type, pixels);
}

static inline void glGenVertexArrays(GLsizei n, GLuint * arrays) {
    static PFNGLGENVERTEXARRAYSPROC proc;
    if (!proc) proc = (PFNGLGENVERTEXARRAYSPROC) mcpp_sokol_gl_proc("glGenVertexArrays");
    proc(n, arrays);
}

static inline void glFrontFace(GLenum mode) {
    static PFNGLFRONTFACEPROC proc;
    if (!proc) proc = (PFNGLFRONTFACEPROC) mcpp_sokol_gl_proc("glFrontFace");
    proc(mode);
}

static inline void glCullFace(GLenum mode) {
    static PFNGLCULLFACEPROC proc;
    if (!proc) proc = (PFNGLCULLFACEPROC) mcpp_sokol_gl_proc("glCullFace");
    proc(mode);
}

static inline void glPixelStorei(GLenum pname, GLint param) {
    static PFNGLPIXELSTOREIPROC proc;
    if (!proc) proc = (PFNGLPIXELSTOREIPROC) mcpp_sokol_gl_proc("glPixelStorei");
    proc(pname, param);
}

static inline void glBindSampler(GLuint unit, GLuint sampler) {
    static PFNGLBINDSAMPLERPROC proc;
    if (!proc) proc = (PFNGLBINDSAMPLERPROC) mcpp_sokol_gl_proc("glBindSampler");
    proc(unit, sampler);
}

static inline void glGenSamplers(GLsizei n, GLuint* samplers) {
    static PFNGLGENSAMPLERSPROC proc;
    if (!proc) proc = (PFNGLGENSAMPLERSPROC) mcpp_sokol_gl_proc("glGenSamplers");
    proc(n, samplers);
}

static inline void glSamplerParameteri(GLuint sampler, GLenum pname, GLint param) {
    static PFNGLSAMPLERPARAMETERIPROC proc;
    if (!proc) proc = (PFNGLSAMPLERPARAMETERIPROC) mcpp_sokol_gl_proc("glSamplerParameteri");
    proc(sampler, pname, param);
}

static inline void glSamplerParameterf(GLuint sampler, GLenum pname, GLfloat param) {
    static PFNGLSAMPLERPARAMETERFPROC proc;
    if (!proc) proc = (PFNGLSAMPLERPARAMETERFPROC) mcpp_sokol_gl_proc("glSamplerParameterf");
    proc(sampler, pname, param);
}

static inline void glSamplerParameterfv(GLuint sampler, GLenum pname, const GLfloat* params) {
    static PFNGLSAMPLERPARAMETERFVPROC proc;
    if (!proc) proc = (PFNGLSAMPLERPARAMETERFVPROC) mcpp_sokol_gl_proc("glSamplerParameterfv");
    proc(sampler, pname, params);
}

static inline void glDeleteSamplers(GLsizei n, const GLuint* samplers) {
    static PFNGLDELETESAMPLERSPROC proc;
    if (!proc) proc = (PFNGLDELETESAMPLERSPROC) mcpp_sokol_gl_proc("glDeleteSamplers");
    proc(n, samplers);
}

static inline void glBindBufferBase(GLenum target, GLuint index, GLuint buffer) {
    static PFNGLBINDBUFFERBASEPROC proc;
    if (!proc) proc = (PFNGLBINDBUFFERBASEPROC) mcpp_sokol_gl_proc("glBindBufferBase");
    proc(target, index, buffer);
}

static inline void glBindBufferRange(GLenum target, GLuint index, GLuint buffer, GLintptr offset, GLsizeiptr size) {
    static PFNGLBINDBUFFERRANGEPROC proc;
    if (!proc) proc = (PFNGLBINDBUFFERRANGEPROC) mcpp_sokol_gl_proc("glBindBufferRange");
    proc(target, index, buffer, offset, size);
}

static inline void glTexImage2DMultisample(GLenum target, GLsizei samples, GLenum internalformat, GLsizei width, GLsizei height, GLboolean fixedsamplelocations) {
    static PFNGLTEXIMAGE2DMULTISAMPLEPROC proc;
    if (!proc) proc = (PFNGLTEXIMAGE2DMULTISAMPLEPROC) mcpp_sokol_gl_proc("glTexImage2DMultisample");
    proc(target, samples, internalformat, width, height, fixedsamplelocations);
}

static inline void glTexImage3DMultisample(GLenum target, GLsizei samples, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth, GLboolean fixedsamplelocations) {
    static PFNGLTEXIMAGE3DMULTISAMPLEPROC proc;
    if (!proc) proc = (PFNGLTEXIMAGE3DMULTISAMPLEPROC) mcpp_sokol_gl_proc("glTexImage3DMultisample");
    proc(target, samples, internalformat, width, height, depth, fixedsamplelocations);
}

static inline void glDispatchCompute(GLuint num_groups_x, GLuint num_groups_y, GLuint num_groups_z) {
    static PFNGLDISPATCHCOMPUTEPROC proc;
    if (!proc) proc = (PFNGLDISPATCHCOMPUTEPROC) mcpp_sokol_gl_proc("glDispatchCompute");
    proc(num_groups_x, num_groups_y, num_groups_z);
}

static inline void glMemoryBarrier(GLbitfield barriers) {
    static PFNGLMEMORYBARRIERPROC proc;
    if (!proc) proc = (PFNGLMEMORYBARRIERPROC) mcpp_sokol_gl_proc("glMemoryBarrier");
    proc(barriers);
}

static inline void glBindImageTexture(GLuint unit, GLuint texture, GLint level, GLboolean layered, GLint layer, GLenum access, GLenum format) {
    static PFNGLBINDIMAGETEXTUREPROC proc;
    if (!proc) proc = (PFNGLBINDIMAGETEXTUREPROC) mcpp_sokol_gl_proc("glBindImageTexture");
    proc(unit, texture, level, layered, layer, access, format);
}

static inline void glTexStorage2DMultisample(GLenum target, GLsizei samples, GLenum internalformat, GLsizei width, GLsizei height, GLboolean fixedsamplelocations) {
    static PFNGLTEXSTORAGE2DMULTISAMPLEPROC proc;
    if (!proc) proc = (PFNGLTEXSTORAGE2DMULTISAMPLEPROC) mcpp_sokol_gl_proc("glTexStorage2DMultisample");
    proc(target, samples, internalformat, width, height, fixedsamplelocations);
}

static inline void glTexStorage2D(GLenum target, GLsizei levels, GLenum internalformat, GLsizei width, GLsizei height) {
    static PFNGLTEXSTORAGE2DPROC proc;
    if (!proc) proc = (PFNGLTEXSTORAGE2DPROC) mcpp_sokol_gl_proc("glTexStorage2D");
    proc(target, levels, internalformat, width, height);
}

static inline void glTexStorage3DMultisample(GLenum target, GLsizei samples, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth, GLboolean fixedsamplelocations) {
    static PFNGLTEXSTORAGE3DMULTISAMPLEPROC proc;
    if (!proc) proc = (PFNGLTEXSTORAGE3DMULTISAMPLEPROC) mcpp_sokol_gl_proc("glTexStorage3DMultisample");
    proc(target, samples, internalformat, width, height, depth, fixedsamplelocations);
}

static inline void glTexStorage3D(GLenum target, GLsizei levels, GLenum internalformat, GLsizei width, GLsizei height, GLsizei depth) {
    static PFNGLTEXSTORAGE3DPROC proc;
    if (!proc) proc = (PFNGLTEXSTORAGE3DPROC) mcpp_sokol_gl_proc("glTexStorage3D");
    proc(target, levels, internalformat, width, height, depth);
}

static inline void glCompressedTexSubImage2D(GLenum target, GLint level, GLint xoffset, GLint yoffset, GLsizei width, GLsizei height, GLenum format, GLsizei imageSize, const void *data) {
    static PFNGLCOMPRESSEDTEXSUBIMAGE2DPROC proc;
    if (!proc) proc = (PFNGLCOMPRESSEDTEXSUBIMAGE2DPROC) mcpp_sokol_gl_proc("glCompressedTexSubImage2D");
    proc(target, level, xoffset, yoffset, width, height, format, imageSize, data);
}

static inline void glCompressedTexSubImage3D(GLenum target, GLint level, GLint xoffset, GLint yoffset, GLint zoffset, GLsizei width, GLsizei height, GLsizei depth, GLenum format, GLsizei imageSize, const void *data) {
    static PFNGLCOMPRESSEDTEXSUBIMAGE3DPROC proc;
    if (!proc) proc = (PFNGLCOMPRESSEDTEXSUBIMAGE3DPROC) mcpp_sokol_gl_proc("glCompressedTexSubImage3D");
    proc(target, level, xoffset, yoffset, zoffset, width, height, depth, format, imageSize, data);
}

static inline void glTextureView(GLuint texture, GLenum target, GLuint origtexture, GLenum internalformat, GLuint minlevel, GLuint numlevels, GLuint minlayer, GLuint numlayers) {
    static PFNGLTEXTUREVIEWPROC proc;
    if (!proc) proc = (PFNGLTEXTUREVIEWPROC) mcpp_sokol_gl_proc("glTextureView");
    proc(texture, target, origtexture, internalformat, minlevel, numlevels, minlayer, numlayers);
}

static inline void glDrawElementsBaseVertex(GLenum mode, GLsizei count, GLenum type, const void* indices, GLint basevertex) {
    static PFNGLDRAWELEMENTSBASEVERTEXPROC proc;
    if (!proc) proc = (PFNGLDRAWELEMENTSBASEVERTEXPROC) mcpp_sokol_gl_proc("glDrawElementsBaseVertex");
    proc(mode, count, type, indices, basevertex);
}

static inline void glDrawElementsInstancedBaseVertex(GLenum mode, GLsizei count, GLenum type, const void* indices, GLsizei instancecount, GLint basevertex) {
    static PFNGLDRAWELEMENTSINSTANCEDBASEVERTEXPROC proc;
    if (!proc) proc = (PFNGLDRAWELEMENTSINSTANCEDBASEVERTEXPROC) mcpp_sokol_gl_proc("glDrawElementsInstancedBaseVertex");
    proc(mode, count, type, indices, instancecount, basevertex);
}

static inline void glDrawElementsInstancedBaseVertexBaseInstance(GLenum mode, GLsizei count, GLenum type, const void* indices, GLsizei instancecount, GLint basevertex, GLuint baseinstance) {
    static PFNGLDRAWELEMENTSINSTANCEDBASEVERTEXBASEINSTANCEPROC proc;
    if (!proc) proc = (PFNGLDRAWELEMENTSINSTANCEDBASEVERTEXBASEINSTANCEPROC) mcpp_sokol_gl_proc("glDrawElementsInstancedBaseVertexBaseInstance");
    proc(mode, count, type, indices, instancecount, basevertex, baseinstance);
}

static inline void glDrawArraysInstancedBaseInstance(GLenum mode, GLint first, GLsizei count, GLsizei instancecount, GLuint baseinstance) {
    static PFNGLDRAWARRAYSINSTANCEDBASEINSTANCEPROC proc;
    if (!proc) proc = (PFNGLDRAWARRAYSINSTANCEDBASEINSTANCEPROC) mcpp_sokol_gl_proc("glDrawArraysInstancedBaseInstance");
    proc(mode, first, count, instancecount, baseinstance);
}

static inline void glCopyBufferSubData(GLenum readTarget, GLenum writeTarget, GLintptr readOffset, GLintptr writeOffset, GLsizeiptr size) {
    static PFNGLCOPYBUFFERSUBDATAPROC proc;
    if (!proc) proc = (PFNGLCOPYBUFFERSUBDATAPROC) mcpp_sokol_gl_proc("glCopyBufferSubData");
    proc(readTarget, writeTarget, readOffset, writeOffset, size);
}

static inline void glCopyImageSubData(GLuint srcName, GLenum srcTarget, GLint srcLevel, GLint srcX, GLint srcY, GLint srcZ, GLuint dstName, GLenum dstTarget, GLint dstLevel, GLint dstX, GLint dstY, GLint dstZ, GLsizei srcWidth, GLsizei srcHeight, GLsizei srcDepth) {
    static PFNGLCOPYIMAGESUBDATAPROC proc;
    if (!proc) proc = (PFNGLCOPYIMAGESUBDATAPROC) mcpp_sokol_gl_proc("glCopyImageSubData");
    proc(srcName, srcTarget, srcLevel, srcX, srcY, srcZ, dstName, dstTarget, dstLevel, dstX, dstY, dstZ, srcWidth, srcHeight, srcDepth);
}

static inline void glDrawArraysIndirect(GLenum mode, const void* indirect) {
    static PFNGLDRAWARRAYSINDIRECTPROC proc;
    if (!proc) proc = (PFNGLDRAWARRAYSINDIRECTPROC) mcpp_sokol_gl_proc("glDrawArraysIndirect");
    proc(mode, indirect);
}

static inline void glDrawElementsIndirect(GLenum mode, GLenum type, const void* indirect) {
    static PFNGLDRAWELEMENTSINDIRECTPROC proc;
    if (!proc) proc = (PFNGLDRAWELEMENTSINDIRECTPROC) mcpp_sokol_gl_proc("glDrawElementsIndirect");
    proc(mode, type, indirect);
}

static inline void glDispatchComputeIndirect(GLintptr indirect) {
    static PFNGLDISPATCHCOMPUTEINDIRECTPROC proc;
    if (!proc) proc = (PFNGLDISPATCHCOMPUTEINDIRECTPROC) mcpp_sokol_gl_proc("glDispatchComputeIndirect");
    proc(indirect);
}

#endif
]==],
            ["mcpp_generated/sokol_gfx_impl.c"] = [==[
/* The implementation of sokol_gfx.h: D3D11 on Windows, Metal on macOS, OpenGL core on Linux. */
#if defined(_WIN32)
#define SOKOL_D3D11
#elif defined(__APPLE__)
#define SOKOL_METAL
#else
#define SOKOL_GLCORE
#define SOKOL_EXTERNAL_GL_LOADER
#include "mcpp_sokol_gl.h"
#endif
#define SOKOL_GFX_IMPL
#include "sokol_gfx.h"
]==],
            ["mcpp_generated/sokol_app_impl.c"] = [==[
/* The implementation of sokol_app.h, without its main(): the program calls sapp_run(). */
#if defined(_WIN32)
#define SOKOL_D3D11
#elif defined(__APPLE__)
#define SOKOL_METAL
#else
#define SOKOL_GLCORE
#define SOKOL_EXTERNAL_GL_LOADER
#include "mcpp_sokol_gl.h"
#endif
#define SOKOL_NO_ENTRY
#define SOKOL_APP_IMPL
#include "sokol_app.h"
]==],
            ["mcpp_generated/sokol_gfx_impl.m"] = [==[
/* The implementation of sokol_gfx.h: D3D11 on Windows, Metal on macOS, OpenGL core on Linux. */
#if defined(_WIN32)
#define SOKOL_D3D11
#elif defined(__APPLE__)
#define SOKOL_METAL
#else
#define SOKOL_GLCORE
#define SOKOL_EXTERNAL_GL_LOADER
#include "mcpp_sokol_gl.h"
#endif
#define SOKOL_GFX_IMPL
#include "sokol_gfx.h"
]==],
            ["mcpp_generated/sokol_app_impl.m"] = [==[
/* The implementation of sokol_app.h, without its main(): the program calls sapp_run(). */
#if defined(_WIN32)
#define SOKOL_D3D11
#elif defined(__APPLE__)
#define SOKOL_METAL
#else
#define SOKOL_GLCORE
#define SOKOL_EXTERNAL_GL_LOADER
#include "mcpp_sokol_gl.h"
#endif
#define SOKOL_NO_ENTRY
#define SOKOL_APP_IMPL
#include "sokol_app.h"
]==],
            ["mcpp_generated/sokol_glue_impl.c"] = [==[
/* The implementation of sokol_glue.h. */
#if defined(_WIN32)
#define SOKOL_D3D11
#elif defined(__APPLE__)
#define SOKOL_METAL
#else
#define SOKOL_GLCORE
#endif
#include "sokol_gfx.h"
#include "sokol_app.h"
#define SOKOL_GLUE_IMPL
#include "sokol_glue.h"
]==],
            ["mcpp_generated/sokol_audio_impl.c"] = [==[
/* The implementation of sokol_audio.h. Linux: the ALSA backend; upstream's default is PulseAudio, which the
 * collection does not ship. */
#if !defined(_WIN32) && !defined(__APPLE__)
#define SAUDIO_USE_ALSA
#endif
#define SOKOL_AUDIO_IMPL
#include "sokol_audio.h"
]==],
            ["mcpp_generated/sokol_time_impl.c"] = [==[
/* The implementation of sokol_time.h. */
#define SOKOL_TIME_IMPL
#include "sokol_time.h"
]==],
            ["mcpp_generated/sokol_log_impl.c"] = [==[
/* The implementation of sokol_log.h. */
#define SOKOL_LOG_IMPL
#include "sokol_log.h"
]==],
            ["mcpp_generated/sokol_fetch_impl.c"] = [==[
/* The implementation of sokol_fetch.h. */
#define SOKOL_FETCH_IMPL
#include "sokol_fetch.h"
]==],
            ["mcpp_generated/sokol_args_impl.c"] = [==[
/* The implementation of sokol_args.h. */
#define SOKOL_ARGS_IMPL
#include "sokol_args.h"
]==],
            ["mcpp_generated/public/sokol_gfx.h"] = [==[
#include <../../sokol-9319c728a4eb46123c1f2ad16932e7b2693ba540/sokol_gfx.h>
]==],
            ["mcpp_generated/public/sokol_app.h"] = [==[
#include <../../sokol-9319c728a4eb46123c1f2ad16932e7b2693ba540/sokol_app.h>
]==],
            ["mcpp_generated/public/sokol_glue.h"] = [==[
#include <../../sokol-9319c728a4eb46123c1f2ad16932e7b2693ba540/sokol_glue.h>
]==],
            ["mcpp_generated/public/sokol_audio.h"] = [==[
#include <../../sokol-9319c728a4eb46123c1f2ad16932e7b2693ba540/sokol_audio.h>
]==],
            ["mcpp_generated/public/sokol_time.h"] = [==[
#include <../../sokol-9319c728a4eb46123c1f2ad16932e7b2693ba540/sokol_time.h>
]==],
            ["mcpp_generated/public/sokol_log.h"] = [==[
#include <../../sokol-9319c728a4eb46123c1f2ad16932e7b2693ba540/sokol_log.h>
]==],
            ["mcpp_generated/public/sokol_fetch.h"] = [==[
#include <../../sokol-9319c728a4eb46123c1f2ad16932e7b2693ba540/sokol_fetch.h>
]==],
            ["mcpp_generated/public/sokol_args.h"] = [==[
#include <../../sokol-9319c728a4eb46123c1f2ad16932e7b2693ba540/sokol_args.h>
]==],
        },
        sources = {
            "mcpp_generated/sokol_glue_impl.c",
            "mcpp_generated/sokol_audio_impl.c",
            "mcpp_generated/sokol_time_impl.c",
            "mcpp_generated/sokol_log_impl.c",
            "mcpp_generated/sokol_fetch_impl.c",
            "mcpp_generated/sokol_args_impl.c",
        },
        targets = { ["sokol"] = { kind = "lib" } },
        deps    = {},
        linux = {
            sources = {
                "mcpp_generated/sokol_gfx_impl.c",
                "mcpp_generated/sokol_app_impl.c",
            },
            ldflags = { "-ldl", "-lpthread", "-lm" },
            runtime = {
                dlopen_libs = { "libGL.so.1", "libGL.so" },
                capabilities = { "x11.display", "opengl.glx.driver" },
            },
            deps = {
                ["compat.opengl"]      = "2026.05.31",
                ["compat.glx-runtime"] = "2026.09.11",
                ["compat.alsa-lib"]    = "1.2.16.1",
                ["compat.x11"]         = "1.8.13",
                ["compat.xcursor"]     = "1.2.3",
                ["compat.xext"]        = "1.3.7",
                ["compat.xfixes"]      = "6.0.2",
                ["compat.xi"]          = "1.8.3",
                ["compat.xorgproto"]   = "2025.1",
                ["compat.xrender"]     = "0.9.12",
            },
        },
        macosx = {
            sources = {
                "mcpp_generated/sokol_gfx_impl.m",
                "mcpp_generated/sokol_app_impl.m",
            },
            ldflags = {
                "-framework", "Cocoa",
                "-framework", "QuartzCore",
                "-framework", "Metal",
                "-framework", "AudioToolbox",
            },
        },
        windows = {
            sources = {
                "mcpp_generated/sokol_gfx_impl.c",
                "mcpp_generated/sokol_app_impl.c",
            },
            -- The headers name these with #pragma comment(lib); `runtime.libraries` is for a linker that reads none.
            runtime = {
                libraries = { "kernel32", "user32", "shell32", "gdi32", "dxgi", "d3d11", "ole32" },
            },
        },
    },
}
