/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: teensy_BNO055.c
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

#include "teensy_BNO055.h"
#include "teensy_BNO055_types.h"
#include <math.h>
#include "rtwtypes.h"
#include <string.h>
#include <stddef.h>
#include "teensy_BNO055_private.h"

/* Block signals (default storage) */
B_teensy_BNO055_T teensy_BNO055_B;

/* Block states (default storage) */
DW_teensy_BNO055_T teensy_BNO055_DW;

/* Real-time model */
static RT_MODEL_teensy_BNO055_T teensy_BNO055_M_;
RT_MODEL_teensy_BNO055_T *const teensy_BNO055_M = &teensy_BNO055_M_;

/* Forward declaration for local functions */
static void teensy_BNO055_SystemCore_setup(codertarget_arduinobase_inter_T *obj);
static void rate_monotonic_scheduler(void);

/*
 * Set which subrates need to run this base step (base rate always runs).
 * This function must be called prior to calling the model step function
 * in order to remember which rates need to run this base step.  The
 * buffering of events allows for overlapping preemption.
 */
void teensy_BNO055_SetEventsForThisBaseStep(boolean_T *eventFlags)
{
  /* Task runs when its counter is zero, computed via rtmStepTask macro */
  eventFlags[2] = ((boolean_T)rtmStepTask(teensy_BNO055_M, 2));
}

/*
 *         This function updates active task flag for each subrate
 *         and rate transition flags for tasks that exchange data.
 *         The function assumes rate-monotonic multitasking scheduler.
 *         The function must be called at model base rate so that
 *         the generated code self-manages all its subrates and rate
 *         transition flags.
 */
static void rate_monotonic_scheduler(void)
{
  /* Compute which subrates run during the next base time step.  Subrates
   * are an integer multiple of the base rate counter.  Therefore, the subtask
   * counter is reset when it reaches its limit (zero means run).
   */
  (teensy_BNO055_M->Timing.TaskCounters.TID[2])++;
  if ((teensy_BNO055_M->Timing.TaskCounters.TID[2]) > 9) {/* Sample time: [0.01s, 0.0s] */
    teensy_BNO055_M->Timing.TaskCounters.TID[2] = 0;
  }
}

