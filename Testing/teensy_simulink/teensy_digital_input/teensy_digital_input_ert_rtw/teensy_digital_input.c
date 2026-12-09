/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: teensy_digital_input.c
 *
 * Code generated for Simulink model 'teensy_digital_input'.
 *
 * Model version                  : 1.10
 * Simulink Coder version         : 24.2 (R2024b) 21-Jun-2024
 * C/C++ source code generated on : Wed Apr 16 10:40:48 2025
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: ARM Compatible->ARM Cortex
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "teensy_digital_input.h"
#include "teensy_digital_input_private.h"

/* Block signals (default storage) */
B_teensy_digital_input_T teensy_digital_input_B;

/* Block states (default storage) */
DW_teensy_digital_input_T teensy_digital_input_DW;

/* Real-time model */
static RT_MODEL_teensy_digital_input_T teensy_digital_input_M_;
RT_MODEL_teensy_digital_input_T *const teensy_digital_input_M =
  &teensy_digital_input_M_;

/* Model step function */
void teensy_digital_input_step(void)
{
  /* MATLABSystem: '<Root>/Digital Input' */
  teensy_digital_input_B.DigitalInput = readDigitalPin(8);

  /* Update absolute time for base rate */
  /* The "clockTick0" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick0"
   * and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
   * overflow during the application lifespan selected.
   */
  teensy_digital_input_M->Timing.taskTime0 =
    ((time_T)(++teensy_digital_input_M->Timing.clockTick0)) *
    teensy_digital_input_M->Timing.stepSize0;
}

/* Model initialize function */
void teensy_digital_input_initialize(void)
{
  /* Registration code */
  rtmSetTFinal(teensy_digital_input_M, -1);
  teensy_digital_input_M->Timing.stepSize0 = 0.01;

  /* External mode info */
  teensy_digital_input_M->Sizes.checksums[0] = (1071296993U);
  teensy_digital_input_M->Sizes.checksums[1] = (1991878604U);
  teensy_digital_input_M->Sizes.checksums[2] = (3781248330U);
  teensy_digital_input_M->Sizes.checksums[3] = (1224448375U);

  {
    static const sysRanDType rtAlwaysEnabled = SUBSYS_RAN_BC_ENABLE;
    static RTWExtModeInfo rt_ExtModeInfo;
    static const sysRanDType *systemRan[2];
    teensy_digital_input_M->extModeInfo = (&rt_ExtModeInfo);
    rteiSetSubSystemActiveVectorAddresses(&rt_ExtModeInfo, systemRan);
    systemRan[0] = &rtAlwaysEnabled;
    systemRan[1] = &rtAlwaysEnabled;
    rteiSetModelMappingInfoPtr(teensy_digital_input_M->extModeInfo,
      &teensy_digital_input_M->SpecialInfo.mappingInfo);
    rteiSetChecksumsPtr(teensy_digital_input_M->extModeInfo,
                        teensy_digital_input_M->Sizes.checksums);
    rteiSetTPtr(teensy_digital_input_M->extModeInfo, rtmGetTPtr
                (teensy_digital_input_M));
  }

  /* Start for MATLABSystem: '<Root>/Digital Input' */
  teensy_digital_input_DW.obj.matlabCodegenIsDeleted = false;
  teensy_digital_input_DW.obj.isInitialized = 1;
  digitalIOSetup(8, 0);
  teensy_digital_input_DW.obj.isSetupComplete = true;
}

/* Model terminate function */
void teensy_digital_input_terminate(void)
{
  /* Terminate for MATLABSystem: '<Root>/Digital Input' */
  if (!teensy_digital_input_DW.obj.matlabCodegenIsDeleted) {
    teensy_digital_input_DW.obj.matlabCodegenIsDeleted = true;
  }

  /* End of Terminate for MATLABSystem: '<Root>/Digital Input' */
}

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
