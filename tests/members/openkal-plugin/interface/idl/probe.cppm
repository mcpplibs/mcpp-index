// The smallest interface of openidl: an object with one function.
export module probe;
import std;
import openidl;

export namespace probe {

struct Probe {
    virtual ~Probe() = default;
    virtual int one() const = 0;
};

}  // namespace probe
