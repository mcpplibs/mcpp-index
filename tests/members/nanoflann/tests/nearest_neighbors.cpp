#include <nanoflann.hpp>

#include <array>
#include <cstddef>
#include <iostream>

namespace {
struct Cloud {
    const std::array<std::array<double, 2>, 4> points{{
        {0.0, 0.0}, {5.0, 0.0}, {1.0, 1.0}, {9.0, 9.0},
    }};

    std::size_t kdtree_get_point_count() const { return points.size(); }
    double kdtree_get_pt(std::size_t index, std::size_t axis) const {
        return points[index][axis];
    }
    template <class Box>
    bool kdtree_get_bbox(Box&) const { return false; }
};
} // namespace

int main() {
    const Cloud cloud;
    using Metric = nanoflann::L2_Simple_Adaptor<double, Cloud>;
    using Tree = nanoflann::KDTreeSingleIndexAdaptor<Metric, Cloud, 2, std::size_t>;
    Tree tree(2, cloud, nanoflann::KDTreeSingleIndexAdaptorParams(2));
    const double query[2]{2.0, 1.0};
    std::size_t indices[2]{};
    double squared_distances[2]{};
    const auto found = tree.knnSearch(query, 2, indices, squared_distances);
    if (found != 2 || indices[0] != 2 || squared_distances[0] != 1.0 ||
        indices[1] != 0 || squared_distances[1] != 5.0) {
        std::cerr << "Unexpected nanoflann nearest neighbors\n";
        return 1;
    }
}