static void teensy_BNO055_SystemCore_setup(codertarget_arduinobase_inter_T *obj)
{
  uint8_T SwappedDataBytes[2];
  uint8_T b_SwappedDataBytes[2];
  uint8_T CastedData;
  uint8_T SwappedDataBytes_0;
  uint8_T status;

  /* Start for MATLABSystem: '<S1>/Base sensor block' */
  obj->isInitialized = 1;
  obj->i2cObj.DefaultMaximumBusSpeedInHz = 400000.0;
  obj->i2cObj.isInitialized = 0;
  obj->i2cObj.matlabCodegenIsDeleted = false;
  obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE = MW_I2C_Open(0, MW_I2C_MASTER);
  obj->i2cObj.BusSpeed = 100000U;
  MW_I2C_SetBusSpeed(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE,
                     obj->i2cObj.BusSpeed);
  MW_delay_in_milliseconds(600U);
  status = 0U;

  /* Start for MATLABSystem: '<S1>/Base sensor block' */
  memcpy((void *)&SwappedDataBytes_0, (void *)&status, (size_t)1 * sizeof
         (uint8_T));
  status = MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
    &SwappedDataBytes_0, 1U, true, false);
  if (status == 0) {
    MW_I2C_MasterRead(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U, &status, 1U,
                      false, true);
    memcpy((void *)&CastedData, (void *)&status, (size_t)1 * sizeof(uint8_T));
  } else {
    CastedData = 0U;
  }

  obj->isBNOcorrect = (CastedData == 160);
  if (obj->isBNOcorrect) {
    CastedData = 0U;
    memcpy((void *)&b_SwappedDataBytes[1], (void *)&CastedData, (size_t)1 *
           sizeof(uint8_T));
    b_SwappedDataBytes[0] = 61U;
    memcpy((void *)&SwappedDataBytes[0], (void *)&b_SwappedDataBytes[0], (size_t)
           2 * sizeof(uint8_T));
    MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
                       &SwappedDataBytes[0], 2U, false, false);
    MW_delay_in_milliseconds(25U);
    CastedData = 32U;
    memcpy((void *)&b_SwappedDataBytes[1], (void *)&CastedData, (size_t)1 *
           sizeof(uint8_T));
    b_SwappedDataBytes[0] = 63U;
    memcpy((void *)&SwappedDataBytes[0], (void *)&b_SwappedDataBytes[0], (size_t)
           2 * sizeof(uint8_T));
    MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
                       &SwappedDataBytes[0], 2U, false, false);
    MW_delay_in_milliseconds(25U);
    status = 0U;
    memcpy((void *)&SwappedDataBytes_0, (void *)&status, (size_t)1 * sizeof
           (uint8_T));
    status = MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
      &SwappedDataBytes_0, 1U, true, false);
    if (status == 0) {
      MW_I2C_MasterRead(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U, &status, 1U,
                        false, true);
      memcpy((void *)&CastedData, (void *)&status, (size_t)1 * sizeof(uint8_T));
    } else {
      CastedData = 0U;
    }

    obj->isBNOcorrect = (CastedData == 160);
    while (!obj->isBNOcorrect) {
      MW_delay_in_milliseconds(10U);
      status = 0U;
      memcpy((void *)&SwappedDataBytes_0, (void *)&status, (size_t)1 * sizeof
             (uint8_T));
      status = MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
        &SwappedDataBytes_0, 1U, true, false);
      if (status == 0) {
        MW_I2C_MasterRead(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U, &status,
                          1U, false, true);
        memcpy((void *)&CastedData, (void *)&status, (size_t)1 * sizeof(uint8_T));
      } else {
        CastedData = 0U;
      }

      obj->isBNOcorrect = (CastedData == 160);
    }

    MW_delay_in_milliseconds(50U);
    CastedData = 0U;
    memcpy((void *)&b_SwappedDataBytes[1], (void *)&CastedData, (size_t)1 *
           sizeof(uint8_T));
    b_SwappedDataBytes[0] = 62U;
    memcpy((void *)&SwappedDataBytes[0], (void *)&b_SwappedDataBytes[0], (size_t)
           2 * sizeof(uint8_T));
    MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
                       &SwappedDataBytes[0], 2U, false, false);
    CastedData = 0U;
    memcpy((void *)&b_SwappedDataBytes[1], (void *)&CastedData, (size_t)1 *
           sizeof(uint8_T));
    b_SwappedDataBytes[0] = 63U;
    memcpy((void *)&SwappedDataBytes[0], (void *)&b_SwappedDataBytes[0], (size_t)
           2 * sizeof(uint8_T));
    MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
                       &SwappedDataBytes[0], 2U, false, false);
    CastedData = 0U;
    memcpy((void *)&b_SwappedDataBytes[1], (void *)&CastedData, (size_t)1 *
           sizeof(uint8_T));
    b_SwappedDataBytes[0] = 7U;
    memcpy((void *)&SwappedDataBytes[0], (void *)&b_SwappedDataBytes[0], (size_t)
           2 * sizeof(uint8_T));
    MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
                       &SwappedDataBytes[0], 2U, false, false);
    MW_delay_in_milliseconds(10U);
    CastedData = 128U;
    memcpy((void *)&b_SwappedDataBytes[1], (void *)&CastedData, (size_t)1 *
           sizeof(uint8_T));
    b_SwappedDataBytes[0] = 59U;
    memcpy((void *)&SwappedDataBytes[0], (void *)&b_SwappedDataBytes[0], (size_t)
           2 * sizeof(uint8_T));
    MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
                       &SwappedDataBytes[0], 2U, false, false);
    CastedData = 12U;
    memcpy((void *)&b_SwappedDataBytes[1], (void *)&CastedData, (size_t)1 *
           sizeof(uint8_T));
    b_SwappedDataBytes[0] = 61U;
    memcpy((void *)&SwappedDataBytes[0], (void *)&b_SwappedDataBytes[0], (size_t)
           2 * sizeof(uint8_T));
    MW_I2C_MasterWrite(obj->i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
                       &SwappedDataBytes[0], 2U, false, false);
    MW_delay_in_milliseconds(25U);
  }

  obj->isSetupComplete = true;
}

