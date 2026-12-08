set(LIB_PRICING_GCC_CLANG_WARNINGS
  -Wall -Wextra -Wpedantic
  -Wshadow -Wconversion -Wsign-conversion
  -Wnon-virtual-dtor -Wold-style-cast -Woverloaded-virtual
  -Wcast-align -Wnull-dereference -Wdouble-promotion
  -Wformat=2 -Wimplicit-fallthrough)

if(LIB_PRICING_CLANG_TIDY)
  find_program(LIB_PRICING_CLANG_TIDY_EXE NAMES clang-tidy clang-tidy-18 REQUIRED)
endif()

function(lib_pricing_configure_target target)
  target_compile_options(${target} PRIVATE
    $<$<CXX_COMPILER_ID:GNU,Clang>:${LIB_PRICING_GCC_CLANG_WARNINGS}>
    $<$<AND:$<CXX_COMPILER_ID:GNU,Clang>,$<BOOL:${LIB_PRICING_WARNINGS_AS_ERRORS}>>:-Werror>)

  if(LIB_PRICING_SANITIZE)
    list(JOIN LIB_PRICING_SANITIZE "," _lib_pricing_sanitizers)
    target_compile_options(${target} PRIVATE
      -fsanitize=${_lib_pricing_sanitizers} -fno-omit-frame-pointer -fno-sanitize-recover=all)
    target_link_options(${target} PRIVATE -fsanitize=${_lib_pricing_sanitizers})
  endif()

  if(LIB_PRICING_CLANG_TIDY)
    set_target_properties(${target} PROPERTIES CXX_CLANG_TIDY "${LIB_PRICING_CLANG_TIDY_EXE}")
  endif()
endfunction()
