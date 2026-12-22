// The module alone, no server: the handle and statement functions, an error from
// a closed port, the function aliases of the headers and the macro constants.
#include <cstring>

import mcpplibs.mwrap.libmysqlclient;

namespace m = mcpplibs::mwrap::libmysqlclient;

int main() {
    if (mysql_library_init(0, nullptr, nullptr) != 0) return 1;
    if (mysql_get_client_version() != m::macros::MYSQL_VERSION_ID) return 2;

    MYSQL* handle = mysql_init(nullptr);
    if (handle == nullptr) return 3;
    unsigned int timeout = 2;
    if (mysql_options(handle, MYSQL_OPT_CONNECT_TIMEOUT, &timeout) != 0) return 4;
    // Port 1 has no server.
    if (mysql_real_connect(handle, "127.0.0.1", "root", "", nullptr, 1, nullptr, 0) != nullptr) return 5;
    if (mysql_errno(handle) != m::macros::CR_CONN_HOST_ERROR) return 6;
    mysql_close(handle);

    char escaped[16];
    mysql_escape_string(escaped, "a'b", 3);
    if (std::strcmp(escaped, "a\\'b") != 0) return 7;
    if (m::macros::ER_ACCESS_DENIED_ERROR != 1045 || m::macros::MYSQL_PORT != 3306) return 8;
    mysql_library_end();
    return 0;
}
