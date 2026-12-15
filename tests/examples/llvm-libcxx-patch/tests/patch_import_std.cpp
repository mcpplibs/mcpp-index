#if defined(_WIN32)
int main() { return 0; }
#else
import std;
import A;

int main() {
    a();

    std::vector<int> v{1, 2, 3, 2};
    auto keep = std::remove(v.begin(), v.end(), 2);
    const bool algorithm_remove_ok = (v.end() - keep == 2);

    // The C library overload after the project-side patch removed the duplicate
    // `using std::remove _LIBCPP_USING_IF_EXISTS;` from std/cstdio.inc:
    // measured to remain reachable through import std (via algorithm.inc's
    // using std::remove), so taking its address and calling it still compiles.
    int (*cremove)(const char*) = &std::remove;
    const bool c_remove_resolves = (cremove("") != 0);

    std::atomic<int> counter{1};
    counter.fetch_add(1);
    std::unordered_map<std::string, int> m{{"one", 1}};
    const bool containers_ok = (counter.load() == 2 && m.at("one") == 1);

    return algorithm_remove_ok && c_remove_resolves && containers_ok ? 0 : 1;
}
#endif
