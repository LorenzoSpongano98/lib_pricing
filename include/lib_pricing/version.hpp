#pragma once

#include <string_view>

namespace lib_pricing {
struct Version {
    int major;
    int minor;
    int patch;
};

[[nodiscard]] Version version() noexcept;
[[nodiscard]] std::string_view version_string() noexcept;
}
