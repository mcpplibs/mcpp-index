import std;
import huxerui.pluginkit;

using namespace huxerui::pluginkit;

int main() {
    if (ErrorName(ErrorCode::InvalidPackage) != "invalid_package") return 1;
    if (ErrorName(ErrorCode::ContractMismatch) != "contract_mismatch") return 2;
    const Error error(ErrorCode::Closed, "Session closed");
    return error.Code() == ErrorCode::Closed ? 0 : 3;
}
