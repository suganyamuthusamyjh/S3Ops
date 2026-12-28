//PWLD0100 PROC                                                         00010002
//*---------------------------------------------------------------------00020002
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*   02/26/01   010510  R. BABU        CHANGES FOR ARLS TO LARS.       01RB0510
//*   01/23/97   960045  M. FELIZARDO    CONVERT LICSEN FILE TO VSAM    96MF0045
//*   12/05/91  PR 86    L. KNAPP       INCREASED TRACK SIZE ALLOCATION.086LOK91
//*   12/03/91  PR 86    L. KNAPP       DUE TO AN ABEND, ADDED CONTIG   086LOK91
//*                                     SPACE PARAMETER IN STEP         086LOK91
//*                                     PWLD0200 TO P11.PWLD0$01.WLICD  086LOK91
//*   03/21/03   033625  G. VOGLER      ADDITION OF NEW MODULE PNOWAUDT         
//*                                     TO VERIFY RECORD COUNT OF INPUT         
//*   11/02/23  RAINCODE INFOSYS        REPLACED SYNCSORT WITH SORT     RAINCODE
//*              IF THE RECORD COUNT IN THE TRAILER DOES NOT MATCH      03GV3625
//*              RECORDS SENT, OR A TRAILER REC IS MISSING, THE JOB     03GV3625
//*              IS ABENDED WITH A CC=16.                               03GV3625
//*---------------------------------------------------------------------00020002
//*                                                                     00310004
//********************************************************************* 01RB0510
//*  DELETE STRAY NON-GENERATIONAL OUTPUT FILES                         01RB0510
//********************************************************************* 01RB0510
//SCRTCH1  EXEC PGM=IDCAMS,REGION=256K                                  01RB0510
//SYSPRINT DD  SYSOUT=*                                                 01RB0510
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWLD0101),DISP=SHR                  01RB0510
//*                                                                     01RB0510
//********************************************************************* 03GV3625
//* NOTE : DE1.DALIC$11.COMM IS CREATED IN THE JOB OLARD$BB.            01RB0510
//*  MODULE PNOWAUDT PERFORMS A CHECK ON THE TRIALER RECORD OF THE      03GV3625
//*  LARS INPUT FILE DE1.DALIC$11.COMM(0) TO VERIFY NUMBER OF RECORDS   03GV3625
//*  SENT.   IF THERE IS A DISCREPANCY IN THE COUNTS OR A TRAILER       03GV3625
//*  RECORD IS NOT PRESENT, JOB PWLD0100 IS ABENDED, RESULTING IN A     03GV3625
//*  VSAM LICENSING FILE THAT IS ONE DAY BEHIND.  IF COUNTS MATCH,      03GV3625
//*  THE RECORDS ARE WRITTEN TO P11.PWLD0$01.COMM.COUNTED.T AND         03GV3625
//*  PROCESSING CONTINUES.  SYSOUT DISPLAY MESSAGES ARE WRITTEN IN      03GV3625
//*  EITHER SITUATION.                                                  03GV3625
//********************************************************************* 03GV3625
//*                                                                     03GV3625
//PWLDAUDT EXEC PGM=PNOWAUDT,REGION=5000K                               03GV3625
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03GV3625
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03GV3625
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         03GV3625
//ILICENSE DD  DSN=DE1.DALIC$11.COMM(0),DISP=SHR                        03GV3625
//OLICENSE DD  DSN=P12.PWLD0$01.COMM.COUNTED.T,                         03GV3625
//             DISP=(NEW,CATLG,DELETE),                                 03GV3625
//*            UNIT=TAPEA,                                              03GV3625
//             UNIT=SYSDA,                                              RAINCODE
//             DCB=(MODELDCB)                                           03GV3625
//SYSOUT   DD  SYSOUT=*                                                 03GV3625
//*YSUDUMP DD  SYSOUT=V                                                 03GV3625
//*                                                                             
//*******************************************************************   01RB0510
//* NOTE :                                                              01RB0510
//*        DE1.DALIC$11.TERM IS NOT CREATED ANYMORE                     01RB0510
//*        THE TERM FILE USED HERE IS CREATED ON THE LAST EXECUTION OF  01RB0510
//*        ARLS ON FEB 23, 2001.                                        01RB0510
//*******************************************************************   01RB0510
//SORT1    EXEC PGM=SORT,REGION=4928K,COND=(0,NE)                       01RB0510
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                01RB0510
//SYSOUT   DD  SYSOUT=*                                                 01RB0510
//SORTIN   DD  DSN=P12.PWLD0$01.COMM.COUNTED.T,DISP=SHR                 01RB0510
//         DD  DSN=DE1.DALIC$11.TERM(0),DISP=SHR                        01RB0510
//SORTOUT  DD  DSN=P11.PWLD0$01.COMM.COMBINED,DISP=(,CATLG,DELETE),     01RB0510
//         UNIT=TAPEA                                                   01RB0510
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWLD0102),DISP=SHR                  01RB0510
//*                                                                     01RB0510
//*SORTWK01 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK02 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK03 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK04 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK05 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK06 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK07 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK08 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK09 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK10 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK11 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK12 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK13 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK14 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK15 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK16 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK17 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK18 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK19 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK20 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK21 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK22 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK23 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*SORTWK24 DD  UNIT=DISK,SPACE=(TRK,(200,50),RLSE)                     01RB0510
//*                                                                             
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK10 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK11 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK12 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK13 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK14 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK15 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK16 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK17 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK18 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK19 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK20 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK21 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK22 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK23 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//SORTWK24 DD  UNIT=SYSDA,SPACE=(TRK,(200,50),RLSE)                     RAINCODE
//*                                                                     01RB0510
//SYSUDUMP DD  SYSOUT=D                                                 01RB0510
//*                                                                     01RB0510
//*                                                                     01RB0510
//PWLDALIC EXEC PGM=PNOWALIC,REGION=5000K,COND=(0,NE)                   96MF0045
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           96MF0045
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           96MF0045
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         96MF0045
//INLICEN  DD  DSN=P11.PWLD0$01.COMM.COMBINED,DISP=SHR                  01RB0510
//OUTSHRT  DD  DSN=P10.PWLD0$01.WCOM.T,                                 96MF0045
//             DISP=(NEW,PASS),                                         96MF0045
//             SPACE=(TRK,(550,50),RLSE),                               96MF0045
//             DCB=(MODELDCB,RECFM=FB,LRECL=13,DSORG=PS)                96MF0045
//SYSOUT   DD  SYSOUT=*                                                 96MF0045
//SYSUDUMP DD  SYSOUT=V                                                 96MF0045
//*                                                                     96MF0045
//* - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -   96MF0045
//****************************************************************      96MF0045
//**    SORT DAILY BY SSN                                               96MF0045
//****************************************************************      96MF0045
//PWLDSRT  EXEC PGM=SORT,REGION=2048K,COND=(0,NE)                       RAINCODE
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                96MF0045
//SORTIN   DD  DSN=P10.PWLD0$01.WCOM.T,                                 96MF0045
//             DISP=(OLD,DELETE)                                        96MF0045
//SORTOUT  DD  DSN=P11.PWLD0$01.SRCOMM(+1),                             96MF0045
//             DISP=(NEW,CATLG,DELETE),                                 96MF0045
//             SPACE=(TRK,(530,50),RLSE),                               96MF0045
//             DCB=(MODELDCB,RECFM=FB,LRECL=13,DSORG=PS)                96MF0045
//*                                                                     96MF0045
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PNOWSLIC),DISP=SHR                  96MF0045
//*                                                                     96MF0045
//*SORTWK01 DD  SPACE=(TRK,575),UNIT=DISK                               96MF0045
//*SORTWK02 DD  SPACE=(TRK,575),UNIT=DISK                               96MF0045
//*SORTWK03 DD  SPACE=(TRK,575),UNIT=DISK                               96MF0045
//*SORTWK04 DD  SPACE=(TRK,575),UNIT=DISK                               96MF0045
//*                                                                     96MF0045
//SORTWK01 DD  SPACE=(TRK,575),UNIT=SYSDA                               RAINCODE
//SORTWK02 DD  SPACE=(TRK,575),UNIT=SYSDA                               RAINCODE
//SORTWK03 DD  SPACE=(TRK,575),UNIT=SYSDA                               RAINCODE
//SORTWK04 DD  SPACE=(TRK,575),UNIT=SYSDA                               RAINCODE
//*                                                                     96MF0045
//SYSOUT   DD  SYSOUT=*                                                 96MF0045
//SORTMSG  DD  SYSOUT=*                                                 96MF0045
//SYSPRINT DD  SYSOUT=*                                                 96MF0045
//SYSUDUMP DD  SYSOUT=D                                                 96MF0045
//*                                                                     96MF0045
//*=====================================================================96MF0045
//*          DELETE DEFINE VSAM FILE                                    96MF0045
//*---------------------------------------------------------------------96MF0045
//PWLDLDF  EXEC PGM=IDCAMS,REGION=640K,COND=(0,NE)                      96MF0045
//SYSUDUMP DD SYSOUT=D                                                  96MF0045
//SYSPRINT DD SYSOUT=*                                                  96MF0045
//SYSOUT   DD SYSOUT=*                                                  96MF0045
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWAGTC),DISP=SHR                  C090MIG5
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PNOWAGTC),DISP=SHR                    C090MIG5
//*                                                                     96MF0045
//*=====================================================================96MF0045
//*           REPRO FLAT FILE TO VSAM FILE                              96MF0045
//*---------------------------------------------------------------------96MF0045
//PWLDRPRO EXEC PGM=IDCAMS,REGION=640K,COND=(0,NE)                      96MF0045
//SYSUDUMP DD SYSOUT=D                                                  96MF0045
//SYSPRINT DD SYSOUT=*                                                  96MF0045
//SYSOUT   DD SYSOUT=*                                                  96MF0045
//BACKUP   DD DSN=P11.PWLD0$01.SRCOMM(+1),DISP=SHR                      96MF0045
//VSAMFILE DD DSN=VDUS2.PNOWAGTK,DISP=SHR,AMP='BUFNI=5'                 96MF0045
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWAGTR),DISP=SHR                  C090MIG5
//SYSIN   DD DSN=SYS2.ESD.CTCLIB(PNOWAGTR),DISP=SHR                     C090MIG5
//*SYSIN    DD DSN=SYS1.CTCLIB(PNOWAGTR),DISP=SHR                       RAINCODE
//*                                                                     96MF0045
//*==================================================================== 96MF0045
//*  RCSTEPB - USER ABEND GENERATOR IF U4998 CALL PROGRAMMER            96MF0045
//*-------------------------------------------------------------------- 96MF0045
//RCGEN    EXEC PGM=RCGEN,REGION=512K,PARM='U4998',COND=(0,EQ,PWLDRPRO) 96MF0045
//*                                                                     96MF0045
