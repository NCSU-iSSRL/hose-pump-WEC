/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: teensy_analog_input.c
 *
 * Code generated for Simulink model 'teensy_analog_input'.
 *
 * Model version                  : 1.14
 * Simulink Coder version         : 24.2 (R2024b) 21-Jun-2024
 * C/C++ source code generated on : Thu May  1 11:46:31 2025
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: ARM Compatible->ARM Cortex
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "teensy_analog_input.h"
#include "rtwtypes.h"
#include "teensy_analog_input_private.h"

/* Block signals (default storage) */
B_teensy_analog_input_T teensy_analog_input_B;

/* Block states (default storage) */
DW_teensy_analog_input_T teensy_analog_input_DW;

/* Real-time model */
static RT_MODEL_teensy_analog_input_T teensy_analog_input_M_;
RT_MODEL_teensy_analog_input_T *const teensy_analog_input_M =
  &teensy_analog_input_M_;

/* Model step function */
void teensy_analog_input_step(void)
{
  uint16_T b_varargout_1;

  /* MATLABSystem: '<Root>/Analog Input' */
  teensy_analog_input_DW.obj_i.AnalogInDriverObj.MW_ANALOGIN_HANDLE =
    MW_AnalogIn_GetHandle(27U);
  MW_AnalogInSingle_ReadResult
    (teensy_analog_input_DW.obj_i.AnalogInDriverObj.MW_ANALOGIN_HANDLE,
     &b_varargout_1, MW_ANALOGIN_UINT16);

  /* Gain: '<Root>/Gain' incorporates:
   *  MATLABSystem: '<Root>/Analog Input'
   * */
  teensy_analog_input_B.Gain = (uint32_T)teensy_analog_input_P.Gain_Gain *
    b_varargout_1;

  /* MATLABSystem: '<Root>/Analog Input1' */
  teensy_analog_input_DW.obj.AnalogInDriverObj.MW_ANALOGIN_HANDLE =
    MW_AnalogIn_GetHandle(26U);
  MW_AnalogInSingle_ReadResult
    (teensy_analog_input_DW.obj.AnalogInDriverObj.MW_ANALOGIN_HANDLE,
     &b_varargout_1, MW_ANALOGIN_UINT16);

  /* Gain: '<Root>/Gain1' incorporates:
   *  MATLABSystem: '<Root>/Analog Input1'
   * */
  teensy_analog_input_B.Gain1 = (uint32_T)teensy_analog_input_P.Gain1_Gain *
    b_varargout_1;

  /* Update absolute time for base rate */
  /* The "clockTick0" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick0"
   * and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
   * overflow during the application lifespan selected.
   */
  teensy_analog_input_M->Timing.taskTime0 =
    ((time_T)(++teensy_analog_input_M->Timing.clockTick0)) *
    teensy_analog_input_M->Timing.stepSize0;
}

/* Model initialize function */
void teensy_analog_input_initialize(void)
{
  /* Registration code */
  rtmSetTFinal(teensy_analog_input_M, -1);
  teensy_analog_input_M->Timing.stepSize0 = 0.001;

  /* External mode info */
  teensy_analog_input_M->Sizes.checksums[0] = (3661158052U);
  teensy_analog_input_M->Sizes.checksums[1] = (2878301500U);
  teensy_analog_input_M->Sizes.checksums[2] = (1557660013U);
  teensy_analog_input_M->Sizes.checksums[3] = (4277395953U);

  {
    static const sysRanDType rtAlwaysEnabled = SUBSYS_RAN_BC_ENABLE;
    static RTWExtModeInfo rt_ExtModeInfo;
    static const sysRanDType *systemRan[3];
    teensy_analog_input_M->extModeInfo = (&rt_ExtModeInfo);
    rteiSetSubSystemActiveVectorAddresses(&rt_ExtModeInfo, systemRan);
    systemRan[0] = &rtAlwaysEnabled;
    systemRan[1] = &rtAlwaysEnabled;
    systemRan[2] = &rtAlwaysEnabled;
    rteiSetModelMappingInfoPtr(teensy_analog_input_M->extModeInfo,
      &teensy_analog_input_M->SpecialInfo.mappingInfo);
    rteiSetChecksumsPtr(teensy_analog_input_M->extModeInfo,
                        teensy_analog_input_M->Sizes.checksums);
    rteiSetTPtr(teensy_analog_input_M->extModeInfo, rtmGetTPtr
                (teensy_analog_input_M));
  }

  /* Start for MATLABSystem: '<Root>/Analog Input' */
  teensy_analog_input_DW.obj_i.matlabCodegenIsDeleted = false;
  teensy_analog_input_DW.obj_i.isInitialized = 1;
  teensy_analog_input_DW.obj_i.AnalogInDriverObj.MW_ANALOGIN_HANDLE =
    MW_AnalogInSingle_Open(27U);
  teensy_analog_input_DW.obj_i.isSetupComplete = true;

  /* Start for MATLABSystem: '<Root>/Analog Input1' */
  teensy_analog_input_DW.obj.matlabCodegenIsDeleted = false;
  teensy_analog_input_DW.obj.isInitialized = 1;
  teensy_analog_input_DW.obj.AnalogInDriverObj.MW_ANALOGIN_HANDLE =
    MW_AnalogInSingle_Open(26U);
  teensy_analog_input_DW.obj.isSetupComplete = true;
}

/* Model terminate function */
void teensy_analog_input_terminate(void)
{
  /* Terminate for MATLABSystem: '<Root>/Analog Input' */
  if (!teensy_analog_input_DW.obj_i.matlabCodegenIsDeleted) {
    teensy_analog_input_DW.obj_i.matlabCodegenIsDeleted = true;
    if ((teensy_analog_input_DW.obj_i.isInitialized == 1) &&
        teensy_analog_input_DW.obj_i.isSetupComplete) {
      teensy_analog_input_DW.obj_i.AnalogInDriverObj.MW_ANALOGIN_HANDLE =
        MW_AnalogIn_GetHandle(27U);
      MW_AnalogIn_Close
        (teensy_analog_input_DW.obj_i.AnalogInDriverObj.MW_ANALOGIN_HANDLE);
    }
  }

  /* End of Terminate for MATLABSystem: '<Root>/Analog Input' */

  /* Terminate for MATLABSystem: '<Root>/Analog Input1' */
  if (!teensy_analog_input_DW.obj.matlabCodegenIsDeleted) {
    teensy_analog_input_DW.obj.matlabCodegenIsDeleted = true;
    if ((teensy_analog_input_DW.obj.isInitialized == 1) &&
        teensy_analog_input_DW.obj.isSetupComplete) {
      teensy_analog_input_DW.obj.AnalogInDriverObj.MW_ANALOGIN_HANDLE =
        MW_AnalogIn_GetHandle(26U);
      MW_AnalogIn_Close
        (teensy_analog_input_DW.obj.AnalogInDriverObj.MW_ANALOGIN_HANDLE);
    }
  }

  /* End of Terminate for MATLABSystem: '<Root>/Analog Input1' */
}

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
