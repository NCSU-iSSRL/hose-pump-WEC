/*
 * speedgoat_test_rs232_private.h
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

#ifndef speedgoat_test_rs232_private_h_
#define speedgoat_test_rs232_private_h_
#include "rtwtypes.h"
#include "multiword_types.h"
#include "speedgoat_test_rs232_types.h"
#include "speedgoat_test_rs232.h"

/* Private macros used by the generated code to access rtModel */
#ifndef rtmSetTFinal
#define rtmSetTFinal(rtm, val)         ((rtm)->Timing.tFinal = (val))
#endif

#ifndef rtmSetTPtr
#define rtmSetTPtr(rtm, val)           ((rtm)->Timing.t = (val))
#endif

extern void* slrtRegisterSignalToLoggingService(uintptr_t sigAddr);
extern "C" void sg_serial_onboard_setup_s(SimStruct *rts);
extern "C" void sg_serial_onboard_write_s(SimStruct *rts);

#endif                                 /* speedgoat_test_rs232_private_h_ */
