/* Force-included to restore the mingw-w64 setjmp macro from before commit 9138400f.
 * setjmp.h has an include guard, so later includes keep this definition. */
#include <setjmp.h>
#undef setjmp
#define setjmp(BUF) _setjmp((BUF), __builtin_frame_address(0))
