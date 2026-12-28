//**********************************************************************        
//*                                                                    *        
//*  PROC           :  PWGWMFS1, ON SYS2.RETAIL.PROCLIB                *        
//*                                                                    *        
//*  PRODUCTION JOB :  PWGWMF$1                                        *        
//*                                                                    *        
//*  APPLICATION    :  LIFE COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN       :  ON EVERY FRIDAY                                 *        
//*                                                                    *        
//*  PROJECT LEADER :  NADINE LEBRANTI                                 *        
//*                                                                    *        
//*  FUNCTION:  TO TAKE IN THE FEED FROM AGENCY FOR FRIDAY CYCLE       *        
//*             THIS JOB  WILL BE TRIGERRED ON FRIDAY CYCLE AFTER      *        
//*             THE FILE P12.COMMXXXX.MFC.PROTLCS IS CREATED AFTER 1AM *        
//**********************************************************************        
//*  LAST UPDATED:                                                              
//*  DATE       PR #     PROGRAMMER     COMMENTS                                
//*  -------    -------- -------------- --------------------------------DS981158
//*  07/15/19   P#340710  RABINDRA      MFT SET UP CHANGE FOR MFT       P#340710
//*                                     PROJECT FOR FTP STEP FTPMGRP    P#340710
//*  05/02/16   16-261238 ANKANA SAHA   CREATE MGROUP TABLE TO          AS261238
//*                                     CORRECTLY ASSIGN AGENTS         AS261238
//*                                     WHEN MULTIPLES EXIST.           AS261238
//*  02/04/16   16-250852 SNEHA         ALL JHFN OVERRIDE RATES CHANGES PM250852
//*                                     FOR ALL PRODUCTS IN ALL         PM250852
//*                                     DURATIONS- INTRODUCTION OF CVS1 PM250852
//*                                     FILE FOR RATE PROCESSING OF LIFEPM250852
//*                                     POLICIES FOR PWMFCPRO.          PM250852
//*  10/27/11   11-78126 DEBAJYOTI      AUDIT CHECK TO COMPARE LATEST   DS078126
//*                                     AND PREVIOUS DAY'S AYTC FILES   DS078126
//*  11/26/09   09-56601 SHRISHANT      MOVED IDCAMS STEP TO DELETE     SD056601
//*                                     TEMP. FILES AT THE BOTTOM OF    SD056601
//*                                     PROC.                           SD056601
//*  03/16/09   09-42285 SHRISHANT      CHANGES TO PROCESS COMBINE FILE SD042285
//*                                     FOR AGENCY/TRUECOMP.            SD042285
//*  02/22/08   08-36582 SHRISHANT      ADD RECONCILIATION REPORT FOR  *SD036582
//*                                     LIFE CASES.                    *SD036582
//*  01/04/08   07-36532 SHRISHANT      ADD REPORT FOR AGENCY POLICIES.*SD036532
//*  06/04/07   07-18830 AMITESH K      JHFN WHOLESALE PROJECT.        *AK018830
//*  01/23/07   05-19749 MUDIT N        CHANGE COPYLIB FOR MCCAMISH    *MN019749
//*                                     VSAM FILES.                    *MN019749
//*  11/23/05   05-9974  AWB            MODIFIED THE STEP VALMFCP AND  *05AW9974
//*                                     ADDED AUDMFC1 & AUDMFC2        *05AW9974
//*                                     SCUPPRT2 MFC1 & AUDMFC2 STEPS  *05AW9974
//*                                     ADDED AUDMFC1 & AUDMFC2 STEPS  *05AW9974
//*  10/11/05   05-5876  M JHA          REMOVED COND ON STEP PWMDSRT1  *05AK5876
//*  09/26/05   05-5876  AMITESH K      ADD STEP TO CONVERT GAPC INTO  *05AK5876
//*                                     VSAM FILE AND USE IN THE       *05AK5876
//*                                     VALMFCP STEP.                  *05AK5876
//*  08/29/05   05-6513  M JHA          UNDO THE CHANGES DONE ON 8/26  *05MJ6513
//*                                     - CREATE EMPTY GENERATION FILE *05MJ6513
//*  08/26/05   05-6513  M JHA          REMOVED THE CREATION OF THE    *05MJ6513
//*                                     EMPTY GENERATION OF MFC FILE   *05MJ6513
//*  08/24/05   05-6513  M JHA          ADDED REGION SIZE TO CLEAN1    *05KM6513
//*                                     STEP.                          *05KM6513
//*  05/20/06   06-14020 M JHA          MFC MGROUP FEED PROJECT        *MJ014020
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE ISRSUPC TO COMPARE,     RAINCODE
//*                                     IKJEFT1B TO XMITIP, SCUP TO     RAINCODE
//*                                     SORT TO SUPPORT IN RAINCODE.    RAINCODE
//* 15/11/25  M-GROUP   COGNIZANT       REMOVED USA & MNY FILES AS PART NOVE1525
//*                                     OF MGROUP MODERNIZATION PROJECT NOVE1525
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//**********************************************************************DS078126
//*** AUDIT CHECKS TO COMPARE CURRENT AYTC FILES TO PRIOR AYTC FILES ***DS078126
//***                                                                ***DS078126
//*ONLY THE BELOW RETURN CODE IS CONSIDERED ACCEPTABLE:                *DS078126
//*               RC=01 - MISMATCH                                     *DS078126
//*INVALID RETURN CODES THAT WILL CAUSE A FORCED ABEND ARE:            *DS078126
//*               RC=00 - MATCH                                        *DS078126
//*               RC=28 - IF BOTH FILES ARE EMPTY WITHOUT TRAILER REC  *DS078126
//**********************************************************************DS078126
//*COMPARE1 EXEC PGM=ISRSUPC,PARM=(NOLISTL,LINECMP)                     RAINCODE
//COMPARE1 EXEC PGM=COMPARE,PARM=(NOLISTL,LINECMP)                      RAINCODE
//*                                                                     DS078126
//FILE1 DD DSN=P12.COMMXXXX.MFC.PROTLCS(0),DISP=SHR                     DS078126
//FILE2 DD DSN=P12.PPXD0$01.MFC.PROTLCS(0),DISP=SHR                     DS078126
//*                                                                     DS078126
//**********************************************************************DS078126
//RECGEN1  EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE1)  DS078126
//**********************************************************************DS078126
//*COMPARE2 EXEC PGM=ISRSUPC,PARM=(NOLISTL,LINECMP)                     RAINCODE
//*COMPARE2 EXEC PGM=COMPARE,PARM=(NOLISTL,LINECMP)                     NOVE1525
//*                                                                     NOVE1525
//*FILE1 DD DSN=P12.COMMXXXX.MFC.MGRPLCS(0),DISP=SHR                    NOVE1525 
//*FILE2 DD DSN=P12.PPXD0$01.MFC.MGRPLCS(0),DISP=SHR                    NOVE1525 
//*                                                                     DS078126
//**********************************************************************DS078126
//*RECGEN2  EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE2) NOVE1525 
//**********************************************************************DS078126
//*COMPARE3 EXEC PGM=ISRSUPC,PARM=(NOLISTL,LINECMP)                     RAINCODE
//*COMPARE3 EXEC PGM=COMPARE,PARM=(NOLISTL,LINECMP)                     NOVE1525
//*                                                                     NOVE1525
//*FILE1 DD DSN=P12.COMMXXXX.MFCUSA.MGRPLCS(0),DISP=SHR                 NOVE1525 
//*FILE2 DD DSN=P12.PPXD0$01.MFCUSA.MGRPLCS(0),DISP=SHR                 NOVE1525 
//*                                                                     DS078126
//**********************************************************************DS078126
//*RECGEN3  EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE3)  NOVE1525
//**********************************************************************DS078126
//**********************************************************************        
//*CLEAN1   EXEC PGM=IDCAMS,REGION=2048K                                SD056601
//*SYSPRINT DD   SYSOUT=*                                               SD056601
//*SYSIN    DD   DSN=SYS2.COMM.CTCLIB(PWGWMFC8),DISP=SHR                SD056601
//**********************************************************************        
//**********************************************************************        
//*SCUPPROT EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P12.COMMXXXX.MFC.PROTLCS,DISP=(OLD,DELETE,KEEP)     RAINCODE
//*SYSUT2   DD  DSN=P12.PWGWMF$1.MFC.PROTLCS(+1),DISP=(,CATLG,DELETE),  RAINCODE
//SCUPPROT EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SORTIN   DD  DSN=P12.COMMXXXX.MFC.PROTLCS,DISP=(OLD,DELETE,KEEP)      RAINCODE
//SORTOUT   DD  DSN=P12.PWGWMF$1.MFC.PROTLCS(+1),DISP=(,CATLG,DELETE),  RAINCODE
//             SPACE=(TRK,(1000,50),RLSE),                                      
//             DCB=(LRECL=120,DSORG=PS,RECFM=FB)                                
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*                                                                             
//*CUPPRT2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                         SD042285
//*YSUT1   DD  DSN=P12.COMMXXXX.MFCUSA.PROTLCS,DISP=(OLD,DELETE,KEEP)   SD042285
//*YSUT2   DD  DSN=P12.PWGWMF$1.MFCUSA.PROTLCS(+1),                     SD042285
//*            DISP=(,CATLG,DELETE),                                    SD042285
//*            SPACE=(TRK,(1000,50),RLSE),                              SD042285
//*            DCB=(LRECL=120,DSORG=PS,RECFM=FB)                        SD042285
//*YSPRINT DD  SYSOUT=*                                                 SD042285
//********************************************************************  MJ014020
//* BACKUP P12.COMMXXXX.MFC.MGRPLCS                                     MJ014020
//********************************************************************  MJ014020
//*SCUPMGN1 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P12.COMMXXXX.MFC.MGRPLCS,DISP=(OLD,DELETE,KEEP)     RAINCODE
//*SYSUT2   DD  DSN=P12.PWGWMF$1.MFC.MGRPLCS(+1),                       RAINCODE
//*SCUPMGN1 EXEC PGM=SORT,REGION=64K                                    NOVE1525 
//*SORTIN   DD  DSN=P12.COMMXXXX.MFC.MGRPLCS,DISP=(OLD,DELETE,KEEP)     NOVE1525 
//*SORTOUT   DD  DSN=P12.PWGWMF$1.MFC.MGRPLCS(+1),                      NOVE1525 
//*             DISP=(,CATLG,DELETE),                                   NOVE1525 
//*             SPACE=(TRK,(1000,50),RLSE),                             NOVE1525 
//*             DCB=(LRECL=150,DSORG=PS,RECFM=FB)                       NOVE1525 
//*SYSPRINT DD  SYSOUT=*                                                NOVE1525 
//*SYSIN    DD  *                                                       NOVE1525 
//*     SORT FIELDS=COPY                                                NOVE1525   
//*                                                                     NOVE1525 
//*                                                                     MJ014020
//********************************************************************  MJ014020
//* BACKUP P12.COMMXXXX.MFCUSA.MGRPLCS                                  MJ014020
//********************************************************************  MJ014020
//*SCUPMGU1 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P12.COMMXXXX.MFCUSA.MGRPLCS,DISP=(OLD,DELETE,KEEP)  RAINCODE
//*SYSUT2   DD  DSN=P12.PWGWMF$1.MFCUSA.MGRPLCS(+1),                    RAINCODE
//*SCUPMGU1 EXEC PGM=SORT,REGION=64K                                    NOVE1525 
//*SORTIN   DD  DSN=P12.COMMXXXX.MFCUSA.MGRPLCS,DISP=(OLD,DELETE,KEEP)  NOVE1525 
//*SORTOUT   DD  DSN=P12.PWGWMF$1.MFCUSA.MGRPLCS(+1),                   NOVE1525 
//*             DISP=(,CATLG,DELETE),                                   NOVE1525 
//*             SPACE=(TRK,(1000,50),RLSE),                             NOVE1525 
//*             DCB=(LRECL=150,DSORG=PS,RECFM=FB)                       NOVE1525 
//*SYSPRINT DD  SYSOUT=*                                                NOVE1525 
//*SYSIN    DD  *                                                       NOVE1525 
//*    SORT FIELDS=COPY                                                 NOVE1525   
//*                                                                     NOVE1525 
//*                                                                     MJ014020
//**********************************************************************        
//* EXTRACT THE INFORMATION FROM MCCAMISH FILE WITH SEQUENCE NO                 
//**********************************************************************        
//PWMFCAGT EXEC PGM=PWMFCAGT,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//INPUT    DD  DSN=VL2.VCOMDR$A.PVUL.AGTL(-2),DISP=SHR                          
//         DD  DSN=VL2.VCOMDR$A.PVUL.AGTL(-1),DISP=SHR                          
//         DD  DSN=VL2.VCOMDR$A.PVUL.AGTL(0),DISP=SHR                           
//OUTPUT   DD  DSN=P12.PWGWMF$1.PVUL.SEQNO.T,                                   
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//**********************************************************************        
//* MCCAMISH VSAM FILE CREATION                                                 
//**********************************************************************        
//DEFINE1  EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN DD DSN=SYS2.VSAM.COPYLIB(PWGWMFC1),DISP=SHR                             
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWGWMFC1),DISP=SHR                      MN019749
//**********************************************************************        
//DEFINE2  EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN DD DSN=SYS2.VSAM.COPYLIB(PWGWMFC2),DISP=SHR                             
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWGWMFC2),DISP=SHR                      MN019749
//**********************************************************************        
//* MOVED REPRO AFTER AIX CREATION TO LOAD THE DATA PROPERLY            RAINCODE
//*                                                                     RAINCODE
//REPRO1   EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD SYSOUT=*                                                          
//INDD     DD DSN=P12.PWGWMF$1.PVUL.SEQNO.T,DISP=SHR                            
//OUTDD    DD DSN=VISS2.PWGWMF$1.PVUL.MCCAM,DISP=SHR                            
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGWMFC3),DISP=SHR                          
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFC3),DISP=SHR                   MN019749
//**********************************************************************        
//*BINDINX  EXEC PGM=IDCAMS,REGION=2048K                                        
//*SYSPRINT DD SYSOUT=*                                                         
//*IDCUT1   DD DUMMY                                                            
//*IDCUT2   DD DUMMY                                                            
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGWMFC4),DISP=SHR                          
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFC4),DISP=SHR                  MN019749
//**********************************************************************        
//*PATH     EXEC PGM=IDCAMS,REGION=2048K                                        
//*SYSPRINT DD SYSOUT=*                                                         
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGWMFC5),DISP=SHR                          
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFC5),DISP=SHR                  MN019749
//***************************************************************       05AK5876
//* CREATE THE GAPC VSAM FILE                                           05AK5876
//********************************************************************* 05AK5876
//PWMFCGAP EXEC PGM=PWMFCGAP,DYNAMNBR=20,REGION=4096K                   05AK5876
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AK5876
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AK5876
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05AK5876
//INPUT    DD  DSN=DE1.DGAPC$03.CCSG.Y2K(0),DISP=SHR                    05AK5876
//OUTPUT   DD  DSN=P12.PWGWMF$1.CCSG.Y2K.T,                             05AK5876
//             DISP=(,CATLG,DELETE),                                    05AK5876
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE)                      05AK5876
//SYSUDUMP DD  SYSOUT=*                                                 05AK5876
//SYSOUT   DD  SYSOUT=*                                                 05AK5876
//*                                                                     05AK5876
//*                                                                     05AK5876
//*******************************************************************   05AK5876
//* SORT THE EXTRACTED GAPC FILE ON FIRST 28 BYTE                   *   05AK5876
//*******************************************************************   05AK5876
//PWMFSRT1 EXEC PGM=SORT,REGION=640K                                    05AK5876
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                05AK5876
//SYSPRINT DD  SYSOUT=*                                                 05AK5876
//SYSOUT   DD  SYSOUT=*                                                 05AK5876
//SORTIN   DD  DSN=P12.PWGWMF$1.CCSG.Y2K.T,DISP=SHR                     05AK5876
//SORTOUT  DD  DSN=P12.PWGWMF$1.CCSG.Y2K.SRT.T,                         05AK5876
//             DISP=(,CATLG,DELETE),                                    05AK5876
//             SPACE=(CYL,(15,15),RLSE)                                 05AK5876
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AK5876
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWMFC9),DISP=SHR                  05AK5876
//*                                                                     05AK5876
//DEFGAPC  EXEC PGM=IDCAMS,REGION=2048K                                 05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWGWMFCA),DISP=SHR                      05AK5876
//*                                                                     05AK5876
//DEFAIXG  EXEC PGM=IDCAMS,REGION=2048K                                 05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWGWMFCC),DISP=SHR                      05AK5876
//*                                                                     05AK5876
//* MOVED REPRO AFTER AIX CREATION TO LOAD THE DATA PROPERLY            RAINCODE
//*                                                                     RAINCODE
//REPRO2   EXEC PGM=IDCAMS,REGION=2048K                                 05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//INDD     DD DSN=P12.PWGWMF$1.CCSG.Y2K.SRT.T,DISP=SHR                  05AK5876
//OUTDD    DD DSN=VISS2.PWGWMF$1.GAPC.Y2K,DISP=SHR                      05AK5876
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFCB),DISP=SHR                   05AK5876
//*                                                                     05AK5876
//*BININXG  EXEC PGM=IDCAMS,REGION=2048K                                05AK5876
//*SYSPRINT DD SYSOUT=*                                                 05AK5876
//*IDCUT1   DD DUMMY                                                    05AK5876
//*IDCUT2   DD DUMMY                                                    05AK5876
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFCD),DISP=SHR                  05AK5876
//*                                                                     05AK5876
//*PATHG    EXEC PGM=IDCAMS,REGION=2048K                                05AK5876
//*SYSPRINT DD SYSOUT=*                                                 05AK5876
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFCE),DISP=SHR                  05AK5876
//*                                                                     05AK5876
//***************************************************************       05AW9974
//* CREATE THE AGLKP VSAM FILE                                          05AW9974
//********************************************************************* 05AW9974
//PWMFCGA2 EXEC PGM=PWMFGAP2,DYNAMNBR=20,REGION=4096K                   05AW9974
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AW9974
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AW9974
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05AW9974
//INPUT    DD  DSN=DE1.DGAPC$03.CCSG.Y2K(0),DISP=SHR                    05AW9974
//OUTPUT   DD  DSN=P12.PWGWMF$1.CCSG.AGLKP.T,                           05AW9974
//             DISP=(,CATLG,DELETE),                                    05AW9974
//             SPACE=(CYL,(30,30),RLSE)                                 05AW9974
//SYSUDUMP DD  SYSOUT=*                                                 05AW9974
//SYSOUT   DD  SYSOUT=*                                                 05AW9974
//*                                                                     05AW9974
//*                                                                     05AW9974
//*******************************************************************   05AW9974
//* SORT THE EXTRACTED GAPC FILE ON FIRST 28 BYTE                   *   05AW9974
//*******************************************************************   05AW9974
//PWMFSRT2 EXEC PGM=SORT,REGION=640K                                    05AW9974
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                05AW9974
//SYSPRINT DD  SYSOUT=*                                                 05AW9974
//SYSOUT   DD  SYSOUT=*                                                 05AW9974
//SORTIN   DD  DSN=P12.PWGWMF$1.CCSG.AGLKP.T,DISP=SHR                   05AW9974
//SORTOUT  DD  DSN=P12.PWGWMF$1.CCSG.AGLKP.SRT.T,                       05AW9974
//             DISP=(,CATLG,DELETE),                                    05AW9974
//             SPACE=(CYL,(15,15),RLSE)                                 05AW9974
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       05AW9974
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWMFCG),DISP=SHR                  05AW9974
//*                                                                     05AW9974
//DEFGAPL  EXEC PGM=IDCAMS,REGION=2048K                                 05AW9974
//SYSPRINT DD SYSOUT=*                                                  05AW9974
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWGWMFCH),DISP=SHR                      05AW9974
//*                                                                     05AW9974
//DEFAIX2  EXEC PGM=IDCAMS,REGION=2048K                                 05AW9974
//SYSPRINT DD SYSOUT=*                                                  05AW9974
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWGWMFCJ),DISP=SHR                      05AW9974
//*                                                                     05AW9974
//* MOVED REPRO AFTER AIX CREATION TO LOAD THE DATA PROPERLY            RAINCODE
//*                                                                     RAINCODE
//REPRO3   EXEC PGM=IDCAMS,REGION=2048K                                 05AW9974
//SYSPRINT DD SYSOUT=*                                                  05AW9974
//INDD     DD DSN=P12.PWGWMF$1.CCSG.AGLKP.SRT.T,DISP=SHR                05AW9974
//OUTDD    DD DSN=VISS2.PWGWMF$1.GAPC.AGLKP,DISP=SHR                    05AW9974
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFCI),DISP=SHR                   05AW9974
//*                                                                     05AW9974
//*BININX2  EXEC PGM=IDCAMS,REGION=2048K                                05AW9974
//*SYSPRINT DD SYSOUT=*                                                 05AW9974
//*IDCUT1   DD DUMMY                                                    05AW9974
//*IDCUT2   DD DUMMY                                                    05AW9974
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFCK),DISP=SHR                  05AW9974
//*                                                                     05AW9974
//*PATHG2   EXEC PGM=IDCAMS,REGION=2048K                                05AW9974
//*SYSPRINT DD SYSOUT=*                                                 05AW9974
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFCL),DISP=SHR                  05AW9974
//*                                                                     05AW9974
//********************************************************************* 05AW9974
//* ADDED TWO NEW AUDIT STEPS FOR THE  EXISTING MFC PROTECTION FILE     05AW9974
//* AND THE NEW ADDITIONAL MFC PROTECTION FILE                          05AW9974
//********************************************************************* 05AW9974
//AUDMFC1  EXEC PGM=PWMFCPR1,REGION=4096K,PARM='TRUCOMP'                05AW9974
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AW9974
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AW9974
//INPUT    DD  DSN=P12.PWGWMF$1.MFC.PROTLCS(+1),DISP=SHR                SD042285
//OUTPUT   DD  DSN=P12.PWGWMF$1.MFCMNY.PROT(+1),                        05AW9974
//             DISP=(,CATLG,DELETE),                                    05AW9974
//             SPACE=(TRK,(900,300),RLSE)                               05AW9974
//WSALEER  DD  DSN=P12.PWGWMF$1.MFCMNY.WSLERR.T,                        AK018830
//             DISP=(,CATLG,DELETE),                                    AK018830
//             SPACE=(TRK,(900,300),RLSE)                               AK018830
//SYSUDUMP DD  SYSOUT=D                                                 05AW9974
//SYSABOUT DD  SYSOUT=*                                                 05AW9974
//SYSDBOUT DD  SYSOUT=*                                                 05AW9974
//SYSOUT   DD  SYSOUT=*                                                 05AW9974
//********************************************************************* MJ040193
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMFC1 IS NOT        MJ040193
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE         MJ040193
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT    MJ040193
//********************************************************************* MJ040193
//*                                                                     05AW9974
//RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,AUDMFC1),PARM='U999'                05AW9974
//*                                                                     05AW9974
//**                                                                    05AW9974
//*****************************************************************     SD042285
//*********** COMMENT OUT AUDIT STEP FOR AGENCY FILE  ************      SD042285
//*****************************************************************     SD042285
//*UDMFC2  EXEC PGM=PWMFCPR1,REGION=4096K,PARM='AGENCY '                SD042285
//*TEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD042285
//*        DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD042285
//*NPUT    DD  DSN=P12.PWGWMF$1.MFCUSA.PROTLCS(+1),DISP=SHR             SD042285
//*UTPUT   DD  DSN=P12.PWGWMF$1.MFCUSA.PROT(+1),                        SD042285
//*            DISP=(,CATLG,DELETE),                                    SD042285
//*            SPACE=(TRK,(900,300),RLSE)                               SD042285
//*SALEER  DD  DSN=P12.PWGWMF$1.MFCUSA.WSLERR.T,                        SD042285
//*            DISP=(,CATLG,DELETE),                                    SD042285
//*            SPACE=(TRK,(900,300),RLSE)                               SD042285
//*YSUDUMP DD  SYSOUT=D                                                 SD042285
//*YSABOUT DD  SYSOUT=*                                                 SD042285
//*YSDBOUT DD  SYSOUT=*                                                 SD042285
//*YSOUT   DD  SYSOUT=*                                                 SD042285
//********************************************************************* SD042285
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMFC2 IS NOT        SD042285
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE         SD042285
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT    SD042285
//********************************************************************* SD042285
//*                                                                     SD042285
//*CGENC2 EXEC PGM=RCGEN,COND=(0,EQ,AUDMFC2),PARM='U999'                SD042285
//********************************************************************* 05AW9974
//* ADDED TWO NEW AUDIT STEPS FOR THE  MFC MGROUP FILE                  MJ014020
//********************************************************************* MJ014020
//*AUDMGP1  EXEC PGM=PWMFCMG1,REGION=4096K                              NOVE1525
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          NOVE1525 
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          NOVE1525 
//*INPUT    DD  DSN=P12.PWGWMF$1.MFC.MGRPLCS(+1),DISP=SHR               NOVE1525 
//*OUTPUT   DD  DSN=P12.PWGWMF$1.MFCMNY.MGRPROT(+1),                    NOVE1525 
//*             DISP=(,CATLG,DELETE),                                   NOVE1525 
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525 
//*WSALEER  DD  DSN=P12.PWGWMF$1.MFCMNY.MGWSLERR.T,                     NOVE1525 
//*             DISP=(,CATLG,DELETE),                                   NOVE1525 
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525 
//*SYSUDUMP DD  SYSOUT=D                                                NOVE1525 
//*SYSABOUT DD  SYSOUT=*                                                NOVE1525 
//*SYSDBOUT DD  SYSOUT=*                                                NOVE1525 
//*SYSOUT   DD  SYSOUT=*                                                NOVE1525 
//********************************************************************* MJ014020
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMGP1 IS NOT        MJ014020
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE         MJ014020
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT    MJ014020
//********************************************************************* MJ014020
//*                                                                     MJ014020
//*RCGENM1 EXEC PGM=RCGEN,COND=(0,EQ,AUDMGP1),PARM='U999'               NOVE1525
//*                                                                     MJ014020
//********************************************************************* MJ014020
//*AUDMGP2  EXEC PGM=PWMFCMG1,REGION=4096K                              NOVE1525 
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          NOVE1525 
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          NOVE1525 
//*INPUT    DD  DSN=P12.PWGWMF$1.MFCUSA.MGRPLCS(+1),DISP=SHR            NOVE1525 
//*OUTPUT   DD  DSN=P12.PWGWMF$1.MFCUSA.MGRPROT(+1),                    NOVE1525 
//*             DISP=(,CATLG,DELETE),                                   NOVE1525 
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525 
//*WSALEER  DD  DSN=P12.PWGWMF$1.MFCUSA.MGWSLERR.T,                     NOVE1525 
//*             DISP=(,CATLG,DELETE),                                   NOVE1525 
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525 
//*SYSUDUMP DD  SYSOUT=D                                                NOVE1525 
//*SYSABOUT DD  SYSOUT=*                                                NOVE1525 
//*SYSDBOUT DD  SYSOUT=*                                                NOVE1525 
//*SYSOUT   DD  SYSOUT=*                                                NOVE1525 
//********************************************************************* MJ014020
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMGP2 IS NOT        MJ014020
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE         MJ014020
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT    MJ014020
//********************************************************************* MJ014020
//*                                                                     MJ014020
//*RCGENM2 EXEC PGM=RCGEN,COND=(0,EQ,AUDMGP2),PARM='U999'               NOVE1525
//*                                                                     MJ014020
//*-------------------------------------------------------------------- AS261238
//*MGRPSCUP EXEC PGM=SCUP,REGION=512K,PARM=SELECT                       P#340710
//*SYSPRINT DD SYSOUT=*                                                 P#340710
//*SYSUT1   DD DUMMY                                                    P#340710
//*SYSUT2   DD DSN=P12.PWMD0$01.MGRP.TABLE(+1),                         P#340710
//*            DISP=(NEW,CATLG,DELETE),                                 P#340710
//*            SPACE=(TRK,(900,900),RLSE),                              P#340710
//*            DCB=(MODELDCB,DSORG=PS,LRECL=250,RECFM=FB)               P#340710
//*                                                                     AS261238
//*-------------------------------------------------------------------- AS261238
//* FTP STEP TO GET THE MGROUP FILE FROM THE FELIX SERVER.              AS261238
//* THIS FILE CONTAINS PAYROLL NUMBER, COMMISSIONALBLE AGENCY ,         AS261238
//* CONTRACT CODE FOR AN AGENT SSN.                                     AS261238
//* MGRP_TABLE_UPLOAD.CSV IS THE SPREADSHEET WHICH IS UPDATED BY        AS261238
//* BUSINESS, WE WILL RETRIVE THIS SPREADSHEET AND USE IT TO DETERMINE  AS261238
//* PAYROLL NUMBER FOR A GIVEN AGENT SSN.                               AS261238
//*-------------------------------------------------------------------- AS261238
//*                                                                     AS261238
//*FTPMGRP  EXEC PGM=FTP,REGION=2048K,PARM='FELIX  (EXIT'               P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P12.PWMD0$01.MFCP.NETRC,DISP=SHR                    P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMD0054),DISP=SHR                 P#340710
//*                                                                     AS261238
//FTPMGRP  EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMD0054)                             P#340710
//*                                                                     P#340710
//*RCGENC2 EXEC PGM=RCGEN,COND=(0,EQ,FTPMGRP),PARM='U999'               P#340710
//RCGENC2 EXEC PGM=RCGEN,COND=(0,EQ,FTPMGRP.MFTPROD),PARM='U999'        P#340710
//*                                                                     AS261238
//SKIPMGRP EXEC PGM=SORT                                                AS261238
//SYSOUT   DD SYSOUT=*                                                  AS261238
//SYSPRINT DD SYSOUT=*                                                  AS261238
//*SORTIN   DD DSN=P12.PWMD0$01.MGRP.TABLE(+1),DISP=SHR                 P#340710
//SORTIN   DD DSN=P12.PWMD0$01.MGRP.TABLE(0),DISP=SHR                   P#340710
//SORTOUT  DD DSN=&&TEMP1,                                              AS261238
//            DISP=(NEW,PASS),SPACE=(TRK,(900,900),RLSE),               AS261238
//            DCB=(MODELDCB,DSORG=PS,LRECL=250,RECFM=FB)                AS261238
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0055),DISP=SHR                  AS261238
//*                                                                     AS261238
//*   SORT FIELDS=COPY,SKIPREC=1                                        AS261238
//*   OUTREC IFTHEN=(WHEN=(16,13,CH,EQ,C'Policy Number'),               AS261238
//*               OVERLAY=(16:C'A',17:29,221)),                         AS261238
//*          IFTHEN=(WHEN=(16,14,CH,EQ,C'Agreement Code'),              AS261238
//*               OVERLAY=(16:C'B',17:30,220)),                         AS261238
//*          IFTHEN=(WHEN=(16,3,CH,EQ,C'LOB'),                          AS261238
//*               OVERLAY=(16:C'C',17:19,231)),                         AS261238
//*          IFTHEN=(WHEN=(16,14,CH,EQ,C'State of Issue'),              AS261238
//*               OVERLAY=(16:C'D',17:30,220)),                         AS261238
//*          IFTHEN=(WHEN=(16,13,CH,EQ,C'Date of Issue'),               AS261238
//*               OVERLAY=(16:C'E',17:29,221)),                         AS261238
//*          IFTHEN=(WHEN=(16,19,CH,EQ,C'Date of Application'),         AS261238
//*               OVERLAY=(16:C'F',17:35,215)),                         AS261238
//*          IFTHEN=(WHEN=(16,3,CH,EQ,C'All'),                          AS261238
//*               OVERLAY=(16:C'G',17:19,231))                          AS261238
//*                                                                     AS261238
//SORTMGRP EXEC PGM=SORT                                                AS261238
//SYSPRINT DD SYSOUT=*                                                  AS261238
//SYSOUT   DD SYSOUT=*                                                  AS261238
//SORTIN   DD DSN=&&TEMP1,DISP=SHR                                      AS261238
//SORTOUT  DD DSN=&&TEMP2,                                              AS261238
//            DISP=(NEW,PASS),SPACE=(TRK,(900,900),RLSE),               AS261238
//            DCB=(MODELDCB,DSORG=PS,LRECL=250,RECFM=FB)                AS261238
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0056),DISP=SHR                  AS261238
//*   SORT FIELDS=(6,9,CH,A,16,1,CH,A)                                  AS261238
//*                                                                     AS261238
//*********************************************************************         
//* VALIDATE THE MFC PROTECTION FILE                                            
//* FOR INPUT TO COMMISSION MAINLINE                                            
//*********************************************************************         
//VALMFCP  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           RAINCODE
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//INPUT    DD  DSN=P12.PWGWMF$1.MFCMNY.PROT(+1),DISP=SHR                05AW9974
//*        DD  DSN=P12.PWGWMF$1.MFCUSA.PROT(+1),DISP=SHR    FOR AGENCY  SD042285
//*         DD  DSN=P12.PWGWMF$1.MFCMNY.MGRPROT(+1),DISP=SHR            NOVE1525
//*         DD  DSN=P12.PWGWMF$1.MFCUSA.MGRPROT(+1),DISP=SHR            NOVE1525
//MGRP     DD  DSN=&&TEMP2,DISP=SHR                                     AS261238
//*MGRP1    DD  DSN=P12.PWMD0$01.MGRP.TABLE(+1),DISP=SHR                P#340710
//MGRP1    DD  DSN=P12.PWMD0$01.MGRP.TABLE(0),DISP=SHR                  P#340710
//AGTFILE  DD  DSN=VISS2.PWGWMF$1.PVUL.MCCAM,DISP=SHR                           
//*AGTFILE1 DD  DSN=VISS2.PWGWMF$1.PVUL.MCCAM.PATH,DISP=SHR                     
//GAPFILE  DD  DSN=VISS2.PWGWMF$1.GAPC.Y2K,DISP=SHR                     05AK5876
//*GAPFILE1 DD  DSN=VISS2.PWGWMF$1.GAPC.Y2K.PATH,DISP=SHR               05AK5876
//GALFILE  DD  DSN=VISS2.PWGWMF$1.GAPC.AGLKP,DISP=SHR                   05AW9974
//*GALFILE1 DD  DSN=VISS2.PWGWMF$1.GAPC.AGLKP.PATH,DISP=SHR             05AW9974
//CVS1FILE DD  DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                     PM250852
//OUTPUT   DD  DSN=P12.PWGWMF$1.MFC.PROTCONV(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//ERRVALD  DD  DSN=P12.PWGWMF$1.MFC.PROTERR(+1),                                
//             DISP=(,CATLG,CATLG),                                             
//             SPACE=(TRK,(900,300),RLSE)                                       
//WSALEERR DD  DSN=P12.PWGWMF$1.MFC.WSALEERR.T,                         AK018830
//             DISP=(,CATLG,CATLG),                                     AK018830
//             SPACE=(TRK,(900,300),RLSE)                               AK018830
//OUTERROR DD  DSN=P12.PWGWMF$1.MFC.PROT.ERR.DATA(+1),                          
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//MGRPEROR DD  DUMMY                                                    AS261238
//*    LICENSE FILE                                                             
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                                      
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              MJ014020
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0005),DISP=SHR                          
//*********************************************************************         
//*DSN SYSTEM(DB21) RETRY(0) TEST(0)                                            
//*RUN PROGRAM(PWMFCPRO) PLAN(PWMFCPRO)                                         
//*END                                                                          
//*                                                                     SD036582
//SRTVALD EXEC PGM=SORT,REGION=2548K                                    SD036582
//SYSOUT   DD  SYSOUT=*                                                 SD036582
//SORTIN   DD  DSN=P12.PWGWMF$1.MFC.PROTCONV(+1),                       SD036582
//             DISP=SHR                                                 SD036582
//SORTOUT  DD  DSN=P12.PWGWMF$1.MFC.PROTCONV.SORT.T,                    SD036582
//             DISP=(,CATLG,DELETE),                                    SD036582
//             SPACE=(CYL,(5,5),RLSE)                                   SD036582
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0037),DISP=SHR                  SD036582
//*                                                                     SD036582
//*    SORT FIELDS=(1,1,PD,A,2,5,PD,A)                                  SD036582
//*                                                                     SD036582
//********************************************************************* SD036582
//* RECONCILIATION REPORT FOR LIFE CASES                                SD036582
//********************************************************************* SD036582
//LIFERPT  EXEC PGM=PWMFPROT,REGION=4096K                               SD036582
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD036582
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD036582
//INPUT    DD  DSN=P12.PWGWMF$1.MFC.PROTCONV.SORT.T,DISP=SHR            SD036582
//SUMMRPT  DD  DSN=P12.PWGWMF$1.MFC.LIFEREPT(+1),                       SD036582
//             DISP=(,CATLG,DELETE),                                    SD036582
//             SPACE=(CYL,(5,5),RLSE)                                   SD036582
//SYSOUT   DD  SYSOUT=*                                                 SD036582
//SYSUDUMP DD  SYSOUT=*                                                 SD036582
//*                                                                     SD036582
//*                                                                     SD036582
//*********************************************************************         
//*VERIFY  STEP FOR THE VSAM CLUSTER                                            
//*********************************************************************         
//VERMCCH  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGWMFC6),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWGWMFC6),DISP=SHR                    C090MIG 
//*********************************************************************         
//VERGAPC  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFCF),DISP=SHR                   05AK5876
//********************************************************************* 05AK5876
//VERGAPL  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        05AW9974
//SYSPRINT DD SYSOUT=*                                                  05AW9974
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGWMFCM),DISP=SHR                   05AW9974
//********************************************************************* 05AW9974
//VERLICE  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGWMFC7),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWGWMFC7),DISP=SHR                    C090MIG 
//*                                                                     SD036532
//********************************************************************* SD036532
//*  GENERATE RAW SUMMERY REPORT FOR AGENCY POLICIES.                   SD036532
//********************************************************************* SD036532
//AGYREPT  EXEC PGM=PWAGYRPT,REGION=512K                                SD036532
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD036532
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD036532
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SD036532
//INPUT    DD  DSN=P12.PWGWMF$1.MFCMNY.PROT(+1),DISP=SHR                SD036532
//*        DD  DSN=P12.PWGWMF$1.MFCUSA.PROT(+1),DISP=SHR  FOR AGENCY    SD042285
//*        DD  DSN=P12.PWGWMF$1.MFCMNY.MGRPROT(+1),DISP=SHR             NOVE1525
//*        DD  DSN=P12.PWGWMF$1.MFCUSA.MGRPROT(+1),DISP=SHR             NOVE1525
//SUMMRPT  DD  DSN=P12.PWGWMF$1.MFC.AGENCY.SUMMREPT(+1),                SD036532
//             DISP=(,CATLG,DELETE),                                    SD036532
//             SPACE=(CYL,(5,5),RLSE)                                   SD036532
//SYSOUT   DD  SYSOUT=*                                                 SD036532
//SYSABOUT DD  SYSOUT=D                                                 SD036532
//SYSDBOUT DD  SYSOUT=D                                                 SD036532
//SYSUDUMP DD  SYSOUT=D                                                 SD036532
//*                                                                     SD036532
//*                                                                     SD036532
//********************************************************************          
//* RECREATE EMPTY GEN 1 AFTER P12.COMMXXXX.MFC.PROTLCS CLEANED UP              
//********************************************************************          
//*                                                                             
//*SCUPPTEM EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.COMMXXXX.MFC.PROTLCS.G0001V00,                  RAINCODE
//SCUPPTEM EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT   DD  DSN=P12.COMMXXXX.MFC.PROTLCS.G0001V00,                  RAINCODE
//             DISP=(,CATLG,DELETE),                                    05MJ6513
//             SPACE=(TRK,(1,1),RLSE),                                  05MJ6513
//             DCB=(LRECL=120,DSORG=PS,RECFM=FB)                        05MJ6513
//SYSIN    DD  *                                                        RAINCODE
     SORT FIELDS=COPY                                                   RAINCODE
