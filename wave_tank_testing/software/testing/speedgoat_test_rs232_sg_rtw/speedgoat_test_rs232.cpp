/*
 * speedgoat_test_rs232.cpp
 *
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * Code generation for model "speedgoat_test_rs232".
 *
 * Model version              : 1.14
 * Simulink Coder version : 24.2 (R2024b) 21-Jun-2024
 * C++ source code generated on : Wed May 14 15:00:45 2025
 *
 * Target selection: speedgoat.tlc
 * Note: GRT includes extra infrastructure and instrumentation for prototyping
 * Embedded hardware selection: Intel->x86-64 (Linux 64)
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "speedgoat_test_rs232.h"
#include "speedgoat_test_rs232_cal.h"
#include "rtwtypes.h"
#include "speedgoat_test_rs232_private.h"
#include <cstring>

extern "C"
{

#include "rt_nonfinite.h"

}

/* Block signals (default storage) */
B_speedgoat_test_rs232_T speedgoat_test_rs232_B;

/* Block states (default storage) */
DW_speedgoat_test_rs232_T speedgoat_test_rs232_DW;

/* Real-time model */
RT_MODEL_speedgoat_test_rs232_T speedgoat_test_rs232_M_ =
  RT_MODEL_speedgoat_test_rs232_T();
RT_MODEL_speedgoat_test_rs232_T *const speedgoat_test_rs232_M =
  &speedgoat_test_rs232_M_;

/* Model step function for TID0 */
void speedgoat_test_rs232_step0(void)  /* Sample time: [0.01s, 0.0s] */
{
  /* Update absolute time */
  /* The "clockTick0" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick0"
   * and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
   * overflow during the application lifespan selected.
   * Timer of this task consists of two 32 bit unsigned integers.
   * The two integers represent the low bits Timing.clockTick0 and the high bits
   * Timing.clockTickH0. When the low bit overflows to 0, the high bits increment.
   */
  if (!(++speedgoat_test_rs232_M->Timing.clockTick0)) {
    ++speedgoat_test_rs232_M->Timing.clockTickH0;
  }

  speedgoat_test_rs232_M->Timing.t[0] =
    speedgoat_test_rs232_M->Timing.clockTick0 *
    speedgoat_test_rs232_M->Timing.stepSize0 +
    speedgoat_test_rs232_M->Timing.clockTickH0 *
    speedgoat_test_rs232_M->Timing.stepSize0 * 4294967296.0;
}

