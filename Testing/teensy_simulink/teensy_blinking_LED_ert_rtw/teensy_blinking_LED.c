/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: teensy_blinking_LED.c
 *
 * Code generated for Simulink model 'teensy_blinking_LED'.
 *
 * Model version                  : 1.5
 * Simulink Coder version         : 24.2 (R2024b) 21-Jun-2024
 * C/C++ source code generated on : Wed Apr 16 10:29:57 2025
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: ARM Compatible->ARM Cortex
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "teensy_blinking_LED.h"
#include <math.h>
#include "teensy_blinking_LED_private.h"
#include "rtwtypes.h"

/* Block signals (default storage) */
B_teensy_blinking_LED_T teensy_blinking_LED_B;

/* Block states (default storage) */
DW_teensy_blinking_LED_T teensy_blinking_LED_DW;

/* Real-time model */
static RT_MODEL_teensy_blinking_LED_T teensy_blinking_LED_M_;
RT_MODEL_teensy_blinking_LED_T *const teensy_blinking_LED_M =
  &teensy_blinking_LED_M_;
real_T rt_roundd_snf(real_T u)
{
  real_T y;
  if (fabs(u) < 4.503599627370496E+15) {
    if (u >= 0.5) {
      y = floor(u + 0.5);
    } else if (u > -0.5) {
      y = u * 0.0;
    } else {
      y = ceil(u - 0.5);
    }
  } else {
    y = u;
  }

  return y;
}

/* Model step function */
void teensy_blinking_LED_step(void)
{
  real_T temp;
  uint8_T tmp;

  /* SignalGenerator: '<Root>/Square Wave Generator' */
  temp = teensy_blinking_LED_P.SquareWaveGenerator_Frequency *
    teensy_blinking_LED_M->Timing.t[0];
  if (temp - floor(temp) >= 0.5) {
    temp = teensy_blinking_LED_P.SquareWaveGenerator_Amplitude;
  } else {
    temp = -teensy_blinking_LED_P.SquareWaveGenerator_Amplitude;
  }

  /* Sum: '<Root>/Add' incorporates:
   *  Constant: '<Root>/Constant'
   *  SignalGenerator: '<Root>/Square Wave Generator'
   */
  teensy_blinking_LED_B.Add = temp + teensy_blinking_LED_P.Constant_Value;

  /* MATLABSystem: '<Root>/Digital Output' */
  temp = rt_roundd_snf(teensy_blinking_LED_B.Add);
  if (temp < 256.0) {
    if (temp >= 0.0) {
      tmp = (uint8_T)temp;
    } else {
      tmp = 0U;
    }
  } else {
    tmp = MAX_uint8_T;
  }

  writeDigitalPin(13, tmp);

  /* End of MATLABSystem: '<Root>/Digital Output' */
  {                                    /* Sample time: [0.01s, 0.0s] */
    extmodeErrorCode_T errorCode = EXTMODE_SUCCESS;
    extmodeSimulationTime_T extmodeTime = (extmodeSimulationTime_T)
      ((teensy_blinking_LED_M->Timing.clockTick1) * 0.01);

    /* Trigger External Mode event */
    errorCode = extmodeEvent(1, extmodeTime);
    if (errorCode != EXTMODE_SUCCESS) {
      /* Code to handle External Mode event errors
         may be added here */
    }
  }

  /* Update absolute time for base rate */
  /* The "clockTick0" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick0"
   * and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
   * overflow during the application lifespan selected.
   */
  teensy_blinking_LED_M->Timing.t[0] =
    ((time_T)(++teensy_blinking_LED_M->Timing.clockTick0)) *
    teensy_blinking_LED_M->Timing.stepSize0;

  {
    /* Update absolute timer for sample time: [0.01s, 0.0s] */
    /* The "clockTick1" counts the number of times the code of this task has
     * been executed. The resolution of this integer timer is 0.01, which is the step size
     * of the task. Size of "clockTick1" ensures timer will not overflow during the
     * application lifespan selected.
     */
    teensy_blinking_LED_M->Timing.clockTick1++;
  }
}