/* Model step function for TID0 */
void teensy_BNO055_step0(void)         /* Sample time: [0.0s, 0.0s] */
{
  real_T u0;

  {                                    /* Sample time: [0.0s, 0.0s] */
    rate_monotonic_scheduler();
  }

  /* MATLABSystem: '<Root>/PWM' */
  teensy_BNO055_DW.obj_l.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);

  /* Sin: '<Root>/Sine Wave' */
  u0 = sin(teensy_BNO055_P.SineWave_Freq * teensy_BNO055_M->Timing.t[0] +
           teensy_BNO055_P.SineWave_Phase) * teensy_BNO055_P.SineWave_Amp +
    teensy_BNO055_P.SineWave_Bias;

  /* Start for MATLABSystem: '<Root>/PWM' */
  if (!(u0 <= 255.0)) {
    u0 = 255.0;
  }

  if (!(u0 >= 0.0)) {
    u0 = 0.0;
  }

  /* MATLABSystem: '<Root>/PWM' */
  MW_PWM_SetDutyCycle(teensy_BNO055_DW.obj_l.PWMDriverObj.MW_PWM_HANDLE, u0);

  /* Update absolute time */
  /* The "clockTick0" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick0"
   * and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
   * overflow during the application lifespan selected.
   */
  teensy_BNO055_M->Timing.t[0] =
    ((time_T)(++teensy_BNO055_M->Timing.clockTick0)) *
    teensy_BNO055_M->Timing.stepSize0;

  /* Update absolute time */
  /* The "clockTick1" counts the number of times the code of this task has
   * been executed. The resolution of this integer timer is 0.001, which is the step size
   * of the task. Size of "clockTick1" ensures timer will not overflow during the
   * application lifespan selected.
   */
  teensy_BNO055_M->Timing.clockTick1++;
}

/* Model step function for TID2 */
void teensy_BNO055_step2(void)         /* Sample time: [0.01s, 0.0s] */
{
  int16_T b_output[3];
  int16_T b_output_0[3];
  int16_T b_output_1[3];
  int16_T b_output_2[3];
  uint8_T output_raw[6];
  uint8_T SwappedDataBytes;
  uint8_T b_RegisterValue;
  uint8_T status;

  /* Outputs for Atomic SubSystem: '<Root>/BNO055 IMU Sensor' */
  /* MATLABSystem: '<S1>/Base sensor block' */
  if (!teensy_BNO055_DW.obj.IsFirstStep) {
    MW_getCurrentTime_in_milliseconds();
    teensy_BNO055_DW.obj.IsFirstStep = true;
  }

  status = 8U;
  memcpy((void *)&SwappedDataBytes, (void *)&status, (size_t)1 * sizeof(uint8_T));
  status = MW_I2C_MasterWrite
    (teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
     &SwappedDataBytes, 1U, true, false);
  if (status == 0) {
    MW_I2C_MasterRead(teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE,
                      40U, &output_raw[0], 6U, false, true);
    memcpy((void *)&b_output[0], (void *)&output_raw[0], (size_t)3 * sizeof
           (int16_T));
  } else {
    b_output[0] = 0;
    b_output[1] = 0;
    b_output[2] = 0;
  }

  status = 20U;
  memcpy((void *)&SwappedDataBytes, (void *)&status, (size_t)1 * sizeof(uint8_T));
  status = MW_I2C_MasterWrite
    (teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
     &SwappedDataBytes, 1U, true, false);
  if (status == 0) {
    MW_I2C_MasterRead(teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE,
                      40U, &output_raw[0], 6U, false, true);
    memcpy((void *)&b_output_0[0], (void *)&output_raw[0], (size_t)3 * sizeof
           (int16_T));
  } else {
    b_output_0[0] = 0;
    b_output_0[1] = 0;
    b_output_0[2] = 0;
  }

  status = 14U;
  memcpy((void *)&SwappedDataBytes, (void *)&status, (size_t)1 * sizeof(uint8_T));
  status = MW_I2C_MasterWrite
    (teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
     &SwappedDataBytes, 1U, true, false);
  if (status == 0) {
    MW_I2C_MasterRead(teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE,
                      40U, &output_raw[0], 6U, false, true);
    memcpy((void *)&b_output_1[0], (void *)&output_raw[0], (size_t)3 * sizeof
           (int16_T));
  } else {
    b_output_1[0] = 0;
    b_output_1[1] = 0;
    b_output_1[2] = 0;
  }

  status = 26U;
  memcpy((void *)&SwappedDataBytes, (void *)&status, (size_t)1 * sizeof(uint8_T));
  status = MW_I2C_MasterWrite
    (teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
     &SwappedDataBytes, 1U, true, false);
  if (status == 0) {
    MW_I2C_MasterRead(teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE,
                      40U, &output_raw[0], 6U, false, true);
    memcpy((void *)&b_output_2[0], (void *)&output_raw[0], (size_t)3 * sizeof
           (int16_T));
  } else {
    b_output_2[0] = 0;
    b_output_2[1] = 0;
    b_output_2[2] = 0;
  }

  if (teensy_BNO055_DW.obj.isBNOcorrect) {
    status = 53U;
    memcpy((void *)&SwappedDataBytes, (void *)&status, (size_t)1 * sizeof
           (uint8_T));
    status = MW_I2C_MasterWrite
      (teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE, 40U,
       &SwappedDataBytes, 1U, true, false);
    if (status == 0) {
      MW_I2C_MasterRead(teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE,
                        40U, &status, 1U, false, true);
      memcpy((void *)&b_RegisterValue, (void *)&status, (size_t)1 * sizeof
             (uint8_T));
    } else {
      b_RegisterValue = 0U;
    }

    /* MATLABSystem: '<S1>/Base sensor block' */
    teensy_BNO055_B.Basesensorblock_o5[0] = (int8_T)((int32_T)(b_RegisterValue &
      192U) >> 6);
    teensy_BNO055_B.Basesensorblock_o5[1] = (int8_T)((int32_T)(b_RegisterValue &
      48U) >> 4);
    teensy_BNO055_B.Basesensorblock_o5[2] = (int8_T)((int32_T)(b_RegisterValue &
      12U) >> 2);
    teensy_BNO055_B.Basesensorblock_o5[3] = (int8_T)(b_RegisterValue & 3U);
  } else {
    /* MATLABSystem: '<S1>/Base sensor block' */
    teensy_BNO055_B.Basesensorblock_o5[0] = -1;
    teensy_BNO055_B.Basesensorblock_o5[1] = -1;
    teensy_BNO055_B.Basesensorblock_o5[2] = -1;
    teensy_BNO055_B.Basesensorblock_o5[3] = -1;
  }

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o1[0] = (real_T)b_output[0] / 100.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o2[0] = (real_T)b_output_0[0] / 16.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o3[0] = (real_T)b_output_1[0] / 16.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o4[0] = (real_T)b_output_2[0] / 16.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o1[1] = (real_T)b_output[1] / 100.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o2[1] = (real_T)b_output_0[1] / 16.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o3[1] = (real_T)b_output_1[1] / 16.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o4[1] = (real_T)b_output_2[1] / 16.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o1[2] = (real_T)b_output[2] / 100.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o2[2] = (real_T)b_output_0[2] / 16.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o3[2] = (real_T)b_output_1[2] / 16.0;

  /* MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_B.Basesensorblock_o4[2] = (real_T)b_output_2[2] / 16.0;

  /* End of Outputs for SubSystem: '<Root>/BNO055 IMU Sensor' */

  /* Update absolute time */
  /* The "clockTick2" counts the number of times the code of this task has
   * been executed. The resolution of this integer timer is 0.01, which is the step size
   * of the task. Size of "clockTick2" ensures timer will not overflow during the
   * application lifespan selected.
   */
  teensy_BNO055_M->Timing.clockTick2++;
}

