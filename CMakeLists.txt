
cmake_minimum_required(VERSION 3.28)

project(lib_pricing
  VERSION 0.1.0
  DESCRIPTION "C++23 derivatives pricer library"
  LANGUAGES CXX)

if(PROJECT_IS_TOP_LEVEL)
  set(CMAKE_EXPORT_COMPILE_COMMANDS ON)
endif()

option(LIB_PRICING_WARNINGS_AS_ERRORS "Treat compiler warnings as errors" OFF)
option(LIB_PRICING_CLANG_TIDY "Run clang-tidy on the project's own targets" OFF)
set(LIB_PRICING_SANITIZE "" CACHE STRING "Sanitizers to enable, e.g. address;undefined or thread")
option(LIB_PRICING_BUILD_TESTS "Build the tests" ${PROJECT_IS_TOP_LEVEL})
option(LIB_PRICING_BUILD_BENCHMARKS "Build the benchmarks" ${PROJECT_IS_TOP_LEVEL})
option(LIB_PRICING_INSTALL "Generate the install rules" ON)

include(GNUInstallDirs)
include(cmake/Dependencies.cmake)
include(cmake/ProjectOptions.cmake)

add_library(lib_pricing src/version.cpp)
add_library(lib_pricing::lib_pricing ALIAS lib_pricing)
target_compile_features(lib_pricing PUBLIC cxx_std_23)
set_target_properties(lib_pricing PROPERTIES CXX_EXTENSIONS OFF EXPORT_NAME lib_pricing)
target_include_directories(lib_pricing
  PUBLIC
  $<BUILD_INTERFACE:${PROJECT_SOURCE_DIR}/include>
  $<INSTALL_INTERFACE:${CMAKE_INSTALL_INCLUDEDIR}>
  PRIVATE
  ${PROJECT_SOURCE_DIR}/src)
target_compile_definitions(lib_pricing PRIVATE
  LIB_PRICING_VERSION_MAJOR=${PROJECT_VERSION_MAJOR}
  LIB_PRICING_VERSION_MINOR=${PROJECT_VERSION_MINOR}
  LIB_PRICING_VERSION_PATCH=${PROJECT_VERSION_PATCH}
  LIB_PRICING_VERSION_STRING="${PROJECT_VERSION}"
)
lib_pricing_configure_target(lib_pricing)

if(LIB_PRICING_BUILD_TESTS)
  enable_testing()
  add_subdirectory(tests)
endif()

if(LIB_PRICING_BUILD_BENCHMARKS)
  add_subdirectory(bench)
endif()

if(LIB_PRICING_INSTALL)
  include(CMakePackageConfigHelpers)
  set(LIB_PRICING_CMAKE_DIR ${CMAKE_INSTALL_LIBDIR}/cmake/lib_pricing)

  install(TARGETS lib_pricing
    EXPORT lib_pricing_targets
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
  install(DIRECTORY include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})
  install(EXPORT lib_pricing_targets
          NAMESPACE lib_pricing::
          DESTINATION ${LIB_PRICING_CMAKE_DIR})
  configure_package_config_file(cmake/lib_pricing-config.cmake.in
    ${PROJECT_BINARY_DIR}/lib_pricing-config.cmake
    INSTALL_DESTINATION ${LIB_PRICING_CMAKE_DIR})
  write_basic_package_version_file(${PROJECT_BINARY_DIR}/lib_pricing-config-version.cmake
    COMPATIBILITY SameMinorVersion)
  install(FILES
    ${PROJECT_BINARY_DIR}/lib_pricing-config.cmake
    ${PROJECT_BINARY_DIR}/lib_pricing-config-version.cmake
    DESTINATION ${LIB_PRICING_CMAKE_DIR})
endif()
