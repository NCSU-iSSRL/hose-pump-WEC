/*
 * host_computer_rs232_receive.c
 *
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * Code generation for model "host_computer_rs232_receive".
 *
 * Model version              : 1.15
 * Simulink Coder version : 24.2 (R2024b) 21-Jun-2024
 * C source code generated on : Tue May 20 10:38:50 2025
 *
 * Target selection: sldrt.tlc
 * Note: GRT includes extra infrastructure and instrumentation for prototyping
 * Embedded hardware selection: Intel->x86-64 (Linux 64)
 * Code generation objectives: Unspecified
 * Validation result: Not run
 */

#include "host_computer_rs232_receive.h"
#include "host_computer_rs232_receive_private.h"
#include <string.h>
#include "rt_nonfinite.h"
#include "host_computer_rs232_receive_dt.h"

/* list of Simulink Desktop Real-Time timers */
const int SLDRTTimerCount = 1;
const double SLDRTTimers[2] = {
  0.01, 0.0,
};

/* Block signals (default storage) */
B_host_computer_rs232_receive_T host_computer_rs232_receive_B;

/* Block states (default storage) */
DW_host_computer_rs232_receive_T host_computer_rs232_receive_DW;

/* Real-time model */
static RT_MODEL_host_computer_rs232_receive_T host_computer_rs232_receive_M_;
RT_MODEL_host_computer_rs232_receive_T *const host_computer_rs232_receive_M =
  &host_computer_rs232_receive_M_;

/* Model output function */
void host_computer_rs232_receive_output(void)
{
  /* S-Function (slserialread): '<Root>/Legacy Serial Read' */

  /* Level2 S-Function Block: '<Root>/Legacy Serial Read' (slserialread) */
  {
    SimStruct *rts = host_computer_rs232_receive_M->childSfunctions[0];
    sfcnOutputs(rts,0);
  }

  /* ToAsyncQueueBlock generated from: '<Root>/Legacy Serial Read' */
  {
    {
      double time = host_computer_rs232_receive_M->Timing.t[0];
      void *pData = (void *)&host_computer_rs232_receive_B.data[0];
      int32_T size = 64*sizeof(int8_T);
      sendToAsyncQueueTgtAppSvc(296143013U, time, pData, size);
    }
  }
}

/* Model update function */
void host_computer_rs232_receive_update(void)
{
  /* Update absolute time for base rate */
  /* The "clockTick0" counts the number of times the code of this task has
   * been executed. The absolute time is the multiplication of "clockTick0"
   * and "Timing.stepSize0". Size of "clockTick0" ensures timer will not
   * overflow during the application lifespan selected.
   * Timer of this task consists of two 32 bit unsigned integers.
   * The two integers represent the low bits Timing.clockTick0 and the high bits
   * Timing.clockTickH0. When the low bit overflows to 0, the high bits increment.
   */
  if (!(++host_computer_rs232_receive_M->Timing.clockTick0)) {
    ++host_computer_rs232_receive_M->Timing.clockTickH0;
  }

  host_computer_rs232_receive_M->Timing.t[0] =
    host_computer_rs232_receive_M->Timing.clockTick0 *
    host_computer_rs232_receive_M->Timing.stepSize0 +
    host_computer_rs232_receive_M->Timing.clockTickH0 *
    host_computer_rs232_receive_M->Timing.stepSize0 * 4294967296.0;
}

/* Model initialize function */
void host_computer_rs232_receive_initialize(void)
{
  /* Start for S-Function (slserialread): '<Root>/Legacy Serial Read' */
  /* Level2 S-Function Block: '<Root>/Legacy Serial Read' (slserialread) */
  {
    SimStruct *rts = host_computer_rs232_receive_M->childSfunctions[0];
    sfcnStart(rts);
    if (ssGetErrorStatus(rts) != (NULL))
      return;
  }
}

/* Model terminate function */
void host_computer_rs232_receive_terminate(void)
{
  /* Terminate for S-Function (slserialread): '<Root>/Legacy Serial Read' */
  /* Level2 S-Function Block: '<Root>/Legacy Serial Read' (slserialread) */
  {
    SimStruct *rts = host_computer_rs232_receive_M->childSfunctions[0];
    sfcnTerminate(rts);
  }
}

