#if defined(__linux__) || defined(_WIN32)
import std;
import lume;
#endif

int main() {
#if defined(__linux__) || defined(_WIN32)
  auto root = std::make_shared<lume::Column>();
  root->SetWidth(320.0F);
  root->SetHeight(200.0F);
  root->SetPadding(12.0F);
  root->SetAlignItems(lume::AlignItems::kStart);

  auto title = std::make_shared<lume::Text>("Lume", 24.0F);
  title->SetMargin(4.0F);
  root->AddChild(title);

  root->Layout(320.0F, 200.0F);
  if (root->Bounds().Width() != 320.0F || title->Bounds().Width() <= 0.0F) {
    return 1;
  }
  std::println("weiwei201906.lume consumer smoke test: ok");
#endif
  return 0;
}
