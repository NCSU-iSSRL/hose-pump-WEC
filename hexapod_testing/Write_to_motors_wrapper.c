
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
double upperLimit=1000,lowerLimit=25;
# endif
/* %%%-SFUNWIZ_wrapper_includes_Changes_END --- EDIT HERE TO _BEGIN */
#define u_width 1
#define u_1_width 6
#define u_2_width 6
#define u_3_width 6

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
void Write_to_motors_Outputs_wrapper(const real_T *EnabledMotors,
			const real_T *MotorPos,
			const real_T *PWMin,
			const real_T *Direction,
			const real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_BEGIN --- EDIT HERE TO _END */
# ifndef MATLAB_MEX_FILE

pinMode(2,OUTPUT);
pinMode(5,OUTPUT);
pinMode(25,OUTPUT);
pinMode(7,OUTPUT);
pinMode(29,OUTPUT);
pinMode(11,OUTPUT);
pinMode(36,OUTPUT);
pinMode(13,OUTPUT);
pinMode(35,OUTPUT);
pinMode(12,OUTPUT);
pinMode(38,OUTPUT);
pinMode(23,OUTPUT);
pinMode(6,OUTPUT);

if(EnabledMotors[0]==1){
  digitalWrite(25,1);}else{
  digitalWrite(25,0);}


     //0X43
if (Direction[0]==1){
    if (((MotorPos[0]/203)*1023)<upperLimit){
        analogWrite(13,(PWMin[0]));
        digitalWrite(35,1);}
        else{
        digitalWrite(35,0);
        digitalWrite(13,0);
    }}
  else{
      if (((MotorPos[0]/203)*1023)>lowerLimit){
        analogWrite(13,(PWMin[0]));
        digitalWrite(35,0);}
      else{
        digitalWrite(35,0);
        digitalWrite(13,0);
    }}

 //0X44
if (Direction[1]==1){
    if (((MotorPos[1]/203)*1023)<upperLimit){
        analogWrite(7,(PWMin[1]));
        digitalWrite(29,1);}
        else{
        digitalWrite(7,0);
        digitalWrite(29,0);
    }}
else{
    if (((MotorPos[1]/203)*1023)>lowerLimit){
        analogWrite(7,(PWMin[1]));
        digitalWrite(29,0);}
        else{
        digitalWrite(7,0);
        digitalWrite(29,0);
    }}

 //0X45 
if (Direction[2]==1){
    if (((MotorPos[2]/203)*1023)<upperLimit){
        analogWrite(11,(PWMin[2]));
        digitalWrite(36,1);}
    else{
        digitalWrite(11,0);
        digitalWrite(36,0);
    }}
 else{
     if (((MotorPos[2]/203)*1023)>lowerLimit){
        analogWrite(11,(PWMin[2]));
        digitalWrite(36,0);}
    else{
        digitalWrite(11,0);
        digitalWrite(36,0);
    }}
    
    //0X40
if (Direction[3]==1){
    if (((MotorPos[3]/203)*1023)<upperLimit){
        analogWrite(5,(PWMin[3]));
        digitalWrite(2,1);}
    else{
        digitalWrite(5,0);
        digitalWrite(2,0);
    }}
else{
    if (((MotorPos[3]/203)*1023)>lowerLimit){
        analogWrite(5,(PWMin[3]));
        digitalWrite(2,0);}
    else{
        digitalWrite(5,0);
        digitalWrite(2,0);
    }}

 //0X41 
if (Direction[4]==1){
    if (((MotorPos[4]/203)*1023)<upperLimit){
        analogWrite(6,(PWMin[4]));
        digitalWrite(23,1);}
    else{
        digitalWrite(6,0);
        digitalWrite(23,0);
    }}
else{
    if (((MotorPos[4]/203)*1023)>lowerLimit){
        analogWrite(6,(PWMin[4]));
        digitalWrite(23,0);}
    else{
        digitalWrite(6,0);
        digitalWrite(23,0);
    }}

 //0X42

if (Direction[5]==1){
	if (((MotorPos[5]/203)*1023)<upperLimit){
        analogWrite(12,(PWMin[5]));
        digitalWrite(38,1);}
    else{
        digitalWrite(38,0);
        digitalWrite(12,0);
    }}
   else{
    if (((MotorPos[5]/203)*1023)>lowerLimit){
        analogWrite(12,(PWMin[5]));
        digitalWrite(38,0);}
    else{
        digitalWrite(38,0);
        digitalWrite(12,0);
    }}

#endif
/* %%%-SFUNWIZ_wrapper_Outputs_Changes_END --- EDIT HERE TO _BEGIN */
}

/*
 * Updates function
 *
 */
void Write_to_motors_Update_wrapper(const real_T *EnabledMotors,
			const real_T *MotorPos,
			const real_T *PWMin,
			const real_T *Direction,
			real_T *xD)
{
/* %%%-SFUNWIZ_wrapper_Update_Changes_BEGIN --- EDIT HERE TO _END */
/*
 * Code example
 *   xD[0] = u0[0];
 */
/* %%%-SFUNWIZ_wrapper_Update_Changes_END --- EDIT HERE TO _BEGIN */
}