/*========================================================================*
 * Start of Classic call interface                                        *
 *========================================================================*/
void MdlOutputs(int_T tid)
{
  host_computer_rs232_receive_output();
  UNUSED_PARAMETER(tid);
}

void MdlUpdate(int_T tid)
{
  host_computer_rs232_receive_update();
  UNUSED_PARAMETER(tid);
}

void MdlInitializeSizes(void)
{
}

void MdlInitializeSampleTimes(void)
{
}

void MdlInitialize(void)
{
}

void MdlStart(void)
{
  host_computer_rs232_receive_initialize();
}

void MdlTerminate(void)
{
  host_computer_rs232_receive_terminate();
}

/* Registration function */
RT_MODEL_host_computer_rs232_receive_T *host_computer_rs232_receive(void)
{
  /* Registration code */

  /* initialize non-finites */
  rt_InitInfAndNaN(sizeof(real_T));

  /* initialize real-time model */
  (void) memset((void *)host_computer_rs232_receive_M, 0,
                sizeof(RT_MODEL_host_computer_rs232_receive_T));
  rtsiSetSolverName(&host_computer_rs232_receive_M->solverInfo,
                    "FixedStepDiscrete");
  host_computer_rs232_receive_M->solverInfoPtr =
    (&host_computer_rs232_receive_M->solverInfo);

  /* Initialize timing info */
  {
    int_T *mdlTsMap =
      host_computer_rs232_receive_M->Timing.sampleTimeTaskIDArray;
    mdlTsMap[0] = 0;
    host_computer_rs232_receive_M->Timing.sampleTimeTaskIDPtr = (&mdlTsMap[0]);
    host_computer_rs232_receive_M->Timing.sampleTimes =
      (&host_computer_rs232_receive_M->Timing.sampleTimesArray[0]);
    host_computer_rs232_receive_M->Timing.offsetTimes =
      (&host_computer_rs232_receive_M->Timing.offsetTimesArray[0]);

    /* task periods */
    host_computer_rs232_receive_M->Timing.sampleTimes[0] = (0.01);

    /* task offsets */
    host_computer_rs232_receive_M->Timing.offsetTimes[0] = (0.0);
  }

  rtmSetTPtr(host_computer_rs232_receive_M,
             &host_computer_rs232_receive_M->Timing.tArray[0]);

  {
    int_T *mdlSampleHits = host_computer_rs232_receive_M->Timing.sampleHitArray;
    mdlSampleHits[0] = 1;
    host_computer_rs232_receive_M->Timing.sampleHits = (&mdlSampleHits[0]);
  }

  rtmSetTFinal(host_computer_rs232_receive_M, -1);
  host_computer_rs232_receive_M->Timing.stepSize0 = 0.01;

  /* External mode info */
  host_computer_rs232_receive_M->Sizes.checksums[0] = (4280318010U);
  host_computer_rs232_receive_M->Sizes.checksums[1] = (3533115414U);
  host_computer_rs232_receive_M->Sizes.checksums[2] = (3412628638U);
  host_computer_rs232_receive_M->Sizes.checksums[3] = (2248507060U);

  {
    static const sysRanDType rtAlwaysEnabled = SUBSYS_RAN_BC_ENABLE;
    static RTWExtModeInfo rt_ExtModeInfo;
    static const sysRanDType *systemRan[1];
    host_computer_rs232_receive_M->extModeInfo = (&rt_ExtModeInfo);
    rteiSetSubSystemActiveVectorAddresses(&rt_ExtModeInfo, systemRan);
    systemRan[0] = &rtAlwaysEnabled;
    rteiSetModelMappingInfoPtr(host_computer_rs232_receive_M->extModeInfo,
      &host_computer_rs232_receive_M->SpecialInfo.mappingInfo);
    rteiSetChecksumsPtr(host_computer_rs232_receive_M->extModeInfo,
                        host_computer_rs232_receive_M->Sizes.checksums);
    rteiSetTPtr(host_computer_rs232_receive_M->extModeInfo, rtmGetTPtr
                (host_computer_rs232_receive_M));
  }

  host_computer_rs232_receive_M->solverInfoPtr =
    (&host_computer_rs232_receive_M->solverInfo);
  host_computer_rs232_receive_M->Timing.stepSize = (0.01);
  rtsiSetFixedStepSize(&host_computer_rs232_receive_M->solverInfo, 0.01);
  rtsiSetSolverMode(&host_computer_rs232_receive_M->solverInfo,
                    SOLVER_MODE_SINGLETASKING);

  /* block I/O */
  host_computer_rs232_receive_M->blockIO = ((void *)
    &host_computer_rs232_receive_B);
  (void) memset(((void *) &host_computer_rs232_receive_B), 0,
                sizeof(B_host_computer_rs232_receive_T));

  /* parameters */
  host_computer_rs232_receive_M->defaultParam = ((real_T *)
    &host_computer_rs232_receive_P);

  /* states (dwork) */
  host_computer_rs232_receive_M->dwork = ((void *)
    &host_computer_rs232_receive_DW);
  (void) memset((void *)&host_computer_rs232_receive_DW, 0,
                sizeof(DW_host_computer_rs232_receive_T));

  /* data type transition information */
  {
    static DataTypeTransInfo dtInfo;
    (void) memset((char_T *) &dtInfo, 0,
                  sizeof(dtInfo));
    host_computer_rs232_receive_M->SpecialInfo.mappingInfo = (&dtInfo);
    dtInfo.numDataTypes = 23;
    dtInfo.dataTypeSizes = &rtDataTypeSizes[0];
    dtInfo.dataTypeNames = &rtDataTypeNames[0];

    /* Block I/O transition table */
    dtInfo.BTransTable = &rtBTransTable;

    /* Parameters transition table */
    dtInfo.PTransTable = &rtPTransTable;
  }

  /* child S-Function registration */
  {
    RTWSfcnInfo *sfcnInfo =
      &host_computer_rs232_receive_M->NonInlinedSFcns.sfcnInfo;
    host_computer_rs232_receive_M->sfcnInfo = (sfcnInfo);
    rtssSetErrorStatusPtr(sfcnInfo, (&rtmGetErrorStatus
      (host_computer_rs232_receive_M)));
    host_computer_rs232_receive_M->Sizes.numSampTimes = (1);
    rtssSetNumRootSampTimesPtr(sfcnInfo,
      &host_computer_rs232_receive_M->Sizes.numSampTimes);
    host_computer_rs232_receive_M->NonInlinedSFcns.taskTimePtrs[0] =
      (&rtmGetTPtr(host_computer_rs232_receive_M)[0]);
    rtssSetTPtrPtr(sfcnInfo,
                   host_computer_rs232_receive_M->NonInlinedSFcns.taskTimePtrs);
    rtssSetTStartPtr(sfcnInfo, &rtmGetTStart(host_computer_rs232_receive_M));
    rtssSetTFinalPtr(sfcnInfo, &rtmGetTFinal(host_computer_rs232_receive_M));
    rtssSetTimeOfLastOutputPtr(sfcnInfo, &rtmGetTimeOfLastOutput
      (host_computer_rs232_receive_M));
    rtssSetStepSizePtr(sfcnInfo, &host_computer_rs232_receive_M->Timing.stepSize);
    rtssSetStopRequestedPtr(sfcnInfo, &rtmGetStopRequested
      (host_computer_rs232_receive_M));
    rtssSetDerivCacheNeedsResetPtr(sfcnInfo,
      &host_computer_rs232_receive_M->derivCacheNeedsReset);
    rtssSetZCCacheNeedsResetPtr(sfcnInfo,
      &host_computer_rs232_receive_M->zCCacheNeedsReset);
    rtssSetContTimeOutputInconsistentWithStateAtMajorStepPtr(sfcnInfo,
      &host_computer_rs232_receive_M->CTOutputIncnstWithState);
    rtssSetSampleHitsPtr(sfcnInfo,
                         &host_computer_rs232_receive_M->Timing.sampleHits);
    rtssSetPerTaskSampleHitsPtr(sfcnInfo,
      &host_computer_rs232_receive_M->Timing.perTaskSampleHits);
    rtssSetSimModePtr(sfcnInfo, &host_computer_rs232_receive_M->simMode);
    rtssSetSolverInfoPtr(sfcnInfo, &host_computer_rs232_receive_M->solverInfoPtr);
  }

  host_computer_rs232_receive_M->Sizes.numSFcns = (1);

  /* register each child */
  {
    (void) memset((void *)
                  &host_computer_rs232_receive_M->NonInlinedSFcns.childSFunctions
                  [0], 0,
                  1*sizeof(SimStruct));
    host_computer_rs232_receive_M->childSfunctions =
      (&host_computer_rs232_receive_M->NonInlinedSFcns.childSFunctionPtrs[0]);
    host_computer_rs232_receive_M->childSfunctions[0] =
      (&host_computer_rs232_receive_M->NonInlinedSFcns.childSFunctions[0]);

    /* Level2 S-Function Block: host_computer_rs232_receive/<Root>/Legacy Serial Read (slserialread) */
    {
      SimStruct *rts = host_computer_rs232_receive_M->childSfunctions[0];

      /* timing info */
      time_T *sfcnPeriod =
        host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.sfcnPeriod;
      time_T *sfcnOffset =
        host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.sfcnOffset;
      int_T *sfcnTsMap =
        host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.sfcnTsMap;
      (void) memset((void*)sfcnPeriod, 0,
                    sizeof(time_T)*1);
      (void) memset((void*)sfcnOffset, 0,
                    sizeof(time_T)*1);
      ssSetSampleTimePtr(rts, &sfcnPeriod[0]);
      ssSetOffsetTimePtr(rts, &sfcnOffset[0]);
      ssSetSampleTimeTaskIDPtr(rts, sfcnTsMap);

      {
        ssSetBlkInfo2Ptr(rts,
                         &host_computer_rs232_receive_M->NonInlinedSFcns.blkInfo2
                         [0]);
      }

      _ssSetBlkInfo2PortInfo2Ptr(rts,
        &host_computer_rs232_receive_M->NonInlinedSFcns.inputOutputPortInfo2[0]);

      /* Set up the mdlInfo pointer */
      ssSetRTWSfcnInfo(rts, host_computer_rs232_receive_M->sfcnInfo);

      /* Allocate memory of model methods 2 */
      {
        ssSetModelMethods2(rts,
                           &host_computer_rs232_receive_M->NonInlinedSFcns.methods2
                           [0]);
      }

      /* Allocate memory of model methods 3 */
      {
        ssSetModelMethods3(rts,
                           &host_computer_rs232_receive_M->NonInlinedSFcns.methods3
                           [0]);
      }

      /* Allocate memory of model methods 4 */
      {
        ssSetModelMethods4(rts,
                           &host_computer_rs232_receive_M->NonInlinedSFcns.methods4
                           [0]);
      }

      /* Allocate memory for states auxilliary information */
      {
        ssSetStatesInfo2(rts,
                         &host_computer_rs232_receive_M->NonInlinedSFcns.statesInfo2
                         [0]);
        ssSetPeriodicStatesInfo(rts,
          &host_computer_rs232_receive_M->NonInlinedSFcns.periodicStatesInfo[0]);
      }

      /* outputs */
      {
        ssSetPortInfoForOutputs(rts,
          &host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.outputPortInfo[0]);
        ssSetPortInfoForOutputs(rts,
          &host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.outputPortInfo[0]);
        _ssSetNumOutputPorts(rts, 1);
        _ssSetPortInfo2ForOutputUnits(rts,
          &host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.outputPortUnits
          [0]);
        ssSetOutputPortUnit(rts, 0, 0);
        _ssSetPortInfo2ForOutputCoSimAttribute(rts,
          &host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.outputPortCoSimAttribute
          [0]);
        ssSetOutputPortIsContinuousQuantity(rts, 0, 0);

        /* port 0 */
        {
          _ssSetOutputPortNumDimensions(rts, 0, 1);
          ssSetOutputPortWidthAsInt(rts, 0, 64);
          ssSetOutputPortSignal(rts, 0, ((int8_T *)
            host_computer_rs232_receive_B.data));
        }
      }

      /* path info */
      ssSetModelName(rts, "Legacy Serial Read");
      ssSetPath(rts, "host_computer_rs232_receive/Legacy Serial Read");
      ssSetRTModel(rts,host_computer_rs232_receive_M);
      ssSetParentSS(rts, (NULL));
      ssSetRootSS(rts, rts);
      ssSetVersion(rts, SIMSTRUCT_VERSION_LEVEL2);

      /* parameters */
      {
        mxArray **sfcnParams = (mxArray **)
          &host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.params;
        ssSetSFcnParamsCount(rts, 4);
        ssSetSFcnParamsPtr(rts, &sfcnParams[0]);
        ssSetSFcnParam(rts, 0, (mxArray*)
                       host_computer_rs232_receive_P.LegacySerialRead_P1_Size);
        ssSetSFcnParam(rts, 1, (mxArray*)
                       host_computer_rs232_receive_P.LegacySerialRead_P2_Size);
        ssSetSFcnParam(rts, 2, (mxArray*)
                       host_computer_rs232_receive_P.LegacySerialRead_P3_Size);
        ssSetSFcnParam(rts, 3, (mxArray*)
                       host_computer_rs232_receive_P.LegacySerialRead_P4_Size);
      }

      /* work vectors */
      ssSetIWork(rts, (int_T *)
                 &host_computer_rs232_receive_DW.LegacySerialRead_IWORK[0]);
      ssSetPWork(rts, (void **)
                 &host_computer_rs232_receive_DW.LegacySerialRead_PWORK);

      {
        struct _ssDWorkRecord *dWorkRecord = (struct _ssDWorkRecord *)
          &host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.dWork;
        struct _ssDWorkAuxRecord *dWorkAuxRecord = (struct _ssDWorkAuxRecord *)
          &host_computer_rs232_receive_M->NonInlinedSFcns.Sfcn0.dWorkAux;
        ssSetSFcnDWork(rts, dWorkRecord);
        ssSetSFcnDWorkAux(rts, dWorkAuxRecord);
        ssSetNumDWorkAsInt(rts, 2);

        /* IWORK */
        ssSetDWorkWidthAsInt(rts, 0, 2);
        ssSetDWorkDataType(rts, 0,SS_INTEGER);
        ssSetDWorkComplexSignal(rts, 0, 0);
        ssSetDWork(rts, 0,
                   &host_computer_rs232_receive_DW.LegacySerialRead_IWORK[0]);

        /* PWORK */
        ssSetDWorkWidthAsInt(rts, 1, 1);
        ssSetDWorkDataType(rts, 1,SS_POINTER);
        ssSetDWorkComplexSignal(rts, 1, 0);
        ssSetDWork(rts, 1,
                   &host_computer_rs232_receive_DW.LegacySerialRead_PWORK);
      }

      /* registration */
      slserialread(rts);
      sfcnInitializeSizes(rts);
      sfcnInitializeSampleTimes(rts);

      /* adjust sample time */
      ssSetSampleTime(rts, 0, 0.01);
      ssSetOffsetTime(rts, 0, 0.0);
      sfcnTsMap[0] = 0;

      /* set compiled values of dynamic vector attributes */
      ssSetNumNonsampledZCsAsInt(rts, 0);

      /* Update connectivity flags for each port */
      _ssSetOutputPortConnected(rts, 0, 1);
      _ssSetOutputPortBeingMerged(rts, 0, 0);

      /* Update the BufferDstPort flags for each input port */
    }
  }

  /* Initialize Sizes */
  host_computer_rs232_receive_M->Sizes.numContStates = (0);/* Number of continuous states */
  host_computer_rs232_receive_M->Sizes.numY = (0);/* Number of model outputs */
  host_computer_rs232_receive_M->Sizes.numU = (0);/* Number of model inputs */
  host_computer_rs232_receive_M->Sizes.sysDirFeedThru = (0);/* The model is not direct feedthrough */
  host_computer_rs232_receive_M->Sizes.numSampTimes = (1);/* Number of sample times */
  host_computer_rs232_receive_M->Sizes.numBlocks = (2);/* Number of blocks */
  host_computer_rs232_receive_M->Sizes.numBlockIO = (1);/* Number of block outputs */
  host_computer_rs232_receive_M->Sizes.numBlockPrms = (12);/* Sum of parameter "widths" */
  return host_computer_rs232_receive_M;
}

/*========================================================================*
 * End of Classic call interface                                          *
 *========================================================================*/