/*                                                                      RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 05MJ6513
//********************************************************************  SD042285
//*CUPPTM2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                         SD042285
//*YSUT1   DD  DUMMY                                                    SD042285
//*YSUT2   DD  DSN=P12.COMMXXXX.MFCUSA.PROTLCS.G0001V00,                SD042285
//*            DISP=(,CATLG,DELETE),                                    SD042285
//*            SPACE=(TRK,(1,1),RLSE),                                  SD042285
//*            DCB=(LRECL=120,DSORG=PS,RECFM=FB)                        SD042285
//*YSPRINT DD  SYSOUT=*                                                 SD042285
//********************************************************************  MJ014020
//* RECREATE EMPTY GEN 1 OF P12.COMMXXXX.MFC.MGRPLCS                    MJ014020
//********************************************************************  MJ014020
//*SCUPMGN2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.COMMXXXX.MFC.MGRPLCS.G0001V00,                  RAINCODE
//*SCUPMGN2 EXEC PGM=SORT,REGION=64K                                    NOVE1525
//*SORTIN   DD  DUMMY                                                   NOVE1525
//*SORTOUT   DD  DSN=P12.COMMXXXX.MFC.MGRPLCS.G0001V00,                 NOVE1525
//*             DISP=(,CATLG,DELETE),                                   NOVE1525
//*             SPACE=(TRK,(1,1),RLSE),                                 NOVE1525
//*             DCB=(LRECL=150,DSORG=PS,RECFM=FB)                       NOVE1525
//*SYSIN    DD  *                                                       NOVE1525
//*   SORT FIELDS=COPY                                                  NOVE1525
//*                                                                     NOVE1525
//*SYSPRINT DD  SYSOUT=*                                                NOVE1525
//*                                                                     MJ014020
//********************************************************************  MJ014020
//* RECREATE EMPTY GEN 1 OF P12.COMMXXXX.MFCUSA.MGRPLCS                 MJ014020
//********************************************************************  MJ014020
//*SCUPMGU2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.COMMXXXX.MFCUSA.MGRPLCS.G0001V00,               RAINCODE
//*SCUPMGU2 EXEC PGM=SORT,REGION=64K                                    NOVE1525
//*SORTIN   DD  DUMMY                                                   NOVE1525
//*SORTOUT   DD  DSN=P12.COMMXXXX.MFCUSA.MGRPLCS.G0001V00,              NOVE1525
//*             DISP=(,CATLG,DELETE),                                   NOVE1525
//*             SPACE=(TRK,(1,1),RLSE),                                 NOVE1525
//*             DCB=(LRECL=150,DSORG=PS,RECFM=FB)                       NOVE1525
//*SYSPRINT DD  SYSOUT=*                                                NOVE1525
//*SYSOUT   DD  SYSOUT=*                                                NOVE1525
//*SYSIN    DD  *                                                       NOVE1525
//*  SORT FIELDS=COPY                                                   NOVE1525
//*                                                                     NOVE1525
//********************************************************************  AK018830
//*SCUP ALL THE WHOLE SALE ERROR FILE INTO ONE - THIS FILE WILL BE      AK018830
//*INPUT TO THE DAILY JOB PWMD0$01.                                     AK018830
//**********************************************************************AK018830
//*SCUPWSAL EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P12.PWGWMF$1.MFCMNY.WSLERR.T,DISP=SHR               RAINCODE
//SCUPWSAL EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SORTIN   DD  DSN=P12.PWGWMF$1.MFCMNY.WSLERR.T,DISP=SHR                RAINCODE
//*        DD  DSN=P12.PWGWMF$1.MFCUSA.WSLERR.T,DISP=SHR                SD042285
//*        DD  DSN=P12.PWGWMF$1.MFCMNY.MGWSLERR.T,DISP=SHR              NOVE1525
//*        DD  DSN=P12.PWGWMF$1.MFCUSA.MGWSLERR.T,DISP=SHR              NOVE1525
//         DD  DSN=P12.PWGWMF$1.MFC.WSALEERR.T,DISP=SHR                 AK018830
//*SYSUT2   DD  DSN=P12.PWGWMF$1.MFC.WSALERR(+1),                       RAINCODE
//SORTOUT   DD  DSN=P12.PWGWMF$1.MFC.WSALERR(+1),                       RAINCODE
//             DISP=(,CATLG,DELETE),                                    AK018830
//             SPACE=(TRK,(1000,50),RLSE),                              AK018830
//             DCB=(MODELDCB)                                           AK018830
//SYSOUT   DD SYSOUT=*                                                  RAINCODE
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 AK018830
//*                                                                     SD056601
//**********************************************************************SD056601
//CLEAN1   EXEC PGM=IDCAMS,REGION=2048K                                 SD056601
//SYSPRINT DD   SYSOUT=*                                                SD056601
//SYSIN    DD   DSN=SYS2.COMM.CTCLIB(PWGWMFC8),DISP=SHR                 SD056601
//**********************************************************************SD056601
//*                                                                     SD056601
//********************************************************************* SD036532
//*                       INFOPAC STEPS                               * SD036532
//********************************************************************* SD036532
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWMFS1',              
//         PFIX1='VDEB2.PWGWMF$1',RUN='PWGWMFS2',SYSOUT='*',                    
//         PFIX2='P12.PWGWMF$1'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGWMF$1),FREE=CLOSE                           
//INFOPAC.RIS1L991 DD DSN=P12.PWGWMF$1.MFC.AGENCY.SUMMREPT(+1),DISP=SHR         
//INFOPAC.RIS1L997 DD DSN=P12.PWGWMF$1.MFC.LIFEREPT(+1),DISP=SHR                
//*                                                                             
//*                                                                             
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGWMF$1.MFC.AGENCY.SUMMREPT(+1),                    P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGWMF$1.MFC.LIFEREPT(+1),                           P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
