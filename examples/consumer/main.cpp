#include <lib_pricing/version.hpp>

#include <print>

int main() {
    std::println("lib_pricing {}", lib_pricing::version_string());
    return lib_pricing::version().major == 0 ? 0 : 1;
}
