#include "speedgoat_test_rs232.h"
#include "speedgoat_test_rs232_private.h"
#include "sg_printf.h"
#include "sg_early_init.h"
#include "simstruc.h" // This is required if there are no S-function blocks in the model

static RTWSfcnInfo sgEarlyInitSfcnInfo;
struct _ssBlkInfo2 sgEarlyInitBlkInfo2 = {.rtwSfcnInfo = &sgEarlyInitSfcnInfo};

void sg_init_sfcns(void)
{
    sg_printf(sg_debug, "Initializing [EARLY INIT] S-functions\n");
    
    rtssSetErrorStatusPtr(&sgEarlyInitSfcnInfo, (&rtmGetErrorStatus(speedgoat_test_rs232_M)));
    sg_early_init_set_blkInfo2((void*)&sgEarlyInitBlkInfo2);
    
    // Level2 S-Function Block: speedgoat_test_rs232/<Root>/Onboard Serial Setup (sg_serial_onboard_setup_s)
    {
        SimStruct *rts = &speedgoat_test_rs232_M->NonInlinedSFcns.childSFunctions[0];
        rts->blkInfo.blkInfo2 = (struct _ssBlkInfo2*)sg_early_init_get_blkInfo2();
        mxArray **sfcnParams = (mxArray **)
        &speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn0.params;
        ssSetSFcnParamsCount(rts, 8);
        ssSetSFcnParamsPtr(rts, &sfcnParams[0]);
        ssSetSFcnParam(rts, 0, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialSetup_P1_Size);
        ssSetSFcnParam(rts, 1, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialSetup_P2_Size);
        ssSetSFcnParam(rts, 2, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialSetup_P3_Size);
        ssSetSFcnParam(rts, 3, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialSetup_P4_Size);
        ssSetSFcnParam(rts, 4, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialSetup_P5_Size);
        ssSetSFcnParam(rts, 5, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialSetup_P6_Size);
        ssSetSFcnParam(rts, 6, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialSetup_P7_Size);
        ssSetSFcnParam(rts, 7, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialSetup_P8_Size);
        sg_serial_onboard_setup_s(rts);
        sfcnStart(rts);
        if (ssGetErrorStatus(rts) != (NULL))
            return;
    }
    
    // Level2 S-Function Block: speedgoat_test_rs232/<Root>/Onboard Serial Write (sg_serial_onboard_write_s)
    {
        SimStruct *rts = &speedgoat_test_rs232_M->NonInlinedSFcns.childSFunctions[1];
        rts->blkInfo.blkInfo2 = (struct _ssBlkInfo2*)sg_early_init_get_blkInfo2();
        mxArray **sfcnParams = (mxArray **)
        &speedgoat_test_rs232_M->NonInlinedSFcns.Sfcn1.params;
        ssSetSFcnParamsCount(rts, 5);
        ssSetSFcnParamsPtr(rts, &sfcnParams[0]);
        ssSetSFcnParam(rts, 0, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialWrite_P1_Size);
        ssSetSFcnParam(rts, 1, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialWrite_P2_Size);
        ssSetSFcnParam(rts, 2, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialWrite_P3_Size);
        ssSetSFcnParam(rts, 3, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialWrite_P4_Size);
        ssSetSFcnParam(rts, 4, (mxArray*)
        speedgoat_test_rs232_cal->OnboardSerialWrite_P5_Size);
        sg_serial_onboard_write_s(rts);
        sfcnStart(rts);
        if (ssGetErrorStatus(rts) != (NULL))
            return;
    }
}

__attribute__((constructor)) void early_init_setup(void)
{
    sg_register_early_init_function(sg_init_sfcns);
}
