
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
int i,b,j,k;
float n=0,m=0,pi=3.141592;
float array[3],array1[3], array2[3], array3[3],normarray[3],bas[3],setpos[6],plat_pos[3];
double base[6],base1[6],base2[6];
double platform[6],platform1[6],platform2[6];
double LegLengths[6]={0,0,0,0,0,0};
double top_offset[3] = {0,0,62};
double base_offset[3] = {0,0,57};
# endif
/* %%%-SFUNWIZ_wrapper_includes_Changes_END --- EDIT HERE TO _BEGIN */
#define u_width 9
#define u_1_width 3
#define u_2_width 4
#define y_width 6
#define y_1_width 1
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
void Stewart_Inverse_Kin_Outputs_wrapper(const real_T *rotationmatrix,
			const real_T *platform_pos,
			const real_T *platform_parameters,
			real_T *Setpoints,
			real_T *outofWorkspace,
			real_T *y0,
			const real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_BEGIN --- EDIT HERE TO _END */

# ifndef MATLAB_MEX_FILE
array2[0] = rotationmatrix[0]*top_offset[0]+rotationmatrix[3]*top_offset[1]+rotationmatrix[6]*top_offset[2];
array2[1] = rotationmatrix[1]*top_offset[0]+rotationmatrix[4]*top_offset[1]+rotationmatrix[7]*top_offset[2];
array2[2] = rotationmatrix[2]*top_offset[0]+rotationmatrix[5]*top_offset[1]+rotationmatrix[8]*top_offset[2];

array3[0]=array2[0]+base_offset[0];
array3[1]=array2[1]+base_offset[1];
array3[2]=array2[2]+base_offset[2];

plat_pos[0]=platform_pos[0]-array3[0];
plat_pos[1]=platform_pos[1]-array3[1];
plat_pos[2]=platform_pos[2]-array3[2];
for (i=0;i<6;i++){
b=i%2;
if (b==0)
{
    n=(60*(i+1))-(platform_parameters[1]/2);
    m=(60*(i+1))-(platform_parameters[2]/2);
}else{
    n=platform_parameters[1]+n;
    m=platform_parameters[2]+m;
}
array[0]=platform_parameters[0]*cos((n/180.0)*pi);
array[1]=platform_parameters[0]*sin((n/180.0)*pi);
array[2]=0;
base[i]=platform_parameters[3]*cos((m/180.0)*pi);
base1[i]=platform_parameters[3]*sin((m/180.0)*pi);
base2[i]=0;

array1[0] = rotationmatrix[0]*array[0]+rotationmatrix[3]*array[1]+rotationmatrix[6]*array[2];
array1[1] = rotationmatrix[1]*array[0]+rotationmatrix[4]*array[1]+rotationmatrix[7]*array[2];
array1[2] = rotationmatrix[2]*array[0]+rotationmatrix[5]*array[1]+rotationmatrix[8]*array[2];

platform[i]=plat_pos[0]+array1[0];
platform1[i]=plat_pos[1]+array1[1];
platform2[i]=plat_pos[2]+array1[2];

bas[0]=platform_parameters[3]*cos((m/180.0)*pi);
bas[1]=platform_parameters[3]*sin((m/180.0)*pi);
bas[2]=0;

normarray[0]=plat_pos[0]-bas[0]+array1[0];
normarray[1]=plat_pos[1]-bas[1]+array1[1];
normarray[2]=plat_pos[2]-bas[2]+array1[2];

setpos[i]=sqrt(pow((abs(normarray[0])),2)+(pow((abs(normarray[1])),2))+(pow((abs(normarray[2])),2)));

} 
for (j=0;j<6;j++){
if (389.9<=setpos[j] && setpos[j]<593.1)
{
    k=1;
}else{
    k=0;
    break;
}}
for (j=0;j<6;j++){
if (k==1)  
{ 
    LegLengths[j]=setpos[j];
    Setpoints[j]=LegLengths[j]-389.9;
    outofWorkspace[0]=0;
}else{
    Setpoints[j]=LegLengths[j]-389.9;
    outofWorkspace[0]=1;}
}
    y0[0]=platform_pos[0];
    y0[1]=platform_pos[1];
    y0[2]=platform_pos[2];
#endif
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_END --- EDIT HERE TO _BEGIN */
}

/*
 * Updates function
 *
 */
void Stewart_Inverse_Kin_Update_wrapper(const real_T *rotationmatrix,
			const real_T *platform_pos,
			const real_T *platform_parameters,
			real_T *Setpoints,
			real_T *outofWorkspace,
			real_T *y0,
			real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Update_Changes_BEGIN --- EDIT HERE TO _END */

/*
 * Code example
 *   xD[0] = u0[0];
 */
/* %%%-SFUNWIZ_wrapper_Update_Changes_END --- EDIT HERE TO _BEGIN */
}

