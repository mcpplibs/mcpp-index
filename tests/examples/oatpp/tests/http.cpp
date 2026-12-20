#include <oatpp/core/utils/ConversionUtils.hpp>
#include <oatpp/core/Types.hpp>
#include <oatpp/core/base/Environment.hpp>
#include <oatpp/core/macro/codegen.hpp>
#include <oatpp/network/Server.hpp>
#include <oatpp/network/virtual_/Interface.hpp>
#include <oatpp/network/virtual_/client/ConnectionProvider.hpp>
#include <oatpp/network/virtual_/server/ConnectionProvider.hpp>
#include <oatpp/parser/json/mapping/ObjectMapper.hpp>
#include <oatpp/web/client/HttpRequestExecutor.hpp>
#include <oatpp/web/server/HttpConnectionHandler.hpp>
#include <oatpp/web/server/HttpRouter.hpp>
#include <oatpp/web/server/api/ApiController.hpp>
#include <exception>
#include <iostream>
#include <memory>
#include <thread>

#include OATPP_CODEGEN_BEGIN(DTO)
class Health : public oatpp::DTO {
    DTO_INIT(Health, DTO)
    DTO_FIELD(String, status);
};
#include OATPP_CODEGEN_END(DTO)

#include OATPP_CODEGEN_BEGIN(ApiController)
class HealthController : public oatpp::web::server::api::ApiController {
public:
    using ApiController::ApiController;
    ENDPOINT("GET", "/healthz", health) {
        auto body = Health::createShared();
        body->status = "ok";
        return createDtoResponse(Status::CODE_200, body);
    }
};
#include OATPP_CODEGEN_END(ApiController)

namespace {
bool check_http_json() {
    auto mapper = oatpp::parser::json::mapping::ObjectMapper::createShared();
    auto router = oatpp::web::server::HttpRouter::createShared();
    auto controller = std::make_shared<HealthController>(mapper);
    router->route(controller->getEndpoints());
    auto handler = oatpp::web::server::HttpConnectionHandler::createShared(router);
    namespace virtualNet = oatpp::network::virtual_;
    auto net = virtualNet::Interface::obtainShared("mcpp-index-oatpp");
    auto server_provider = virtualNet::server::ConnectionProvider::createShared(net);
    auto client_provider = virtualNet::client::ConnectionProvider::createShared(net);
    oatpp::network::Server server(server_provider, handler);
    std::jthread serving([&](std::stop_token stop) {
        server.run([&] { return !stop.stop_requested(); });
    });
    bool ok = false;
    try {
        auto executor = oatpp::web::client::HttpRequestExecutor::createShared(client_provider);
        auto connection = executor->getConnection();
        auto response = executor->executeOnce("GET", "/healthz", {}, nullptr, connection);
        if (response && response->getStatusCode() == 200) {
            auto dto = response->readBodyToDto<oatpp::Object<Health>>(mapper);
            ok = dto && dto->status == "ok";
        }
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
    }
    serving.request_stop();
    server_provider->stop();
    serving.join();
    handler->stop();
    return ok;
}
} // namespace

int main() {
    namespace conversion = oatpp::utils::conversion;
    if (conversion::int32ToStdStr(-42) != "-42" ||
        conversion::uint32ToStdStr(42) != "42" ||
        conversion::int64ToStdStr(-5000000000LL) != "-5000000000" ||
        conversion::uint64ToStdStr(5000000000ULL) != "5000000000") {
        std::cerr << "Oat++ integer conversion failed\n";
        return 1;
    }
    oatpp::base::Environment::init();
    bool ok = false;
    try {
        ok = check_http_json();
    } catch (const std::exception& e) {
        std::cerr << e.what() << '\n';
    }
    oatpp::base::Environment::destroy();
    if (!ok) std::cerr << "Oat++ GET /healthz failed\n";
    return ok ? 0 : 1;
}
