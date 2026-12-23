#include <clipper.hpp>
#include <cmath>
#include <cstdio>

int main() {
    ClipperLib::Path subj = {
        {0, 0}, {100, 0}, {100, 100}, {0, 100}
    };
    ClipperLib::Path clip = {
        {50, 50}, {150, 50}, {150, 150}, {50, 150}
    };
    ClipperLib::Paths solution;

    ClipperLib::Clipper c;
    c.AddPath(subj, ClipperLib::ptSubject, true);
    c.AddPath(clip, ClipperLib::ptClip, true);
    bool ok = c.Execute(ClipperLib::ctIntersection, solution);
    if (!ok || solution.size() != 1) {
        std::fprintf(stderr, "clipper intersection failed\n");
        return 1;
    }
    double area = std::fabs(ClipperLib::Area(solution[0]));
    if (std::fabs(area - 2500.0) > 1e-6) {
        std::fprintf(stderr, "unexpected area: %f\n", area);
        return 1;
    }
    return 0;
}
