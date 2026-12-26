import std;
import huxerui.webauth;

using namespace huxerui::webauth;

int main() {
    const auto ok = ParseCallbackUrl(huxerui::Uri("demo://login/callback?code=one%2Btwo&state=abc"));
    if (!ok.Succeeded() || ok->HasOAuthError() || ok->code != "one+two" || ok->state != "abc") return 1;

    const auto denied = ParseCallbackUrl(huxerui::Uri(
        "demo://login/callback?error=access_denied&error_description=User+declined"));
    if (!denied.Succeeded() || !denied->HasOAuthError() || denied->code) return 2;
    return denied->oauth_error->error == "access_denied" &&
           denied->oauth_error->description == "User declined" ? 0 : 3;
}
