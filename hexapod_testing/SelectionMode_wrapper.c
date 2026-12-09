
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
int r=0,pos_counter,orien_counter;
float pinumber=3.141592;
int counter,counter2;

# endif
/* %%%-SFUNWIZ_wrapper_includes_Changes_END --- EDIT HERE TO _BEGIN */
#define u_width 1
#define u_1_width 1
#define u_2_width 3
#define u_3_width 3
#define u_4_width 1
#define u_5_width 1
#define y_width 3
#define y_1_width 3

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
void SelectionMode_Outputs_wrapper(const real_T *Mode,
			const real_T *CircleMode,
			const real_T *orientation_in,
			const real_T *position_in,
			const real_T *Radius,
			const real_T *Speed,
			real_T *orientation_out,
			real_T *position_out,
			const real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_BEGIN --- EDIT HERE TO _END */
# ifndef MATLAB_MEX_FILE
if (Mode[0]==0)
{
    for (r=0;r<3;r++)
    {
        if (orientation_in[r]>-30 && orientation_in[r]<30)
        {
            orientation_out[r]=orientation_in[r];
        }
        if(r==2)
        {
            if(position_in[r]>500 && position_in[r]<700)
            {
                position_out[r]=position_in[r];
            }    
        }else
        {
            if (position_in[r]>-100 && position_in[r]<100)
            {
                position_out[r]=position_in[r];
            }
        }
    }
}else if (Mode[0]==1)
{
    if (Radius[0]>0 && Radius[0]<30)
    {
        if (Speed[0]!=0)
        {
            if (CircleMode[0]==0)
            {
                counter=counter+1;
                    if (counter==4)
                    {
                        pos_counter=pos_counter+1;
                        counter=0;
                        orientation_out[0]=0;
                        orientation_out[1]=0;
                        orientation_out[2]=0;
                        position_out[1]=cos(((Speed[0]*pos_counter)/180)*pinumber)*Radius[0];
                        position_out[0]=sin(((Speed[0]*pos_counter)/180)*pinumber)*Radius[0];
                        position_out[2]=position_in[2];
                    }
            }else
            {
                counter2=counter2+1;
                if (counter2==4)
                {
                    orien_counter=orien_counter+1;
                    counter2=0;
                    position_out[0]=0;
                    position_out[1]=0;
                    position_out[2]=600;
                    orientation_out[1]=cos(((Speed[0]*orien_counter)/180)*pinumber)*Radius[0];
                    orientation_out[0]=sin(((Speed[0]*orien_counter)/180)*pinumber)*Radius[0];
                    orientation_out[2]=orientation_out[2];
                }
            }
        }
    }
}else if (Mode[0]==2)
{
    if (Speed[0]!=0)
    {
        counter2=counter2+1;
    	if (counter2==4)
        {
        	orien_counter=orien_counter+1;
            counter2=0;
            position_out[0]=0;
            position_out[1]=0;
            position_out[2]=600;
            orientation_out[1]=cos(((50*orien_counter)/180)*pinumber)*5;
            orientation_out[0]=sin(((50*orien_counter)/180)*pinumber)*5;
            orientation_out[2]=orientation_out[2];
        } 
	}
}
#endif
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_END --- EDIT HERE TO _BEGIN */
}

/*
 * Updates function
 *
 */
void SelectionMode_Update_wrapper(const real_T *Mode,
			const real_T *CircleMode,
			const real_T *orientation_in,
			const real_T *position_in,
			const real_T *Radius,
			const real_T *Speed,
			real_T *orientation_out,
			real_T *position_out,
			real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Update_Changes_BEGIN --- EDIT HERE TO _END */
/*
 * Code example
 *   xD[0] = u0[0];
 */
/* %%%-SFUNWIZ_wrapper_Update_Changes_END --- EDIT HERE TO _BEGIN */
}

