// The headers without the module: on Windows <mysqlx/common/api.h> declares the
// API dllimport unless STATIC_CONCPP reaches this translation unit.
#include <mysqlx/xdevapi.h>
#include <string>

int main() {
    mysqlx::Value value(std::string("mcpp"));
    return value.get<std::string>() == "mcpp" ? 0 : 1;
}
