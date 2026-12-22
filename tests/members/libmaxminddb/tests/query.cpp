#include <maxminddb.h>

#include <cstdio>
#include <filesystem>
#include <stdexcept>
#include <string_view>

namespace {

namespace fs = std::filesystem;

class Database {
public:
    explicit Database(const fs::path& path) {
        const int status = MMDB_open(path.string().c_str(), MMDB_MODE_MMAP, &database);
        if (status != MMDB_SUCCESS) throw std::runtime_error(MMDB_strerror(status));
    }

    ~Database() { MMDB_close(&database); }

    Database(const Database&) = delete;
    Database& operator=(const Database&) = delete;

    const MMDB_metadata_s& metadata() const { return database.metadata; }

    MMDB_entry_s lookup(const char* address) const {
        int address_error{};
        int database_error{};
        auto result = MMDB_lookup_string(&database, address, &address_error, &database_error);
        if (address_error || database_error != MMDB_SUCCESS || !result.found_entry) {
            throw std::runtime_error(address);
        }
        return result.entry;
    }

private:
    MMDB_s database{};
};

void expect_country(const Database& database, const char* address, std::string_view expected) {
    auto entry = database.lookup(address);
    MMDB_entry_data_s country{};
    if (MMDB_get_value(&entry, &country, "country", "iso_code", nullptr) != MMDB_SUCCESS ||
        !country.has_data || country.type != MMDB_DATA_TYPE_UTF8_STRING ||
        std::string_view(country.utf8_string, country.data_size) != expected) {
        throw std::runtime_error(address);
    }
}

void expect_asn(const Database& database, const char* address, uint32_t expected) {
    auto entry = database.lookup(address);
    MMDB_entry_data_s asn{};
    if (MMDB_get_value(&entry, &asn, "autonomous_system_number", nullptr) != MMDB_SUCCESS ||
        !asn.has_data || asn.type != MMDB_DATA_TYPE_UINT32 || asn.uint32 != expected) {
        throw std::runtime_error(address);
    }
}

}

int main() try {
#ifdef _WIN32
    WSADATA winsock{};
    if (WSAStartup(MAKEWORD(2, 2), &winsock) != 0) return 1;
#endif
    const auto fixtures = fs::path(__FILE__).parent_path().parent_path() / "fixtures";
    const Database country(fixtures / "GeoIP2-Country-Test.mmdb");
    const Database asn(fixtures / "GeoLite2-ASN-Test.mmdb");

    expect_country(country, "2.125.160.216", "GB");
    expect_country(country, "2001:218::1", "JP");
    expect_asn(asn, "1.0.0.1", 15169);
    expect_asn(asn, "2001:1700::1", 6730);
    const Database metadata(fixtures / "MaxMind-DB-test-ipv4-24.mmdb");
    const auto& languages = metadata.metadata().languages;
    if (std::string_view(country.metadata().database_type) != "GeoIP2-Country" ||
        std::string_view(asn.metadata().database_type) != "GeoLite2-ASN" ||
        languages.count != 2 ||
        std::string_view(languages.names[0]) != "en" ||
        std::string_view(languages.names[1]) != "zh") {
        throw std::runtime_error("unexpected database metadata");
    }
#ifdef _WIN32
    WSACleanup();
#endif
    std::printf("libmaxminddb %s: IPv4, IPv6, country codes, ASNs and language metadata passed\n",
                MMDB_lib_version());
    return 0;
} catch (const std::exception& error) {
    std::fprintf(stderr, "MMDB query failed: %s\n", error.what());
    return 1;
}
