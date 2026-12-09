
/*
 * Include Files
 *
 */
#if defined(MATLAB_MEX_FILE)
#include "tmwtypes.h"
#include "simstruc_types.h"
#else
#define SIMPLIFIED_RTWTYPES_COMPATIBILITY
#include "rtwtypes.h"
#undef SIMPLIFIED_RTWTYPES_COMPATIBILITY
#endif



/* %%%-SFUNWIZ_wrapper_includes_Changes_BEGIN --- EDIT HERE TO _END */
# ifndef MATLAB_MEX_FILE
# include <Arduino.h>
float r11,r12,r13,r21,r22,r23,r31,r32,r33;
float alfa, beta, gamma2;

# endif
/* %%%-SFUNWIZ_wrapper_includes_Changes_END --- EDIT HERE TO _BEGIN */
#define u_width 3
#define y_width 3
#define y_1_width 3
#define y_2_width 3

/*
 * Create external references here.  
 *
 */
/* %%%-SFUNWIZ_wrapper_externs_Changes_BEGIN --- EDIT HERE TO _END */
/* extern double func(double a); */
/* %%%-SFUNWIZ_wrapper_externs_Changes_END --- EDIT HERE TO _BEGIN */

/*
 * Output function
 *
 */
void CalcRotationMatrix_Outputs_wrapper(const real_T *angles,
			real_T *out,
			real_T *out1,
			real_T *out2,
			const real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_BEGIN --- EDIT HERE TO _END */
# ifndef MATLAB_MEX_FILE
alfa = angles[0];
beta = angles[1];
gamma2= angles[2];

r11 = cos(gamma2)*cos(beta); 
r12 = cos(gamma2)*sin(beta)*sin(alfa)-sin(gamma2)*cos(alfa);
r13 = cos(gamma2)*sin(beta)*cos(alfa)+sin(gamma2)*sin(alfa);
r21 = sin(gamma2)*cos(beta);
r22 = sin(gamma2)*sin(beta)*sin(alfa)+cos(gamma2)*cos(alfa);
r23 = sin(gamma2)*sin(beta)*cos(alfa)-cos(gamma2)*sin(alfa);
r31 = -sin(beta);
r32 = cos(beta)*sin(alfa);
r33 = cos(beta)*cos(alfa);

out[0]=r11;
out[1]=r21;
out[2]=r31;
out1[0]=r12;
out1[1]=r22;
out1[2]=r32;
out2[0]=r13;
out2[1]=r23;
out2[2]=r33;

#endif
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_END --- EDIT HERE TO _BEGIN */
}

/*
 * Updates function
 *
 */
void CalcRotationMatrix_Update_wrapper(const real_T *angles,
			real_T *out,
			real_T *out1,
			real_T *out2,
			real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Update_Changes_BEGIN --- EDIT HERE TO _END */
/*
 * Code example
 *   xD[0] = u0[0];
 */
/* %%%-SFUNWIZ_wrapper_Update_Changes_END --- EDIT HERE TO _BEGIN */
}

