//NSC1DP02 PROC P12Q='P12'
//*
//**********************************************************************
//*       ******** JOHN HANCOCK NSCC INTERFACE SYSTEM ********
//**********************************************************************
//* JOB NSC1D$02 - THIS JOB WILL DELETE FILES CREATED BY NSCCD$01
//*                PREVIOUSLY HANDLED BY NSCCD$02
//**********************************************************************
//* CHANGE HISTORY
//* ==============
//* 09/14/13 COGNIZANT    - Initial release.
//* 01/07/22 COGNIZANT    - DECOMMISSION PNO FILE DELETION STEP
//**********************************************************************
//* DELETE NSCCD$01 FILES
//**********************************************************************
//CLEANUP1  EXEC PGM=IEFBR14
//DELGDG    DD DSN=&P12Q..NSCCD$01.BCSCOMM.EXTR,
//            DISP=(OLD,DELETE,KEEP),
//            UNIT=SYSDA,SPACE=(CYL,4)
//*
//CLEANUP2  EXEC PGM=IEFBR14
//DELGDG    DD DSN=&P12Q..NSCCD$01.POLC.EXTR,
//            DISP=(OLD,DELETE,KEEP),
//            UNIT=SYSDA,SPACE=(CYL,4)
//*
//*CLEANUP3  EXEC PGM=IEFBR14
//*DELGDG    DD DSN=&P12Q..NSCCD$01.PNOMAST.EXTR,
//*            DISP=(OLD,DELETE,KEEP),
//*            UNIT=SYSDA,SPACE=(CYL,4)
//*
//CLEANUP4  EXEC PGM=IEFBR14
//DELGDG    DD DSN=&P12Q..NSCCD$01.AGENTS.EXTR,
//            DISP=(OLD,DELETE,KEEP),
//            UNIT=SYSDA,SPACE=(CYL,4)
//*
