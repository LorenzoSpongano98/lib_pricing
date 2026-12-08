default:
    @just --list

consumer: (build "release")
    cmake --install build/release --prefix build/install
    cmake -S examples/consumer -B build/consumer -G Ninja -DCMAKE_PREFIX_PATH="$PWD/build/install"
    cmake --build build/consumer
    ./build/consumer/consumer

hooks:
    git config core.hooksPath .githooks

check: fmt-check (test "asan") consumer

test preset="debug":
    cmake --preset {{ preset }}
    cmake --build --preset {{ preset }}
    ctest --preset {{ preset }}

build preset="debug":
    cmake --preset {{ preset }}
    cmake --build --preset {{ preset }}

tidy:
    cmake --preset tidy
    cmake --build --preset tidy

fmt:
    git ls-files '*.cpp' '*.hpp' | xargs clang-format -i

fmt-check:
    git ls-files '*.cpp' '*.hpp' | xargs clang-format --dry-run --Werror

bench *args: (build "release")
    ./build/release/bench/lib_pricing_bench {{ args }}

lsp: (build "debug")
    ln -sf build/debug/compile_commands.json compile_commands.json

clean:
    rm -rf build
