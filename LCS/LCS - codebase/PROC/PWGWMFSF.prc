//**********************************************************************        
//*                                                                    *        
//*  PROC           :  PWGWMFSF, ON SYS2.RETAIL.PROCLIB                *        
//*                                                                    *        
//*  PRODUCTION JOB :  PWGWMF$F                                        *        
//*                                                                    *        
//*  APPLICATION    :  LIFE COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN       :  ON EVERY THURSDAY CYCLE                         *        
//*                                                                    *        
//*  PROJECT LEADER :  NADINE LEBRANTI                                 *        
//*                                                                    *        
//*  FUNCTION:  TO TAKE IN THE FEED FROM AGENCY FROM THURSDAY CYCLE    *        
//*             ( THIS JOB WILL RUN MOST OF THE TIME ON FRIDAY MORNING)*        
//**********************************************************************        
//*  LAST UPDATED:                                                              
//*  DATE       PR #     PROGRAMMER     COMMENTS                                
//*  -------    -------- -------------- --------------------------------        
//*  07/15/19   P#340710  RABINDRA      MFT SET UP CHANGE FOR MFT       P#340710
//*                                     PROJECT FOR FTP STEP FTPMGRP    P#340710
//*  02/18/19   P#340710  RABINDRA      MFT SET UP CHANGE FOR MFT       P#340710
//*                                     PROJECT                         P#340710
//*  05/02/16   16-261238 ANKANA SAHA   CREATE MGROUP TABLE TO          AS261238
//*                                     CORRECTLY ASSIGN AGENTS         AS261238
//*                                     WHEN MULTIPLES EXIST.           AS261238
//*  02/04/16   16-250852 SNEHA         ALL JHFN OVERRIDE RATES CHANGES PM250852
//*                                     FOR ALL PRODUCTS IN ALL         PM250852
//*                                     DURATIONS- INTRODUCTION OF CVS1 PM250852
//*                                     FILE FOR RATE PROCESSING OF LIFEPM250852
//*                                     POLICIES FOR PWMFCPRO.          PM250852
//*  11/16/12   12-122708 SAGAR SAXENA  CHANGES DUE TO DECOMMISSION OF  PM122708
//*                                     GARB FILE                       PM122708
//*  10/27/11   11-78126 DEBAJYOTI      AUDIT CHECK TO COMPARE LATEST   DS078126
//*                                     AND PREVIOUS DAY'S AYTC FILES   DS078126
//*  11/16/10   10-64937 PRIYANKA       ASSIGN CONTRACT CODE TO JHFN    PP064937
//*                                     OVERRIDE TRANSACTIONS.          PP064937
//*  08/31/10   10-59816 PRIYANKA       CHANGES TO INCLUDE GAL VSAM FILEPP059816
//*  11/26/09   09-56601 SHRISHANT      ADDED RCGEN STEP FOR THE       *SD056601
//*                                     FTP STEP.                      *SD056601
//*  03/16/09   09-42285 SHRISHANT      CHANGES TO PROCESS COMBINE FILE SD042285
//*                                     FOR AGENCY/TRUECOMP.            SD042285
//*  12/29/08   07-07741  M JHA         JHFN COMP REDESIGN CHANGES     *MJ070741
//*  01/31/08   08-36532 SHRISHANT      ADD REPORT FOR AGENCY POLICIES. SD036532
//*  01/18/08   CQ37716  MUDIT N        ADD SALVAGE LOOK UP VSAM FILE   MN037716
//*                                     FOR COMMISSION RECORD PROCESS   MN037716
//*  06/11/07   CQ18830  NILESH J       CREATE ERROR REPORT AS A PART   NJ030936
//*                                     OF WHOLESALE JHFN PROJECT       NJ030936
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE ISRSUPC TO COMPARE,     RAINCODE
//*                                     IKJEFT1B TO XMITIP .            RAINCODE
//* 15/11/25  M-GROUP   COGNIZANT       REMOVED USA & MNY FILES AS PART NOVE1525
//*                                     OF MGROUP MODERNIZATION PROJECT NOVE1525
//*                                                                             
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
//*                                                                             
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
//RCGEN1  EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE1)   DS078126
//********************************************************************* DS078126
//*COMPARE2 EXEC PGM=ISRSUPC,PARM=(NOLISTL,LINECMP)                     RAINCODE
//*COMPARE2 EXEC PGM=COMPARE,PARM=(NOLISTL,LINECMP)                     NOVE1525
//*                                                                     NOVE1525
//*FILE1 DD DSN=P12.COMMXXXX.MFC.MGRPLCS(0),DISP=SHR                    NOVE1525 
//*FILE2 DD DSN=P12.PPXD0$01.MFC.MGRPLCS(0),DISP=SHR                    NOVE1525 
//*                                                                     NOVE1525 
//**********************************************************************DS078126
//*RCGEN2  EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE2)  NOVE1525 
//********************************************************************* DS078126
//*COMPARE3 EXEC PGM=ISRSUPC,PARM=(NOLISTL,LINECMP)                     RAINCODE
//*COMPARE3 EXEC PGM=COMPARE,PARM=(NOLISTL,LINECMP)                     NOVE1525
//*                                                                     NOVE1525
//*FILE1 DD DSN=P12.COMMXXXX.MFCUSA.MGRPLCS(0),DISP=SHR                 NOVE1525 
//*FILE2 DD DSN=P12.PPXD0$01.MFCUSA.MGRPLCS(0),DISP=SHR                 NOVE1525 
//*                                                                     DS078126
//**********************************************************************DS078126
//*RCGEN3  EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE3)  NOVE1525 
//**********************************************************************DS078126
//*********************************************************************         
//CLEAN1   EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD   SYSOUT=*                                                        
//SYSIN    DD   DSN=SYS2.COMM.CTCLIB(PWGWMFF1),DISP=SHR                         
//*********************************************************************         
//*********************************************************************         
//AUDMFC1  EXEC PGM=PWMFCPR1,REGION=4096K,PARM='TRUCOMP'                        
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//INPUT    DD  DSN=P12.COMMXXXX.MFC.PROTLCS(0),DISP=SHR                         
//OUTPUT   DD  DSN=P12.PWGWMF$F.MFCMNY.PROT,                                    
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//WSALEER  DD  DSN=P12.PWGWMF$F.MFCMNY.WSLERR.T,                        NJ030936
//             DISP=(,CATLG,DELETE),                                    NJ030936
//             SPACE=(TRK,(900,300),RLSE)                               NJ030936
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSABOUT DD  SYSOUT=*                                                         
//SYSDBOUT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*                                                                             
//*********************************************************************         
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMFC1 IS NOT                
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE                 
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT            
//*********************************************************************         
//RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,AUDMFC1),PARM='U999'                        
//*                                                                     SD042285
//*********** COMMENT OUT AUDIT STEP FOR AGENCY FILE  ************      SD042285
//*AUDMFC2  EXEC PGM=PWMFCPR1,REGION=4096K,PARM='AGENCY '               SD042285
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SD042285
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SD042285
//*INPUT    DD  DSN=P12.COMMXXXX.MFCUSA.PROTLCS(0),DISP=SHR             SD042285
//*OUTPUT   DD  DSN=P12.PWGWMF$F.MFCUSA.PROT,                           SD042285
//*             DISP=(,CATLG,DELETE),                                   SD042285
//*             SPACE=(TRK,(900,300),RLSE)                              SD042285
//*WSALEER  DD  DSN=P12.PWGWMF$F.MFCUSA.WSLERR.T,                       SD042285
//*             DISP=(,CATLG,DELETE),                                   SD042285
//*             SPACE=(TRK,(900,300),RLSE)                              SD042285
//*SYSUDUMP DD  SYSOUT=D                                                SD042285
//*SYSABOUT DD  SYSOUT=*                                                SD042285
//*SYSDBOUT DD  SYSOUT=*                                                SD042285
//*SYSOUT   DD  SYSOUT=*                                                SD042285
//********************************************************************* SD042285
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMFC2 IS NOT        SD042285
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE         SD042285
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT    SD042285
//********************************************************************* SD042285
//*RCGENC2 EXEC PGM=RCGEN,COND=(0,EQ,AUDMFC2),PARM='U999'               SD042285
//********************************************************************* SD042285
//*AUDMGP1  EXEC PGM=PWMFCMG1,REGION=4096K                              NOVE1525         
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          NOVE1525         
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          NOVE1525         
//*INPUT    DD  DSN=P12.COMMXXXX.MFC.MGRPLCS(0),DISP=SHR                NOVE1525         
//*OUTPUT   DD  DSN=P12.PWGWMF$F.MFCMNY.MGRPROT,                        NOVE1525         
//*             DISP=(,CATLG,DELETE),                                   NOVE1525         
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525         
//*WSALEER  DD  DSN=P12.PWGWMF$F.MFCMNY.MGWSLERR.T,                     NOVE1525 
//*             DISP=(,CATLG,DELETE),                                   NOVE1525 
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525 
//*SYSUDUMP DD  SYSOUT=D                                                NOVE1525         
//*SYSABOUT DD  SYSOUT=*                                                NOVE1525         
//*SYSDBOUT DD  SYSOUT=*                                                NOVE1525         
//*SYSOUT   DD  SYSOUT=*                                                NOVE1525         
//*********************************************************************         
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMGP1 IS NOT                
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE                 
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT            
//*********************************************************************         
//*RCGENC3 EXEC PGM=RCGEN,COND=(0,EQ,AUDMGP1),PARM='U999'               NOVE1525          
//*********************************************************************         
//*********************************************************************         
//*AUDMGP2  EXEC PGM=PWMFCMG1,REGION=4096K                              NOVE1525         
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          NOVE1525         
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          NOVE1525         
//*INPUT    DD  DSN=P12.COMMXXXX.MFCUSA.MGRPLCS(0),DISP=SHR             NOVE1525         
//*OUTPUT   DD  DSN=P12.PWGWMF$F.MFCUSA.MGRPROT,                        NOVE1525         
//*             DISP=(,CATLG,DELETE),                                   NOVE1525         
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525         
//*WSALEER  DD  DSN=P12.PWGWMF$F.MFCUSA.MGWSLERR.T,                     NOVE1525 
//*             DISP=(,CATLG,DELETE),                                   NOVE1525 
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525 
//*SYSUDUMP DD  SYSOUT=D                                                NOVE1525         
//*SYSABOUT DD  SYSOUT=*                                                NOVE1525         
//*SYSDBOUT DD  SYSOUT=*                                                NOVE1525         
//*SYSOUT   DD  SYSOUT=*                                                NOVE1525         
//*********************************************************************         
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMGP2 IS NOT                
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE                 
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT            
//*********************************************************************         
//*RCGENC4 EXEC PGM=RCGEN,COND=(0,EQ,AUDMGP2),PARM='U999'               NOVE1525         
//*********************************************************************         
//*-------------------------------------------------------------------- AS261238
//*MGRPSCUP EXEC PGM=SCUP,REGION=512K,PARM=SELECT                       P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*SYSUT1   DD  DUMMY                                                   P#340710
//*SYSUT2   DD  DSN=P12.PWMD0$01.MGRP.TABLE(+1),                        P#340710
//*             DISP=(NEW,CATLG,DELETE),                                P#340710
//*             SPACE=(TRK,(900,900),RLSE),                             P#340710
//*             DCB=(MODELDCB,DSORG=PS,LRECL=250,RECFM=FB)              P#340710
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
//VALMFCP  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60          
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//INPUT    DD  DSN=P12.PWGWMF$F.MFCMNY.PROT,DISP=SHR                            
//*        DD  DSN=P12.PWGWMF$F.MFCUSA.PROT,DISP=SHR       FOR AGENCY   SD042285
//*        DD  DSN=P12.PWGWMF$F.MFCUSA.MGRPROT,DISP=SHR                 NOVE1525        
//*        DD  DSN=P12.PWGWMF$F.MFCMNY.MGRPROT,DISP=SHR                 NOVE1525        
//MGRP     DD  DSN=&&TEMP2,DISP=SHR                                     AS261238
//*MGRP1    DD  DSN=P12.PWMD0$01.MGRP.TABLE(+1),DISP=SHR                P#340710
//MGRP1    DD  DSN=P12.PWMD0$01.MGRP.TABLE(0),DISP=SHR                  P#340710
//AGTFILE  DD  DSN=VISS2.PWMD0$01.PVUL.MCCAM,DISP=SHR                           
//*AGTFILE1 DD  DSN=VISS2.PWMD0$01.PVUL.MCCAM.PATH,DISP=SHR             RAINCODE
//GAPFILE  DD  DSN=VISS2.PWMD0$01.GAPC.Y2K,DISP=SHR                             
//*GAPFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.Y2K.PATH,DISP=SHR               RAINCODE
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                           
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             RAINCODE
//CVS1FILE DD  DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                     PM250852
//OUTPUT   DD  DSN=P12.PWGWMF$F.MFC.PROTCONV(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//ERRVALD  DD  DSN=P12.PWGWMF$F.MFC.PROTERR,                                    
//             DISP=(,CATLG,CATLG),                                             
//             SPACE=(TRK,(900,300),RLSE)                                       
//WSALEERR DD  DSN=P12.PWGWMF$F.MFC.WSALEERR.T,                         NJ030936
//             DISP=(,CATLG,CATLG),                                     NJ030936
//             SPACE=(TRK,(900,300),RLSE)                               NJ030936
//OUTERROR DD  DSN=P12.PWGWMF$F.ERR.DATA,                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//MGRPEROR DD  DUMMY                                                    AS261238
//*    LICENSE FILE                                                             
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                                      
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                                      
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0005),DISP=SHR                          
//*                                                                             
//**DSN SYSTEM(DB21) RETRY(0) TEST(0)                                           
//**RUN PROGRAM(PWMFCPRO) PLAN(PWMFCPRO)                                        
//**END                                                                         
//********************************************************************          
//*---------------------------------------------------------------------        
//VERMCCH  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL6),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWMDVUL6),DISP=SHR                    C090MIG 
//*                                                                             
//VERGAPC  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0022),DISP=SHR                           
//*                                                                             
//VERGAP2  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0029),DISP=SHR                           
//*                                                                             
//VERLICE  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL7),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWMDVUL7),DISP=SHR                    C090MIG 
//*********************************************************************         
//*CRLABL1  EXEC PGM=PWVULLB1,REGION=4096K,COND=(0,NE)                  DS078126
//CRLABL1  EXEC PGM=PWVULLB1,REGION=4096K,COND=(6,LT)                   RAINCODE
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                              
//LABLMAST DD  DSN=P12.PWGWMF$F.LABEL,DISP=(,CATLG,DELETE),                     
//             LABEL=(,SUL),SPACE=(TRK,(01,01),RLSE),                           
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*********************************************************************         
//ERRRPT   EXEC PGM=PWMFERPT,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//ERRDD    DD  DSN=P12.PWGWMF$F.MFC.PROTERR,DISP=SHR                            
//REPDD    DD  DSN=P12.PWGWMF$F.MFC.ERRRPT(+1),                                 
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(1,5),RLSE)                                           
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*********************************************************************         
//PWMFCHDR EXEC PGM=PWMFCHDR,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//INPUT    DD  DSN=P12.PWGWMF$F.ERR.DATA,DISP=SHR                               
//OUTPUT   DD  DSN=P12.PWGWMF$F.ERR.DATA.COMA(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*********************************************************************         
//* FTP STEP TO PUT THE FILE P12.PWGWMF$F.ERR.DATA.COMA(+1)           *         
//* DOWN TO THE FELIX/COMM SERVER                                     *         
//*********************************************************************         
//*FTPPUT   EXEC PGM=FTP,REGION=2048K,PARM='FELIX  (EXIT'               P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P12.PWMD0$01.MFCP.NETRC,DISP=SHR                    P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGWMFF2),DISP=SHR                 P#340710
//FTPPUT   EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWGWMFF2)                             P#340710
//*                                                                             
//*RCGENC5 EXEC PGM=RCGEN,COND=(0,EQ,FTPPUT),PARM='U999'                P#340710
//RCGENC5 EXEC PGM=RCGEN,COND=(0,EQ,FTPPUT.MFTPROD),PARM='U999'         P#340710
//*                                                                             
//********************************************************************* NJ030936
//* CREATE THE ERROR REPORT.                                            NJ030936
//********************************************************************* NJ030936
//ERRRPT1  EXEC PGM=PWMFWSER,REGION=4096K                               NJ030936
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ030936
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ030936
//ERRDD    DD  DSN=P12.PWGWMF$F.MFCMNY.WSLERR.T,DISP=SHR                NJ030936
//*        DD  DSN=P12.PWGWMF$F.MFCUSA.WSLERR.T,DISP=SHR                SD042285
//*        DD  DSN=P12.PWGWMF$F.MFCMNY.MGWSLERR.T,DISP=SHR              NOVE1525
//*        DD  DSN=P12.PWGWMF$F.MFCUSA.MGWSLERR.T,DISP=SHR              NOVE1525
//         DD  DSN=P12.PWGWMF$F.MFC.WSALEERR.T,DISP=SHR                 NJ030936
//REPDD    DD  DSN=P12.PWGWMF$F.MFC.WSALE.ERRRPT(+1),                   NJ030936
//             DISP=(,CATLG,DELETE),                                    NJ030936
//             SPACE=(CYL,(1,5),RLSE)                                   NJ030936
//SYSOUT   DD  SYSOUT=*                                                 NJ030936
//SYSUDUMP DD  SYSOUT=D                                                 NJ030936
//*                                                                             
//*********************************************************************         
//* CREATE THE COMMISSION RECORD FROM THE PROTECTION AND THE WEALTH             
//* FILE.                                                                       
//*********************************************************************         
//EXMFCCM  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60          
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//INMFC    DD  DSN=P12.PWGWMF$F.MFC.PROTCONV(+1),                               
//             DISP=SHR                                                         
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                      
//OUTCOMM  DD  DSN=P12.PWGWMF$F.MFCCOMM,                                        
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),SPACE=(TRK,(100,30),RLSE)                   
//ERRVALD  DD  DSN=P12.PWGWMF$F.MFC.COMMERR(+1),                                
//             DISP=(,CATLG,DELETE),SPACE=(TRK,(100,30),RLSE)                   
//*                                                                             
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR                    
//*                                                                             
//*  SALVAGE LOOK UP FILE                                               MN037716
//SALFILE  DD  DSN=VISS2.PWMD0$01.SALV.AGLKP,DISP=SHR                   MN037716
//*SALFILE1 DD  DSN=VISS2.PWMD0$01.SALV.AGLKP.PATH,DISP=SHR             RAINCODE
//*                                                                     MN037716
//*  MGROUP VSAM FILE                                                           
//VSAMGRUP  DD  DSN=VISS2.ISSGROUK,DISP=SHR                                     
//*                                                                             
//*  GAIF  PROFILE                                                              
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                            
//*                                                                             
//*  GARB FILE                                                          PP064937
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM122708
//*                                                                     PP064937
//*    LICENSE FILE                                                             
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                                      
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0007),DISP=SHR                          
//*  DSN SYSTEM(DB21) RETRY(0) TEST(0)                                          
//*  RUN PROGRAM(PWMFCCM1) PLAN(PWMFCCM1)                                       
//*  END                                                                        
//*                                                                             
//*                                                                             
//VERSAL2  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        MN037716
//SYSPRINT DD SYSOUT=*                                                  MN037716
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0036),DISP=SHR                   MN037716
//*---------------------------------------------------------------------        
//* NOTE: CVS1 FILE VISS2.COMMXXXX.CVS1.Y2K HAS BEEN ADDED TO THE STEP  PM122708
//*     BELOW TO FIND OUT IF THE TRANSACTION IS A JHFN AGENCY OR NOT.   PM122708
//*---------------------------------------------------------------------        
//*PWGW0150 EXEC PGM=PNOWGW01,REGION=4M,COND=(0,NE)                     DS078126
//PWGW0150 EXEC PGM=PNOWGW01,REGION=4M,COND=(6,LT)                      RAINCODE
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//DATEFILE DD  DSN=P11.XXXXXXXX.WA00D.Y2K,DISP=SHR                              
//*                                                                             
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                            
//*                                                                             
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                                      
//*                                                                             
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM122708
//*                                                                             
//*GALFILE ADDED                                                        PP059816
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   PP059816
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             RAINCODE
//*                                                                     PP059816
//COMMIS   DD  DSN=P12.PWGWMF$F.LABEL,DISP=SHR,                                 
//             LABEL=(,SUL)                                                     
//         DD  DSN=P12.PWGWMF$F.MFCCOMM,DISP=SHR,                               
//             LABEL=(,SUL)                                                     
//*                                                                             
//*-------- GOES TO S.T.E.P. (DSTEP$02) --------------------------------        
//STEPDD   DD  DSN=P12.PWGWMF$F.WWG0.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),                      
//             UNIT=SYSDA,SPACE=(TRK,(500,200),RLSE)                            
//*                                                                             
//OVRDDD   DD  DSN=P12.PWGWMF$F.WWG2D.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//*            UNIT=(DEBUG,4),                                                  
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(1000,450),RLSE)                                      
//*                                                                             
//* THIS FILE CARIES THE MGROUP OVERRIDE RECORDS WHICH WILL BE TAKEN            
//* INTO PNOWGM15                                                               
//MGRPOVR  DD  DSN=P12.PWGWMF$F.WWG2M.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             SPACE=(TRK,(1000,450),RLSE),                                     
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)                       
//*                                                                             
//AGNTDD   DD  DSN=P12.PWGWMF$F.WWG3D.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//*            UNIT=(DEBUG,4),                                                  
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(1000,450),RLSE)                                      
//*                                                                             
//IPADD    DD  DSN=P12.PWGWMF$F.WWG7D.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(600,300),RLSE)                                       
//*                                                                             
//SALVDD   DD  DSN=P12.PWGWMF$F.WWG6D.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(600,300),RLSE)                                       
//*                                                                             
//POSTDD   DD  DSN=P12.PWGWMF$F.WWG5D.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(600,300),RLSE)                                       
//*                                                                             
//* ------- WEEKLY GA COMMISSION JOURNAL -  PWGW0$07 -------------------        
//JRNLDD   DD  DSN=P12.PWGWMF$F.WWGJ.T,DISP=(,CATLG,DELETE),                    
//             UNIT=SYSDA,SPACE=(TRK,(2400,800),RLSE),                          
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),                      
//             LABEL=(,SUL)                                                     
//*------- DATA SET NAME CHANGED FOR TUCKER ANTHONY --------------------        
//*                                                                             
//*--------GOES TO IVA MONTHLY PROCESSING - PWGW0$04 -------------------        
//*                                                                             
//*  WWG1D NO LONGER WRITTEN.  WRITE STATEMENT IN PROGRAM COMMENTED OUT         
//*---------------------------------------------------------------------        
//IVADD    DD  DSN=P12.PWGWMF$F.WWG1D.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),                      
//             UNIT=SYSDA,SPACE=(TRK,(60,40),RLSE)                              
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//COMLIST  DD  DSN=P12.PWGWMF$F.WWGT.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                             
//*             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FBA)             RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=152,RECFM=FBA)              RAINCODE
//*                                                                             
//********************************************************************* MJ070741
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP PWGW0150 IS GREATER   MJ070741
//* THAN 8. IF THE GARB FILE IS NOT PROPER, IT WILL PUT A RETURN CODE   MJ070741
//* OF 12.                                                              MJ070741
//********************************************************************* MJ070741
//*                                                                     MJ070741
//RCGENC6 EXEC PGM=RCGEN,COND=(8,GE,PWGW0150),PARM='U999'               SD056601
//*                                                                     MJ070741
//*---------------------------------------------------------------------MJ070741
//*VERIFY  STEP FOR THE VSAM CLUSTERS - GARB                            MJ070741
//*---------------------------------------------------------------------MJ070741
//VERWR001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        MJ070741
//SYSPRINT DD SYSOUT=*                                                  MJ070741
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(GARBVRFY),DISP=SHR                   MJ070741
//*                                                                     MJ070741
//*---------------------------------------------------------------------MJ070741
//********************************************************************* MJ070741
//******************************************************************            
//*PWGW0165 EXEC PGM=PNOWGW02,REGION=4096K,COND=(0,NE),                 DS078126
//PWGW0165 EXEC PGM=PNOWGW02,REGION=4096K,COND=(6,LT),                  RAINCODE
//         PARM=3000200000                                                      
//*                                                                             
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                             
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                             
//*                                                                             
//*------ WEEKLY COMMISSION JOURNAL (REFLECTS TUCKER ANTHONY CHANGE) ---        
//COMMRECD DD  DSN=P12.PWGWMF$F.WWGJ.T,DISP=OLD,                                
//             LABEL=(,SUL)                                                     
//*                                                                             
//ERRCOMRD DD  DUMMY                                                            
//*-------DEDICATED AGENCY FILE-----------------------------------------        
//DEDICATE DD  DSN=P12.PWGWMF$F.WDED.T,DISP=(,CATLG,DELETE),                    
//             UNIT=SYSDA,LABEL=(,SUL),                                         
//             SPACE=(TRK,(500,100),RLSE),                                      
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                       
//*                                                                             
//*                                                                             
//*-------WILL BE GTP'D FOR JOURNAL LIST -------------------------------        
//JOURNAL  DD  DSN=P12.PWGWMF$F.WWGA(+1),DISP=(,CATLG,DELETE),                  
//             UNIT=SYSDA,LABEL=(,SUL),                                         
//             SPACE=(TRK,(500,100),RLSE),                                      
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                       
//*                                                                             
//*-------GA JOURNAL FILE FOR RIDS -------------------------------------        
//RIDSJNL  DD  DSN=P12.PWGWMF$F.RIDS.T,DISP=(,CATLG,DELETE),                    
//             UNIT=SYSDA,LABEL=(,SUL),SPACE=(TRK,(600,300),RLSE),              
//             DCB=(MODELDCB,DSORG=PS,LRECL=156,RECFM=FB)                       
//*                                                                             
//*------ WILL BE GTP'D FOR VLI ERR LIST.                                       
//ERRVLI   DD  DSN=P12.PWGWMF$F.WWGP9.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                             
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                       
//*                                                                             
//*----- TEMPORARY GAAP FILE TO BE SORTED IN SORTSTEP ------------------        
//GAPFILE  DD  DSN=P12.PWGWMF$F.WGGP.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                             
//             DCB=(DSORG=PS,RECFM=FB,LRECL=62)                                 
//*                                                                             
//*----- GAAP ERROR LISTING TO BE GTP'D --------------------------------        
//ERRGAP   DD  DSN=P12.PWGWMF$F.WGPR.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                             
//             DCB=(DSORG=PS,RECFM=FB,LRECL=62)                                 
//*                                                                             
//*----- GAAP COMMISSION RECORDS IN ERROR ------------------------------        
//ERRCOMM  DD  DSN=P12.PWGWMF$F.WGCOM.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),UNIT=SYSDA,                                         
//             SPACE=(TRK,(40,40),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)                       
//*                                                                             
//JRNLCMD  DD  DSN=P12.PWGWMF$F.COMMADEL.T,                                     
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=SYSDA,LABEL=(,SUL),                                         
//             SPACE=(TRK,(700,100),RLSE),                                      
//             DCB=(MODELDCB,DSORG=PS,LRECL=176,RECFM=FB)                       
//*                                                                             
//*                                                                     SD036532
//********************************************************************* SD036532
//*  GENERATE RAW SUMMERY REPORT FOR AGENCY POLICIES.                   SD036532
//********************************************************************* SD036532
//AGYREPT  EXEC PGM=PWAGYRPT,REGION=512K                                SD036532
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD036532
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD036532
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SD036532
//INPUT    DD  DSN=P12.PWGWMF$F.MFCMNY.PROT,DISP=SHR                    SD036532
//*        DD  DSN=P12.PWGWMF$F.MFCUSA.PROT,DISP=SHR        FOR AGENCY  SD042285
//*        DD  DSN=P12.PWGWMF$F.MFCUSA.MGRPROT,DISP=SHR                 NOVE1525
//*        DD  DSN=P12.PWGWMF$F.MFCMNY.MGRPROT,DISP=SHR                 NOVE1525
//SUMMRPT  DD  DSN=P12.PWGWMF$F.MFC.AGENCY.SUMMREPT(+1),                SD036532
//             DISP=(,CATLG,DELETE),                                    SD036532
//             SPACE=(CYL,(5,5),RLSE)                                   SD036532
//SYSOUT   DD  SYSOUT=*                                                 SD036532
//SYSABOUT DD  SYSOUT=D                                                 SD036532
//SYSDBOUT DD  SYSOUT=D                                                 SD036532
//SYSUDUMP DD  SYSOUT=D                                                 SD036532
//*                                                                     SD036532
//*                                                                     SD036532
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*********************************************************************         
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWMFF3',      P#454138
//         PFIX1='VDEB2.PWGWMF$F',RUN='PWGWMFF4',SYSOUT='*',            P#454138
//         PFIX2='P12.PWGWMF$F'                                         P#454138
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGWMF$F),FREE=CLOSE                   P#454138
//*                                                                             
//**********************************************************************        
//**********************************************************************        
//INFOPAC.RIS1L916 DD  DSN=P12.PWGWMF$F.MFC.ERRRPT(+1),DISP=SHR         P#454138
//INFOPAC.RIS1L917 DD  DSN=P12.PWGWMF$F.WWGA(+1),DISP=SHR               P#454138
//INFOPAC.RIS1L992 DD DSN=P12.PWGWMF$F.MFC.AGENCY.SUMMREPT(+1),DISP=SHR P#454138
//*                                                                             
//*                                                                             
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGWMF$F.MFC.ERRRPT(+1),                             P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGWMF$F.WWGA(+1),                                   P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGWMF$F.MFC.AGENCY.SUMMREPT(+1),                    P#454138
//       INFRM=FRM3                                                     P#454138
//*                                                                     P#454138
//*                                                                     P#454138