/* Model step function for TID1 */
void speedgoat_test_rs232_step1(void)  /* Sample time: [1.0s, 0.0s] */
{
  int32_T i;
  uint8_T Constant1;

  /* S-Function (sg_serial_onboard_setup_s): '<Root>/Onboard Serial Setup' */

  /* Level2 S-Function Block: '<Root>/Onboard Serial Setup' (sg_serial_onboard_setup_s) */
  {
    SimStruct *rts = speedgoat_test_rs232_M->childSfunctions[0];
    sfcnOutputs(rts,1);
  }

  /* Constant: '<Root>/Constant' */
  speedgoat_test_rs232_B.Constant = speedgoat_test_rs232_cal->Constant_Value;

  /* UnitDelay: '<S1>/Output' */
  speedgoat_test_rs232_B.Output = speedgoat_test_rs232_DW.Output_DSTATE;

  /* Sum: '<Root>/Add' incorporates:
   *  Constant: '<Root>/Constant2'
   */
  speedgoat_test_rs232_B.Add = static_cast<uint8_T>
    (speedgoat_test_rs232_cal->Constant2_Value + speedgoat_test_rs232_B.Output);

  /* SignalConversion generated from: '<Root>/Onboard Serial Write' incorporates:
   *  Constant: '<Root>/Constant1'
   */
  speedgoat_test_rs232_B.TmpSignalConversionAtOnboardSer[0] =
    speedgoat_test_rs232_B.Add;
  for (i = 0; i < 63; i++) {
    Constant1 = speedgoat_test_rs232_cal->Constant1_Value[i];
    speedgoat_test_rs232_B.Constant1[i] = Constant1;
    speedgoat_test_rs232_B.TmpSignalConversionAtOnboardSer[i + 1] = Constant1;
  }

  /* End of SignalConversion generated from: '<Root>/Onboard Serial Write' */

  /* S-Function (sg_serial_onboard_write_s): '<Root>/Onboard Serial Write' */

  /* Level2 S-Function Block: '<Root>/Onboard Serial Write' (sg_serial_onboard_write_s) */
  {
    SimStruct *rts = speedgoat_test_rs232_M->childSfunctions[1];
    sfcnOutputs(rts,1);
  }

  /* Sum: '<S2>/FixPt Sum1' incorporates:
   *  Constant: '<S2>/FixPt Constant'
   */
  speedgoat_test_rs232_B.FixPtSum1 = static_cast<uint8_T>
    (speedgoat_test_rs232_B.Output +
     speedgoat_test_rs232_cal->FixPtConstant_Value);

  /* Switch: '<S3>/FixPt Switch' */
  if (speedgoat_test_rs232_B.FixPtSum1 >
      speedgoat_test_rs232_cal->WrapToZero_Threshold) {
    /* Switch: '<S3>/FixPt Switch' incorporates:
     *  Constant: '<S3>/Constant'
     */
    speedgoat_test_rs232_B.FixPtSwitch =
      speedgoat_test_rs232_cal->Constant_Value_g;
  } else {
    /* Switch: '<S3>/FixPt Switch' */
    speedgoat_test_rs232_B.FixPtSwitch = speedgoat_test_rs232_B.FixPtSum1;
  }

  /* End of Switch: '<S3>/FixPt Switch' */

  /* Update for UnitDelay: '<S1>/Output' */
  speedgoat_test_rs232_DW.Output_DSTATE = speedgoat_test_rs232_B.FixPtSwitch;

  /* Update absolute time */
  /* The "clockTick1" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick1"
   * and "Timing.stepSize1". Size of "clockTick1" ensures timer will not
   * overflow during the application lifespan selected.
   * Timer of this task consists of two 32 bit unsigned integers.
   * The two integers represent the low bits Timing.clockTick1 and the high bits
   * Timing.clockTickH1. When the low bit overflows to 0, the high bits increment.
   */
  if (!(++speedgoat_test_rs232_M->Timing.clockTick1)) {
    ++speedgoat_test_rs232_M->Timing.clockTickH1;
  }

  speedgoat_test_rs232_M->Timing.t[1] =
    speedgoat_test_rs232_M->Timing.clockTick1 *
    speedgoat_test_rs232_M->Timing.stepSize1 +
    speedgoat_test_rs232_M->Timing.clockTickH1 *
    speedgoat_test_rs232_M->Timing.stepSize1 * 4294967296.0;
}

