/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: teensy_SD_card.c
 *
 * Code generated for Simulink model 'teensy_SD_card'.
 *
 * Model version                  : 1.16
 * Simulink Coder version         : 24.2 (R2024b) 21-Jun-2024
 * C/C++ source code generated on : Wed Apr 16 11:25:50 2025
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: ARM Compatible->ARM Cortex
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "teensy_SD_card.h"
#include <math.h>
#include "rtwtypes.h"
#include "teensy_SD_card_private.h"

/* Block states (default storage) */
DW_teensy_SD_card_T teensy_SD_card_DW;

/* External outputs (root outports fed by signals with default storage) */
ExtY_teensy_SD_card_T teensy_SD_card_Y;

/* Real-time model */
static RT_MODEL_teensy_SD_card_T teensy_SD_card_M_;
RT_MODEL_teensy_SD_card_T *const teensy_SD_card_M = &teensy_SD_card_M_;

/* Model step function */
void teensy_SD_card_step(void)
{
  real_T y;

  /* Sin: '<Root>/Sine Wave' */
  teensy_SD_card_Y.Out1 = sin(teensy_SD_card_P.SineWave_Freq *
    teensy_SD_card_M->Timing.t[0] + teensy_SD_card_P.SineWave_Phase) *
    teensy_SD_card_P.SineWave_Amp + teensy_SD_card_P.SineWave_Bias;

  /* MATLABSystem: '<Root>/PWM' */
  teensy_SD_card_DW.obj.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);

  /* Start for MATLABSystem: '<Root>/PWM' */
  if (teensy_SD_card_Y.Out1 <= 255.0) {
    y = teensy_SD_card_Y.Out1;
  } else {
    y = 255.0;
  }

  if (!(y >= 0.0)) {
    y = 0.0;
  }

  /* MATLABSystem: '<Root>/PWM' */
  MW_PWM_SetDutyCycle(teensy_SD_card_DW.obj.PWMDriverObj.MW_PWM_HANDLE, y);

  /* Update absolute time for base rate */
  /* The "clockTick0" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick0"
   * and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
   * overflow during the application lifespan selected.
   */
  teensy_SD_card_M->Timing.t[0] =
    ((time_T)(++teensy_SD_card_M->Timing.clockTick0)) *
    teensy_SD_card_M->Timing.stepSize0;

  {
    /* Update absolute timer for sample time: [0.01s, 0.0s] */
    /* The "clockTick1" counts the number of times the code of this task has
     * been executed. The resolution of this integer timer is 0.01, which is the step size
     * of the task. Size of "clockTick1" ensures timer will not overflow during the
     * application lifespan selected.
     */
    teensy_SD_card_M->Timing.clockTick1++;
  }
}

/* Model initialize function */
void teensy_SD_card_initialize(void)
{
  /* Registration code */
  {
    /* Setup solver object */
    rtsiSetSimTimeStepPtr(&teensy_SD_card_M->solverInfo,
                          &teensy_SD_card_M->Timing.simTimeStep);
    rtsiSetTPtr(&teensy_SD_card_M->solverInfo, &rtmGetTPtr(teensy_SD_card_M));
    rtsiSetStepSizePtr(&teensy_SD_card_M->solverInfo,
                       &teensy_SD_card_M->Timing.stepSize0);
    rtsiSetErrorStatusPtr(&teensy_SD_card_M->solverInfo, (&rtmGetErrorStatus
      (teensy_SD_card_M)));
    rtsiSetRTModelPtr(&teensy_SD_card_M->solverInfo, teensy_SD_card_M);
  }

  rtsiSetSimTimeStep(&teensy_SD_card_M->solverInfo, MAJOR_TIME_STEP);
  rtsiSetIsMinorTimeStepWithModeChange(&teensy_SD_card_M->solverInfo, false);
  rtsiSetIsContModeFrozen(&teensy_SD_card_M->solverInfo, false);
  rtsiSetSolverName(&teensy_SD_card_M->solverInfo,"FixedStepDiscrete");
  rtmSetTPtr(teensy_SD_card_M, &teensy_SD_card_M->Timing.tArray[0]);
  teensy_SD_card_M->Timing.stepSize0 = 0.01;

  /* Start for MATLABSystem: '<Root>/PWM' */
  teensy_SD_card_DW.obj.matlabCodegenIsDeleted = false;
  teensy_SD_card_DW.obj.isInitialized = 1;
  teensy_SD_card_DW.obj.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_Open(13U, 0.0, 0.0);
  teensy_SD_card_DW.obj.isSetupComplete = true;
}

/* Model terminate function */
void teensy_SD_card_terminate(void)
{
  /* Terminate for MATLABSystem: '<Root>/PWM' */
  if (!teensy_SD_card_DW.obj.matlabCodegenIsDeleted) {
    teensy_SD_card_DW.obj.matlabCodegenIsDeleted = true;
    if ((teensy_SD_card_DW.obj.isInitialized == 1) &&
        teensy_SD_card_DW.obj.isSetupComplete) {
      teensy_SD_card_DW.obj.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);
      MW_PWM_SetDutyCycle(teensy_SD_card_DW.obj.PWMDriverObj.MW_PWM_HANDLE, 0.0);
      teensy_SD_card_DW.obj.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);
      MW_PWM_Close(teensy_SD_card_DW.obj.PWMDriverObj.MW_PWM_HANDLE);
    }
  }

  /* End of Terminate for MATLABSystem: '<Root>/PWM' */
}

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
