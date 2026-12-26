// The smallest interface of openidl: an object with one function.
export module probe;
import std;
import openidl;
#line 3 "idl/probe.cppm"
import std;
import openidl;

export namespace probe {

struct Probe {
    virtual ~Probe() = default;
    virtual int one() const = 0;
};

}  // namespace probe

// openidl-gen 0.2.1: what follows is generated from the declarations above; do not edit.
#line 20 "idl/probe.gen.cppm"
namespace probe::openidl_generated {
struct Probe_proxy final : ::probe::Probe {
    ::openidl::Reference openidl_ref_;
    Probe_proxy(::openidl::Side& side, std::uint32_t object) : openidl_ref_(side, object) {}
    Probe_proxy(std::shared_ptr<::openidl::Side> side, std::uint32_t object) : openidl_ref_(std::move(side), object) {}
    using openidl_f1 = void();
    using openidl_r1 = decltype(std::declval<const ::probe::Probe&>().one());
    auto one() const -> openidl_r1 override;
};
}
namespace probe::openidl_generated {
template <class Openidl_to> struct Probe_root : ::probe::Probe {
    using earlier = Openidl_to;
    std::shared_ptr<Openidl_to> openidl_to;
    explicit Probe_root(std::shared_ptr<Openidl_to> to) : openidl_to(std::move(to)) {}
};
using Probe_f1 = void();
using Probe_r1 = decltype(std::declval<const ::probe::Probe&>().one());
struct Probe_probe1 { int one; };
template <class T> struct Probe_lacks1 : T, Probe_probe1 {};
template <class Openidl_to> inline constexpr int Probe_kind1 =
    requires(Openidl_to& openidl_o) { ::openidl::relay<Probe_r1>(&Openidl_to::one, openidl_o); } ? 1
    : requires { &Probe_lacks1<Openidl_to>::one; } ? 0 : 2;
template <class Openidl_base, int> struct Probe_from1 : Openidl_base { using Openidl_base::Openidl_base; };
template <class Openidl_base> struct Probe_from1<Openidl_base, 1> : Openidl_base {
    using Openidl_base::Openidl_base;
    auto one() const -> Probe_r1 override {
        return ::openidl::relay_as<Probe_r1, decltype(&Openidl_base::earlier::one)>(
            [this](auto&&... openidl_a) -> decltype(auto) {
                return this->openidl_to->one(std::forward<decltype(openidl_a)>(openidl_a)...); });
    }
};
template <class Openidl_base> struct Probe_from1<Openidl_base, 2> : Openidl_base {
    using Openidl_base::Openidl_base;
    auto one() const -> Probe_r1 override = 0;
};
template <class Openidl_to> using Probe_from = Probe_from1<Probe_root<Openidl_to>, Probe_kind1<Openidl_to>>;
}
template <> struct openidl::Functions<::probe::Probe> {
    using Proxy_ = ::probe::openidl_generated::Probe_proxy;
    static constexpr std::string_view name = "probe::Probe";
    static constexpr auto list = std::tuple{
        ::openidl::Function<Proxy_::openidl_r1, Proxy_::openidl_f1>{ "one", true, false },
    };
};
template <> struct openidl::Interface<::probe::Probe> {
    using Proxy = ::probe::openidl_generated::Probe_proxy;
    static constexpr const char* name = "probe::Probe";
    template <class Openidl_to> using From = ::probe::openidl_generated::Probe_from<Openidl_to>;
    static constexpr bool forwards = true;
    static constexpr const char* description = ::openidl::description<::probe::Probe>.data();
    static constexpr std::array<std::string_view, 1> blocks{ "probe::Probe" };
    static constexpr std::uint32_t layout[] = {
        0u,
    };
    static void dispatch(void* object, ::openidl::Side& side, std::uint32_t function, ::openidl::Reader& in,
                         ::openidl::Writer& out);
};
auto ::probe::openidl_generated::Probe_proxy::one() const -> openidl_r1 {
    return ::openidl::invoke<openidl_r1, openidl_f1>(openidl_ref_, 1);
}
void openidl::Interface<::probe::Probe>::dispatch(void* object, ::openidl::Side& side, std::uint32_t function,
                                     ::openidl::Reader& in, ::openidl::Writer& out) {
    [[maybe_unused]] auto& openidl_object = *static_cast<::probe::Probe*>(object);
    switch (function) {
    case 1: ::openidl::serve<Proxy::openidl_r1, Proxy::openidl_f1>(side, in, out, [&](auto&&... a) -> decltype(auto) {
        return openidl_object.one(static_cast<decltype(a)&&>(a)...); }); return;
    default: ::openidl::no_function("probe::Probe", function);
    }
}
