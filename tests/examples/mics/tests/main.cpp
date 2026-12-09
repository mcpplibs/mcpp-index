import skl.mics;

int main() {
    const skl::mics::rt::TypeId a{1, 2};
    const skl::mics::rt::TypeId b{1, 2};
    if (!(a == b)) return 1;
    if (skl::mics::util::cstr64("mics") == 0) return 2;
    return 0;
}
