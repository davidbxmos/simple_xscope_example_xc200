#include <platform.h>
#include <xscope.h>

typedef chanend chanend_t;

extern "C" {
  void main_tile0(chanend_t);
  void main_tile1(chanend_t);
}

// void xscope_user_init()
// {
//   xscope_config_io(XSCOPE_IO_BASIC);
////  xscope_register(3, XSCOPE_CONTINUOUS, "Tile0 Result", XSCOPE_UINT, "T0",
////                     XSCOPE_CONTINUOUS, "Tile1 i", XSCOPE_UINT, "T1",
////                     XSCOPE_CONTINUOUS, "Tile1 Accumulation", XSCOPE_UINT, "Total");
// }

int main(void)
{
  chan c;

  par {
    on tile[0]: main_tile0(c);
    on tile[0]: main_tile1(c);
  }

  return 0;
}