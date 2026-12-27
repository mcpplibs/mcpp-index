#ifdef __linux__
#include <fcitx-utils/stringutils.h>
#include <fcitx-config/rawconfig.h>
#include <string>
#endif

int main() {
#ifdef __linux__
    std::string trimmed = fcitx::stringutils::trim("  hello fcitx5  ");
    if (trimmed != "hello fcitx5") {
        return 1;
    }
    fcitx::RawConfig cfg;
    cfg.setValueByPath("Test/Key", "Value");
    auto val = cfg.valueByPath("Test/Key");
    return (val && *val == "Value") ? 0 : 1;
#else
    return 0;
#endif
}
