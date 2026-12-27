// The modules alone, no server: X DevAPI values and documents, an error from a
// closed port through both APIs, the constants and the JDBC driver object.
#include <cstdio>
#include <cstring>
#include <string>

import mcpplibs.mwrap.mysql_connector_cpp;

namespace m = mcpplibs::mwrap::mysql_connector_cpp;

int main() {
    mysqlx::Value text(std::string("mcpp"));
    if (text.get<std::string>() != "mcpp") return 1;
    mysqlx::DbDoc document(R"({"n":1})");
    if (document["n"].get<int>() != 1) return 2;

    bool thrown = false;
    try {
        mysqlx::Session session("mysqlx://root@127.0.0.1:1");
    } catch (const mysqlx::Error&) {
        thrown = true;
    }
    if (!thrown) return 3;

    mysqlx_error_t* error = nullptr;
    mysqlx_session_t* session = mysqlx_get_session_from_url("mysqlx://root@127.0.0.1:1", &error);
    if (session != nullptr || error == nullptr) return 4;
    mysqlx_free(error);
    if (m::macros::DEFAULT_MYSQLX_PORT != 33060) return 5;

    sql::mysql::MySQL_Driver* driver = m::get_mysql_driver_instance();
    if (driver == nullptr) return 6;
    if (driver->getMajorVersion() != 26 || driver->getMinorVersion() != 7) return 7;
    std::puts("ok");
    return 0;
}
