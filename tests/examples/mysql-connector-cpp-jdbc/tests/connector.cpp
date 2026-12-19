#include <string>
import compat.mysql_connector_cpp;
import wellwei.libmysqlclient;

int main() {
    if (mysql_get_client_version() != wellwei::libmysqlclient::macros::MYSQL_VERSION_ID) return 6;
    mysqlx::Value value(std::string("mcpp"));
    if (value.get<std::string>() != "mcpp") return 1;

    sql::mysql::MySQL_Driver* driver = compat::mysql_connector_cpp::get_mysql_driver_instance();
    if (driver == nullptr) return 2;
    if (driver->getMajorVersion() != 26) return 3;
    if (driver->getMinorVersion() != 7) return 4;
    return driver->getPatchVersion() == 0 ? 0 : 5;
}
