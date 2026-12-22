import std;
import zhefeng7110.mwrap.mpaland_printf;

namespace {

std::string g_putchar_buf;

void append_char(char ch, void* arg) {
    static_cast<std::string*>(arg)->push_back(ch);
}

}  // namespace

extern "C" void _putchar(char character) {
    g_putchar_buf.push_back(character);
}

int main() {
    char buf[64]{};
    if (mpaland::sprintf(buf, "%s:%d", "sp", 123) != 6) return 1;
    if (std::string_view(buf) != "sp:123") return 2;

    char small[4]{};
    if (mpaland::snprintf(small, sizeof(small), "abcdef") != 6) return 3;
    if (std::string_view(small) != "abc") return 4;

    g_putchar_buf.clear();
    if (mpaland::printf("hi %s %d", "mod", 42) != 9) return 5;
    if (g_putchar_buf != "hi mod 42") return 6;

    std::string fct_out;
    if (mpaland::fctprintf(append_char, &fct_out, "fct:%x", 0x2a) != 6) return 7;
    if (fct_out != "fct:2a") return 8;

    return 0;
}
