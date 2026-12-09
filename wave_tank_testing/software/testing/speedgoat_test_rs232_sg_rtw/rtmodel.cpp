/*
 *  rtmodel.cpp:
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

#include "rtmodel.h"

/* Use this function only if you need to maintain compatibility with an existing static main program. */
void speedgoat_test_rs232_step(int_T tid)
{
  switch (tid) {
   case 0 :
    speedgoat_test_rs232_step0();
    break;

   case 1 :
    speedgoat_test_rs232_step1();
    break;

   default :
    /* do nothing */
    break;
  }
}
