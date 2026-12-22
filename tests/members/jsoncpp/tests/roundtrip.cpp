#include <json/json.h>
#include <iostream>
#include <sstream>
#include <string>

int main() {
    Json::Value payload;
    payload["ok"] = true;
    payload["count"] = 7;
    Json::StreamWriterBuilder writer;
    std::istringstream input{Json::writeString(writer, payload)};
    Json::CharReaderBuilder reader;
    Json::Value output;
    std::string errors;
    if (!Json::parseFromStream(reader, input, &output, &errors) || output != payload) {
        std::cerr << "JsonCpp round trip failed: " << errors << '\n';
        return 1;
    }
    std::istringstream invalid{"{\"broken\":"};
    if (Json::parseFromStream(reader, invalid, &output, &errors)) {
        std::cerr << "JsonCpp accepted invalid JSON\n";
        return 1;
    }
    return 0;
}
