-- SPDX-License-Identifier: CC0-1.0
-- Maintained in mcpplibs/mwrap (mcpp/index) and mirrored into mcpp-index at each mwrap release;
-- report problems and send changes there. No extensions.autoupdate: the version moves with mwrap's pins.
--
-- MariaDB Connector/C, the client library of MariaDB and MySQL servers, built from the source list of upstream's CMake
-- with TLS by compat.openssl (upstream has no build without a TLS library on Linux and macOS; OpenSSL on Windows too,
-- where upstream defaults to SChannel). <ma_config.h>, <mariadb_version.h> and the plugin table, which that configure
-- writes, are written here. Built-in client plugins: mysql_native_password, caching_sha2_password, sha256_password,
-- client_ed25519, parsec, dialog, mysql_clear_password, mysql_old_password (disabled, as upstream), zlib and zstd
-- compression, sockets; Windows also named pipes, shared memory and SSPI. Not built: GSSAPI on Linux and
-- macOS, remote_io (curl) and the replication plugin (off upstream too). compat.zlib and compat.zstd replace upstream's bundled zlib.
package = {
    spec        = "1",
    namespace   = "compat",
    name        = "mariadb-connector-c",
    description = "MariaDB Connector/C: the client library of MariaDB and MySQL servers, with TLS by OpenSSL",
    licenses    = { "LGPL-2.1-or-later" },
    repo        = "https://github.com/mariadb-corporation/mariadb-connector-c",
    type        = "package",

    xpm = {
        linux = {
            ["3.4.11"] = {
                url = {
                    GLOBAL = "https://github.com/mariadb-corporation/mariadb-connector-c/archive/refs/tags/v3.4.11.tar.gz",
                    CN     = "https://gitcode.com/mcpp-res/mariadb-connector-c/releases/download/3.4.11/mariadb-connector-c-3.4.11.tar.gz",
                },
                sha256 = "7cdb35c571dd0c187f806f569285829d31b4aba4feb93957a034b0b1e887e276",
                -- 1: added CN mirror (gitcode mcpp-res); payload byte-identical, sha256 unchanged.
                revision = 1,
            },
        },
        macosx = { ref = "linux" },
        windows = { ref = "linux" },
    },

    mcpp = {
        language      = "c++23",
        import_std    = false,
        c_standard    = "gnu99",
        license_files = { "*/COPYING.LIB" },
        generated_files = {
            ["mcpp_generated/public/ma_config.h"] =
[[
/* <ma_config.h>, which upstream's configure writes: what it finds on Linux, macOS and Windows (64-bit). */
#ifndef MWRAP_MA_CONFIG_H
#define MWRAP_MA_CONFIG_H

#define HAVE_evp_pkey 1
#define HAVE_SETLOCALE 1
#define HAVE_FCNTL_H 1
#define HAVE_FLOAT_H 1
#define HAVE_LIMITS_H 1
#define HAVE_STDDEF_H 1
#define HAVE_STDINT_H 1
#define HAVE_STDLIB_H 1
#define HAVE_STRING_H 1
#define HAVE_SYS_STAT_H 1
#define HAVE_SYS_TYPES_H 1
#define HAVE_MEMCPY 1

#if !defined(_WIN32)
#define HAVE_ALLOCA_H 1
#define HAVE_NL_LANGINFO 1
#define HAVE_DLFCN_H 1
#define HAVE_PWD_H 1
#define HAVE_SYS_IOCTL_H 1
#define HAVE_SYS_SELECT_H 1
#define HAVE_SYS_SOCKET_H 1
#define HAVE_SYS_UN_H 1
#define HAVE_UNISTD_H 1
#define HAVE_DLERROR 1
#define HAVE_DLOPEN 1
#define HAVE_GETPWUID 1
#define HAVE_POLL 1
#endif

#if defined(__linux__)
#define HAVE_LINUX_LIMITS_H 1
#define HAVE_UCONTEXT_H 1
#define HAVE_CUSERID 1
#endif

/* The sizes: LP64 on Linux and macOS, LLP64 on Windows. */
#define SIZEOF_CHARP 8
#define SIZEOF_INT 4
#define SIZEOF_LONG_LONG 8
#define SIZEOF_SIZE_T 8
#define SIZEOF_UINT 4
#define SIZEOF_USHORT 2
#if defined(_WIN32)
#define SIZEOF_LONG 4
#define SIZEOF_ULONG 4
#define SOCKET_SIZE_TYPE int
#else
#define SIZEOF_LONG 8
#define SIZEOF_ULONG 8
#define SOCKET_SIZE_TYPE socklen_t
#endif
#define HAVE_CHARP 1
#define HAVE_INT 1
#define HAVE_LONG 1
#define HAVE_LONG_LONG 1
#define HAVE_SIZE_T 1
/* <sys/types.h> has uint, ushort and ulong on Linux and macOS, not on Windows: ma_global.h writes them there. */
#if !defined(_WIN32)
#define HAVE_UINT 1
#define HAVE_USHORT 1
#define HAVE_ULONG 1
#endif

#define LOCAL_INFILE_MODE_OFF  0
#define LOCAL_INFILE_MODE_ON   1
#define LOCAL_INFILE_MODE_AUTO 2
#define ENABLED_LOCAL_INFILE LOCAL_INFILE_MODE_AUTO

#define MARIADB_DEFAULT_CHARSET "utf8mb4"

#define DEFAULT_SSL_VERIFY_SERVER_CERT 1

#endif
]],
            ["mcpp_generated/public/mariadb_version.h"] =
[[
/* Copyright Abandoned 1996, 1999, 2001 MySQL AB
   This file is public domain and comes with NO WARRANTY of any kind */

/* Version numbers for protocol & mysqld */

#ifndef _mariadb_version_h_
#define _mariadb_version_h_

#if defined(_WIN32)
#define MWRAP_MARIADB_SYSTEM "Windows"
#elif defined(__APPLE__)
#define MWRAP_MARIADB_SYSTEM "Darwin"
#else
#define MWRAP_MARIADB_SYSTEM "Linux"
#endif
#if defined(__aarch64__) || defined(_M_ARM64)
#define MWRAP_MARIADB_MACHINE "aarch64"
#else
#define MWRAP_MARIADB_MACHINE "x86_64"
#endif

#ifdef _CUSTOMCONFIG_
#include <custom_conf.h>
#else
#define PROTOCOL_VERSION		10
#define MARIADB_CLIENT_VERSION_STR	"10.8.8"
#define MARIADB_BASE_VERSION		"mariadb-10.8"
#define MARIADB_VERSION_ID		100808
#define MARIADB_PORT	        	3306
#define MARIADB_UNIX_ADDR               "/tmp/mysql.sock"
#ifndef MYSQL_UNIX_ADDR
#define MYSQL_UNIX_ADDR MARIADB_UNIX_ADDR
#endif
#ifndef MYSQL_PORT
#define MYSQL_PORT MARIADB_PORT
#endif

#define MYSQL_CONFIG_NAME               "my"
#define MYSQL_VERSION_ID                100808
#define MYSQL_SERVER_VERSION            "10.8.8-MariaDB"

#define MARIADB_PACKAGE_VERSION "3.4.11"
#define MARIADB_PACKAGE_VERSION_ID 30411
#define MARIADB_SYSTEM_TYPE MWRAP_MARIADB_SYSTEM
#define MARIADB_MACHINE_TYPE MWRAP_MARIADB_MACHINE
#define MARIADB_PLUGINDIR "/usr/local/lib/mariadb/plugin"

/* mysqld compile time options */
#ifndef MYSQL_CHARSET
#define MYSQL_CHARSET			""
#endif
#endif

/* Source information */
#define CC_SOURCE_REVISION ""

#endif /* _mariadb_version_h_ */
]],
            ["mcpp_generated/plugin/ma_client_plugin.c"] =
[[
/* Copyright (C) 2010 - 2012 Sergei Golubchik and Monty Program Ab
                 2015-2016 MariaDB Corporation AB

   This library is free software; you can redistribute it and/or
   modify it under the terms of the GNU Library General Public
   License as published by the Free Software Foundation; either
   version 2 of the License, or (at your option) any later version.
   
   This library is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the GNU
   Library General Public License for more details.
   
   You should have received a copy of the GNU Library General Public
   License along with this library; if not see <http://www.gnu.org/licenses>
   or write to the Free Software Foundation, Inc., 
   51 Franklin St., Fifth Floor, Boston, MA 02110, USA */

/**
  @file
  
  Support code for the client side (libmariadb) plugins

  Client plugins are somewhat different from server plugins, they are simpler.

  They do not need to be installed or in any way explicitly loaded on the
  client, they are loaded automatically on demand.
  One client plugin per shared object, soname *must* match the plugin name.

  There is no reference counting and no unloading either.
*/

/* Silence warnings about variable 'unused' being used. */
#define FORCE_INIT_OF_VARS 1

#include <ma_global.h>
#include <ma_sys.h>
#include <ma_common.h> 
#include <ma_string.h>
#include <ma_pthread.h>

#include "errmsg.h"
#include <mysql/client_plugin.h>

#ifndef WIN32
#include <dlfcn.h>
#endif

const char *disabled_plugins= "mysql_old_password";

struct st_client_plugin_int {
  struct st_client_plugin_int *next;
  void   *dlhandle;
  struct st_mysql_client_plugin *plugin;
};

static my_bool initialized= 0;
static MA_MEM_ROOT mem_root;

static uint valid_plugins[][2]= {
  {MYSQL_CLIENT_AUTHENTICATION_PLUGIN, MYSQL_CLIENT_AUTHENTICATION_PLUGIN_INTERFACE_VERSION},
  {MARIADB_CLIENT_PVIO_PLUGIN, MARIADB_CLIENT_PVIO_PLUGIN_INTERFACE_VERSION},
  {MARIADB_CLIENT_TRACE_PLUGIN, MARIADB_CLIENT_TRACE_PLUGIN_INTERFACE_VERSION},
  {MARIADB_CLIENT_REMOTEIO_PLUGIN, MARIADB_CLIENT_REMOTEIO_PLUGIN_INTERFACE_VERSION},
  {MARIADB_CLIENT_CONNECTION_PLUGIN, MARIADB_CLIENT_CONNECTION_PLUGIN_INTERFACE_VERSION},
  {MARIADB_CLIENT_COMPRESSION_PLUGIN, MARIADB_CLIENT_COMPRESSION_PLUGIN_INTERFACE_VERSION},
  {0, 0}
};

/*
  Loaded plugins are stored in a linked list.
  The list is append-only, the elements are added to the head (like in a stack).
  The elements are added under a mutex, but the list can be read and traversed
  without any mutex because once an element is added to the list, it stays
  there. The main purpose of a mutex is to prevent two threads from
  loading the same plugin twice in parallel.
*/


struct st_client_plugin_int *plugin_list[MYSQL_CLIENT_MAX_PLUGINS + MARIADB_CLIENT_MAX_PLUGINS];
#ifdef THREAD
static pthread_mutex_t LOCK_load_client_plugin;
#endif

 extern struct st_mysql_client_plugin_AUTH mysql_native_password_client_plugin;
 extern struct st_mysql_client_plugin_AUTH dialog_client_plugin;
 extern struct st_mysql_client_plugin_AUTH client_ed25519_client_plugin;
 extern struct st_mysql_client_plugin_AUTH caching_sha2_password_client_plugin;
 extern struct st_mysql_client_plugin_AUTH sha256_password_client_plugin;
 extern struct st_mysql_client_plugin_MARIADB_CLIENT_PLUGIN_AUTH parsec_client_plugin;
 extern struct st_mysql_client_plugin_AUTH mysql_old_password_client_plugin;
 extern struct st_mysql_client_plugin_AUTH mysql_clear_password_client_plugin;
 extern struct st_mysql_client_plugin_COMPRESSION zlib_client_plugin;
 extern struct st_mysql_client_plugin_COMPRESSION zstd_client_plugin;
 extern struct st_mysql_client_plugin_PVIO pvio_socket_client_plugin;
#if defined(_WIN32)
 extern struct st_mysql_client_plugin_PVIO pvio_npipe_client_plugin;
 extern struct st_mysql_client_plugin_PVIO pvio_shmem_client_plugin;
 extern struct st_mysql_client_plugin_AUTH auth_gssapi_client_client_plugin;
#endif


struct st_mysql_client_plugin *mysql_client_builtins[]=
{
     (struct st_mysql_client_plugin *)&mysql_native_password_client_plugin,
   (struct st_mysql_client_plugin *)&dialog_client_plugin,
   (struct st_mysql_client_plugin *)&client_ed25519_client_plugin,
   (struct st_mysql_client_plugin *)&caching_sha2_password_client_plugin,
   (struct st_mysql_client_plugin *)&sha256_password_client_plugin,
   (struct st_mysql_client_plugin *)&parsec_client_plugin,
   (struct st_mysql_client_plugin *)&mysql_old_password_client_plugin,
   (struct st_mysql_client_plugin *)&mysql_clear_password_client_plugin,
   (struct st_mysql_client_plugin *)&zlib_client_plugin,
   (struct st_mysql_client_plugin *)&zstd_client_plugin,
   (struct st_mysql_client_plugin *)&pvio_socket_client_plugin,
#if defined(_WIN32)
   (struct st_mysql_client_plugin *)&pvio_npipe_client_plugin,
   (struct st_mysql_client_plugin *)&pvio_shmem_client_plugin,
   (struct st_mysql_client_plugin *)&auth_gssapi_client_client_plugin,
#endif

  0
};


static int is_not_initialized(MYSQL *mysql, const char *name)
{
  if (initialized)
    return 0;

  my_set_error(mysql, CR_AUTH_PLUGIN_CANNOT_LOAD,
               SQLSTATE_UNKNOWN, ER(CR_AUTH_PLUGIN_CANNOT_LOAD),
               name, "not initialized");
  return 1;
}

static int get_plugin_nr(uint type)
{
  uint i= 0;
  for(; valid_plugins[i][1]; i++)
    if (valid_plugins[i][0] == type)
      return i;
  return -1;
}

static const char *check_plugin_version(struct st_mysql_client_plugin *plugin, unsigned int version)
{
  if (plugin->interface_version >> 8 != version >> 8)
    return "Incompatible client plugin interface";
  return 0;
}

/**
  finds a plugin in the list

  @param name   plugin name to search for
  @param type   plugin type

  @note this does NOT necessarily need a mutex, take care!
  
  @retval a pointer to a found plugin or 0
*/
static struct st_mysql_client_plugin *find_plugin(const char *name, int type)
{
  struct st_client_plugin_int *p;
  int plugin_nr= get_plugin_nr(type);

  DBUG_ASSERT(initialized);
  if (plugin_nr == -1)
    return 0;

  if (!name)
  {
    if (plugin_list[plugin_nr])
      return plugin_list[plugin_nr]->plugin;
    return NULL;
  }

  for (p= plugin_list[plugin_nr]; p; p= p->next)
  {
    if (strcmp(p->plugin->name, name) == 0)
      return p->plugin;
  }
  return NULL;
}


/**
  verifies the plugin and adds it to the list

  @param mysql          MYSQL structure (for error reporting)
  @param plugin         plugin to install
  @param dlhandle       a handle to the shared object (returned by dlopen)
                        or 0 if the plugin was not dynamically loaded
  @param argc           number of arguments in the 'va_list args'
  @param args           arguments passed to the plugin initialization function

  @retval a pointer to an installed plugin or 0
*/

static struct st_mysql_client_plugin *
add_plugin(MYSQL *mysql, struct st_mysql_client_plugin *plugin, void *dlhandle,
           int argc, va_list args)
{
  const char *errmsg;
  struct st_client_plugin_int plugin_int, *p;
  char errbuf[1024];
  int plugin_nr;

  DBUG_ASSERT(initialized);

  plugin_int.plugin= plugin;
  plugin_int.dlhandle= dlhandle;

  if ((plugin_nr= get_plugin_nr(plugin->type)) == -1)
  {
    errmsg= "Unknown client plugin type";
    goto err1;
  }
  if ((errmsg= check_plugin_version(plugin, valid_plugins[plugin_nr][1])))
    goto err1;

  /* Call the plugin initialization function, if any */
  if (plugin->init && plugin->init(errbuf, sizeof(errbuf), argc, args))
  {
    errmsg= errbuf;
    goto err1;
  }

  p= (struct st_client_plugin_int *)
    ma_memdup_root(&mem_root, (char *)&plugin_int, sizeof(plugin_int));

  if (!p)
  {
    errmsg= "Out of memory";
    goto err2;
  }


  p->next= plugin_list[plugin_nr];
  plugin_list[plugin_nr]= p;

  return plugin;

err2:
  if (plugin->deinit)
    plugin->deinit();
err1:
  my_set_error(mysql, CR_AUTH_PLUGIN_CANNOT_LOAD, SQLSTATE_UNKNOWN,
               ER(CR_AUTH_PLUGIN_CANNOT_LOAD), plugin->name, errmsg);
  if (dlhandle)
    (void)dlclose(dlhandle);
  return NULL;
}


/**
  Loads plugins which are specified in the environment variable
  LIBMYSQL_PLUGINS.
  
  Multiple plugins must be separated by semicolon. This function doesn't
  return or log an error.

  The function is be called by mysql_client_plugin_init

  @todo
  Support extended syntax, passing parameters to plugins, for example
  LIBMYSQL_PLUGINS="plugin1(param1,param2);plugin2;..."
  or
  LIBMYSQL_PLUGINS="plugin1=int:param1,str:param2;plugin2;..."
*/

static void load_env_plugins(MYSQL *mysql)
{
  char *plugs, *free_env, *s= getenv("LIBMYSQL_PLUGINS");

  if (ma_check_env_str(s))
    return;

  free_env= strdup(s); // @infer-ignore NULLPTR_DEREFERENCE
  plugs= s= free_env;

  if (!free_env)
  {
    SET_CLIENT_ERROR(mysql, CR_OUT_OF_MEMORY, SQLSTATE_UNKNOWN, 0);
    return;
  }

  do {
    if ((s= strchr(plugs, ';')))
      *s= '\0';
    mysql_load_plugin(mysql, plugs, -1, 0);
    plugs= s + 1;
  } while (s);

  free(free_env);
}

/********** extern functions to be used by libmariadb *********************/

/**
  Initializes the client plugin layer.

  This function must be called before any other client plugin function.

  @retval 0    successful
  @retval != 0 error occurred
*/

int mysql_client_plugin_init()
{
  MYSQL mysql;
  struct st_mysql_client_plugin **builtin;
  va_list unused;
  LINT_INIT_STRUCT(unused);

  if (initialized)
    return 0;

  memset(&mysql, 0, sizeof(mysql)); /* dummy mysql for set_mysql_extended_error */

  pthread_mutex_init(&LOCK_load_client_plugin, NULL);
  ma_init_alloc_root(&mem_root, 128, 128);

  memset(&plugin_list, 0, sizeof(plugin_list));

  initialized= 1;

  pthread_mutex_lock(&LOCK_load_client_plugin);
  for (builtin= mysql_client_builtins; *builtin; builtin++)
    add_plugin(&mysql, *builtin, 0, 0, unused);

  pthread_mutex_unlock(&LOCK_load_client_plugin);

  load_env_plugins(&mysql);

  return 0;
}


/**
  Deinitializes the client plugin layer.

  Unloads all client plugins and frees any associated resources.
*/

void mysql_client_plugin_deinit()
{
  int i;
  struct st_client_plugin_int *p;

  if (!initialized)
    return;

  for (i=0; i < MYSQL_CLIENT_MAX_PLUGINS; i++)
    for (p= plugin_list[i]; p; p= p->next)
    {
      if (p->plugin->deinit)
        p->plugin->deinit();
      if (p->dlhandle)
        (void)dlclose(p->dlhandle);
    }

  memset(&plugin_list, 0, sizeof(plugin_list));
  initialized= 0;
  ma_free_root(&mem_root, MYF(0));
  pthread_mutex_destroy(&LOCK_load_client_plugin);
}

/************* public facing functions, for client consumption *********/

/* see <mysql/client_plugin.h> for a full description */
struct st_mysql_client_plugin * STDCALL
mysql_client_register_plugin(MYSQL *mysql,
                             struct st_mysql_client_plugin *plugin)
{
  struct st_mysql_client_plugin *found_plugin= NULL;
  va_list unused;
  LINT_INIT_STRUCT(unused);

  if (is_not_initialized(mysql, plugin->name))
    return NULL;

  pthread_mutex_lock(&LOCK_load_client_plugin);

  /* make sure the plugin wasn't loaded meanwhile */
  if (!(found_plugin= find_plugin(plugin->name, plugin->type)))
    found_plugin= add_plugin(mysql, plugin, 0, 0, unused);

  pthread_mutex_unlock(&LOCK_load_client_plugin);
  return found_plugin;
}


/* see <mysql/client_plugin.h> for a full description */
struct st_mysql_client_plugin * STDCALL
mysql_load_plugin_v(MYSQL *mysql, const char *name, int type,
                    int argc, va_list args)
{
  const char *errmsg;
#ifdef _WIN32
  char errbuf[1024];
#endif
  char dlpath[FN_REFLEN+1];
  void *sym, *dlhandle = NULL;
  struct st_mysql_client_plugin *plugin;
  char *env_plugin_dir= getenv("MARIADB_PLUGIN_DIR");

  CLEAR_CLIENT_ERROR(mysql);
  if (is_not_initialized(mysql, name))
    return NULL;

  pthread_mutex_lock(&LOCK_load_client_plugin);

  /* make sure the plugin wasn't loaded meanwhile */
  if (type >= 0 && find_plugin(name, type))
  {
    errmsg= "it is already loaded";
    goto err;
  }

  /* Compile dll path */
#ifndef WIN32
  snprintf(dlpath, sizeof(dlpath) - 1, "%s/%s%s",
           mysql->options.extension && mysql->options.extension->plugin_dir ?
           mysql->options.extension->plugin_dir : (env_plugin_dir) ? env_plugin_dir :
           MARIADB_PLUGINDIR, name, SO_EXT);
#else
  {
    char *p= (mysql->options.extension && mysql->options.extension->plugin_dir) ?
             mysql->options.extension->plugin_dir : env_plugin_dir;
    snprintf(dlpath, sizeof(dlpath), "%s%s%s%s", p ? p : "", p ? "\\" : "", name, SO_EXT);
  }
#endif

  if (strpbrk(name, "()[]!@#$%^&/*;.,'?\\"))
  {
    errmsg= "invalid plugin name";
    goto err;
  }


  /* Open new dll handle */
  if (!(dlhandle= dlopen((const char *)dlpath, RTLD_NOW)))
  {
#ifdef _WIN32
   char winmsg[255];
   size_t len;
   winmsg[0] = 0;
   FormatMessage(FORMAT_MESSAGE_FROM_SYSTEM,
                 NULL,
                 GetLastError(),
                 MAKELANGID(LANG_NEUTRAL, SUBLANG_DEFAULT),
                 winmsg, 255, NULL);
   len= strlen(winmsg);
   while (len > 0 && (winmsg[len - 1] == '\n' || winmsg[len - 1] == '\r'))
     len--;
   if (len)
     winmsg[len] = 0;
   snprintf(errbuf, sizeof(errbuf), "%s Library path is '%s'", winmsg, dlpath);
   errmsg= errbuf;
#else
    errmsg= dlerror();
#endif
    goto err;
  }


  if (!(sym= dlsym(dlhandle, plugin_declarations_sym)))
  {
    errmsg= "not a plugin";
    (void)dlclose(dlhandle);
    goto err;
  }

  plugin= (struct st_mysql_client_plugin*)sym;

  if (type >=0 && type != plugin->type)
  {
    errmsg= "type mismatch";
    goto err;
  }

  if (strcmp(name, plugin->name))
  {
    errmsg= "name mismatch";
    goto err;
  }

  if (type < 0 && find_plugin(name, plugin->type))
  {
    errmsg= "it is already loaded";
    goto err;
  }

  plugin= add_plugin(mysql, plugin, dlhandle, argc, args);

  pthread_mutex_unlock(&LOCK_load_client_plugin);

  return plugin;

err:
  if (dlhandle)
    dlclose(dlhandle);
  pthread_mutex_unlock(&LOCK_load_client_plugin);
  my_set_error(mysql, CR_AUTH_PLUGIN_CANNOT_LOAD, SQLSTATE_UNKNOWN,
               ER(CR_AUTH_PLUGIN_CANNOT_LOAD), name, errmsg);
  return NULL;
}


/* see <mysql/client_plugin.h> for a full description */
struct st_mysql_client_plugin * STDCALL
mysql_load_plugin(MYSQL *mysql, const char *name, int type, int argc, ...)
{
  struct st_mysql_client_plugin *p;
  va_list args;
  va_start(args, argc);
  p= mysql_load_plugin_v(mysql, name, type, argc, args);
  va_end(args);
  return p;
}

/* see <mysql/client_plugin.h> for a full description */
struct st_mysql_client_plugin * STDCALL
mysql_client_find_plugin(MYSQL *mysql, const char *name, int type)
{
  struct st_mysql_client_plugin *p;
  int plugin_nr= get_plugin_nr(type);

  if (is_not_initialized(mysql, name))
    return NULL;

  if (plugin_nr == -1)
  {
    my_set_error(mysql, CR_AUTH_PLUGIN_CANNOT_LOAD, SQLSTATE_UNKNOWN,
                 ER(CR_AUTH_PLUGIN_CANNOT_LOAD), name, "invalid type");
  }

  if ((p= find_plugin(name, type)))
    return p;

  /* not found, load it */
  return mysql_load_plugin(mysql, name, type, 0);
}

]],
            ["mcpp_generated/private/ref10/api.h"] =
[[
#include "../../../mariadb-connector-c-3.4.11/plugins/auth/ref10/api.h"
]],
            ["mcpp_generated/private/ed25519_common.h"] =
[[
#include "../../mariadb-connector-c-3.4.11/plugins/auth/ed25519_common.h"
]],
            ["mcpp_generated/private/crypto_sign.h"] =
[[
#include "../../mariadb-connector-c-3.4.11/plugins/auth/ref10/crypto_sign.h"
]],
        },
        -- A consumer sees <mysql.h>; upstream keeps its installed and internal headers in one directory.
        include_dirs = { "mcpp_generated/public", "*/include", "mcpp_generated/private" },
        sources = {
            "*/libmariadb/get_password.c",
            "*/libmariadb/ma_alloc.c",
            "*/libmariadb/ma_array.c",
            "*/libmariadb/ma_charset.c",
            "*/libmariadb/ma_compress.c",
            "*/libmariadb/ma_context.c",
            "*/libmariadb/ma_decimal.c",
            "*/libmariadb/ma_default.c",
            "*/libmariadb/ma_dtoa.c",
            "*/libmariadb/ma_errmsg.c",
            "*/libmariadb/ma_hashtbl.c",
            "*/libmariadb/ma_init.c",
            "*/libmariadb/ma_io.c",
            "*/libmariadb/ma_list.c",
            "*/libmariadb/ma_ll2str.c",
            "*/libmariadb/ma_loaddata.c",
            "*/libmariadb/ma_net.c",
            "*/libmariadb/ma_password.c",
            "*/libmariadb/ma_pvio.c",
            "*/libmariadb/ma_stmt_codec.c",
            "*/libmariadb/ma_string.c",
            "*/libmariadb/ma_time.c",
            "*/libmariadb/ma_tls.c",
            "*/libmariadb/mariadb_async.c",
            "*/libmariadb/mariadb_charset.c",
            "*/libmariadb/mariadb_dyncol.c",
            "*/libmariadb/mariadb_lib.c",
            "*/libmariadb/mariadb_rpl.c",
            "*/libmariadb/mariadb_stmt.c",
            "*/libmariadb/secure/openssl.c",
            "*/libmariadb/secure/openssl_crypt.c",
            "*/plugins/auth/caching_sha2_pw.c",
            "*/plugins/auth/dialog.c",
            "*/plugins/auth/ed25519.c",
            "*/plugins/auth/mariadb_cleartext.c",
            "*/plugins/auth/my_auth.c",
            "*/plugins/auth/old_password.c",
            "*/plugins/auth/parsec.c",
            "*/plugins/auth/sha256_pw.c",
            "*/plugins/compress/c_zlib.c",
            "*/plugins/compress/c_zstd.c",
            "*/plugins/pvio/pvio_socket.c",
            "*/plugins/auth/ref10/fe_0.c",
            "*/plugins/auth/ref10/fe_1.c",
            "*/plugins/auth/ref10/fe_add.c",
            "*/plugins/auth/ref10/fe_cmov.c",
            "*/plugins/auth/ref10/fe_copy.c",
            "*/plugins/auth/ref10/fe_frombytes.c",
            "*/plugins/auth/ref10/fe_invert.c",
            "*/plugins/auth/ref10/fe_isnegative.c",
            "*/plugins/auth/ref10/fe_isnonzero.c",
            "*/plugins/auth/ref10/fe_mul.c",
            "*/plugins/auth/ref10/fe_neg.c",
            "*/plugins/auth/ref10/fe_pow22523.c",
            "*/plugins/auth/ref10/fe_sq.c",
            "*/plugins/auth/ref10/fe_sq2.c",
            "*/plugins/auth/ref10/fe_sub.c",
            "*/plugins/auth/ref10/fe_tobytes.c",
            "*/plugins/auth/ref10/ge_add.c",
            "*/plugins/auth/ref10/ge_double_scalarmult.c",
            "*/plugins/auth/ref10/ge_frombytes.c",
            "*/plugins/auth/ref10/ge_madd.c",
            "*/plugins/auth/ref10/ge_msub.c",
            "*/plugins/auth/ref10/ge_p1p1_to_p2.c",
            "*/plugins/auth/ref10/ge_p1p1_to_p3.c",
            "*/plugins/auth/ref10/ge_p2_0.c",
            "*/plugins/auth/ref10/ge_p2_dbl.c",
            "*/plugins/auth/ref10/ge_p3_0.c",
            "*/plugins/auth/ref10/ge_p3_dbl.c",
            "*/plugins/auth/ref10/ge_p3_to_cached.c",
            "*/plugins/auth/ref10/ge_p3_to_p2.c",
            "*/plugins/auth/ref10/ge_p3_tobytes.c",
            "*/plugins/auth/ref10/ge_precomp_0.c",
            "*/plugins/auth/ref10/ge_scalarmult_base.c",
            "*/plugins/auth/ref10/ge_sub.c",
            "*/plugins/auth/ref10/ge_tobytes.c",
            "*/plugins/auth/ref10/keypair.c",
            "*/plugins/auth/ref10/open.c",
            "*/plugins/auth/ref10/sc_muladd.c",
            "*/plugins/auth/ref10/sc_reduce.c",
            "*/plugins/auth/ref10/sign.c",
            "*/plugins/auth/ref10/verify.c",
            "mcpp_generated/plugin/ma_client_plugin.c",
        },
        cflags = {
            "-DHAVE_COMPRESS",
            "-DHAVE_OPENSSL",
            "-DHAVE_TLS",
            "-DLIBMARIADB",
            "-DTHREAD",
            "-DMADB_OS_CHARSET=mwrap_mariadb_MADB_OS_CHARSET",
            "-DMARIADB_API=mwrap_mariadb_MARIADB_API",
            "-DMARIADB_DEFAULT_METHODS=mwrap_mariadb_MARIADB_DEFAULT_METHODS",
            "-D_mariadb_compress=mwrap_mariadb_mariadb_compress",
            "-D_mariadb_compress_alloc=mwrap_mariadb_mariadb_compress_alloc",
            "-D_mariadb_compression_algorithm_str=mwrap_mariadb_mariadb_compression_algorithm_str",
            "-D_mariadb_read_options=mwrap_mariadb_mariadb_read_options",
            "-D_mariadb_set_conf_option=mwrap_mariadb_mariadb_set_conf_option",
            "-D_mariadb_uncompress=mwrap_mariadb_mariadb_uncompress",
            "-D_mysql_stmt_use_result=mwrap_mariadb_mysql_stmt_use_result",
            "-Dauth_dialog_func=mwrap_mariadb_auth_dialog_func",
            "-Dbin2decimal=mwrap_mariadb_bin2decimal",
            "-Dcaching_sha2_password_client_plugin=mwrap_mariadb_caching_sha2_password_client_plugin",
            "-Dclient_ed25519_client_plugin=mwrap_mariadb_client_ed25519_client_plugin",
            "-Dcompression_algorithms=mwrap_mariadb_compression_algorithms",
            "-Dcompute_derived_key=mwrap_mariadb_compute_derived_key",
            "-Dconfiguration_dirs=mwrap_mariadb_configuration_dirs",
            "-Dcrypto_sign_ed25519_ref10_fe_0=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_0",
            "-Dcrypto_sign_ed25519_ref10_fe_1=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_1",
            "-Dcrypto_sign_ed25519_ref10_fe_add=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_add",
            "-Dcrypto_sign_ed25519_ref10_fe_cmov=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_cmov",
            "-Dcrypto_sign_ed25519_ref10_fe_copy=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_copy",
            "-Dcrypto_sign_ed25519_ref10_fe_frombytes=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_frombytes",
            "-Dcrypto_sign_ed25519_ref10_fe_invert=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_invert",
            "-Dcrypto_sign_ed25519_ref10_fe_isnegative=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_isnegative",
            "-Dcrypto_sign_ed25519_ref10_fe_isnonzero=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_isnonzero",
            "-Dcrypto_sign_ed25519_ref10_fe_mul=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_mul",
            "-Dcrypto_sign_ed25519_ref10_fe_neg=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_neg",
            "-Dcrypto_sign_ed25519_ref10_fe_pow22523=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_pow22523",
            "-Dcrypto_sign_ed25519_ref10_fe_sq=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_sq",
            "-Dcrypto_sign_ed25519_ref10_fe_sq2=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_sq2",
            "-Dcrypto_sign_ed25519_ref10_fe_sub=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_sub",
            "-Dcrypto_sign_ed25519_ref10_fe_tobytes=mwrap_mariadb_crypto_sign_ed25519_ref10_fe_tobytes",
            "-Dcrypto_sign_ed25519_ref10_ge_add=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_add",
            "-Dcrypto_sign_ed25519_ref10_ge_double_scalarmult_vartime=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_double_scalarmult_vartime",
            "-Dcrypto_sign_ed25519_ref10_ge_frombytes_negate_vartime=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_frombytes_negate_vartime",
            "-Dcrypto_sign_ed25519_ref10_ge_madd=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_madd",
            "-Dcrypto_sign_ed25519_ref10_ge_msub=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_msub",
            "-Dcrypto_sign_ed25519_ref10_ge_p1p1_to_p2=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p1p1_to_p2",
            "-Dcrypto_sign_ed25519_ref10_ge_p1p1_to_p3=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p1p1_to_p3",
            "-Dcrypto_sign_ed25519_ref10_ge_p2_0=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p2_0",
            "-Dcrypto_sign_ed25519_ref10_ge_p2_dbl=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p2_dbl",
            "-Dcrypto_sign_ed25519_ref10_ge_p3_0=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p3_0",
            "-Dcrypto_sign_ed25519_ref10_ge_p3_dbl=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p3_dbl",
            "-Dcrypto_sign_ed25519_ref10_ge_p3_to_cached=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p3_to_cached",
            "-Dcrypto_sign_ed25519_ref10_ge_p3_to_p2=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p3_to_p2",
            "-Dcrypto_sign_ed25519_ref10_ge_p3_tobytes=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_p3_tobytes",
            "-Dcrypto_sign_ed25519_ref10_ge_precomp_0=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_precomp_0",
            "-Dcrypto_sign_ed25519_ref10_ge_scalarmult_base=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_scalarmult_base",
            "-Dcrypto_sign_ed25519_ref10_ge_sub=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_sub",
            "-Dcrypto_sign_ed25519_ref10_ge_tobytes=mwrap_mariadb_crypto_sign_ed25519_ref10_ge_tobytes",
            "-Dcrypto_sign_ed25519_ref10_sc_muladd=mwrap_mariadb_crypto_sign_ed25519_ref10_sc_muladd",
            "-Dcrypto_sign_ed25519_ref10_sc_reduce=mwrap_mariadb_crypto_sign_ed25519_ref10_sc_reduce",
            "-Dcrypto_sign_keypair=mwrap_mariadb_crypto_sign_keypair",
            "-Dcrypto_sign_open=mwrap_mariadb_crypto_sign_open",
            "-Dcrypto_verify=mwrap_mariadb_crypto_verify",
            "-Ddecimal2string=mwrap_mariadb_decimal2string",
            "-Ddecimal_bin_size=mwrap_mariadb_decimal_bin_size",
            "-Ddecimal_size=mwrap_mariadb_decimal_size",
            "-Ddialog_client_plugin=mwrap_mariadb_dialog_client_plugin",
            "-Ddisabled_plugins=mwrap_mariadb_disabled_plugins",
            "-Ddummy_fallback_client_plugin=mwrap_mariadb_dummy_fallback_client_plugin",
            "-Ded25519_sign=mwrap_mariadb_ed25519_sign",
            "-Derrbuff=mwrap_mariadb_errbuff",
            "-Dfree_rows=mwrap_mariadb_free_rows",
            "-Dget_default_configuration_dirs=mwrap_mariadb_get_default_configuration_dirs",
            "-Dget_tty_password=mwrap_mariadb_get_tty_password",
            "-Dmpvio_info=mwrap_mariadb_mpvio_info",
            "-Dmthd_my_read_one_row=mwrap_mariadb_mthd_my_read_one_row",
            "-Dmthd_my_read_query_result=mwrap_mariadb_mthd_my_read_query_result",
            "-Dmthd_my_read_rows=mwrap_mariadb_mthd_my_read_rows",
            "-Dmthd_my_real_connect=mwrap_mariadb_mthd_my_real_connect",
            "-Dmthd_my_send_cmd=mwrap_mariadb_mthd_my_send_cmd",
            "-Dmthd_my_skip_result=mwrap_mariadb_mthd_my_skip_result",
            "-Dmthd_stmt_fetch_row=mwrap_mariadb_mthd_stmt_fetch_row",
            "-Dmthd_stmt_fetch_to_bind=mwrap_mariadb_mthd_stmt_fetch_to_bind",
            "-Dmthd_stmt_flush_unbuffered=mwrap_mariadb_mthd_stmt_flush_unbuffered",
            "-Dmthd_stmt_get_param_metadata=mwrap_mariadb_mthd_stmt_get_param_metadata",
            "-Dmthd_stmt_get_result_metadata=mwrap_mariadb_mthd_stmt_get_result_metadata",
            "-Dmthd_stmt_read_all_rows=mwrap_mariadb_mthd_stmt_read_all_rows",
            "-Dmthd_stmt_read_execute_response=mwrap_mariadb_mthd_stmt_read_execute_response",
            "-Dmthd_stmt_read_prepare_response=mwrap_mariadb_mthd_stmt_read_prepare_response",
            "-Dmthd_supported_buffer_type=mwrap_mariadb_mthd_supported_buffer_type",
            "-Dmy_atod=mwrap_mariadb_my_atod",
            "-Dmy_connect_async=mwrap_mariadb_my_connect_async",
            "-Dmy_context_continue=mwrap_mariadb_my_context_continue",
            "-Dmy_context_destroy=mwrap_mariadb_my_context_destroy",
            "-Dmy_context_init=mwrap_mariadb_my_context_init",
            "-Dmy_context_install_suspend_resume_hook=mwrap_mariadb_my_context_install_suspend_resume_hook",
            "-Dmy_context_spawn=mwrap_mariadb_my_context_spawn",
            "-Dmy_context_yield=mwrap_mariadb_my_context_yield",
            "-Dmy_crypt=mwrap_mariadb_my_crypt",
            "-Dmy_errmsg=mwrap_mariadb_my_errmsg",
            "-Dnet_add_multi_command=mwrap_mariadb_net_add_multi_command",
            "-Dnet_get_error=mwrap_mariadb_net_get_error",
            "-Dnet_read_timeout=mwrap_mariadb_net_read_timeout",
            "-Dnet_write_timeout=mwrap_mariadb_net_write_timeout",
            "-Dnew_ma_field_extension=mwrap_mariadb_new_ma_field_extension",
            "-Dparsec_client_plugin=mwrap_mariadb_parsec_client_plugin",
            "-Dplugin_list=mwrap_mariadb_plugin_list",
            "-Dps_fetch_from_1_to_8_bytes=mwrap_mariadb_ps_fetch_from_1_to_8_bytes",
            "-Dpvio_callback=mwrap_mariadb_pvio_callback",
            "-Dpvio_socket_client_plugin=mwrap_mariadb_pvio_socket_client_plugin",
            "-Dpvio_socket_close=mwrap_mariadb_pvio_socket_close",
            "-Dpvio_socket_connect=mwrap_mariadb_pvio_socket_connect",
            "-Dpvio_socket_fast_send=mwrap_mariadb_pvio_socket_fast_send",
            "-Dpvio_socket_get_handle=mwrap_mariadb_pvio_socket_get_handle",
            "-Dpvio_socket_get_timeout=mwrap_mariadb_pvio_socket_get_timeout",
            "-Dpvio_socket_has_data=mwrap_mariadb_pvio_socket_has_data",
            "-Dpvio_socket_is_alive=mwrap_mariadb_pvio_socket_is_alive",
            "-Dpvio_socket_keepalive=mwrap_mariadb_pvio_socket_keepalive",
            "-Dpvio_socket_methods=mwrap_mariadb_pvio_socket_methods",
            "-Dpvio_socket_read=mwrap_mariadb_pvio_socket_read",
            "-Dpvio_socket_set_timeout=mwrap_mariadb_pvio_socket_set_timeout",
            "-Dpvio_socket_shutdown=mwrap_mariadb_pvio_socket_shutdown",
            "-Dpvio_socket_wait_io_or_timeout=mwrap_mariadb_pvio_socket_wait_io_or_timeout",
            "-Dpvio_socket_write=mwrap_mariadb_pvio_socket_write",
            "-Dread_user_name=mwrap_mariadb_read_user_name",
            "-Drelease_configuration_dirs=mwrap_mariadb_release_configuration_dirs",
            "-Drnd=mwrap_mariadb_rnd",
            "-Drpl_parse_opt_metadata=mwrap_mariadb_rpl_parse_opt_metadata",
            "-Drpl_set_error=mwrap_mariadb_rpl_set_error",
            "-Drun_plugin_auth=mwrap_mariadb_run_plugin_auth",
            "-Dset_default_charset=mwrap_mariadb_set_default_charset",
            "-Dset_default_charset_by_name=mwrap_mariadb_set_default_charset_by_name",
            "-Dsha256_password_client_plugin=mwrap_mariadb_sha256_password_client_plugin",
            "-Dstore_param=mwrap_mariadb_store_param",
            "-Dstr_to_TIME=mwrap_mariadb_str_to_TIME",
            "-Dtls_protocol_version=mwrap_mariadb_tls_protocol_version",
            "-Dunpack_fields=mwrap_mariadb_unpack_fields",
            "-Dzlib_client_plugin=mwrap_mariadb_zlib_client_plugin",
            "-Dzstd_client_plugin=mwrap_mariadb_zstd_client_plugin",
        },
        targets = { mariadbclient = { kind = "lib" } },
        deps    = {
            ["compat.openssl"] = "~3.5.9", ["compat.zlib"] = "^1.3.2", ["compat.zstd"] = "^1.5.7",
        },
        linux = {
            cflags  = { "-pthread", "-D_GNU_SOURCE" },
            ldflags = { "-pthread", "-lm", "-ldl" },
        },
        macosx = {
            cflags  = { "-D_XOPEN_SOURCE=700", "-D_DARWIN_C_SOURCE" },
        },
        windows = {
            sources = {
                "*/plugins/pvio/pvio_npipe.c",
                "*/plugins/pvio/pvio_shmem.c",
                "*/plugins/auth/auth_gssapi_client.c",
                "*/plugins/auth/sspi_client.c",
                "*/plugins/auth/sspi_errmsg.c",
                "*/libmariadb/win32_errmsg.c",
                "*/win-iconv/win_iconv.c",
            },
            -- upstream's iconv for Windows is part of the library: under names of its own.
            cflags = { "-DHAVE_DLOPEN", "-D_CRT_SECURE_NO_WARNINGS", "-D_CRT_NONSTDC_NO_WARNINGS", "-Diconv_open=mwrap_mariadb_iconv_open", "-Diconv_close=mwrap_mariadb_iconv_close", "-Diconv=mwrap_mariadb_iconv" },
            -- By name: cl.exe's link.exe does not read `-l`.
            runtime = { libraries = { "ws2_32", "advapi32", "shlwapi", "crypt32", "secur32", "bcrypt" } },
        },
        target_cfg = {
            ['cfg(compiler = "msvc")'] = { cflags = { "/std:c17" } },
        },
    },
}
