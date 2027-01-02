import std;
import huxerui.pluginkit;

using namespace huxerui::pluginkit;

int main() {
    if (ErrorName(ErrorCode::InvalidPackage).compare("invalid_package") != 0) return 1;
    if (ErrorName(ErrorCode::ContractMismatch).compare("contract_mismatch") != 0) return 2;
    const Error error(ErrorCode::Closed, "Session closed");
    return error.Code() == ErrorCode::Closed ? 0 : 3;
}
