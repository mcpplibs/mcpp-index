// 3.6.8.1: each hash group is a sub-module of its own, as the README and the
// mwrap spec name them; until then they were partitions of the root, and this
// import did not compile. SHA-256 alone, by FIPS 180-2's vector for "abc".
import std;
import mcpplibs.mwrap.mbedtls.sha256;

int main() {
    unsigned char out[32] = {};
    if (mbedtls_sha256(reinterpret_cast<const unsigned char*>("abc"), 3, out, 0) != 0) return 1;
    std::string hex;
    for (auto b : out) hex += std::format("{:02x}", b);
    return hex == "ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad" ? 0 : 2;
}
