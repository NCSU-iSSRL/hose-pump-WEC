/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: teensy_BNO055.h
 *
 * Code generated for Simulink model 'teensy_BNO055'.
 *
 * Model version                  : 1.28
 * Simulink Coder version         : 24.2 (R2024b) 21-Jun-2024
 * C/C++ source code generated on : Wed Apr 16 13:26:20 2025
 *
 * Target selection: ert.tlc
 * Embedded hardware selection: ARM Compatible->ARM Cortex
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#ifndef teensy_BNO055_h_
#define teensy_BNO055_h_
#ifndef teensy_BNO055_COMMON_INCLUDES_
#define teensy_BNO055_COMMON_INCLUDES_
#include "rtwtypes.h"
#include "rtw_extmode.h"
#include "sysran_types.h"
#include "rtw_continuous.h"
#include "rtw_solver.h"
#include "MW_I2C.h"
#include "io_wrappers.h"
#include "MW_PWM.h"
#endif                                 /* teensy_BNO055_COMMON_INCLUDES_ */

#include "teensy_BNO055_types.h"
#include "MW_target_hardware_resources.h"

/* Macros for accessing real-time model data structure */
#ifndef rtmGetFinalTime
#define rtmGetFinalTime(rtm)           ((rtm)->Timing.tFinal)
#endif

#ifndef rtmGetRTWExtModeInfo
#define rtmGetRTWExtModeInfo(rtm)      ((rtm)->extModeInfo)
#endif

#ifndef rtmGetErrorStatus
#define rtmGetErrorStatus(rtm)         ((rtm)->errorStatus)
#endif

#ifndef rtmSetErrorStatus
#define rtmSetErrorStatus(rtm, val)    ((rtm)->errorStatus = (val))
#endif

#ifndef rtmStepTask
#define rtmStepTask(rtm, idx)          ((rtm)->Timing.TaskCounters.TID[(idx)] == 0)
#endif

#ifndef rtmGetStopRequested
#define rtmGetStopRequested(rtm)       ((rtm)->Timing.stopRequestedFlag)
#endif

#ifndef rtmSetStopRequested
#define rtmSetStopRequested(rtm, val)  ((rtm)->Timing.stopRequestedFlag = (val))
#endif

#ifndef rtmGetStopRequestedPtr
#define rtmGetStopRequestedPtr(rtm)    (&((rtm)->Timing.stopRequestedFlag))
#endif

#ifndef rtmGetT
#define rtmGetT(rtm)                   (rtmGetTPtr((rtm))[0])
#endif

#ifndef rtmGetTFinal
#define rtmGetTFinal(rtm)              ((rtm)->Timing.tFinal)
#endif

#ifndef rtmGetTPtr
#define rtmGetTPtr(rtm)                ((rtm)->Timing.t)
#endif

#ifndef rtmTaskCounter
#define rtmTaskCounter(rtm, idx)       ((rtm)->Timing.TaskCounters.TID[(idx)])
#endif

/* Block signals (default storage) */
typedef struct {
  real_T Basesensorblock_o1[3];        /* '<S1>/Base sensor block' */
  real_T Basesensorblock_o2[3];        /* '<S1>/Base sensor block' */
  real_T Basesensorblock_o3[3];        /* '<S1>/Base sensor block' */
  real_T Basesensorblock_o4[3];        /* '<S1>/Base sensor block' */
  int8_T Basesensorblock_o5[4];        /* '<S1>/Base sensor block' */
} B_teensy_BNO055_T;

/* Block states (default storage) for system '<Root>' */
typedef struct {
  codertarget_arduinobase_inter_T obj; /* '<S1>/Base sensor block' */
  codertarget_arduinobase_int_p_T obj_l;/* '<Root>/PWM' */
} DW_teensy_BNO055_T;

/* Parameters (default storage) */
struct P_teensy_BNO055_T_ {
  real_T SineWave_Amp;                 /* Expression: 127.5
                                        * Referenced by: '<Root>/Sine Wave'
                                        */
  real_T SineWave_Bias;                /* Expression: 127.5
                                        * Referenced by: '<Root>/Sine Wave'
                                        */
  real_T SineWave_Freq;                /* Expression: 2*pi
                                        * Referenced by: '<Root>/Sine Wave'
                                        */
  real_T SineWave_Phase;               /* Expression: 0
                                        * Referenced by: '<Root>/Sine Wave'
                                        */
};

/* Real-time Model Data Structure */
struct tag_RTM_teensy_BNO055_T {
  const char_T *errorStatus;
  RTWExtModeInfo *extModeInfo;
  RTWSolverInfo solverInfo;

  /*
   * Sizes:
   * The following substructure contains sizes information
   * for many of the model attributes such as inputs, outputs,
   * dwork, sample times, etc.
   */
  struct {
    uint32_T checksums[4];
  } Sizes;

  /*
   * SpecialInfo:
   * The following substructure contains special information
   * related to other components that are dependent on RTW.
   */
  struct {
    const void *mappingInfo;
  } SpecialInfo;

  /*
   * Timing:
   * The following substructure contains information regarding
   * the timing information for the model.
   */
  struct {
    uint32_T clockTick0;
    time_T stepSize0;
    uint32_T clockTick1;
    uint32_T clockTick2;
    struct {
      uint8_T TID[3];
    } TaskCounters;

    time_T tFinal;
    SimTimeStep simTimeStep;
    boolean_T stopRequestedFlag;
    time_T *t;
    time_T tArray[3];
  } Timing;
};

/* Block parameters (default storage) */
extern P_teensy_BNO055_T teensy_BNO055_P;

/* Block signals (default storage) */
extern B_teensy_BNO055_T teensy_BNO055_B;

/* Block states (default storage) */
extern DW_teensy_BNO055_T teensy_BNO055_DW;

/* External function called from main */
extern void teensy_BNO055_SetEventsForThisBaseStep(boolean_T *eventFlags);

/* Model entry point functions */
extern void teensy_BNO055_initialize(void);
extern void teensy_BNO055_step0(void); /* Sample time: [0.0s, 0.0s] */
extern void teensy_BNO055_step2(void); /* Sample time: [0.01s, 0.0s] */
extern void teensy_BNO055_terminate(void);

/* Real-time Model object */
extern RT_MODEL_teensy_BNO055_T *const teensy_BNO055_M;
extern volatile boolean_T stopRequested;
extern volatile boolean_T runModel;

/*-
 * The generated code includes comments that allow you to trace directly
 * back to the appropriate location in the model.  The basic format
 * is <system>/block_name, where system is the system number (uniquely
 * assigned by Simulink) and block_name is the name of the block.
 *
 * Use the MATLAB hilite_system command to trace the generated code back
 * to the model.  For example,
 *
 * hilite_system('<S3>')    - opens system 3
 * hilite_system('<S3>/Kp') - opens and selects block Kp which resides in S3
 *
 * Here is the system hierarchy for this model
 *
 * '<Root>' : 'teensy_BNO055'
 * '<S1>'   : 'teensy_BNO055/BNO055 IMU Sensor'
 */
#endif                                 /* teensy_BNO055_h_ */

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