/* Model initialize function */
void teensy_blinking_LED_initialize(void)
{
  /* Registration code */
  {
    /* Setup solver object */
    rtsiSetSimTimeStepPtr(&teensy_blinking_LED_M->solverInfo,
                          &teensy_blinking_LED_M->Timing.simTimeStep);
    rtsiSetTPtr(&teensy_blinking_LED_M->solverInfo, &rtmGetTPtr
                (teensy_blinking_LED_M));
    rtsiSetStepSizePtr(&teensy_blinking_LED_M->solverInfo,
                       &teensy_blinking_LED_M->Timing.stepSize0);
    rtsiSetErrorStatusPtr(&teensy_blinking_LED_M->solverInfo,
                          (&rtmGetErrorStatus(teensy_blinking_LED_M)));
    rtsiSetRTModelPtr(&teensy_blinking_LED_M->solverInfo, teensy_blinking_LED_M);
  }

  rtsiSetSimTimeStep(&teensy_blinking_LED_M->solverInfo, MAJOR_TIME_STEP);
  rtsiSetIsMinorTimeStepWithModeChange(&teensy_blinking_LED_M->solverInfo, false);
  rtsiSetIsContModeFrozen(&teensy_blinking_LED_M->solverInfo, false);
  rtsiSetSolverName(&teensy_blinking_LED_M->solverInfo,"FixedStepDiscrete");
  rtmSetTPtr(teensy_blinking_LED_M, &teensy_blinking_LED_M->Timing.tArray[0]);
  rtmSetTFinal(teensy_blinking_LED_M, -1);
  teensy_blinking_LED_M->Timing.stepSize0 = 0.01;

  /* External mode info */
  teensy_blinking_LED_M->Sizes.checksums[0] = (2668233981U);
  teensy_blinking_LED_M->Sizes.checksums[1] = (2482094707U);
  teensy_blinking_LED_M->Sizes.checksums[2] = (1379843655U);
  teensy_blinking_LED_M->Sizes.checksums[3] = (530482307U);

  {
    static const sysRanDType rtAlwaysEnabled = SUBSYS_RAN_BC_ENABLE;
    static RTWExtModeInfo rt_ExtModeInfo;
    static const sysRanDType *systemRan[2];
    teensy_blinking_LED_M->extModeInfo = (&rt_ExtModeInfo);
    rteiSetSubSystemActiveVectorAddresses(&rt_ExtModeInfo, systemRan);
    systemRan[0] = &rtAlwaysEnabled;
    systemRan[1] = &rtAlwaysEnabled;
    rteiSetModelMappingInfoPtr(teensy_blinking_LED_M->extModeInfo,
      &teensy_blinking_LED_M->SpecialInfo.mappingInfo);
    rteiSetChecksumsPtr(teensy_blinking_LED_M->extModeInfo,
                        teensy_blinking_LED_M->Sizes.checksums);
    rteiSetTPtr(teensy_blinking_LED_M->extModeInfo, rtmGetTPtr
                (teensy_blinking_LED_M));
  }

  /* Start for MATLABSystem: '<Root>/Digital Output' */
  teensy_blinking_LED_DW.obj.matlabCodegenIsDeleted = false;
  teensy_blinking_LED_DW.obj.isInitialized = 1;
  digitalIOSetup(13, 1);
  teensy_blinking_LED_DW.obj.isSetupComplete = true;
}

/* Model terminate function */
void teensy_blinking_LED_terminate(void)
{
  /* Terminate for MATLABSystem: '<Root>/Digital Output' */
  if (!teensy_blinking_LED_DW.obj.matlabCodegenIsDeleted) {
    teensy_blinking_LED_DW.obj.matlabCodegenIsDeleted = true;
  }

  /* End of Terminate for MATLABSystem: '<Root>/Digital Output' */
}

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
