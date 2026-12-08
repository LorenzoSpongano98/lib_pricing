#include "lib_pricing/version.hpp"

namespace lib_pricing {
Version version() noexcept {
    return {LIB_PRICING_VERSION_MAJOR, LIB_PRICING_VERSION_MINOR, LIB_PRICING_VERSION_PATCH};
}

std::string_view version_string() noexcept {
    return LIB_PRICING_VERSION_STRING;
}
}
