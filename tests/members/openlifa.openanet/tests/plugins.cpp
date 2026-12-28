// openlifa.openanet-criterion and -conversion: an implementation of each interface, called through it.
import std;
import openlifa.openanet.criterion;
import openlifa.openanet.conversion;

namespace {

struct NotEmpty : openanet::Criterion {
    std::string about() const override { return "every file has something in it"; }
    openanet::Sample sample(bool holds) const override {
        return {{{{"a", holds ? std::vector<std::uint8_t>{1} : std::vector<std::uint8_t>{}}}}, "{}"};
    }
    openanet::Judged judge(const openanet::Result& result, const std::string&) override {
        for (const auto& file : result.files)
            if (file.bytes.empty()) return {openanet::Finding::fail, file.name + " is empty"};
        return {openanet::Finding::pass, "none is empty"};
    }
};

struct Plain : openanet::Conversion {
    std::string protocol() const override { return "plain 1"; }
    std::vector<openanet::Said> read(const std::string& message) override { return {{"say", message, "one", ""}}; }
    std::string write(const openanet::Said& said) override { return said.body; }
};

}  // namespace

int main() {
    NotEmpty holds;
    openanet::Criterion& criterion = holds;
    for (const bool good : {true, false}) {
        const auto sample = criterion.sample(good);
        if ((criterion.judge(sample.result, sample.conditions).found == openanet::Finding::pass) != good) return 1;
    }
    Plain plain;
    openanet::Conversion& conversion = plain;
    if (conversion.write(conversion.read("{}").at(0)) != "{}") return 2;
    std::println("{}; {}", criterion.about(), conversion.protocol());
    return 0;
}
