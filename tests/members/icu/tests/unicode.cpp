#include <unicode/regex.h>
#include <unicode/ucol.h>

int main() {
    UErrorCode status = U_ZERO_ERROR;
    const icu::UnicodeString text(u"Hello, \u4e16\u754c!");
    const icu::UnicodeString letters(u"\\p{Lo}+");
    icu::RegexMatcher matcher(letters, text, 0, status);
    if (U_FAILURE(status) || !matcher.find(status) ||
        matcher.group(status) != icu::UnicodeString(u"\u4e16\u754c") ||
        U_FAILURE(status)) {
        return 1;
    }

    // Swedish orders ä after z. This tailoring requires the packaged locale data.
    status = U_ZERO_ERROR;
    UCollator* swedish = ucol_open("sv", &status);
    if (U_FAILURE(status) || swedish == nullptr) {
        return 1;
    }

    constexpr UChar z[] = u"z";
    constexpr UChar aWithDiaeresis[] = u"\u00e4";
    const auto order = ucol_strcoll(swedish, z, 1, aWithDiaeresis, 1);
    ucol_close(swedish);
    return order == UCOL_LESS ? 0 : 1;
}
