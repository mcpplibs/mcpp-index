// compat.robin-map — exercise the two containers the package exists for:
// tsl::robin_map and tsl::robin_set. The checks assert observable behaviour
// (lookup, iteration, erasure, rehashing), not merely that the headers compile.
#include <tsl/robin_map.h>
#include <tsl/robin_set.h>

#include <cstdio>
#include <string>
#include <vector>

int main() {
    bool ok = true;
    auto check = [&](bool cond, const char* what) {
        if (!cond) {
            std::fprintf(stderr, "FAIL: %s\n", what);
            ok = false;
        }
    };

    // ---- robin_map -------------------------------------------------------
    tsl::robin_map<std::string, int> map;
    for (int i = 0; i < 1000; ++i) map.emplace("k" + std::to_string(i), i);
    check(map.size() == 1000, "robin_map size after 1000 emplaces");
    check(map.at("k0") == 0 && map.at("k999") == 999, "robin_map lookup");
    check(map.find("absent") == map.end(), "robin_map miss returns end()");

    // Rehashing must not lose or corrupt entries.
    long sum = 0;
    for (const auto& [key, value] : map) {
        (void)key;
        sum += value;
    }
    check(sum == 999L * 1000 / 2, "robin_map values survive rehashing");

    check(map.erase("k500") == 1, "robin_map erase reports one removal");
    check(map.erase("k500") == 0, "robin_map second erase reports none");
    check(map.size() == 999, "robin_map size after erase");
    check(!map.contains("k500"), "robin_map erased key is gone");

    map["k1000"] = 1000;
    check(map["k1000"] == 1000, "robin_map operator[] inserts");
    check(map.count("k1000") == 1, "robin_map count finds inserted key");

    // ---- robin_set -------------------------------------------------------
    tsl::robin_set<int> set;
    for (int value : {42, 7, 99, 1, 63, 7}) set.insert(value);
    check(set.size() == 5, "robin_set drops the duplicate");
    check(set.contains(63), "robin_set contains");
    check(set.find(100) == set.end(), "robin_set miss returns end()");

    std::vector<int> seen;
    for (int value : set) seen.push_back(value);
    check(seen.size() == set.size(), "robin_set iteration visits every element");
    check(set.erase(99) == 1, "robin_set erase reports one removal");
    check(set.erase(99) == 0, "robin_set second erase reports none");
    check(!set.contains(99), "robin_set erased key is gone");

    if (ok) std::puts("robin-map OK");
    return ok ? 0 : 1;
}
