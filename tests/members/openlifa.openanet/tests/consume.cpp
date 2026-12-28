// openlifa.openanet: the states of a commitment, and the vectors an implementation is held to.
import std;
import openanet;
import openanet.conformance;
import openanet.vectors;

int main() {
    if (openanet::version != "0.1") return 1;
    if (openanet::name_of(openanet::State::delivered) != "delivered") return 2;
    if (!openanet::over(openanet::State::closed) || openanet::over(openanet::State::unknown)) return 3;
    if (std::ranges::none_of(openanet::vectors, [](const auto& v) { return !v.expected.empty(); })) return 4;
    std::println("openanet {}: {} vectors", openanet::version, std::size(openanet::vectors));
    return 0;
}