/* Model initialize function */
void teensy_BNO055_initialize(void)
{
  /* Registration code */
  {
    /* Setup solver object */
    rtsiSetSimTimeStepPtr(&teensy_BNO055_M->solverInfo,
                          &teensy_BNO055_M->Timing.simTimeStep);
    rtsiSetTPtr(&teensy_BNO055_M->solverInfo, &rtmGetTPtr(teensy_BNO055_M));
    rtsiSetStepSizePtr(&teensy_BNO055_M->solverInfo,
                       &teensy_BNO055_M->Timing.stepSize0);
    rtsiSetErrorStatusPtr(&teensy_BNO055_M->solverInfo, (&rtmGetErrorStatus
      (teensy_BNO055_M)));
    rtsiSetRTModelPtr(&teensy_BNO055_M->solverInfo, teensy_BNO055_M);
  }

  rtsiSetSimTimeStep(&teensy_BNO055_M->solverInfo, MAJOR_TIME_STEP);
  rtsiSetIsMinorTimeStepWithModeChange(&teensy_BNO055_M->solverInfo, false);
  rtsiSetIsContModeFrozen(&teensy_BNO055_M->solverInfo, false);
  rtsiSetSolverName(&teensy_BNO055_M->solverInfo,"FixedStepDiscrete");
  rtmSetTPtr(teensy_BNO055_M, &teensy_BNO055_M->Timing.tArray[0]);
  rtmSetTFinal(teensy_BNO055_M, -1);
  teensy_BNO055_M->Timing.stepSize0 = 0.001;

  /* External mode info */
  teensy_BNO055_M->Sizes.checksums[0] = (3711595158U);
  teensy_BNO055_M->Sizes.checksums[1] = (3052993626U);
  teensy_BNO055_M->Sizes.checksums[2] = (3199590386U);
  teensy_BNO055_M->Sizes.checksums[3] = (1442437502U);

  {
    static const sysRanDType rtAlwaysEnabled = SUBSYS_RAN_BC_ENABLE;
    static RTWExtModeInfo rt_ExtModeInfo;
    static const sysRanDType *systemRan[4];
    teensy_BNO055_M->extModeInfo = (&rt_ExtModeInfo);
    rteiSetSubSystemActiveVectorAddresses(&rt_ExtModeInfo, systemRan);
    systemRan[0] = &rtAlwaysEnabled;
    systemRan[1] = &rtAlwaysEnabled;
    systemRan[2] = &rtAlwaysEnabled;
    systemRan[3] = &rtAlwaysEnabled;
    rteiSetModelMappingInfoPtr(teensy_BNO055_M->extModeInfo,
      &teensy_BNO055_M->SpecialInfo.mappingInfo);
    rteiSetChecksumsPtr(teensy_BNO055_M->extModeInfo,
                        teensy_BNO055_M->Sizes.checksums);
    rteiSetTPtr(teensy_BNO055_M->extModeInfo, rtmGetTPtr(teensy_BNO055_M));
  }

  /* SystemInitialize for Atomic SubSystem: '<Root>/BNO055 IMU Sensor' */
  /* Start for MATLABSystem: '<S1>/Base sensor block' */
  teensy_BNO055_DW.obj.i2cObj.matlabCodegenIsDeleted = true;
  teensy_BNO055_DW.obj.isInitialized = 0;
  teensy_BNO055_DW.obj.IsFirstStep = false;
  teensy_BNO055_DW.obj.matlabCodegenIsDeleted = false;
  teensy_BNO055_SystemCore_setup(&teensy_BNO055_DW.obj);

  /* End of SystemInitialize for SubSystem: '<Root>/BNO055 IMU Sensor' */

  /* Start for MATLABSystem: '<Root>/PWM' */
  teensy_BNO055_DW.obj_l.matlabCodegenIsDeleted = false;
  teensy_BNO055_DW.obj_l.isInitialized = 1;
  teensy_BNO055_DW.obj_l.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_Open(13U, 0.0, 0.0);
  teensy_BNO055_DW.obj_l.isSetupComplete = true;
}

