#if defined(__linux__) || defined(_WIN32)
#include <openvino/openvino.hpp>
#include <openvino/opsets/opset1.hpp>
#include <cstdio>
#include <memory>
#include <string>

int main() {
    // The toolkit reports its tag and build in buildNumber:
    // "2026.5.1-23908-ab249a03430-releases/2026/5/1".
    const auto version = ov::get_openvino_version();
    std::printf("OpenVINO: %s (%s)\n", version.description ? version.description : "",
                version.buildNumber ? version.buildNumber : "");
    if (!version.buildNumber ||
        std::string(version.buildNumber).rfind("2026.5.1-", 0) != 0) {
        std::fprintf(stderr, "unexpected OpenVINO build: %s\n",
                     version.buildNumber ? version.buildNumber : "<null>");
        return 1;
    }

    ov::Core core;
    bool cpu = false;
    for (const auto& device : core.get_available_devices()) {
        if (device.rfind("CPU", 0) == 0) cpu = true;
    }
    if (!cpu) {
        std::fprintf(stderr, "CPU device not available\n");
        return 2;
    }

    // Compile and run a tiny Add(Parameter, Constant) on the CPU plugin.
    auto input = std::make_shared<ov::opset1::Parameter>(ov::element::f32, ov::Shape{2});
    auto constant = ov::opset1::Constant::create(ov::element::f32, ov::Shape{2}, {1.5f, 2.5f});
    auto add = std::make_shared<ov::opset1::Add>(input, constant);
    auto model = std::make_shared<ov::Model>(ov::OutputVector{add}, ov::ParameterVector{input});

    auto compiled = core.compile_model(model, "CPU");
    auto request = compiled.create_infer_request();
    ov::Tensor tensor(ov::element::f32, ov::Shape{2});
    tensor.data<float>()[0] = 1.0f;
    tensor.data<float>()[1] = 2.0f;
    request.set_input_tensor(tensor);
    request.infer();
    const auto output = request.get_output_tensor();
    const float* values = output.data<const float>();
    std::printf("result: %f %f\n", values[0], values[1]);
    if (values[0] != 2.5f || values[1] != 4.5f) return 3;
    return 0;
}
#else
int main() { return 0; }
#endif
