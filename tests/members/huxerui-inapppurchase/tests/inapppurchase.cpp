import std;
import huxerui.inapppurchase;

using namespace huxerui::inapppurchase;

int main() {
    auto store = std::make_shared<MockStoreProvider>();
    store->UpsertProduct(Product{.id = "credits", .title = "Ten credits"});
    ProductQuery query{.products = {{.id = "credits"}, {.id = "missing"}}};
    bool matched = false;
    store->QueryProducts(query, [&](StoreResult<ProductQueryResult> result) {
        matched = result.Succeeded() && result->products.size() == 1 &&
                  result->products.front().title == "Ten credits" &&
                  result->invalid_product_ids == std::vector<std::string>{"missing"};
    });
    return matched ? 0 : 1;
}
