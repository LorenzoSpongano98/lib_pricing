#include <benchmark/benchmark.h>

#include "lib_pricing/version.hpp"

static void bm_version(benchmark::State& state) {
    for (auto _ : state) {
        benchmark::DoNotOptimize(lib_pricing::version());
    }
}
BENCHMARK(bm_version);
