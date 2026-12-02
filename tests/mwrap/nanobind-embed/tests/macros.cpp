import mcpplibs.mtest;
import mcpplibs.mwrap.nanobind.macros;

using namespace mcpplibs::mtest;
namespace macros = mcpplibs::mwrap::nanobind::macros;

static_assert(macros::NB_VERSION_MAJOR == 3);
static_assert(macros::NB_VERSION_MINOR == 1);
static_assert(macros::NB_VERSION_PATCH == 0);
static_assert(macros::NB_VERSION_DEV == 0);

UTest versions{"versions", [] {
    expect(eq(macros::NB_VERSION_MAJOR, 3));
    expect(eq(macros::NB_VERSION_MINOR, 1));
    expect(eq(macros::NB_VERSION_PATCH, 0));
    expect(eq(macros::NB_VERSION_DEV, 0));
}};
