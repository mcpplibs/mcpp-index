import wellwei.libmysqlclient;

int main() {
    namespace constants = wellwei::libmysqlclient::macros;
    static_assert(constants::MYSQL_VERSION_ID == 80406);
    if (mysql_get_client_version() != constants::MYSQL_VERSION_ID) return 1;
    MYSQL* client = mysql_init(nullptr);
    if (!client) return 2;
    unsigned int timeout = 5;
    int status = mysql_options(client, MYSQL_OPT_CONNECT_TIMEOUT, &timeout);
    MYSQL_STMT* statement = mysql_stmt_init(client);
    if (statement) mysql_stmt_close(statement);
    mysql_close(client);
    return status == 0 && statement ? 0 : 3;
}