/* Model terminate function */
void teensy_BNO055_terminate(void)
{
  /* Terminate for MATLABSystem: '<Root>/PWM' */
  if (!teensy_BNO055_DW.obj_l.matlabCodegenIsDeleted) {
    teensy_BNO055_DW.obj_l.matlabCodegenIsDeleted = true;
    if ((teensy_BNO055_DW.obj_l.isInitialized == 1) &&
        teensy_BNO055_DW.obj_l.isSetupComplete) {
      teensy_BNO055_DW.obj_l.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);
      MW_PWM_SetDutyCycle(teensy_BNO055_DW.obj_l.PWMDriverObj.MW_PWM_HANDLE, 0.0);
      teensy_BNO055_DW.obj_l.PWMDriverObj.MW_PWM_HANDLE = MW_PWM_GetHandle(13U);
      MW_PWM_Close(teensy_BNO055_DW.obj_l.PWMDriverObj.MW_PWM_HANDLE);
    }
  }

  /* End of Terminate for MATLABSystem: '<Root>/PWM' */

  /* Terminate for Atomic SubSystem: '<Root>/BNO055 IMU Sensor' */
  /* Terminate for MATLABSystem: '<S1>/Base sensor block' */
  if (!teensy_BNO055_DW.obj.matlabCodegenIsDeleted) {
    teensy_BNO055_DW.obj.matlabCodegenIsDeleted = true;
    if ((teensy_BNO055_DW.obj.isInitialized == 1) &&
        teensy_BNO055_DW.obj.isSetupComplete) {
      MW_I2C_Close(teensy_BNO055_DW.obj.i2cObj.I2CDriverObj.MW_I2C_HANDLE);
    }
  }

  if (!teensy_BNO055_DW.obj.i2cObj.matlabCodegenIsDeleted) {
    teensy_BNO055_DW.obj.i2cObj.matlabCodegenIsDeleted = true;
    if (teensy_BNO055_DW.obj.i2cObj.isInitialized == 1) {
      teensy_BNO055_DW.obj.i2cObj.isInitialized = 2;
    }
  }

  /* End of Terminate for MATLABSystem: '<S1>/Base sensor block' */
  /* End of Terminate for SubSystem: '<Root>/BNO055 IMU Sensor' */
}

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
