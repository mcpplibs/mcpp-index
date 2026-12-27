#include <string>
import compat.mysql_connector_cpp;

int main() {
    mysqlx::Value value(std::string("mcpp"));
    return value.get<std::string>() == "mcpp" ? 0 : 1;
}
