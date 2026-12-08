add_executable(lib_pricing_tests test_version.cpp)
target_link_libraries(lib_pricing_tests PRIVATE lib_pricing::lib_pricing Catch2::Catch2WithMain)
target_compile_definitions(lib_pricing_tests PRIVATE
  LIB_PRICING_EXPECTED_MAJOR=${PROJECT_VERSION_MAJOR}
  LIB_PRICING_EXPECTED_MINOR=${PROJECT_VERSION_MINOR}
  LIB_PRICING_EXPECTED_PATCH=${PROJECT_VERSION_PATCH}
  LIB_PRICING_EXPECTED_VERSION="${PROJECT_VERSION}")
lib_pricing_configure_target(lib_pricing_tests)

include(Catch)
catch_discover_tests(lib_pricing_tests)