/* Model initialize function */
void speedgoat_test_rs232_initialize(void)
{
  /* Registration code */

  /* initialize non-finites */
  rt_InitInfAndNaN(sizeof(real_T));

  /* Set task counter limit used by the static main program */
  (speedgoat_test_rs232_M)->Timing.TaskCounters.cLimit[0] = 1;
  (speedgoat_test_rs232_M)->Timing.TaskCounters.cLimit[1] = 100;
  rtsiSetSolverName(&speedgoat_test_rs232_M->solverInfo,"FixedStepDiscrete");
  speedgoat_test_rs232_M->solverInfoPtr = (&speedgoat_test_rs232_M->solverInfo);

  /* Initialize timing info */
  {
    int_T *mdlTsMap = speedgoat_test_rs232_M->Timing.sampleTimeTaskIDArray;
    mdlTsMap[0] = 0;
    mdlTsMap[1] = 1;
    speedgoat_test_rs232_M->Timing.sampleTimeTaskIDPtr = (&mdlTsMap[0]);
    speedgoat_test_rs232_M->Timing.sampleTimes =
      (&speedgoat_test_rs232_M->Timing.sampleTimesArray[0]);
    speedgoat_test_rs232_M->Timing.offsetTimes =
      (&speedgoat_test_rs232_M->Timing.offsetTimesArray[0]);

    /* task periods */
    speedgoat_test_rs232_M->Timing.sampleTimes[0] = (0.01);
    speedgoat_test_rs232_M->Timing.sampleTimes[1] = (1.0);

    /* task offsets */
    speedgoat_test_rs232_M->Timing.offsetTimes[0] = (0.0);
    speedgoat_test_rs232_M->Timing.offsetTimes[1] = (0.0);
  }

  rtmSetTPtr(speedgoat_test_rs232_M, &speedgoat_test_rs232_M->Timing.tArray[0]);

  {
    int_T *mdlSampleHits = speedgoat_test_rs232_M->Timing.sampleHitArray;
    int_T *mdlPerTaskSampleHits =
      speedgoat_test_rs232_M->Timing.perTaskSampleHitsArray;
    speedgoat_test_rs232_M->Timing.perTaskSampleHits = (&mdlPerTaskSampleHits[0]);
    mdlSampleHits[0] = 1;
    speedgoat_test_rs232_M->Timing.sampleHits = (&mdlSampleHits[0]);
  }

  rtmSetTFinal(speedgoat_test_rs232_M, -1);
  speedgoat_test_rs232_M->Timing.stepSize0 = 0.01;
  speedgoat_test_rs232_M->Timing.stepSize1 = 1.0;
  speedgoat_test_rs232_M->solverInfoPtr = (&speedgoat_test_rs232_M->solverInfo);
  speedgoat_test_rs232_M->Timing.stepSize = (0.01);
  rtsiSetFixedStepSize(&speedgoat_test_rs232_M->solverInfo, 0.01);
  rtsiSetSolverMode(&speedgoat_test_rs232_M->solverInfo,
                    SOLVER_MODE_MULTITASKING);

  /* block I/O */
  (void) std::memset((static_cast<void *>(&speedgoat_test_rs232_B)), 0,
                     sizeof(B_speedgoat_test_rs232_T));

  /* states (dwork) */
  (void) std::memset(static_cast<void *>(&speedgoat_test_rs232_DW), 0,
                     sizeof(DW_speedgoat_test_rs232_T));

  /* child S-Function registration */
  {
    RTWSfcnInfo *sfcnInfo = &speedgoat_test_rs232_M->NonInlinedSFcns.sfcnInfo;
    speedgoat_test_rs232_M->sfcnInfo = (sfcnInfo);
    rtssSetErrorStatusPtr(sfcnInfo, (&rtmGetErrorStatus(speedgoat_test_rs232_M)));
    speedgoat_test_rs232_M->Sizes.numSampTimes = (2);
    rtssSetNumRootSampTimesPtr(sfcnInfo,
      &speedgoat_test_rs232_M->Sizes.numSampTimes);
    speedgoat_test_rs232_M->NonInlinedSFcns.taskTimePtrs[0] = (&rtmGetTPtr
      (speedgoat_test_rs232_M)[0]);
    speedgoat_test_rs232_M->NonInlinedSFcns.taskTimePtrs[1] = (&rtmGetTPtr
      (speedgoat_test_rs232_M)[1]);
    rtssSetTPtrPtr(sfcnInfo,speedgoat_test_rs232_M->NonInlinedSFcns.taskTimePtrs);
    rtssSetTStartPtr(sfcnInfo, &rtmGetTStart(speedgoat_test_rs232_M));
    rtssSetTFinalPtr(sfcnInfo, &rtmGetTFinal(speedgoat_test_rs232_M));
    rtssSetTimeOfLastOutputPtr(sfcnInfo, &rtmGetTimeOfLastOutput
      (speedgoat_test_rs232_M));
    rtssSetStepSizePtr(sfcnInfo, &speedgoat_test_rs232_M->Timing.stepSize);
    rtssSetStopRequestedPtr(sfcnInfo, &rtmGetStopRequested
      (speedgoat_test_rs232_M));
    rtssSetDerivCacheNeedsResetPtr(sfcnInfo,
      &speedgoat_test_rs232_M->derivCacheNeedsReset);
    rtssSetZCCacheNeedsResetPtr(sfcnInfo,
      &speedgoat_test_rs232_M->zCCacheNeedsReset);
    rtssSetContTimeOutputInconsistentWithStateAtMajorStepPtr(sfcnInfo,
      &speedgoat_test_rs232_M->CTOutputIncnstWithState);
    rtssSetSampleHitsPtr(sfcnInfo, &speedgoat_test_rs232_M->Timing.sampleHits);
    rtssSetPerTaskSampleHitsPtr(sfcnInfo,
      &speedgoat_test_rs232_M->Timing.perTaskSampleHits);
    rtssSetSimModePtr(sfcnInfo, &speedgoat_test_rs232_M->simMode);
    rtssSetSolverInfoPtr(sfcnInfo, &speedgoat_test_rs232_M->solverInfoPtr);
  }

  speedgoat_test_rs232_M->Sizes.numSFcns = (2);

  /* register each child */
  {
    (void) std::memset(static_cast<void *>
                       (&speedgoat_test_rs232_M->
                        NonInlinedSFcns.childSFunctions[0]), 0,
                       2*sizeof(SimStruct));
    speedgoat_test_rs232_M->childSfunctions =
      (&speedgoat_test_rs232_M->NonInlinedSFcns.childSFunctionPtrs[0]);
    speedgoat_test_rs232_M->childSfunctions[0] =
      (&speedgoat_test_rs232_M->NonInlinedSFcns.childSFunctions[0]);
    speedgoat_test_rs232_M->childSfunctions[1] =
      (&speedgoat_test_rs232_M->NonInlinedSFcns.childSFunctions[1]);

    /* Level2 S-Function Block: speedgoat_test_rs232/<Root>/Onboard Serial Setup (sg_serial_onboard_setup_s) */
    {
      SimStruct *rts = speedgoat_test_rs232_M->childSfunctions[0];

      /* timing info */
      time_T *sfcnPeriod =
        speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn0.sfcnPeriod;
      time_T *sfcnOffset =
        speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn0.sfcnOffset;
      int_T *sfcnTsMap = speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn0.sfcnTsMap;
      (void) std::memset(static_cast<void*>(sfcnPeriod), 0,
                         sizeof(time_T)*1);
      (void) std::memset(static_cast<void*>(sfcnOffset), 0,
                         sizeof(time_T)*1);
      ssSetSampleTimePtr(rts, &sfcnPeriod[0]);
      ssSetOffsetTimePtr(rts, &sfcnOffset[0]);
      ssSetSampleTimeTaskIDPtr(rts, sfcnTsMap);

      {
        ssSetBlkInfo2Ptr(rts, &speedgoat_test_rs232_M->NonInlinedSFcns.blkInfo2
                         [0]);
      }

      _ssSetBlkInfo2PortInfo2Ptr(rts,
        &speedgoat_test_rs232_M->NonInlinedSFcns.inputOutputPortInfo2[0]);

      /* Set up the mdlInfo pointer */
      ssSetRTWSfcnInfo(rts, speedgoat_test_rs232_M->sfcnInfo);

      /* Allocate memory of model methods 2 */
      {
        ssSetModelMethods2(rts,
                           &speedgoat_test_rs232_M->NonInlinedSFcns.methods2[0]);
      }

      /* Allocate memory of model methods 3 */
      {
        ssSetModelMethods3(rts,
                           &speedgoat_test_rs232_M->NonInlinedSFcns.methods3[0]);
      }

      /* Allocate memory of model methods 4 */
      {
        ssSetModelMethods4(rts,
                           &speedgoat_test_rs232_M->NonInlinedSFcns.methods4[0]);
      }

      /* Allocate memory for states auxilliary information */
      {
        ssSetStatesInfo2(rts,
                         &speedgoat_test_rs232_M->NonInlinedSFcns.statesInfo2[0]);
        ssSetPeriodicStatesInfo(rts,
          &speedgoat_test_rs232_M->NonInlinedSFcns.periodicStatesInfo[0]);
      }

      /* path info */
      ssSetModelName(rts, "Onboard Serial Setup");
      ssSetPath(rts, "speedgoat_test_rs232/Onboard Serial Setup");
      ssSetRTModel(rts,speedgoat_test_rs232_M);
      ssSetParentSS(rts, (NULL));
      ssSetRootSS(rts, rts);
      ssSetVersion(rts, SIMSTRUCT_VERSION_LEVEL2);

      /* parameters */
      {
        mxArray **sfcnParams = (mxArray **)
          &speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn0.params;
        ssSetSFcnParamsCount(rts, 8);
        ssSetSFcnParamsPtr(rts, &sfcnParams[0]);
        ssSetSFcnParam(rts, 0, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialSetup_P1_Size);
        ssSetSFcnParam(rts, 1, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialSetup_P2_Size);
        ssSetSFcnParam(rts, 2, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialSetup_P3_Size);
        ssSetSFcnParam(rts, 3, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialSetup_P4_Size);
        ssSetSFcnParam(rts, 4, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialSetup_P5_Size);
        ssSetSFcnParam(rts, 5, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialSetup_P6_Size);
        ssSetSFcnParam(rts, 6, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialSetup_P7_Size);
        ssSetSFcnParam(rts, 7, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialSetup_P8_Size);
      }

      /* registration */
      sg_serial_onboard_setup_s(rts);
      sfcnInitializeSizes(rts);
      sfcnInitializeSampleTimes(rts);

      /* adjust sample time */
      ssSetSampleTime(rts, 0, 1.0);
      ssSetOffsetTime(rts, 0, 0.0);
      sfcnTsMap[0] = 1;

      /* set compiled values of dynamic vector attributes */
      ssSetNumNonsampledZCsAsInt(rts, 0);

      /* Update connectivity flags for each port */
      /* Update the BufferDstPort flags for each input port */
    }

    /* Level2 S-Function Block: speedgoat_test_rs232/<Root>/Onboard Serial Write (sg_serial_onboard_write_s) */
    {
      SimStruct *rts = speedgoat_test_rs232_M->childSfunctions[1];

      /* timing info */
      time_T *sfcnPeriod =
        speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn1.sfcnPeriod;
      time_T *sfcnOffset =
        speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn1.sfcnOffset;
      int_T *sfcnTsMap = speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn1.sfcnTsMap;
      (void) std::memset(static_cast<void*>(sfcnPeriod), 0,
                         sizeof(time_T)*1);
      (void) std::memset(static_cast<void*>(sfcnOffset), 0,
                         sizeof(time_T)*1);
      ssSetSampleTimePtr(rts, &sfcnPeriod[0]);
      ssSetOffsetTimePtr(rts, &sfcnOffset[0]);
      ssSetSampleTimeTaskIDPtr(rts, sfcnTsMap);

      {
        ssSetBlkInfo2Ptr(rts, &speedgoat_test_rs232_M->NonInlinedSFcns.blkInfo2
                         [1]);
      }

      _ssSetBlkInfo2PortInfo2Ptr(rts,
        &speedgoat_test_rs232_M->NonInlinedSFcns.inputOutputPortInfo2[1]);

      /* Set up the mdlInfo pointer */
      ssSetRTWSfcnInfo(rts, speedgoat_test_rs232_M->sfcnInfo);

      /* Allocate memory of model methods 2 */
      {
        ssSetModelMethods2(rts,
                           &speedgoat_test_rs232_M->NonInlinedSFcns.methods2[1]);
      }

      /* Allocate memory of model methods 3 */
      {
        ssSetModelMethods3(rts,
                           &speedgoat_test_rs232_M->NonInlinedSFcns.methods3[1]);
      }

      /* Allocate memory of model methods 4 */
      {
        ssSetModelMethods4(rts,
                           &speedgoat_test_rs232_M->NonInlinedSFcns.methods4[1]);
      }

      /* Allocate memory for states auxilliary information */
      {
        ssSetStatesInfo2(rts,
                         &speedgoat_test_rs232_M->NonInlinedSFcns.statesInfo2[1]);
        ssSetPeriodicStatesInfo(rts,
          &speedgoat_test_rs232_M->NonInlinedSFcns.periodicStatesInfo[1]);
      }

      /* inputs */
      {
        _ssSetNumInputPorts(rts, 2);
        ssSetPortInfoForInputs(rts,
          &speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn1.inputPortInfo[0]);
        ssSetPortInfoForInputs(rts,
          &speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn1.inputPortInfo[0]);
        _ssSetPortInfo2ForInputUnits(rts,
          &speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn1.inputPortUnits[0]);
        ssSetInputPortUnit(rts, 0, 0);
        ssSetInputPortUnit(rts, 1, 0);
        _ssSetPortInfo2ForInputCoSimAttribute(rts,
          &speedgoat_test_rs232_M->
          NonInlinedSFcns.Sfcn1.inputPortCoSimAttribute[0]);
        ssSetInputPortIsContinuousQuantity(rts, 0, 0);
        ssSetInputPortIsContinuousQuantity(rts, 1, 0);

        /* port 0 */
        {
          ssSetInputPortRequiredContiguous(rts, 0, 1);
          ssSetInputPortSignal(rts, 0, &speedgoat_test_rs232_B.Constant);
          _ssSetInputPortNumDimensions(rts, 0, 1);
          ssSetInputPortWidthAsInt(rts, 0, 1);
        }

        /* port 1 */
        {
          ssSetInputPortRequiredContiguous(rts, 1, 1);
          ssSetInputPortSignal(rts, 1,
                               speedgoat_test_rs232_B.TmpSignalConversionAtOnboardSer);
          _ssSetInputPortNumDimensions(rts, 1, 1);
          ssSetInputPortWidthAsInt(rts, 1, 64);
        }
      }

      /* path info */
      ssSetModelName(rts, "Onboard Serial Write");
      ssSetPath(rts, "speedgoat_test_rs232/Onboard Serial Write");
      ssSetRTModel(rts,speedgoat_test_rs232_M);
      ssSetParentSS(rts, (NULL));
      ssSetRootSS(rts, rts);
      ssSetVersion(rts, SIMSTRUCT_VERSION_LEVEL2);

      /* parameters */
      {
        mxArray **sfcnParams = (mxArray **)
          &speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn1.params;
        ssSetSFcnParamsCount(rts, 5);
        ssSetSFcnParamsPtr(rts, &sfcnParams[0]);
        ssSetSFcnParam(rts, 0, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialWrite_P1_Size);
        ssSetSFcnParam(rts, 1, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialWrite_P2_Size);
        ssSetSFcnParam(rts, 2, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialWrite_P3_Size);
        ssSetSFcnParam(rts, 3, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialWrite_P4_Size);
        ssSetSFcnParam(rts, 4, (mxArray*)
                       speedgoat_test_rs232_cal->OnboardSerialWrite_P5_Size);
      }

      /* registration */
      sg_serial_onboard_write_s(rts);
      sfcnInitializeSizes(rts);
      sfcnInitializeSampleTimes(rts);

      /* adjust sample time */
      ssSetSampleTime(rts, 0, 1.0);
      ssSetOffsetTime(rts, 0, 0.0);
      sfcnTsMap[0] = 1;

      /* set compiled values of dynamic vector attributes */
      ssSetNumNonsampledZCsAsInt(rts, 0);

      /* Update connectivity flags for each port */
      _ssSetInputPortConnected(rts, 0, 1);
      _ssSetInputPortConnected(rts, 1, 1);

      /* Update the BufferDstPort flags for each input port */
      ssSetInputPortBufferDstPort(rts, 0, -1);
      ssSetInputPortBufferDstPort(rts, 1, -1);
    }
  }

  /* Start for S-Function (sg_serial_onboard_setup_s): '<Root>/Onboard Serial Setup' */
  /* Level2 S-Function Block: '<Root>/Onboard Serial Setup' (sg_serial_onboard_setup_s) */
  {
    SimStruct *rts = speedgoat_test_rs232_M->childSfunctions[0];
    sfcnStart(rts);
    if (ssGetErrorStatus(rts) != (NULL))
      return;
  }

  /* Start for Constant: '<Root>/Constant' */
  speedgoat_test_rs232_B.Constant = speedgoat_test_rs232_cal->Constant_Value;

  /* Start for S-Function (sg_serial_onboard_write_s): '<Root>/Onboard Serial Write' */
  /* Level2 S-Function Block: '<Root>/Onboard Serial Write' (sg_serial_onboard_write_s) */
  {
    SimStruct *rts = speedgoat_test_rs232_M->childSfunctions[1];
    sfcnStart(rts);
    if (ssGetErrorStatus(rts) != (NULL))
      return;
  }

  /* InitializeConditions for UnitDelay: '<S1>/Output' */
  speedgoat_test_rs232_DW.Output_DSTATE =
    speedgoat_test_rs232_cal->Output_InitialCondition;
}

/* Model terminate function */
void speedgoat_test_rs232_terminate(void)
{
  /* Terminate for S-Function (sg_serial_onboard_setup_s): '<Root>/Onboard Serial Setup' */
  /* Level2 S-Function Block: '<Root>/Onboard Serial Setup' (sg_serial_onboard_setup_s) */
  {
    SimStruct *rts = speedgoat_test_rs232_M->childSfunctions[0];
    sfcnTerminate(rts);
  }

  /* Terminate for S-Function (sg_serial_onboard_write_s): '<Root>/Onboard Serial Write' */
  /* Level2 S-Function Block: '<Root>/Onboard Serial Write' (sg_serial_onboard_write_s) */
  {
    SimStruct *rts = speedgoat_test_rs232_M->childSfunctions[1];
    sfcnTerminate(rts);
  }
}
