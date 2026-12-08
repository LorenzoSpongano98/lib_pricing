cmake_minimum_required(VERSION 3.28)
project(lib_pricing_consumer LANGUAGES CXX)

find_package(lib_pricing 0.1 REQUIRED CONFIG)

add_executable(consumer main.cpp)
target_link_libraries(consumer PRIVATE lib_pricing::lib_pricing)
