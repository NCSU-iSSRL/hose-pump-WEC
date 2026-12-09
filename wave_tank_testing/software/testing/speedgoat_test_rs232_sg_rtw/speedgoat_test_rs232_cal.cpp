#include "speedgoat_test_rs232_cal.h"
#include "speedgoat_test_rs232.h"

/* Storage class 'PageSwitching' */
speedgoat_test_rs232_cal_type speedgoat_test_rs232_cal_impl = {
  /* Mask Parameter: WrapToZero_Threshold
   * Referenced by: '<S3>/FixPt Switch'
   */
  7U,

  /* Computed Parameter: OnboardSerialSetup_P1_Size
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 4.0 },

  /* Expression: sFunParams.parPort
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 2.0, 2.0, 2.0, 2.0 },

  /* Computed Parameter: OnboardSerialSetup_P2_Size
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 4.0 },

  /* Expression: sFunParams.parBaud
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 1.0, 1.0, 1.0 },

  /* Computed Parameter: OnboardSerialSetup_P3_Size
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 4.0 },

  /* Expression: sFunParams.parDataBits
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 4.0, 4.0, 4.0, 4.0 },

  /* Computed Parameter: OnboardSerialSetup_P4_Size
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 4.0 },

  /* Expression: sFunParams.parStopBits
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 1.0, 1.0, 1.0 },

  /* Computed Parameter: OnboardSerialSetup_P5_Size
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 4.0 },

  /* Expression: sFunParams.parParity
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 1.0, 1.0, 1.0 },

  /* Computed Parameter: OnboardSerialSetup_P6_Size
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 4.0 },

  /* Expression: sFunParams.parCtsMode
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 0.0, 0.0, 1.0, 1.0 },

  /* Computed Parameter: OnboardSerialSetup_P7_Size
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 1.0 },

  /* Expression: parMachineType
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  1.0,

  /* Computed Parameter: OnboardSerialSetup_P8_Size
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 1.0, 4.0 },

  /* Expression: sFunParams.parTerm
   * Referenced by: '<Root>/Onboard Serial Setup'
   */
  { 0.0, 0.0, 0.0, 0.0 },

  /* Computed Parameter: OnboardSerialWrite_P1_Size
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  { 1.0, 1.0 },

  /* Expression: parPort
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  1.0,

  /* Computed Parameter: OnboardSerialWrite_P2_Size
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  { 1.0, 1.0 },

  /* Expression: parSampleTime
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  -1.0,

  /* Computed Parameter: OnboardSerialWrite_P3_Size
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  { 1.0, 1.0 },

  /* Expression: parEnLegacy
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  0.0,

  /* Computed Parameter: OnboardSerialWrite_P4_Size
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  { 1.0, 1.0 },

  /* Expression: parDataType
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  6.0,

  /* Computed Parameter: OnboardSerialWrite_P5_Size
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  { 1.0, 1.0 },

  /* Expression: parTxSwFifoSize
   * Referenced by: '<Root>/Onboard Serial Write'
   */
  64.0,

  /* Expression: uint32(1)
   * Referenced by: '<Root>/Constant'
   */
  1U,

  /* Expression: uint8(48)
   * Referenced by: '<Root>/Constant2'
   */
  48U,

  /* Computed Parameter: Output_InitialCondition
   * Referenced by: '<S1>/Output'
   */
  0U,

  /* Expression: uint8(zeros(63,1))
   * Referenced by: '<Root>/Constant1'
   */
  { 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U,
    0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U,
    0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U, 0U,
    0U, 0U, 0U, 0U, 0U, 0U },

  /* Computed Parameter: FixPtConstant_Value
   * Referenced by: '<S2>/FixPt Constant'
   */
  1U,

  /* Computed Parameter: Constant_Value_g
   * Referenced by: '<S3>/Constant'
   */
  0U
};

speedgoat_test_rs232_cal_type *speedgoat_test_rs232_cal =
  &speedgoat_test_rs232_cal_impl;
