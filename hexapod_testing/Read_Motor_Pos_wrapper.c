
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
#define X0 A5
#define X1 A4
#define X2 A8
#define X3 A6
#define X4 A9
#define X5 A7

double Xd0,Xd1,Xd2,Xd3,Xd4,Xd5;

# endif
/* %%%-SFUNWIZ_wrapper_includes_Changes_END --- EDIT HERE TO _BEGIN */
#define y_width 6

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
void Read_Motor_Pos_Outputs_wrapper(real_T *Mot_Pos,
			const real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_BEGIN --- EDIT HERE TO _END */

# ifndef MATLAB_MEX_FILE

pinMode(X0, INPUT);
pinMode(X1, INPUT);
pinMode(X2, INPUT);
pinMode(X3, INPUT);
pinMode(X4, INPUT);
pinMode(X5, INPUT);

Xd0=analogRead(X0);
Xd1=analogRead(X1);
Xd2=analogRead(X2);
Xd3=analogRead(X3);
Xd4=analogRead(X4);
Xd5=analogRead(X5);


Mot_Pos[0]=((Xd0-80)/878)*203;
Mot_Pos[1]=((Xd3-87)/877)*203;
Mot_Pos[2]=((Xd2-83)/871)*203;
Mot_Pos[3]=((Xd5-82)/878)*203;
Mot_Pos[4]=((Xd4-83)/877)*203;
Mot_Pos[5]=((Xd1-82)/876)*203;
    
    # endif
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_END --- EDIT HERE TO _BEGIN */
}

/*
 * Updates function
 *
 */
void Read_Motor_Pos_Update_wrapper(real_T *Mot_Pos,
			real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Update_Changes_BEGIN --- EDIT HERE TO _END */

/*
 * Code example
 *   xD[0] = u0[0];
 */
/* %%%-SFUNWIZ_wrapper_Update_Changes_END --- EDIT HERE TO _BEGIN */
}

