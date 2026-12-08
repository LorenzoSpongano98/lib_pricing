#include <catch2/catch_test_macros.hpp>

#include "lib_pricing/version.hpp"

TEST_CASE("Library version is equal to CMake project version", "[version]") {
    const auto v = lib_pricing::version();
    CHECK(v.major == LIB_PRICING_EXPECTED_MAJOR);
    CHECK(v.minor == LIB_PRICING_EXPECTED_MINOR);
    CHECK(v.patch == LIB_PRICING_EXPECTED_PATCH);
    CHECK(lib_pricing::version_string() == LIB_PRICING_EXPECTED_VERSION);
}
