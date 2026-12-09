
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
int i,DutyCycleRange=1,IntegralErrorRange=5;
double integralError[6];
float array1[6],array2[6],IntegralError[6],array[6],PWMM[6];
# endif
/* %%%-SFUNWIZ_wrapper_includes_Changes_END --- EDIT HERE TO _BEGIN */
#define u_width 6
#define u_1_width 6
#define u_2_width 1
#define u_3_width 1
#define u_4_width 1
#define u_5_width 1
#define y_width 6
#define y_1_width 6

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
void PI_Control_Outputs_wrapper(const real_T *ActualPos,
			const real_T *SetPos,
			const real_T *ResetIntegrator,
			const real_T *inWorkSpace,
			const real_T *P,
			const real_T *I,
			real_T *PWMOut,
			real_T *Directions,
			const real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_BEGIN --- EDIT HERE TO _END */

# ifndef MATLAB_MEX_FILE
 if (inWorkSpace[0]==0){   
for (i=0;i<6;i++){ 
    if (ResetIntegrator==1){
        IntegralError[i]=0;
    }
    array[i]=SetPos[i]-ActualPos[i];
    array1[i]=array[i]*P[0];
    array[i]=array[i]+integralError[i];
    array2[i]=array[i]*I[0];
    PWMM[i]=array2[i]+array1[i];
    if(5>array[i] && -5<=array[i])
    {integralError[i]=array[i];        
    }else if (array[i]<0)
    { integralError[i]=-5;
    }else{integralError[i]=5;
    }
    if((1>PWMM[i]) && (-1<=PWMM[i]))
    {
        if(PWMM[i]>0){
            Directions[i]=1;
        }else{
            Directions[i]=0;
        }
        //PWMOut[i]=PWM[i];
        PWMOut[i]=abs(PWMM[i])*255*0.95;
    }else if (PWMM[i]<0)
    { PWMOut[i]=255*0.95;
      Directions[i]=0;
    }else{PWMOut[i]=255*0.95;
          Directions[i]=1;
    }
if ((ActualPos[i]<1 && Directions[i]==0) 
    || ( ActualPos[i]>199 && Directions[i]==1)){
        PWMOut[i]=0;}
}}else{
    for (i=0;i<6;i++){ 
        PWMOut[i]=0;
        Directions[i]=0;
    }
}


#endif
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_END --- EDIT HERE TO _BEGIN */
}

/*
 * Updates function
 *
 */
void PI_Control_Update_wrapper(const real_T *ActualPos,
			const real_T *SetPos,
			const real_T *ResetIntegrator,
			const real_T *inWorkSpace,
			const real_T *P,
			const real_T *I,
			real_T *PWMOut,
			real_T *Directions,
			real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Update_Changes_BEGIN --- EDIT HERE TO _END */

/*
 * Code example
 *   xD[0] = u0[0];
 */
/* %%%-SFUNWIZ_wrapper_Update_Changes_END --- EDIT HERE TO _BEGIN */
}

