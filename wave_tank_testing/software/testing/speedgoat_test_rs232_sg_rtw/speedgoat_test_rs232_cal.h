#ifndef speedgoat_test_rs232_cal_h_
#define speedgoat_test_rs232_cal_h_
#include "rtwtypes.h"

/* Storage class 'PageSwitching', for system '<Root>' */
struct speedgoat_test_rs232_cal_type {
  uint8_T WrapToZero_Threshold;        /* Mask Parameter: WrapToZero_Threshold
                                        * Referenced by: '<S3>/FixPt Switch'
                                        */
  real_T OnboardSerialSetup_P1_Size[2];
                               /* Computed Parameter: OnboardSerialSetup_P1_Size
                                * Referenced by: '<Root>/Onboard Serial Setup'
                                */
  real_T OnboardSerialSetup_P1[4];     /* Expression: sFunParams.parPort
                                        * Referenced by: '<Root>/Onboard Serial Setup'
                                        */
  real_T OnboardSerialSetup_P2_Size[2];
                               /* Computed Parameter: OnboardSerialSetup_P2_Size
                                * Referenced by: '<Root>/Onboard Serial Setup'
                                */
  real_T OnboardSerialSetup_P2[4];     /* Expression: sFunParams.parBaud
                                        * Referenced by: '<Root>/Onboard Serial Setup'
                                        */
  real_T OnboardSerialSetup_P3_Size[2];
                               /* Computed Parameter: OnboardSerialSetup_P3_Size
                                * Referenced by: '<Root>/Onboard Serial Setup'
                                */
  real_T OnboardSerialSetup_P3[4];     /* Expression: sFunParams.parDataBits
                                        * Referenced by: '<Root>/Onboard Serial Setup'
                                        */
  real_T OnboardSerialSetup_P4_Size[2];
                               /* Computed Parameter: OnboardSerialSetup_P4_Size
                                * Referenced by: '<Root>/Onboard Serial Setup'
                                */
  real_T OnboardSerialSetup_P4[4];     /* Expression: sFunParams.parStopBits
                                        * Referenced by: '<Root>/Onboard Serial Setup'
                                        */
  real_T OnboardSerialSetup_P5_Size[2];
                               /* Computed Parameter: OnboardSerialSetup_P5_Size
                                * Referenced by: '<Root>/Onboard Serial Setup'
                                */
  real_T OnboardSerialSetup_P5[4];     /* Expression: sFunParams.parParity
                                        * Referenced by: '<Root>/Onboard Serial Setup'
                                        */
  real_T OnboardSerialSetup_P6_Size[2];
                               /* Computed Parameter: OnboardSerialSetup_P6_Size
                                * Referenced by: '<Root>/Onboard Serial Setup'
                                */
  real_T OnboardSerialSetup_P6[4];     /* Expression: sFunParams.parCtsMode
                                        * Referenced by: '<Root>/Onboard Serial Setup'
                                        */
  real_T OnboardSerialSetup_P7_Size[2];
                               /* Computed Parameter: OnboardSerialSetup_P7_Size
                                * Referenced by: '<Root>/Onboard Serial Setup'
                                */
  real_T OnboardSerialSetup_P7;        /* Expression: parMachineType
                                        * Referenced by: '<Root>/Onboard Serial Setup'
                                        */
  real_T OnboardSerialSetup_P8_Size[2];
                               /* Computed Parameter: OnboardSerialSetup_P8_Size
                                * Referenced by: '<Root>/Onboard Serial Setup'
                                */
  real_T OnboardSerialSetup_P8[4];     /* Expression: sFunParams.parTerm
                                        * Referenced by: '<Root>/Onboard Serial Setup'
                                        */
  real_T OnboardSerialWrite_P1_Size[2];
                               /* Computed Parameter: OnboardSerialWrite_P1_Size
                                * Referenced by: '<Root>/Onboard Serial Write'
                                */
  real_T OnboardSerialWrite_P1;        /* Expression: parPort
                                        * Referenced by: '<Root>/Onboard Serial Write'
                                        */
  real_T OnboardSerialWrite_P2_Size[2];
                               /* Computed Parameter: OnboardSerialWrite_P2_Size
                                * Referenced by: '<Root>/Onboard Serial Write'
                                */
  real_T OnboardSerialWrite_P2;        /* Expression: parSampleTime
                                        * Referenced by: '<Root>/Onboard Serial Write'
                                        */
  real_T OnboardSerialWrite_P3_Size[2];
                               /* Computed Parameter: OnboardSerialWrite_P3_Size
                                * Referenced by: '<Root>/Onboard Serial Write'
                                */
  real_T OnboardSerialWrite_P3;        /* Expression: parEnLegacy
                                        * Referenced by: '<Root>/Onboard Serial Write'
                                        */
  real_T OnboardSerialWrite_P4_Size[2];
                               /* Computed Parameter: OnboardSerialWrite_P4_Size
                                * Referenced by: '<Root>/Onboard Serial Write'
                                */
  real_T OnboardSerialWrite_P4;        /* Expression: parDataType
                                        * Referenced by: '<Root>/Onboard Serial Write'
                                        */
  real_T OnboardSerialWrite_P5_Size[2];
                               /* Computed Parameter: OnboardSerialWrite_P5_Size
                                * Referenced by: '<Root>/Onboard Serial Write'
                                */
  real_T OnboardSerialWrite_P5;        /* Expression: parTxSwFifoSize
                                        * Referenced by: '<Root>/Onboard Serial Write'
                                        */
  uint32_T Constant_Value;             /* Expression: uint32(1)
                                        * Referenced by: '<Root>/Constant'
                                        */
  uint8_T Constant2_Value;             /* Expression: uint8(48)
                                        * Referenced by: '<Root>/Constant2'
                                        */
  uint8_T Output_InitialCondition;/* Computed Parameter: Output_InitialCondition
                                   * Referenced by: '<S1>/Output'
                                   */
  uint8_T Constant1_Value[63];         /* Expression: uint8(zeros(63,1))
                                        * Referenced by: '<Root>/Constant1'
                                        */
  uint8_T FixPtConstant_Value;        /* Computed Parameter: FixPtConstant_Value
                                       * Referenced by: '<S2>/FixPt Constant'
                                       */
  uint8_T Constant_Value_g;            /* Computed Parameter: Constant_Value_g
                                        * Referenced by: '<S3>/Constant'
                                        */
};

/* Storage class 'PageSwitching' */
extern speedgoat_test_rs232_cal_type speedgoat_test_rs232_cal_impl;
extern speedgoat_test_rs232_cal_type *speedgoat_test_rs232_cal;

#endif                                 /* speedgoat_test_rs232_cal_h_ */
