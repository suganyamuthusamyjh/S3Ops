//**********************************************************************
//*                                                                    *
//*  PROC:  PWGD0200                                                   *
//*                                                                    *
//*  PRODUCTION JOB: PWGD0$02                                          *
//*                                                                    *
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *
//*                                                                    *
//*  WHEN RUN:  DAILY                                                  *
//*                                                                    *
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *
//*                                                                    *
//*  FUNCTION:  CREATE DAILY GA AGT STATEMENT & DISPERSEMENT REGISTER  *
//*             THIS PROC IS CREATED FOR DAILY LIABILITY REPORTING     *
//*             (THIS IS A MINIATURE VERSION OF PWGW0200 PROC, WHICH   *
//*              IS THE WEEKLY PROC)                                   *
//*                                                                    *
//*  RESTART INSTRUCTIONS:                                             *
//*            -DO NOT RESTART THIS JOB.                               *
//*            -HOLD THE JOB PWGD0$02.                                 *03IA5246
//*            -NOTIFY COMMISSIONS TEAM IN THE MORNING.                *
//*--------------------------------------------------------------------*
//*
//*   EFF/REV    PR.      CHGD
//*    DATE      NO.      BY                  REASON
//*  --------  --------  -----------    ------------------------
//*  10/08/13   PM102129 MOHANA ROY     MGROUP AUTOMATION PROD FIX      MR102129
//*  05/24/13   PM102131 MOHANA ROY     DELMTURN DD STATEMENT IS MADE   MR102131
//*                                     DUMMY AS COMMA DELIMITED        MR102131
//*                                     OF SYSTEM TURN AROUND IS NOT    MR102131
//*                                     REQUIRED IN DAILY JOB.          MR102131
//*  07/16/12   PM111456 RAJIB AHMED    REMOVE ES1.COB74.R2V4.COBLIB    RA111456
//*  01/23/12   12-79057 RAJIB AHMED    MGROUP FEED AUTOMATION PROJECT  RA079057
//*  12/29/08   07-07741  M JHA         JHFN COMP REDESIGN CHANGES      MJ070741
//*  09/21/07     07-33357  SHRISHANT    ADD NEW FIELD M-CADURNR        SD033357
//*                                      TO MGROUP AGENT STATEMENT      SD033357
//*                                      FILE.                          SD033357
//*  08/09/06  MN017810  MUDIT N         MODIFY RECORD LENGTH FOR MGRP  MN017810
//*                                      REPORT TO ACCOMODATE PRODUCT   MN017810
//*                                      NAMES.                         MN017810
//*  05/23/06  MJ014020  M JHA           MGROUP FEED PROJECT            MJ014020
//*  09/25/03  03IA5246  I ANEDATH       UPDATE RESTART COMMENTS.       03IA5246
//*  04/28/03  03RJ4650  R. JEROME       ADD COB74 STEPLIB BECAUSE      03RJ4650
//*                                      REMOVED FROM JH LINKLIST       03RJ4650
//*  04/04/03     03DP0305  DEEPU PYLEE  NEW STEPS FOR AGENT STATEMENT  03DP0305
//*                                      DISB-REGISTER BALANCING PROJECT03DP0305
//*  11/05/01  010777    MOORTHY         CHANGE 1ST YEAR COMM & ALLOW   01OF0777
//*                      (IMR OFFSITE)   ERA ON EXCESS ON MVL-EDGE &    01OF0777
//*                                      VEP-EDGE FOR BD/BANKS.         01OF0777
//*                                      INCLUDE CHANNEL FILE           01OF0777
//*  01/23/01  WRM4769   D.CATERINO     ADJUST COND CODES FOR NEW STEPS 4769DC01
//*                                     ADDED TO THE PROC.              4769DC01
//*  01/22/01  DP000410  DEEPU          DEMU 10100 SPLIT. ADDED NEW FILEDP000410
//*                                     TURNTOTS FOR ACCOUNTING PURPOSE.DP000410
//*  08/11/23   RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*  000293   10/24/00    B. SMITH      CORRECT ISSGROUK VERIFY CARDS   DS000293
//*  000293   10/20/00    B. SMITH      REVERT TO EXPANDED ISSGROUK FILEDS000293
//********************************************************************** 
//*                                                                      
//     PROC SORT1=2400150000,SORT2=2400150000                           
//*                                                                      
//PWGW0205 EXEC PGM=IDCAMS,REGION=256K                                  
//SYSPRINT DD  SYSOUT=*                                                 
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0201),DISP=SHR                  
//*                                                                     
//* MAKE NECESSARY CHANGES TO COMM RECORDS FOR PAYEE INFORMATION        
//*                                                                     
//*ALTERMGR EXEC PGM=SCUP,REGION=640K,COND=(0,NE)                       RAINCODE
//**STEPLIB  DD  DSN=ES1.COB74.R2V4.COBLIB,DISP=SHR                     RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWX203),DISP=SHR                 RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$01.NJHFN.WWG3D(0),                        RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$02.WWG3D1.T,                              RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             UNIT=(SYSDA,4),                                         RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(1000,500),RLSE),                            RAINCODE
//*             DCB=(DSORG=PS,LRECL=679,RECFM=FB)                       RAINCODE
//*EXITDD   DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          RAINCODE
//**                                                                    RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH COBOL                                      RAINCODE
//*---------------------------------------------------------------------RAINCODE
//ALTRSCSR EXEC PGM=SORT,COND=(0,NE)                                    RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$01.NJHFN.WWG3D(0),                         RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT   DD  DSN=P10.PWGD0$02.WWG3D1.T,                              RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(1000,500),RLSE),                             RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB)                        RAINCODE
//SYSIN DD *                                                            RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//ALTERMGR EXEC PGM=PNOWXM01,REGION=640K,COND=(0,NE)                    RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUT1   DD  DSN=P12.PWGD0$01.NJHFN.WWG3D(0),                         RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SYSUT2   DD  DSN=P10.PWGD0$02.WWG3D1.T,                               RAINCODE
//             LABEL=(,SUL),DISP=OLD                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//PWGW0240 EXEC PGM=PNOWGS03,REGION=4096K,PARM=&SORT2                   
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                
//*                                                                     
//* SORTS DISPERSION OUTPUT AND PRODUCES INPUT TO AGENTS STATEMENT      
//*                                                                     
//INAGNTS  DD  DSN=P10.PWGD0$02.WWG3D1.T,DISP=SHR,                      
//             LABEL=(,SUL)                                             
//*                                                                     
//SYSOUT   DD  SYSOUT=*                                                 
//*******************************************************************   
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD          
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM              
//*   IN THE FORMAT                                                     
//*          SORT=XXYYYYYYYY                                            
//*   XX         NUMBER OF SORTWORKS                                    
//*   YYYYYYYY   ESTIMATED FILE SIZE                                    
//*******************************************************************   
//*   DEFAULTS  SORTWORKS 24 FILE-SIZE 00150000                         
//*******************************************************************   
//*                                                                     
//SRTAGNTS DD  DSN=P10.PWGD0$02.WWG3.T,DISP=(,CATLG,DELETE),            
//             LABEL=(,SUL),                                            
//             UNIT=(SYSDA,4),                                          
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS),                       
//             SPACE=(CYL,(150,20),RLSE)                                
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
//SYSUDUMP DD  SYSOUT=D                                                 
//*--------------------------------------------------------------------- 
//*  SCUP AGENCY 699 AND 499 AND CREATE THE CORPORATE PAYROLL FEEDS IN   
//*  THE REQUIRED FORMAT.                                                
//*--------------------------------------------------------------------- 
//*PWGW0245 EXEC PGM=SCUP,REGION=4096K,COND=(0,NE)                      RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$02.WWG3.T,DISP=SHR                        RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$02.CPAYROLL.AGY(+1),                      RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=SYSDA,SPACE=(CYL,(100,20),RLSE),                   RAINCODE
//*             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                       RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0204),DISP=SHR                 RAINCODE
//**     SELECT VALUE=(E,:499C:,77,2),                                  RAINCODE
//**                  (E,:699C:,77,2)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0245 EXEC PGM=SORT,REGION=4096K,COND=(0,NE)                       RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$02.WWG3.T,DISP=SHR                         RAINCODE
//SORTOUT  DD  DSN=P11.PWGD0$02.CPAYROLL.AGY(+1),                       RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(100,20),RLSE),                    RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0204),DISP=SHR                  RAINCODE
//*     SELECT VALUE=(E,:499C:,77,2),                                   RAINCODE
//*                  (E,:699C:,77,2)                                    RAINCODE
//*                                                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//PWGW0246 EXEC PGM=PNOWGWCP,REGION=4096K                               
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         
//** INPUT FILE                                                         
//AGTDD    DD  DSN=P11.PWGD0$02.CPAYROLL.AGY(+1),                       
//             DISP=SHR                                                 
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    
//             DISP=SHR                                                 
//OUTFILE1  DD DSN=P11.PWGD0$02.CPAYROLL.AGY499(+1),                    
//             DISP=(,CATLG,DELETE),                                    
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     
//             DCB=(MODELDCB,RECFM=FB,LRECL=100,DSORG=PS)               
//OUTFILE2  DD DSN=P11.PWGD0$02.CPAYROLL.AGY699(+1),                    
//             DISP=(,CATLG,DELETE),                                    
//             UNIT=SYSDA,SPACE=(TRK,(270,270),RLSE),                   
//             DCB=(MODELDCB,RECFM=FB,LRECL=100,DSORG=PS)               
//SYSOUT   DD  SYSOUT=*                                                 
//SYSUDUMP DD  SYSOUT=*                                                 
//*                                                                     
//*-------------------------------------------------------------------- 
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    
//*--------------------------------------------------------------------- 
//VERWD006 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        
//SYSPRINT DD SYSOUT=*                                                  
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 
//*                                                                     
//*---------------------------------------------------------------------
//**********************************************************************DP000410
//*                                                                     DP000410
//* LOAD COMM_ACCOUNT TABLE FROM WWG3.T FILE                            DP000410
//* THIS TABLE WILL BE ACCESSED IN THE PWGD0600 PROC (PROGRAM : CASHBK) DP000410
//* TO PRODUCE THE CASHBOOK (WITH 10100 REPORTING-ELEMENTS SPLITTED)    DP000410
//**********************************************************************DP000410
//*                                                                     DP000410
//LOAD1 EXEC DB2JPLOA,SIZE=4096K,SYSTEM='DB21',                         DP000410
//          UID='ACCTLOAD',                                             DP000410
//          SYSREC='P10.PWGD0$02.WWG3.T',                               DP000410
//          SYSERR='P10.PWGD0$02.ACCT.SYSERR.T',                        DP000410
//          SYSMAP='P10.PWGD0$02.ACCT.SYSMAP.T',                        DP000410
//          SYSDISC='P10.PWGD0$02.ACCT.SYSDISC.T',                      DP000410
//          SYSUT1='P10.PWGD0$02.ACCT.SYSUT1.T',                        DP000410
//          SORTOUT='P10.PWGD0$02.ACCT.SORTOUT.T'                       DP000410
//DSNUPROC.SYSIN DD  DSN=SYS2.COMM.CTCLIB(ACCTPNCH),DISP=SHR            DP000410
//*                                                                     DP000410
//*-------------------------------------------------------------------- DP000410
//*                                                                     DP000410
//*---------------------------------------------------------------------DP000410
//*---- IMAGECOPY OF THE COMM_ACCOUNT DATABASE   -----------------------DP000410
//*---------------------------------------------------------------------DP000410
//*ACCTIMG1 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI103)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M3)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP101.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP101.FIC.CPY(+1),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT'                      RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------DP000410
//*---------------------------------------------------------------------MG990176
//*---------------------------------------------------------------------MG990176
//AGTSTMT  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           03DP0305
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           03DP0305
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           03DP0305
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         03DP0305
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03DP0305
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03DP0305
//SYS002   DD  DSN=P10.PWGD0$02.WWWW(+1),                               03DP0305
//             DISP=(,CATLG,DELETE),                                    03DP0305
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),              03DP0305
//             UNIT=SYSDA,SPACE=(TRK,(1500,250),RLSE)                   03DP0305
//SYS003   DD  DSN=P12.PWGD0$02.OUT1099(+1),                            03DP0305
//             DISP=(,CATLG,DELETE),                                    03DP0305
//             DCB=(MODELDCB,LRECL=50,RECFM=FB,DSORG=PS),               03DP0305
//             UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     03DP0305
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    03DP0305
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            03DP0305
//SYSOUT   DD  SYSOUT=*                                                 03DP0305
//SYSTSPRT DD  SYSOUT=*                                                 03DP0305
//SYSUDUMP DD  SYSOUT=D                                                 03DP0305
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0609),DISP=SHR                  03DP0305
//*
//*---------------------------------------------------------------------03DP0305
//**********************************************************************03DP0305
//*     DELETE/DEFINE THE VISS2.PWGD0$02.OUT1099                       *03DP0305
//**********************************************************************03DP0305
//DEF1099  EXEC PGM=IDCAMS,REGION=128K                                  03DP0305
//SYSPRINT DD  SYSOUT=*                                                 03DP0305
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(PWGW003C),DISP=SHR                 C090MIG5
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(PWGW003C),DISP=SHR                   C090MIG5
//*                                                                     03DP0305
//RCGEN2   EXEC PGM=RCGEN,PARM='U0222',COND=(0,EQ,DEF1099)              03DP0305
//**********************************************************************03DP0305
//*  REPRO THE FLAT FILE INTO VISS2.PWGD0$02.OUT1099                   *03DP0305
//**********************************************************************03DP0305
//RPRO1099  EXEC PGM=IDCAMS,REGION=1024K                                03DP0305
//SYSPRINT  DD  SYSOUT=*                                                03DP0305
//*                                                                     03DP0305
//INDD    DD  DSN=P12.PWGD0$02.OUT1099(+1),DISP=SHR                     03DP0305
//OUTDD   DD  DSN=VISS2.PWGD0$02.OUT1099,DISP=OLD                       03DP0305
//*                                                                     03DP0305
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWD00T2),DISP=SHR                 C090MIG5
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWD00T2),DISP=SHR                   C090MIG5
//*                                                                     03DP0305
//RCGEN3    EXEC PGM=RCGEN,PARM='U0333',COND=(0,EQ,RPRO1099)            03DP0305
//*---------------------------------------------------------------------03DP0305
//*-------------------------------------------------------------------- 03DP0305
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    03DP0305
//*---------------------------------------------------------------------03DP0305
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        03DP0305
//SYSPRINT DD SYSOUT=*                                                  03DP0305
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGW003V),DISP=SHR                  C090MIG5
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWGW003V),DISP=SHR                    C090MIG5
//*                                                                     03DP0305
//*---------------------------------------------------------------------03DP0305
//DISBREP  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           03DP0305
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           03DP0305
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           03DP0305
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         03DP0305
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03DP0305
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03DP0305
//SYS002   DD  DSN=P11.PWGD0$02.CDRT(+1),                               03DP0305
//             DISP=(,CATLG,DELETE),                                    03DP0305
//             DCB=(MODELDCB),                                          03DP0305
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE)                     03DP0305
//IN1099   DD  DSN=VISS2.PWGD0$02.OUT1099,DISP=SHR                      03DP0305
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    03DP0305
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            03DP0305
//SYSOUT   DD  SYSOUT=*                                                 03DP0305
//SYSTSPRT DD  SYSOUT=*                                                 03DP0305
//SYSUDUMP DD  SYSOUT=D                                                 03DP0305
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0610),DISP=SHR                  03DP0305
//*---------------------------------------------------------------------03DP0305
//*
//**********************************************************************01OF0720
//* THIS STEP CREATES THE DATEPARM FILE, USED IN THE AGENTS STATEMENT  *01OF0720
//**********************************************************************01OF0720
//*                                                                     01OF0720
//PWGW0247 EXEC PGM=PNOWGW24,REGION=4096K,PARM='&DATE'                  01OF0720
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0720
//OUTFILE  DD  DSN=P11.PWGD0$02.DATEPARM(+1),                           01OF0720
//             DISP=(,CATLG,CATLG),                                     01OF0720
//             UNIT=SYSDA,SPACE=(TRK,(20,10),RLSE)                      01OF0720
//SYSOUT   DD  SYSOUT=*                                                 01OF0720
//SYSUDUMP DD  SYSOUT=*                                                 01OF0720
//*                                                                     01OF0720
//*                                                                     01OF0720
//PWGW0250 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           01OF0720
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           01OF0720
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0720
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0720
//*
//*                GA AGENTS STATEMENT
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//*
//*                                                                     01OF0777
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,
//             DISP=SHR
//DATEPARM DD  DSN=P11.PWGD0$02.DATEPARM(+1),DISP=SHR                   01OF0720
//*                                                                     01OF0720
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR
//*
//**********************************************************************
//*  MGROUP ENTITY FLAT FILE SORTED BY SORTED BY PRODUCER-ENTITY-ID
//*   PRODUCER-ENTITY-ID (VALUES: 1 = ENTITY, 2 = PRODUCER).
//*
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR
//*
//**********************************************************************
//*
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR
//*
//* SYS001 IS THE INPUT COMMISSION RECORDS FOR THE AGENTS STATEMENT
//SYS001   DD  DSN=P10.PWGD0$02.WWG3.T,
//             DISP=(SHR,DELETE,KEEP),
//             LABEL=(,SUL)
//*
//* SYS002 IS THE OUTPUT AGENTS STATEMENT
//SYS002   DD  DSN=P12.PWGD0$02.WWWW.OLD(+1),DISP=(,CATLG,DELETE),      03DP0305
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),
//             UNIT=SYSDA,SPACE=(TRK,(1500,250),RLSE)
//*
//* MSTATMNT IS A COMMA DELIMETED FILE TO BE DOWN LOADED TO A PC
//*          THIS FILE IS NON GENERATIONAL FOR USER DOWNLOADING EASE.
//*STATMNT DD  DSN=P10.PWGD0$02.WMSTT.Y2K,                              MJ070741
//*            DISP=(,CATLG,DELETE),                                    MJ070741
//*            UNIT=SYSDA,                                              MJ070741
//*            SPACE=(TRK,(500,200),RLSE),                              MJ070741
//*            DCB=(MODELDCB,LRECL=50,RECFM=FB,DSORG=PS)                MJ070741
//MSTATMNT DD  DUMMY                                                    MJ070741
//*
//* M2STATMT IS A NEW FILE CREATED FOR DOWNLOAD TO A PC
//* THIS WAS CREATED FOR THE DEFERRED COMP REWRITE PROJECT
//M2STATMT DD  DSN=P11.PWGD0$02.WMSTT2(+1),
//             DISP=(,CATLG,DELETE),
//             UNIT=SYSDA,
//             SPACE=(TRK,(500,200),RLSE),
//             DCB=(MODELDCB,LRECL=155,RECFM=FB,DSORG=PS)
//*
//SYS003   DD  DSN=P11.PWGD0$02.WWGB(+1),DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),
//             UNIT=SYSDA,SPACE=(TRK,(500,100),RLSE),
//             DCB=(MODELDCB,LRECL=4800,RECFM=F,DSORG=PS)
//*       WEEKLY GA TOTALS GOES TO PWGW0$03 FOR PGM PNOWGW16.
//*
//DD5      DD  DSN=P11.PWGD0$02.WWGCD(+1),DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),
//             UNIT=SYSDA,SPACE=(TRK,(500,100),RLSE),
//*            DCB=(MODELDCB,LRECL=2019,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=2739,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=3039,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=3049,RECFM=FB,DSORG=PS)
//             DCB=(MODELDCB,LRECL=3449,RECFM=FB,DSORG=PS)
//*
//*       AGENCY TOTALS FILE WILL MERGED WITH P&C FILE BEFORE GOES TO
//*       TURN AROUND PROCESS - PNOWGW12
//*
//*---------------------------------------------------------------------
//*  AGENT STATEMENTS TO BE DOWNLOADED TO PARADOX DATABASE
//*---------------------------------------------------------------------
//PCSTMNT  DD  DSN=P11.PWGD0$02.PRDX.Y2K(+1),
//             DISP=(,CATLG,DELETE),
//             UNIT=SYSDA,
//             SPACE=(TRK,(500,100),RLSE),
//             DCB=(MODELDCB,LRECL=265,RECFM=FB,DSORG=PS)
//*
//MGCOMM   DD  DSN=P10.PWGD0$02.WMGS.T,
//             DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),
//             SPACE=(TRK,(1500,450),RLSE),
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)
//*
//*
//SYSTSPRT DD  SYSOUT=*                                                 01OF0720
//SYSOUT   DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=D
//ABNLDUMP DD  DUMMY                                                    01OF0720
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0221),DISP=SHR                  01OF0720
//*
//*
//*
//*--------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR
//*
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWDOB1 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWDOBT2),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWDOBT2),DISP=SHR                    C090MIG
//*
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    DS000293
//*---------------------------------------------------------------------DS000293
//VERGROUV EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS000293
//SYSPRINT DD SYSOUT=*                                                  DS000293
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(ISSGROUV),DISP=SHR                  C090MIG3
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(ISSGROUV),DISP=SHR                    C090MIG3
//*                                                                     DS000293
//*---------------------------------------------------------------------
//*    SCUP AGENT STATEMENTS TO DATA SET P11.PWGD0$02.WWGE(+1) TO
//*      PRINT ON MICROFICHE
//*---------------------------------------------------------------------RAINCODE
//*PWGW0255 EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$02.WWWW(+1),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$02.WWGE(+1),                              RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),             RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                  RAINCODE
//**       AGENTS STATEMENT - TO MICROFICHE                             RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0255 EXEC PGM=SORT,COND=(4,LT),REGION=320K                        RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$02.WWWW(+1),DISP=SHR                       RAINCODE
//SORTOUT  DD  DSN=P11.PWGD0$02.WWGE(+1),                               RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),              RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                   RAINCODE
//*       AGENTS STATEMENT - TO MICROFICHE                              RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//*                                                                     RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*--------------------------------------------------------------------- 
//PWGW0256 EXEC PGM=PNOWG699,REGION=4096K,COND=(4,LT)                   4769DC01
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//INFILE   DD  DSN=P12.PWGD0$02.WWWW.OLD(+1),DISP=SHR
//OUTFILE  DD  DSN=P10.PWGD0$02.WWWW.AGY699(+1),
//             DISP=(,CATLG,DELETE),
//             UNIT=SYSDA,SPACE=(TRK,(300,50),RLSE),
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS)
//SYSOUT   DD  SYSOUT=*
//*
//*---------------------------------------------------------------------
//*    BACKUP MGROUP PC STATEMENT FILE
//*
//*WGW0260 EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)          MJ070741
//*YSUT1   DD  DSN=P10.PWGD0$02.WMSTT.Y2K,DISP=SHR                      MJ070741
//*YSUT2   DD  DSN=P11.PWGD0$02.WMSTBU(+1),                             MJ070741
//*            DISP=(,CATLG,DELETE),                                    MJ070741
//*            UNIT=SYSDA,                                              MJ070741
//*            SPACE=(TRK,(1000,450),RLSE),                             MJ070741
//*            DCB=(MODELDCB,DSORG=PS,LRECL=377,RECFM=FB)               MJ070741
//*YSPRINT DD  SYSOUT=*                                                 MJ070741
//*YSUDUMP DD  SYSOUT=D                                                 MJ070741
//*
//*---------------------------------------------------------------------
//*------ SCUP OFF ALL COMMISSION RECORDS WHERE THE COMMISSION AGENCY
//*       IS GREATER THAN 700 (MGROUP).
//*
//* STEP PWDWG2XX USES AN EXITDD WHICH EXECUTES A COBOL PROGRAM.
//* THE PGM NAME IS PNOWXMGR, THE SOURCE IS IN SYS2.PNO2.SOURCLIB AND
//*                           THE LINK   IS IN SYS2.PNO2.LINKLIB
//*---------------------------------------------------------------------
//*
//*PWGW0210 EXEC PGM=SCUP,REGION=1024K,COND=(4,LT)                      4769DC01
//**STEPLIB  DD  DSN=ES1.COB74.R2V4.COBLIB,DISP=SHR                     RA111456
//*SYSPRINT DD  SYSOUT=*
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0203),
//*             DISP=SHR
//*
//*SYSUT1   DD  DSN=P10.PWGD0$02.WMGS.T,
//*             DISP=SHR,LABEL=(,SUL)
//**
//*SYSUT2   DD  DSN=P11.PWGD0$02.WWMR(+1),
//*             DISP=(,CATLG,DELETE),
//*             LABEL=(,SUL),
//*             UNIT=SYSDA,
//*             SPACE=(TRK,(700,350),RLSE),
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)
//**
//*EXITDD   DD  DSN=SYS2.COMM.LINKLIB,
//*             DISP=SHR
//**
//**
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH COBOL                                      RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGWSCSR EXEC PGM=SORT,COND=(4,LT)                                    RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$02.WMGS.T,                                 RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT   DD  DSN=P11.PWGD0$02.WWMR(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(700,350),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//SYSIN DD *                                                            RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//PWGW0210 EXEC PGM=PNOWXMGR,REGION=1024K,COND=(4,LT)                   RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//SYSUT1   DD  DSN=P10.PWGD0$02.WMGS.T,                                 RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//*                                                                     RAINCODE
//SYSUT2   DD  DSN=P11.PWGD0$02.WWMR(+1),                               RAINCODE
//             DISP=OLD,                                                RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*PWGW0212 EXEC PGM=SCUP,REGION=4096K,COND=(4,LT)                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWGD0$02.WWMR(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$02.WWMR.ELEM1(+1),                        RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(800,20),RLSE),                   RAINCODE
//*             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                       RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0222),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=*                                                RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0212 EXEC PGM=SORT,REGION=4096K,COND=(4,LT)                       RAINCODE
//SORTIN   DD  DSN=P11.PWGD0$02.WWMR(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT   DD  DSN=P11.PWGD0$02.WWMR.ELEM1(+1),                        RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(800,20),RLSE),                    RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        RAINCODE
//*    SELECT VALUE=(E,'1',10,1)                                        RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0222),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*PWGW0214 EXEC PGM=SCUP,REGION=4096K,COND=(4,LT)                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWGD0$02.WWMR(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$02.WWMR.ELEM6(+1),                        RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(800,20),RLSE),                   RAINCODE
//*             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                       RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0223),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=*                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0214 EXEC PGM=SORT,REGION=4096K,COND=(4,LT)                       RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGD0$02.WWMR(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT   DD  DSN=P11.PWGD0$02.WWMR.ELEM6(+1),                        RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(800,20),RLSE),                    RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        RAINCODE
//*   SELECT VALUE=(E,'6',10,1)                                         RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0223),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//*******************************************************************   01OF0720
//**THIS STEPS ADDS THE ERA AMOUNT INTO THE CORRESPONDING COMMISSION*   01OF0720
//**AMOUNT AND THE ERA RECORDS ARE OMITTED FROM THE COMM OUTPUT.    *   01OF0720
//*******************************************************************   01OF0720
//PWGW0216 EXEC PGM=PNOWERA2,REGION=4096K                               RAINCODE
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           RAINCODE
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         RAINCODE
//MCOMMIN  DD  DSN=P11.PWGD0$02.WWMR.ELEM1(+1),DISP=SHR,                RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//MCOMMOUT DD  DSN=P11.PWGD0$02.WWMR.ELEM1.COMMERA(+1),                 RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(800,20),RLSE),                    RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        RAINCODE
//*                                                                     RAINCODE
//SYSUDUMP DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//*******************************************************************
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD
//*   SHOULD MORE OR LESS SPACE BE REQF UXD INCLUDE A PARM
//*   IN THE FORMAT
//*          SORT=XXYYYYYYYY
//*   XX         NUMBER OF SORTWORKS
//*   YYYYYYYY   ESTIMATED FILE SIZE
//*******************************************************************
//*   DEFAULTS  SORTWORKS 24 FILE-SIZE 00150000
//*******************************************************************
//*
//PWGW0220 EXEC PGM=PNOWGMS3,REGION=4096K,COND=(4,LT),PARM=&SORT1       4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR
//*
//* SORTS MGROUP COMMISSION RECORDS FOR INPUT TO MGROUP
//* AGENTS STATEMENTS
//*
//INMGROUP DD  DSN=P11.PWGD0$02.WWMR.ELEM1.COMMERA(+1),                 01OF0720
//             DISP=SHR,                                                01OF0720
//             LABEL=(,SUL)                                             01OF0720
//         DD  DSN=P11.PWGD0$02.WWMR.ELEM6(+1),                         01OF0720
//             DISP=SHR,                                                01OF0720
//             LABEL=(,SUL)                                             01OF0720
//*
//*
//SYSOUT   DD  SYSOUT=*
//*
//SRTGROUP DD  DSN=P10.PWGD0$02.WWMSR.T,
//             DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),
//             UNIT=(SYSDA,4),
//             SPACE=(CYL,(150,10),RLSE),
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)
//*
//SYSUDUMP DD  SYSOUT=D
//*
//*            MGROUP AGENTS STATEMENT
//PWGW0230 EXEC PGM=PNOWGM03,REGION=4M,PARM='B  ',COND=(4,LT)           4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//*INPUT
//MGRPCOMM DD  DSN=P10.PWGD0$02.WWMSR.T,
//             DISP=SHR,
//             LABEL=(,SUL)
//*
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,
//             DISP=SHR
//*
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,
//             DISP=SHR
//*
//*GRPFILE DD  DSN=VDUS2.COMM.MGROUP,DISP=SHR
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000293
//*
//*VARIABLE AND NON VARIABLE PAYEE TABLES.
//NVPAYT   DD  DSN=P18.PWGW0$02.CKET(0),DISP=SHR
//VPAYT    DD  DSN=P18.PWGW0$02.VARI(0),DISP=SHR
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//*
//*OUTPUT
//MGRPSTMT DD  DSN=P10.PWGD0$02.WWMS(+1),
//             DISP=(,CATLG,DELETE),
//             SPACE=(TRK,(1000,250),RLSE),
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS)
//*
//*
//MPAYOUT  DD  DSN=P11.PWGD0$02.MPAY(+1),
//             DISP=(,CATLG,DELETE),
//             UNIT=SYSDA,
//             SPACE=(TRK,(100,25),RLSE),
//             DCB=(MODELDCB,LRECL=150,RECFM=FB,DSORG=PS)
//*
//MGRPREC  DD  DSN=P11.PWGD0$02.MGRP(+1),
//             DISP=(,CATLG,DELETE),
//             UNIT=SYSDA,
//             SPACE=(TRK,(100,25),RLSE),
//*            DCB=(MODELDCB,LRECL=270,RECFM=FB,DSORG=PS)               MJ014020
//             DCB=(MODELDCB,LRECL=275,RECFM=FB,DSORG=PS)               MN017810
//*
//MGRPSDR  DD  DUMMY                                                    RA079057
//DMPAYOUT DD  DUMMY                                                    MR102129
//*                                                                     RA079057
//SYSOUT   DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=D
//ABNLDUMP DD  DUMMY
//*---------------------------------------------------------------------
//*-  BEGINNING OF NEW STEPS TO DIVIDE MGROUP STATEMENTS INTO TWO
//*-  SETS: TRAD AND VARIABLE
//*---------------------------------------------------------------------
//*PWGW0231 EXEC PGM=SCUP,REGION=512K,COND=(4,LT)                       RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$02.WWMSR.T,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$02.WWMSRT.T,                              RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                  RAINCODE
//*             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,4,209,1,NE,7,209,1)                              RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0216),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0231 EXEC PGM=SORT,REGION=512K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$02.WWMSR.T,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT   DD  DSN=P10.PWGD0$02.WWMSRT.T,                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(NE,4,209,1,NE,7,209,1)                               RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0216),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//***************************************************************
//*PWGW0232 EXEC PGM=SCUP,REGION=512K,COND=(4,LT)                       RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$02.WWMSR.T,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$02.WWMSRV.T,                              RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                  RAINCODE
//*             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(E,4,209,1),(E,7,209,1)                              RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0217),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0232 EXEC PGM=SORT,REGION=512K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$02.WWMSR.T,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT   DD  DSN=P10.PWGD0$02.WWMSRV.T,                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(E,4,209,1),(E,7,209,1)                               RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0217),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//***************************************************************
//PWGW0233 EXEC PGM=PNOWGM03,REGION=4M,PARM='T ',COND=(4,LT)            4769DC01
//*            MGROUP AGENTS STATEMENT
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//*
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,
//             DISP=SHR
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR
//*
//*GRPFILE DD  DSN=VDUS2.COMM.MGROUP,DISP=SHR
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000293
//*
//*VARIABLE AND NON VARIABLE PAYEE TABLES.
//NVPAYT   DD  DSN=P18.PWGW0$02.CKET(0),DISP=SHR
//VPAYT    DD  DSN=P18.PWGW0$02.VARI(0),DISP=SHR
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//*
//MGRPCOMM DD  DSN=P10.PWGD0$02.WWMSRT.T,
//             DISP=SHR,
//             LABEL=(,SUL)
//*
//MGRPSTMT DD  DSN=P10.PWGD0$02.WWMST(+1),DISP=(,CATLG,DELETE),
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),
//             SPACE=(TRK,(450,90),RLSE)
//*
//MPAYOUT  DD  DUMMY
//*
//MGRPREC  DD  DUMMY
//*
//MGRPSDR  DD  DUMMY                                                    RA079057
//DMPAYOUT DD  DUMMY                                                    MR102129
//*                                                                     RA079057
//SYSOUT   DD  SYSOUT=*
//*
//SYSUDUMP DD  SYSOUT=*
//ABNLDUMP DD  DUMMY
//*
//*******************************************************************
//*
//*******************************************************************
//PWGW0234 EXEC PGM=PNOWGM03,REGION=4M,PARM='V ',COND=(4,LT)            4769DC01
//*            MGROUP AGENTS STATEMENT
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//*
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,
//             DISP=SHR
//*
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR
//*
//*GRPFILE DD  DSN=VDUS2.COMM.MGROUP,DISP=SHR
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000293
//*
//*VARIABLE AND NON VARIABLE PAYEE TABLES.
//NVPAYT   DD  DSN=P18.PWGW0$02.CKET(0),DISP=SHR
//VPAYT    DD  DSN=P18.PWGW0$02.VARI(0),DISP=SHR
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//*
//MGRPCOMM DD  DSN=P10.PWGD0$02.WWMSRV.T,
//             DISP=SHR,
//             LABEL=(,SUL)
//*
//MGRPSTMT DD  DSN=P10.PWGD0$02.WWMSV(+1),DISP=(,CATLG,DELETE),
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),
//             SPACE=(TRK,(450,90),RLSE)
//*
//MPAYOUT  DD  DUMMY
//*
//MGRPREC  DD  DUMMY
//*
//MGRPSDR  DD  DUMMY                                                    RA079057
//DMPAYOUT DD  DUMMY                                                    MR102129
//*                                                                     RA079057
//SYSOUT   DD  SYSOUT=*
//*
//SYSUDUMP DD  SYSOUT=*
//ABNLDUMP DD  DUMMY
//*
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR
//*
//*---------------------------------------------------------------------
//*  SCUP MGROUP AGENT STATEMENTS TO DATA SET P11.PWGD0$02.WWME(+1) TO
//*      PRINT ON 9700 PRINTER
//*  05/05/2000 SPLIT MGROUP STATEMENTS INTO TWO GROUPS:TRAD & VARIABLE
//*---------------------------------------------------------------------
//*PWGW0235 EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$02.WWMST(+1),DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$02.WWMET(+1),                             RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),             RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0235 EXEC PGM=SORT,REGION=320K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$02.WWMST(+1),DISP=SHR                      RAINCODE
//SORTOUT   DD  DSN=P11.PWGD0$02.WWMET(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),              RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                   RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*
//*DP !!!
//*JSCUP001 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)
//*SYSPRINT DD  SYSOUT=*
//*INPUT    DD  DSN=P11.PWGD0$02.WWMET(+1),DISP=SHR
//*SYSUT2   DD  SYSOUT=(1,,WWET),COPIES=002,DEST=U002
//*GTPLIB   DD  DSN=JH.GTPLIB(WWMET),DISP=SHR
//*
//*---------------------------------------------------------------------
//*PWGW0236 EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$02.WWMSV(+1),DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$02.WWMEV(+1),                             RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             DCB=(MODELDCB,LRECL=150,RECFM=FB,DSORG=PS),             RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0236 EXEC PGM=SORT,REGION=320K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$02.WWMSV(+1),DISP=SHR                      RAINCODE
//SORTOUT   DD  DSN=P11.PWGD0$02.WWMEV(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS),              RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                   RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*DP !!
//*JSCUP002 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)
//*SYSPRINT DD  SYSOUT=*
//*INPUT    DD  DSN=P11.PWGD0$02.WWMEV(+1),DISP=SHR
//*SYSUT2   DD  SYSOUT=(1,,WWEV),COPIES=002,DEST=U002
//*GTPLIB   DD  DSN=JH.GTPLIB(WWMEV),DISP=SHR
//*---------------------------------------------------------------------
//* END OF NEW JCL TO SPLIT MGROUP STATEMENTS TO TRAD AND VARIABLE.
//*---------------------------------------------------------------------
//*  BACKUP HANSECO PROPERTY AND CASULTY FILE                           RAINCODE
//*PWGW0265 EXEC PGM=SCUP,REGION=256K,PARM='SELECT',COND=(4,LT)         RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=LA1.LCMAM$02.GAIF(0),DISP=SHR                       RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$02.HANPC(+1),DISP=(,CATLG,DELETE),        RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                   RAINCODE
//*             DCB=(MODELDCB,LRECL=17,RECFM=FB,DSORG=PS)               RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0265 EXEC PGM=SORT,REGION=256K,COND=(4,LT)                        RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=LA1.LCMAM$02.GAIF(0),DISP=SHR                        RAINCODE
//SORTOUT   DD  DSN=P10.PWGD0$02.HANPC(+1),DISP=(,CATLG,DELETE),        RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             DCB=(MODELDCB,LRECL=17,RECFM=FB,DSORG=PS)                RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//* SORT HANSECO P&C FILE BY AGENCY NUMBER
//PWGW0270 EXEC PGM=SORT,REGION=2432K,COND=(4,LT)                       4769DC01
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR
//SYSOUT   DD  SYSOUT=*
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0202),DISP=SHR
//SORTIN   DD  DSN=P10.PWGD0$02.HANPC(+1),DISP=SHR
//SORTOUT  DD  DSN=P10.T.PWGD0$02.HANPC.T,DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),UNIT=SYSDA,SPACE=(CYL,(5,5),RLSE),
//             DCB=(MODELDCB,LRECL=17,RECFM=FB,DSORG=PS)
//*
//PWGW0275 EXEC PGM=PNOWGWPC,REGION=4M,COND=(4,LT)                      4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//*
//* TURN AROUND PROCESS.
//*
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,
//             DISP=SHR
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,
//             DISP=SHR
//*
//AGYTOTS  DD  DSN=P11.PWGD0$02.WWGCD(+1),DISP=SHR,
//             LABEL=(,SUL)
//*
//PCFILE   DD  DSN=P10.T.PWGD0$02.HANPC.T,DISP=(SHR,DELETE,KEEP)
//*
//PCLIST   DD  DSN=P10.PWGD0$02.PCRP(+1),DISP=(,CATLG,DELETE),
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),
//             DCB=(MODELDCB,LRECL=133,RECFM=FB,DSORG=PS)
//*
//*
//OUTAGCY  DD  DSN=P10.T.PWGD0$02.WWGCD.T,DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),
//*            DCB=(MODELDCB,LRECL=2019,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=2739,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=3039,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=3049,RECFM=FB,DSORG=PS)
//             DCB=(MODELDCB,LRECL=3449,RECFM=FB,DSORG=PS)
//*       FILE SIZE INCREASE TO INCORPORATE TUCKER ANTHONY PROCESSING
//*
//SYSOUT   DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=D
//*
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWD003 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWR001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG
//*
//*                                                                     JM981158
//*---------------------------------------------------------------------03DP0305
//DISBREG  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           03DP0305
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           03DP0305
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           03DP0305
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         03DP0305
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03DP0305
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03DP0305
//SYS002   DD  DSN=P12.PWGD0$02.WWGPX.NMGRP(+1),DISP=(,CATLG,DELETE),   03DP0305
//             DCB=(MODELDCB),                                          03DP0305
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE)                     03DP0305
//SYS003   DD  DSN=P12.PWGD0$02.TURN.ADJ(+1),DISP=(,CATLG,DELETE),      03DP0305
//             DCB=(MODELDCB),                                          03DP0305
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE)                     03DP0305
//EFTOUT   DD  DSN=P12.PWGD0$02.WEFT.NMGRP(+1),                         03DP0305
//             DISP=(,CATLG,DELETE),                                    03DP0305
//             SPACE=(TRK,(30,30),RLSE),                                03DP0305
//             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)               03DP0305
//*                                                                     03DP0305
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    03DP0305
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            03DP0305
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                    03DP0305
//*                                                                     03DP0305
//SYSOUT   DD  SYSOUT=*                                                 03DP0305
//SYSTSPRT DD  SYSOUT=*                                                 03DP0305
//SYSUDUMP DD  SYSOUT=D                                                 03DP0305
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0611),DISP=SHR                  03DP0305
//*                                                                     03DP0305
//*---------------------------------------------------------------------03DP0305
//**********************************************************************03DP0305
//*     DELETE/DEFINE THE VISS2.PWGD0$02.TURN.ADJ                      *03DP0305
//**********************************************************************03DP0305
//DEFTURN  EXEC PGM=IDCAMS,REGION=128K                                  03DP0305
//SYSPRINT DD  SYSOUT=*                                                 03DP0305
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(PWGW004C),DISP=SHR                 C090MIG5
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(PWGW004C),DISP=SHR                   C090MIG5
//*
//RCGEN4   EXEC PGM=RCGEN,PARM='U0222',COND=(0,EQ,DEFTURN)              03DP0305
//**********************************************************************03DP0305
//*  REPRO THE FLAT FILE INTO VISS2.PWGD0$02.TURN.ADJ                  *03DP0305
//**********************************************************************03DP0305
//RPROTURN  EXEC PGM=IDCAMS,REGION=1024K                                03DP0305
//SYSPRINT  DD  SYSOUT=*                                                03DP0305
//*                                                                     03DP0305
//INDD    DD  DSN=P12.PWGD0$02.TURN.ADJ(+1),DISP=SHR                    03DP0305
//OUTDD   DD  DSN=VISS2.PWGD0$02.TURN.ADJ,DISP=OLD                      03DP0305
//*                                                                     03DP0305
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWD00T2),DISP=SHR                 C090MIG5
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWD00T2),DISP=SHR                   C090MIG5
//*                                                                     03DP0305
//RCGEN5    EXEC PGM=RCGEN,PARM='U0333',COND=(0,EQ,RPROTURN)            03DP0305
//*---------------------------------------------------------------------03DP0305
//*-------------------------------------------------------------------- 03DP0305
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    03DP0305
//*---------------------------------------------------------------------03DP0305
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        03DP0305
//SYSPRINT DD SYSOUT=*                                                  03DP0305
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGW004V),DISP=SHR                  C090MIG5
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWGW004V),DISP=SHR                    C090MIG5
//*                                                                     03DP0305
//*---------------------------------------------------------------------03DP0305
//*---------------------------------------------------------------------
//PWGW0280 EXEC PGM=PNOWGW12,REGION=4M,COND=(4,LT)                      4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//*
//* TURN AROUND PROCESS.
//*
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,
//             DISP=SHR
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,
//             DISP=SHR
//*
//**********************************************************************
//*  MGROUP ENTITY FLAT FILE SORTED BY SORTED BY PRODUCER-ENTITY-ID
//*   PRODUCER-ENTITY-ID (VALUES: 1 = ENTITY, 2 = PRODUCER).
//*
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR
//*
//**********************************************************************
//*
//AGYTOTS  DD  DSN=P10.T.PWGD0$02.WWGCD.T,DISP=(OLD,DELETE,KEEP),
//             LABEL=(,SUL)
//*
//OLDTURN  DD  DSN=P11.PWGD0$02.WWGKD(0),DISP=SHR
//*
//VSAMTURN DD  DSN=VISS2.PWGD0$02.TURN.ADJ,DISP=SHR                     03DP0305
//*
//PCFILE   DD  DUMMY
//*
//PCLIST   DD  DUMMY
//*PCLIST   DD  DUMMY,
//*            DCB=(MODELDCB,LRECL=132,BLKSIZE=27984,RECFM=FBA)
//*
//NEWTURN  DD  DSN=P11.PWGD0$02.WWGKD(+1),UNIT=SYSDA,
//             DISP=(,CATLG,DELETE),
//             DCB=(MODELDCB,LRECL=30,RECFM=FB,DSORG=PS),
//             SPACE=(TRK,(3,1),RLSE)
//DELMTURN DD  DUMMY                                                    MR102131
//* MUST GO THROUGH GCW TO PRODUCE INPUT TO DISPERSEMENT - PNOWGW13.
//*
//*
//*
//TURNTOTS DD  DSN=P11.PWGD0$02.WWGKD.TURNTOTS(+1),UNIT=SYSDA,          DP000410
//             DISP=(,CATLG,DELETE),                                    DP000410
//             DCB=(MODELDCB,LRECL=32,RECFM=FB,DSORG=PS),               DP000410
//             SPACE=(TRK,(3,1),RLSE)                                   DP000410
//OUTAGCY  DD  DSN=P11.PWGD0$02.WWGN(+1),DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),
//*            DCB=(MODELDCB,LRECL=2019,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=2739,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=3039,RECFM=FB,DSORG=PS)
//*            DCB=(MODELDCB,LRECL=3049,RECFM=FB,DSORG=PS)
//             DCB=(MODELDCB,LRECL=3449,RECFM=FB,DSORG=PS)
//*       FILE SIZE INCREASE TO INCORPORATE TUCKER ANTHONY PROCESSING
//* GOES TO DISBERSEMENT EDIT - PNOWGW13 TO PRODUCE DISBERSEMENT
//*
//REPORT   DD  DSN=P10.PWGD0$02.WWGL(+1),DISP=(,CATLG,DELETE),
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),
//*            DCB=(MODELDCB,LRECL=150,RECFM=FB,DSORG=PS)
//             DCB=(MODELDCB,LRECL=113,RECFM=FB,DSORG=PS)
//*  PRODUCES TURNAROUND REPORT - MUST BE JESSCUP'D
//*
//SYSOUT   DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=D
//*
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWD004 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWR002 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG
//*---------------------------------------------------------------------
//*
//*
//*DP !!!!
//*JSCUP003 EXEC PGM=JESSCUP,REGION=0K
//*SYSPRINT DD  SYSOUT=*
//*OUT1  OUTPUT CHARS=P15,FORMDEF=L3SIMP,PAGEDEF=L3HOLE,
//*  PRMODE=PAGE,FORMS=8511CUTD
//*INPUT    DD  DSN=P10.PWGD0$02.WWGL(+1),DISP=SHR,DCB=RECFM=FBA
//*SYSUT2   DD  SYSOUT=7,OUTPUT=*.OUT1,COPIES=003,CHARS=(P15)
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGL),DISP=SHR
//*
//*DP !!!!
//*      CLEANUP DATASETS
//*
//*PWGW0290 EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE,PWGW0275)
//*SYSPRINT DD  SYSOUT=*
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0215),DISP=SHR
//*
//*       CHECK PCRP FILE
//*
//*PWGW0291 EXEC PGM=JHMTCHEK,COND=((0,NE,PWGW0275),(4,LT))             RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$02.PCRP(+1),DISP=SHR                      RAINCODE
//PWGW0291 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1  DD DSN=P10.PWGD0$02.PCRP(+1),DISP=SHR                         RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*
//*       CREATE DUMMY PC FILE IF PCRP IS EMPTY
//*
//*PWGW0292 EXEC PGM=SCUP,PARM='SELECT',                                RAINCODE
//*            COND=((4,NE,PWGW0291),(0,NE,PWGW0275),(4,LT))            RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSUT2   DD DSN=P10.PWGD0$02.PC.T,DISP=(,CATLG,DELETE),              RAINCODE
//*            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,                       RAINCODE
//*            DCB=(RECFM=FBA,LRECL=132)                                RAINCODE
//*SYSUT1   DD DSN=SYS2.COMM.CTCLIB(PWGW0211),DISP=SHR                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0292 EXEC PGM=SORT,                                               RAINCODE
//            COND=((4,NE,PWGW0291),(0,NE,PWGW0275),(4,LT))             RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTOUT   DD DSN=P10.PWGD0$02.PC.T,DISP=(,CATLG,DELETE),              RAINCODE
//            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,                        RAINCODE
//            DCB=(RECFM=FB,LRECL=133)                                  RAINCODE
//SORTIN   DD DSN=SYS2.COMM.CTCLIB(PWGW0211),DISP=SHR                   RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*
//*       SCUP DUMMY DATASET TO PCRP.T IF PCRP IS EMPTY
//*
//*PWGW292A EXEC PGM=SCUP,PARM='SELECT',                                RAINCODE
//*            COND=((4,NE,PWGW0291),(0,NE,PWGW0275),(4,LT))            RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD DSN=P11.PWGW0$02.DUMPCRP,DISP=SHR                        RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD DSN=P10.PWGD0$02.PCRP.T,DISP=(,CATLG,DELETE),            RAINCODE
//*            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,                       RAINCODE
//*            DCB=(RECFM=FBA,LRECL=132)                                RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW292A EXEC PGM=SORT,                                               RAINCODE
//            COND=((4,NE,PWGW0291),(0,NE,PWGW0275),(4,LT))             RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD DSN=P11.PWGW0$02.DUMPCRP,DISP=SHR                         RAINCODE
//*                                                                     RAINCODE
//SORTOUT   DD DSN=P10.PWGD0$02.PCRP.T,DISP=(,CATLG,DELETE),            RAINCODE
//            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,                        RAINCODE
//            DCB=(RECFM=FB,LRECL=133)                                  RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*     SORT PCRP FILE IF ITS NOT EMPTY
//*
//PWGW0293 EXEC PGM=SORT,REGION=2048K,                                  4769DC01
//            COND=((4,EQ,PWGW0291),(0,NE,PWGW0275),(4,LT))             4769DC01
//SYSOUT   DD  SYSOUT=*
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,1),RLSE)
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,1),RLSE)
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(10,1),RLSE)
//SORTWK04 DD  UNIT=SYSDA,SPACE=(CYL,(10,1),RLSE)
//SORTIN   DD  DSN=P10.PWGD0$02.PCRP(+1),
//             DISP=SHR
//SORTOUT  DD  DSN=P10.PWGD0$02.PC.T,
//             SPACE=(TRK,(5,5),RLSE),UNIT=SYSDA,
//             DCB=(MODELDCB),DISP=(,CATLG,DELETE)
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0212),DISP=SHR
//*
//*  IF PCRP(+1) IS NOT EMPTY, SCUP PCRP(+1) DATASET TO PCRP.T
//*
//*PWGW293A EXEC PGM=SCUP,PARM='SELECT',                                4769DC01
//*            COND=((4,EQ,PWGW0291),(0,NE,PWGW0275),(4,LT))            4769DC01
//*SYSPRINT DD SYSOUT=*
//*SYSUT1   DD DSN=P10.PWGD0$02.PCRP(+1),DISP=SHR
//**
//*SYSUT2   DD DSN=P10.PWGD0$02.PCRP.T,DISP=(,CATLG,DELETE),
//*            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,
//*            DCB=(RECFM=FBA,LRECL=132)
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW293A EXEC PGM=SORT,                                               RAINCODE
//            COND=((4,EQ,PWGW0291),(0,NE,PWGW0275),(4,LT))             RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD DSN=P10.PWGD0$02.PCRP(+1),DISP=SHR                        RAINCODE
//*                                                                     RAINCODE
//SORTOUT  DD DSN=P10.PWGD0$02.PCRP.T,DISP=(,CATLG,DELETE),             RAINCODE
//            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,                        RAINCODE
//            DCB=(RECFM=FB,LRECL=133)                                  RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*
//*       CREATE SORTED FILE FROM COMM REPORT
//*
//PWGW0294 EXEC PGM=SORT,REGION=4096K,COND=(4,LT)
//SYSOUT   DD  SYSOUT=*
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)
//SORTWK04 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)
//SORTWK05 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)
//SORTWK06 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)
//SORTWK07 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)
//SORTWK08 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)
//SORTIN   DD  DSN=P12.PWGD0$02.WWWW.OLD(+1),
//             DISP=SHR
//SORTOUT  DD  DSN=P10.PWGD0$02.SORT.T,
//             SPACE=(TRK,(90,90),RLSE),UNIT=SYSDA,
//             DCB=(MODELDCB),DISP=(,CATLG,DELETE)
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0214),DISP=SHR
//*
//*        CREATE COMM DISBURSEMENT FILE
//*
//PWGW0295 EXEC PGM=PNOWCRP1,REGION=4096K,COND=(4,LT)
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//AGTSTMNT DD  DSN=P10.PWGD0$02.SORT.T,DISP=SHR
//PCFILE   DD  DSN=P10.PWGD0$02.PC.T,DISP=SHR
//RPTFILE  DD  DSN=P10.PWGD0$02.CDRT.T,UNIT=SYSDA,
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),
//             SPACE=(TRK,(100,25),RLSE)
//SYSOUT   DD  SYSOUT=*
//SYSABOUT DD  SYSOUT=*
//SYSDBOUT DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=*
//*
//*        CREATE COMM DISBURSEMENT REPORT
//*
//PWGW0296 EXEC PGM=PNOWCRP2,REGION=4096K,COND=(4,LT)
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//MASTER   DD  DSN=P10.PWGD0$02.CDRT.T,DISP=SHR
//COMMRPT  DD  DSN=P12.PWGD0$02.CDRT.OLD(+1),UNIT=SYSDA,                03DP0305
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),
//             SPACE=(TRK,(100,25),RLSE)
//SYSOUT   DD  SYSOUT=*
//SYSABOUT DD  SYSOUT=*
//SYSDBOUT DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=*
//*
//*******************************************************************
//* SORT THE FUTGA FILE BY AGENCY AND AGENTS                     ****
//*******************************************************************
//PWGW0298 EXEC PGM=PNOWD650,REGION=4096K,PARM=&SORT1
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//SYSOUT   DD  SYSOUT=*
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR
//DISPFILE DD  DSN=P10.PWGD0$01.FUTGA.T,DISP=SHR,
//             LABEL=(,SUL)
//COMMFILE DD  DSN=P10.PWGD0$02.FUTGA.SORT.T,UNIT=SYSDA,
//             DISP=(,CATLG,DELETE),SPACE=(TRK,(900,450),RLSE),
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS),
//             LABEL=(,SUL)
//*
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
//****************************************************************
//**  FUT REPORT BY AGENCY (CANOPAY = 60)--GA               ******
//****************************************************************
//PWGW0299 EXEC PGM=PNOWGW31,REGION=4096K
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//SYSPRINT DD  SYSOUT=*
//SYSSNAP  DD  SYSOUT=*
//SYSOUT   DD  SYSOUT=*
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,
//             DISP=SHR
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR
//DD1      DD  DSN=P10.PWGD0$02.FUTGA.SORT.T,DISP=SHR,
//             LABEL=(,SUL)
//*
//FUTRPT   DD  DSN=P11.PWGD0$02.FUTGA(+1),
//             DISP=(,CATLG,DELETE),
//             UNIT=SYSDA,SPACE=(TRK,(150,010),RLSE),
//             DCB=(MODELDCB,RECFM=FB,LRECL=151,DSORG=PS)
//*
//SYSOUT   DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=*
//ABNLDUMP DD  SYSOUT=*
//*
//*--------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWD005 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR
//*
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//VERWDOB6 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWDOBT2),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWDOBT2),DISP=SHR                    C090MIG
//*
//*---------------------------------------------------------------------
//*DP !!!! -------------------------------------------------------------
//*CLEANUP  EXEC PGM=DISKMGMT,REGION=46K,COND=(0,NE,PWGW0265),
//*         PARM=(SCRA,UNCA)
//*SYSPRINT DD SYSOUT=*
//*SYSIN    DD DSN=LA1.LCMAM$02.GAIF.G0002V00,DISP=MOD,
//*         UNIT=SYSDA,SPACE=(TRK,1)
//*
//*  THE NEXT STEP IS HERE TO TEST RETURN CODES AND STOP THE PROCESS    4769DC01
//*  SO THAT THINGS CAN BE CHECKED OUT IF NEED BE.                      4769DC01
//*                                                                     4769DC01
//*  IN THIS PROC, ZERO AND FOUR ARE THE ONLY ACCEPTABLE RETURN CODES.  4769DC01
//*  IF A HIGHER RETURN CODE IS PASSED BY A STEP, SUBSEQUENT STEPS      4769DC01
//*  WILL BE BYPASSED.  RCTEST (THE NEXT STEP) WILL ONLY EXECUTE IF     4769DC01
//*  THE STEP PWGW0296 HAS BEEN BYPASSED OR PASSES A R/C OTHER          4769DC01
//*  THAN 0. IF IT DOES, PROCESSING WILL STOP SO CORRECTIONS CAN BE     4769DC01
//*  MADE BEFORE ANY SUCCESSOR JOBS ARE KICKED OFF.  PWGW0296 IS BEING  4769DC01
//*  USED BECAUSE IT IS THE LAST STEP THAT RUNS BASED ON R/C CODES.     4769DC01
//*  PWGW0298 AND PWGW0299 RUN UNCONDITIONALLY.                         4769DC01
//*                                                                     4769DC01
//RCTEST   EXEC PGM=RCGEN,PARM='U3210',COND=(0,EQ,PWGW0296)             4769DC01
//*                                                                     4769DC01
