/*
 * Academic License - for use in teaching, academic research, and meeting
 * course requirements at degree granting institutions only.  Not for
 * government, commercial, or other organizational use.
 *
 * File: teensy_BNO055_types.h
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

#ifndef teensy_BNO055_types_h_
#define teensy_BNO055_types_h_
#include "MW_SVD.h"
#include "rtwtypes.h"

/* Custom Type definition for MATLABSystem: '<Root>/PWM' */
#include "MW_SVD.h"
#ifndef struct_tag_BczSCX0m9Gp7rApo3jZAxG
#define struct_tag_BczSCX0m9Gp7rApo3jZAxG

struct tag_BczSCX0m9Gp7rApo3jZAxG
{
  MW_Handle_Type MW_I2C_HANDLE;
};

#endif                                 /* struct_tag_BczSCX0m9Gp7rApo3jZAxG */

#ifndef typedef_c_arduinodriver_ArduinoI2C_te_T
#define typedef_c_arduinodriver_ArduinoI2C_te_T

typedef struct tag_BczSCX0m9Gp7rApo3jZAxG c_arduinodriver_ArduinoI2C_te_T;

#endif                             /* typedef_c_arduinodriver_ArduinoI2C_te_T */

#ifndef struct_tag_zBM0QIfHHyCjZ4olmQoPBF
#define struct_tag_zBM0QIfHHyCjZ4olmQoPBF

struct tag_zBM0QIfHHyCjZ4olmQoPBF
{
  boolean_T matlabCodegenIsDeleted;
  int32_T isInitialized;
  c_arduinodriver_ArduinoI2C_te_T I2CDriverObj;
  uint32_T BusSpeed;
  real_T DefaultMaximumBusSpeedInHz;
};

#endif                                 /* struct_tag_zBM0QIfHHyCjZ4olmQoPBF */

#ifndef typedef_e_codertarget_arduinobase_int_T
#define typedef_e_codertarget_arduinobase_int_T

typedef struct tag_zBM0QIfHHyCjZ4olmQoPBF e_codertarget_arduinobase_int_T;

#endif                             /* typedef_e_codertarget_arduinobase_int_T */

#ifndef struct_tag_hYXSWDprcPOyTNwvbeF2YD
#define struct_tag_hYXSWDprcPOyTNwvbeF2YD

struct tag_hYXSWDprcPOyTNwvbeF2YD
{
  boolean_T matlabCodegenIsDeleted;
  int32_T isInitialized;
  boolean_T isSetupComplete;
  boolean_T IsFirstStep;
  boolean_T isBNOcorrect;
  e_codertarget_arduinobase_int_T i2cObj;
};

#endif                                 /* struct_tag_hYXSWDprcPOyTNwvbeF2YD */

#ifndef typedef_codertarget_arduinobase_inter_T
#define typedef_codertarget_arduinobase_inter_T

typedef struct tag_hYXSWDprcPOyTNwvbeF2YD codertarget_arduinobase_inter_T;

#endif                             /* typedef_codertarget_arduinobase_inter_T */

#ifndef struct_tag_7VFuPw0vSNrn5pRgG8Mc4C
#define struct_tag_7VFuPw0vSNrn5pRgG8Mc4C

struct tag_7VFuPw0vSNrn5pRgG8Mc4C
{
  MW_Handle_Type MW_PWM_HANDLE;
};

#endif                                 /* struct_tag_7VFuPw0vSNrn5pRgG8Mc4C */

#ifndef typedef_e_matlabshared_ioclient_perip_T
#define typedef_e_matlabshared_ioclient_perip_T

typedef struct tag_7VFuPw0vSNrn5pRgG8Mc4C e_matlabshared_ioclient_perip_T;

#endif                             /* typedef_e_matlabshared_ioclient_perip_T */

#ifndef struct_tag_RWocY1aAVmuibq0rYX5t0G
#define struct_tag_RWocY1aAVmuibq0rYX5t0G

struct tag_RWocY1aAVmuibq0rYX5t0G
{
  boolean_T matlabCodegenIsDeleted;
  int32_T isInitialized;
  boolean_T isSetupComplete;
  e_matlabshared_ioclient_perip_T PWMDriverObj;
};

#endif                                 /* struct_tag_RWocY1aAVmuibq0rYX5t0G */

#ifndef typedef_codertarget_arduinobase_int_p_T
#define typedef_codertarget_arduinobase_int_p_T

typedef struct tag_RWocY1aAVmuibq0rYX5t0G codertarget_arduinobase_int_p_T;

#endif                             /* typedef_codertarget_arduinobase_int_p_T */

/* Parameters (default storage) */
typedef struct P_teensy_BNO055_T_ P_teensy_BNO055_T;

/* Forward declaration for rtModel */
typedef struct tag_RTM_teensy_BNO055_T RT_MODEL_teensy_BNO055_T;

#endif                                 /* teensy_BNO055_types_h_ */

/*
 * File trailer for generated code.
 *
 * [EOF]
 */
