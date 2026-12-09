/*
 * host_computer_rs232_receive_data.c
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

/* Block parameters (default storage) */
P_host_computer_rs232_receive_T host_computer_rs232_receive_P = {
  /* Computed Parameter: LegacySerialRead_P1_Size
   * Referenced by: '<Root>/Legacy Serial Read'
   */
  { 1.0, 1.0 },

  /* Expression: port
   * Referenced by: '<Root>/Legacy Serial Read'
   */
  6.0,

  /* Computed Parameter: LegacySerialRead_P2_Size
   * Referenced by: '<Root>/Legacy Serial Read'
   */
  { 1.0, 1.0 },

  /* Expression: count
   * Referenced by: '<Root>/Legacy Serial Read'
   */
  64.0,

  /* Computed Parameter: LegacySerialRead_P3_Size
   * Referenced by: '<Root>/Legacy Serial Read'
   */
  { 1.0, 1.0 },

  /* Expression: dtype
   * Referenced by: '<Root>/Legacy Serial Read'
   */
  5.0,

  /* Computed Parameter: LegacySerialRead_P4_Size
   * Referenced by: '<Root>/Legacy Serial Read'
   */
  { 1.0, 1.0 },

  /* Expression: sampletime
   * Referenced by: '<Root>/Legacy Serial Read'
   */
  0.01
};
