/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: teensy_PWM_LED.c
 *
 * Code generated for Simulink model 'teensy_PWM_LED'.
 *
 * Model version                  : 1.12
 * Simulink Coder version         : 24.2 (R2024b) 21-Jun-2024
 * C/C++ source code generated on : Wed Apr 16 13:12:18 2025
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: ARM Compatible->ARM Cortex
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "teensy_PWM_LED.h"
#include <math.h>
#include "rtwtypes.h"
#include "teensy_PWM_LED_private.h"

/* Block signals (default storage) */
B_teensy_PWM_LED_T teensy_PWM_LED_B;

/* Block states (default storage) */
DW_teensy_PWM_LED_T teensy_PWM_LED_DW;

/* Real-time model */
static RT_MODEL_teensy_PWM_LED_T teensy_PWM_LED_M_;
RT_MODEL_teensy_PWM_LED_T *const teensy_PWM_LED_M = &teensy_PWM_LED_M_;

/* Model step function */
void teensy_PWM_LED_step(void)
{
  real_T y;

  /* Sin: '<Root>/Sine Wave' */
  teensy_PWM_LED_B.SineWave = sin(teensy_PWM_LED_P.SineWave_Freq *
    teensy_PWM_LED_M->Timing.t[0] + teensy_PWM_LED_P.SineWave_Phase) *
    teensy_PWM_LED_P.SineWave_Amp + teensy_PWM_LED_P.SineWave_Bias;

  /* MATLABSystem: '<Root>/PWM' */
  teensy_PWM_LED_DW.obj.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);

  /* Start for MATLABSystem: '<Root>/PWM' */
  if (teensy_PWM_LED_B.SineWave <= 255.0) {
    y = teensy_PWM_LED_B.SineWave;
  } else {
    y = 255.0;
  }

  if (!(y >= 0.0)) {
    y = 0.0;
  }

  /* MATLABSystem: '<Root>/PWM' */
  MW_PWM_SetDutyCycle(teensy_PWM_LED_DW.obj.PWMDriverObj.MW_PWM_HANDLE, y);

  {                                    /* Sample time: [0.0001s, 0.0s] */
    extmodeErrorCode_T errorCode = EXTMODE_SUCCESS;
    extmodeSimulationTime_T extmodeTime = (extmodeSimulationTime_T)
      ((teensy_PWM_LED_M->Timing.clockTick1) * 0.0001);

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
  teensy_PWM_LED_M->Timing.t[0] =
    ((time_T)(++teensy_PWM_LED_M->Timing.clockTick0)) *
    teensy_PWM_LED_M->Timing.stepSize0;

  {
    /* Update absolute timer for sample time: [0.0001s, 0.0s] */
    /* The "clockTick1" counts the number of times the code of this task has
     * been executed. The resolution of this integer timer is 0.0001, which is the step size
     * of the task. Size of "clockTick1" ensures timer will not overflow during the
     * application lifespan selected.
     */
    teensy_PWM_LED_M->Timing.clockTick1++;
  }
}

/* Model initialize function */
void teensy_PWM_LED_initialize(void)
{
  /* Registration code */
  {
    /* Setup solver object */
    rtsiSetSimTimeStepPtr(&teensy_PWM_LED_M->solverInfo,
                          &teensy_PWM_LED_M->Timing.simTimeStep);
    rtsiSetTPtr(&teensy_PWM_LED_M->solverInfo, &rtmGetTPtr(teensy_PWM_LED_M));
    rtsiSetStepSizePtr(&teensy_PWM_LED_M->solverInfo,
                       &teensy_PWM_LED_M->Timing.stepSize0);
    rtsiSetErrorStatusPtr(&teensy_PWM_LED_M->solverInfo, (&rtmGetErrorStatus
      (teensy_PWM_LED_M)));
    rtsiSetRTModelPtr(&teensy_PWM_LED_M->solverInfo, teensy_PWM_LED_M);
  }

  rtsiSetSimTimeStep(&teensy_PWM_LED_M->solverInfo, MAJOR_TIME_STEP);
  rtsiSetIsMinorTimeStepWithModeChange(&teensy_PWM_LED_M->solverInfo, false);
  rtsiSetIsContModeFrozen(&teensy_PWM_LED_M->solverInfo, false);
  rtsiSetSolverName(&teensy_PWM_LED_M->solverInfo,"FixedStepDiscrete");
  rtmSetTPtr(teensy_PWM_LED_M, &teensy_PWM_LED_M->Timing.tArray[0]);
  rtmSetTFinal(teensy_PWM_LED_M, -1);
  teensy_PWM_LED_M->Timing.stepSize0 = 0.0001;

  /* External mode info */
  teensy_PWM_LED_M->Sizes.checksums[0] = (919910881U);
  teensy_PWM_LED_M->Sizes.checksums[1] = (3447755067U);
  teensy_PWM_LED_M->Sizes.checksums[2] = (810075803U);
  teensy_PWM_LED_M->Sizes.checksums[3] = (3940911773U);

  {
    static const sysRanDType rtAlwaysEnabled = SUBSYS_RAN_BC_ENABLE;
    static RTWExtModeInfo rt_ExtModeInfo;
    static const sysRanDType *systemRan[2];
    teensy_PWM_LED_M->extModeInfo = (&rt_ExtModeInfo);
    rteiSetSubSystemActiveVectorAddresses(&rt_ExtModeInfo, systemRan);
    systemRan[0] = &rtAlwaysEnabled;
    systemRan[1] = &rtAlwaysEnabled;
    rteiSetModelMappingInfoPtr(teensy_PWM_LED_M->extModeInfo,
      &teensy_PWM_LED_M->SpecialInfo.mappingInfo);
    rteiSetChecksumsPtr(teensy_PWM_LED_M->extModeInfo,
                        teensy_PWM_LED_M->Sizes.checksums);
    rteiSetTPtr(teensy_PWM_LED_M->extModeInfo, rtmGetTPtr(teensy_PWM_LED_M));
  }

  /* Start for MATLABSystem: '<Root>/PWM' */
  teensy_PWM_LED_DW.obj.matlabCodegenIsDeleted = false;
  teensy_PWM_LED_DW.obj.isInitialized = 1;
  teensy_PWM_LED_DW.obj.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_Open(13U, 0.0, 0.0);
  teensy_PWM_LED_DW.obj.isSetupComplete = true;
}

/* Model terminate function */
void teensy_PWM_LED_terminate(void)
{
  /* Terminate for MATLABSystem: '<Root>/PWM' */
  if (!teensy_PWM_LED_DW.obj.matlabCodegenIsDeleted) {
    teensy_PWM_LED_DW.obj.matlabCodegenIsDeleted = true;
    if ((teensy_PWM_LED_DW.obj.isInitialized == 1) &&
        teensy_PWM_LED_DW.obj.isSetupComplete) {
      teensy_PWM_LED_DW.obj.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);
      MW_PWM_SetDutyCycle(teensy_PWM_LED_DW.obj.PWMDriverObj.MW_PWM_HANDLE, 0.0);
      teensy_PWM_LED_DW.obj.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);
      MW_PWM_Close(teensy_PWM_LED_DW.obj.PWMDriverObj.MW_PWM_HANDLE);
    }
  }

  /* End of Terminate for MATLABSystem: '<Root>/PWM' */
}

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
