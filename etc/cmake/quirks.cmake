# Platform-specific workarounds.
#
# Each quirk below states which platforms it applies to and what goes wrong without it.
# Keep the conditions as narrow as possible. Quirks are part of igraph, not user options:
# they record what is needed for igraph to build and work correctly out of the box.
#
# Anything a quirk changes must also be visible to CMake's feature checks
# (check_symbol_exists() etc.), so that checks and build see the same headers.
# This file is include()d before any check is run, and the checks must not use
# cmake_push_check_state(RESET).

# Define a preprocessor macro for the build and for all subsequent feature checks.
# This must be a macro, not a function: a function would only modify a local copy of
# CMAKE_REQUIRED_DEFINITIONS.
macro(igraph_quirk_definition definition reason)
  add_compile_definitions(${definition})
  list(APPEND CMAKE_REQUIRED_DEFINITIONS "-D${definition}")
  message(STATUS "Platform quirk: defining ${definition} (${reason})")
endmacro()

# MinGW-w64 (MinGW GCC, MSYS2 clang64, MinGW cross-compilers; not MSVC, clang-cl or Cygwin):
# By default, mingw-w64 uses the printf/scanf family of the Microsoft C runtime, which
# does not support long double and formats NaN as e.g. -nan(ind). Its own C99-conforming
# implementation is selected with __USE_MINGW_ANSI_STDIO. mingw-w64 also enables it
# implicitly when _POSIX_C_SOURCE, _GNU_SOURCE or a similar feature test macro is
# defined, which igraph used to do, so it must now be requested explicitly.
if(MINGW)
  igraph_quirk_definition(__USE_MINGW_ANSI_STDIO=1 "C99-conforming stdio on MinGW")
endif()
