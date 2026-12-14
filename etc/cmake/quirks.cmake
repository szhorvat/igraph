# Platform-specific workarounds.
#
# Each quirk below states which platforms it applies to and what goes wrong without it.
# Keep the conditions as narrow as possible.

# MinGW-w64 (MinGW GCC, MSYS2 clang64, MinGW cross-compilers; not MSVC, clang-cl or Cygwin):
# By default, mingw-w64 uses the printf/scanf family of the Microsoft C runtime, which
# does not support long double and formats NaN as e.g. -nan(ind). Its own C99-conforming
# implementation is selected with __USE_MINGW_ANSI_STDIO. mingw-w64 also enables it
# implicitly when _POSIX_C_SOURCE, _GNU_SOURCE or a similar feature test macro is
# defined, which igraph used to do, so it must now be requested explicitly.
if(MINGW)
  add_compile_definitions(__USE_MINGW_ANSI_STDIO=1)
endif()
