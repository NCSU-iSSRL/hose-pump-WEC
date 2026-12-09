#include "rte_speedgoat_test_rs232_parameters.h"
#include "speedgoat_test_rs232.h"
#include "speedgoat_test_rs232_cal.h"

extern speedgoat_test_rs232_cal_type speedgoat_test_rs232_cal_impl;
namespace slrealtime
{
  /* Description of SEGMENTS */
  SegmentVector segmentInfo {
    { (void*)&speedgoat_test_rs232_cal_impl, (void**)&speedgoat_test_rs232_cal,
      sizeof(speedgoat_test_rs232_cal_type), 2 }
  };

  SegmentVector &getSegmentVector(void)
  {
    return segmentInfo;
  }
}                                      // slrealtime
