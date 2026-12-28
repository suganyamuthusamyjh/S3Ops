//********************************************************************* 00010000
//**  PROC:        PPXD0$01                                      ******         
//**  SYS2.RETAIL.PROCLIB: PPXD001                               ******         
//**  OWNER:       COMMISSONS                                    ****** 00010000
//**  MANAGER:     GUITY PENSZYNSKI                              ******         
//**  WRITTEN BY:  DONNA BRYANT SMITH                            ****** 00010000
//**  PUT IN PROD: OCT. 20, 2000                                 ******         
//**  PR#:         00-000293                                     ****** 00010000
//**----------------------------------------------------------------*** 00010000
//**  PURPOSE:                                                      ***         
//**         1. THIS JOB READS A DB2 TABLE WHICH IS UPDATED DAILY   ***         
//**            BY USERS AND CREATES A VSAM FILE OF MGROUP PRODUCER *** 00010000
//**            INFORMATION WHICH IS USED BY MANY SYSTEMS:          *** 00010000
//**            VISS2.ISSGROUK                                      *** 00010000
//**            OTHER FILES CREATED:                                *** 00010000
//**            IS1.XXXXXXXX.VSAM.MGROUP (FLAT FILE OF SAME DATA)   *** 00010000
//**            VISS2.ISSGRPCK (COPY OF VISS2.ISSGROUK BUT IN CAPS) *** 00010000
//**            VISST.ISSGROUK (COPY OF VISS2.ISSGROUK FOR TEST)    *** 00010000
//**         2. IT TAKES AN IMAGECOPY AND AN UNLOAD OF THE TURN_TABLE * DP010441
//**            (THE DB2 TRURNAROUND DATA)                              DP010441
//**            THE TURN_TABLE IS UPDATED BY THE                        DP010441
//**            USERS ON A DAILY BASIS, BUT THIS DATA WILL BE       *** DP010441
//**            PROCESSED ONLY WEEKLY. THE PURPOSE OF THIS DAILY    *** DP010441
//**            IMAGECOPY AND UNLOAD IS FOR RECOVERY AND INFORMATION*** DP010441
//**            PURPOSE                                             *** DP010441
//**----------------------------------------------------------------*** 00010000
//**            OTHER FILES CREATED:                                *** 00010000
//**            IS1.XXXXXXXX.VSAM.MGROUP (FLAT FILE OF SAME DATA)   *** 00010000
//**            VISS2.ISSGRPCK (COPY OF VISS2.ISSGROUK BUT IN CAPS) *** 00010000
//**            VISST.ISSGROUK (COPY OF VISS2.ISSGROUK FOR TEST)    *** 00010000
//*********************************************************************         
//*    DATE      NO.      BY                  REASON                    00002474
//*  --------  --------  -------------  -----------------------------   00002574
//*  02/04/19  US74252    MAITICH       COMMENT OUT ANNUITY FILES       P#340710
//*  11/12/18  P#340710   SARKSAB       MFT CHANGES                     P#340710
//*  07/13/18  340710     MOHAPAB       MFT CHANGES                     P#340710
//*                                                                     P#340710
//*  07/18/16  304619     SNEHA PATHAK  REMOVE CONDITION CODE IN        PM304619
//*                                     BALANCE STEP.                   PM304619
//*  05/06/15  231100     VINIT KUMAR   MOVING SII FEED GENERATION OUT  PM231100
//*                                     OF PWMD0$01.                    PM231100
//*  03/09/12  80706      DEBAJYOTI     FEEDS CREATED AS PART OF MGROUP DS080706
//*                                     AUTOMATION                      DS080706
//*  03/15/12  81774      RAJIB AHMED   INCLUDED AN IEFBR14 DUMMY STEP  RA081774
//*                                     TO INCLUDE WEEKLY/MONTHLY NETRC RA081774
//*                                     CARDS/FILES IN THE AB&R BACKUPS RA081774
//*  10/27/11  78126      DEBAJYOTI     AUDIT CHECK TO COMPARE LATEST   DS078126
//*                                     AND PREVIOUS DAY'S AYTC FILES   DS078126
//*  03/16/09  42285      SHRISHANT     CHANGES TO PROCESS COMBINE FILE SD042285
//*                                     FOR AGENCY/TRUECOMP.            SD042285
//*  03/29/07  28104      M JHA         DR - CHANGE IMAGE COPY FROM     MJ028104
//*                                     DISK TO TAPE.                   MJ028104
//*  05/20/06  14020      M JHA         MGROUP FEED PROJECT             MJ014020
//*  11/21/05  9974       AWB           CHANGES FOR THE NEW MFC FILE    05AW9974
//*                                     - CREATE THE EMPTY GENERATION.  05AW9974
//*  08/29/05  6513       M JHA         UNDO THE CHANGES DONE ON 8/26   05MJ6513
//*                                     - CREATE THE EMPTY GENERATION.  05MJ6513
//*  08/26/05  6513       M JHA         COMMENT OUT THE CREATION OF THE 05MJ6513
//*                                     EMPTY GENERATION OF MFC FILE.   05MJ6513
//*                                     SCUPPROT, AND SCUPPTEM.         05MJ6513
//*  01/25/05  046378     DAVE CATERINO INCREASE LRECLS ON STEPS        04JF6378
//*                                     SCUPPROT, AND SCUPPTEM.         04JF6378
//*  09/07/04  046168     MJHA          REMOVE FTP STEPS FOR MFC PROT,  04MJ6168
//*                                     ADD BACKUP STEPS AND CREATE AN  04MJ6168
//*                                     AMPTY GENERATION OF PROT FILE.  04MJ6168
//*  04/20/04  040193     MJHA          ADD STEPS FOR MFC PROJECT.      MJ040193
//*  02/05/06  022856     INDHU         ADD IMAGECOPY FOR ERA TABLES.   02IA2856
//*  01/15/00  010441     DEEPU         JCL FIX FOR NOTIFICATION.       DP010441
//*  01/15/00  010441     DEEPU         ADDED IMAGECOPY AND UNLOAD      DP010441
//*                                     STEPS FOR TURNAROUND PROCESSING DP010441
//*  10/30/00  000293     B. SMITH      FIX COND CODE ON STEP BACKUP1   DS000293
//*  10/27/00  000293     B. SMITH      ADD STEPS IN CASE OF ABEND      DS000293
//*  08/09/23  RAINCODE  INFOSYS        AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACED ISRSUPC WITH SORT,     RAINCODE
//*                                     MADE MODIFICATIONS TO FINDIIF   RAINCODE
//*                                     MODULE TO SUPPORT CHANGES TO    RAINCODE
//*                                     INCOMING FILE, REPLACED IMAGE   RAINCODE
//*                                     COPY STEP WITH POWERSHELL SCRIPTRAINCODE
//*                                     AND MODIFICATIONS TO EMAIL STEP RAINCODE
//* 15/11/25  M-GROUP   COGNIZANT       REMOVED USA & MNY FILES AS PART NOVE1525
//*                                     OF MGROUP MODERNIZATION PROJECT NOVE1525
//* 04/16/26  CONDCODE  COGNIZANT       INCLUDE COND PARAMETER AFTER    APRI2026
//*                                     EVERY STEP OF MGRPRUN           APRI2026
//*********************************************************************         
//***  CREATE IMAGE COPY OF TABLESPACE                              ***         
//*********************************************************************         
//*CMSIMG   EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=PPXD0$01,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI101)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M1)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBU10.CMSAU101.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(2500,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBU10.CMSAU101.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//********************************************************************* RAINCODE
//* REPLACED ABOVE IMAGE COPY STEP WITH NEW IMAGECOPY MODULE          * RAINCODE
//********************************************************************* RAINCODE
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.MGROUP_DEFERRED'                   RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//BKUPSTE2 EXEC PGM=BKUPDB,PARM='CMS.MGROUP_ENTITY'                     RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//BKUPSTE3 EXEC PGM=BKUPDB,PARM='CMS.MGROUP_PRODUCER'                   RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//BKUPSTE4 EXEC PGM=BKUPDB,PARM='CMS.MGROUP_STATE'                      RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*********************************************************************         
//***  BACK UP LAST WEEKS FLAT FILE WHICH CREATES ALL THE VSAM FILES **         
//*********************************************************************         
//*BACKUP1  EXEC PGM=SCUP,REGION=1024K,PARM=SELECT                      RAINCODE
//*SYSPRINT DD   SYSOUT=*                                               RAINCODE
//*SYSUT1   DD  DSN=P11.PPXD0$01.MGROUP,                                RAINCODE
//*             DISP=SHR                                                RAINCODE
//*SYSUT2   DD  DSN=P11.PPXD0$01.VSAM.MGROUP.BAKUP(+1),                 RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(100,10),RLSE),                   RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=900,RECFM=FB)              RAINCODE
//*                                                                     RAINCODE
//********************************************************************* RAINCODE
//* REPLACED ABOVE SCUP WITH SORT AS SCUP IS NOT SUPPORTED IN RAINCODE* RAINCODE
//********************************************************************* RAINCODE
//BACKUP1  EXEC PGM=SORT                                                RAINCODE
//SYSIN DD *                                                            RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//SORTIN  DD  DSN=P11.PPXD0$01.MGROUP,DISP=SHR                          RAINCODE
//SORTOUT DD  DSN=P11.PPXD0$01.VSAM.MGROUP.BAKUP(+1),                   RAINCODE
//            DISP=(,CATLG,DELETE),                                     RAINCODE
//            SPACE=(TRK,(100,10),RLSE),                                RAINCODE
//            DCB=(MODELDCB,DSORG=PS,LRECL=900,RECFM=FB)                RAINCODE
//SYSOUT  DD  SYSOUT=*                                                  RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//*********************************************************************         
//***  CLEAN UP ABOVE FILE BEFORE PROCEEDING                         **         
//*********************************************************************         
//CLEAN1   EXEC PGM=IDCAMS,COND=(0,NE,BACKUP1)                          DS000293
//SYSPRINT DD   SYSOUT=*                                                        
//SYSIN   DD   DSN=SYS2.COMM.CTCLIB(PPXD0101),DISP=SHR                          
//*                                                                             
//*********************************************************************         
//***  UNLOAD DB2 TABLES INTO FLAT FILE                              **         
//*********************************************************************         
//MGRPRUN  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//MGRPOUT  DD  DSN=P11.PPXD0$01.MGROUP,                                         
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PROD1,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=900,RECFM=FB)                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PPXD0104),DISP=SHR                          
//*                                                                             
//*********************************************************************         
//***  CLEAN UP PRODUCTION FILES IN ANY CASE. EITHER UNLOAD          **         
//***  WAS SUCCESSFUL AND PROD FILES WILL BE REBUILT IN FOLLOWING    **         
//***  STEPS, OR ABEND OCCURRED AND FILES WILL BE REBUILT IN "ONLY"  **         
//***  STEPS FROM THE BACKUP.                                        **         
//*********************************************************************         
//CLEAN2   EXEC PGM=IDCAMS,COND=EVEN                                            
//SYSPRINT DD   SYSOUT=*                                                        
//SYSIN   DD   DSN=SYS2.COMM.CTCLIB(PPXD0105),DISP=SHR                          
//*                                                                             
//*********************************************************************         
//***      CREATE SORTED ENTITY FILE:IS1.XXXXXXXX.VSAM.MGROUP   *******         
//*********************************************************************         
//SORT01   EXEC PGM=SORT,REGION=2048K,COND=(0,NE)                       APRI2026                                  
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P11.PPXD0$01.MGROUP,DISP=SHR                                 
//SORTOUT  DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,                                    
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PROD1,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=900,RECFM=FB)                       
//SYSIN   DD   DSN=SYS2.COMM.CTCLIB(PPXD0102),DISP=SHR                          
//*  
//         IF SORT01.RC = 0 THEN                                        APRI2026                                                                                                                                     
//*---------------------------------------------------------------------P#340710
//*  FTP IS1.XXXXXXXX.VSAM.MGROUP TO SYSA VIA MFT                       P#340710
//*---------------------------------------------------------------------P#340710
//*                                                                     P#340710
//FTP01   EXEC FTPSMFTP,REGION=2048K,                                   APRI2026
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PPXD0114)                             P#340710
//*                                                                     P#340710
//*---------------------------------------------------------------------P#340710
//*  FTP IS1.XXXXXXXX.VSAM.MGROUP TO BCS VIA MFT                        P#340710
//*---------------------------------------------------------------------P#340710
//*                                                                     P#340710
//FTPBCS  EXEC FTPSMFTP,REGION=2048K,                                   APRI2026
//         NETRC=MK2.GAPCXXXX.MFT.NETRC,                                P#340710
//         INPUT=P12.MGROUP.LCSTBCS.FTPCARD                             P#340710
//*                                                                     P#340710
//         ENDIF                                                        APRI2026 
//*********************************************************************         
//*****    DELETE AND DEFINE VISS2.ISSGROUK VSAM FILE                           
//*********************************************************************         
//DELDEFIN EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROUC),DISP=SHR                 C090MIG 
//*SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROUC),DISP=SHR                   C090MIG
//SYSIN    DD *
     DELETE (VISS2.ISSGROUK)  -
          CLUSTER
          SET MAXCC=0
     DEFINE CLUSTER(NAME(VISS2.ISSGROUK)        -
     RECSZ(900 1500)         -
     KEYS(6 0))       -
     DATA(NAME(VISS2.ISSGROUK.KDATA)   -
     TRACKS(1 1)                       -
     CISZ(4096))                       -
     INDEX(NAME(VISS2.ISSGROUK.INDEX)  -
     TRACKS(1 1)     -
     CISZ(2048))
/*
//*                                                                             
//*********************************************************************         
//*****    COPY FLAT FILE TO VISS2.ISSGROUK VSAM FILE                           
//*********************************************************************         
//REPLPROD EXEC PGM=IDCAMS,REGION=300K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//BACKUP   DD  DSN=P11.PPXD0$01.MGROUP,DISP=SHR                                 
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROUR),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROUR),DISP=SHR                   C090MIG 
//*                                                                             
//**********************************************************************        
//LISTINDX EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROUL),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROUL),DISP=SHR                   C090MIG 
//*                                                                             
//**********************************************************************        
//VERIFY   EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROUV),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROUV),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//*****   CONVERT FLAT FILE TO CAPITAL LETTERS                                  
//*********************************************************************         
//MGRPCONV EXEC PGM=MGRPCASE,REGION=1024K,COND=(0,NE)                  APRI2026                                                                         
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP  DD SYSOUT=D                                                         
//MGROUPIN DD  DSN=P11.PPXD0$01.MGROUP,DISP=SHR                                 
//MGRPOUT  DD  DSN=P11.PPXD0$01.FLAT.MGROUP.CAPS,                               
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PROD1,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             DCB=(RECFM=FB,LRECL=900)                                         
//*                                                                             
//*********************************************************************         
//*****    DELETE AND DEFINE VISS2.ISSGRPCK (CAPS) VSAM FILE                    
//*********************************************************************         
//DELDEFI2 EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGRPCC),DISP=SHR                 C090MIG 
//*SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGRPCC),DISP=SHR                   C090MIG
//SYSIN    DD *
     DELETE (VISS2.ISSGRPCK)  -
          CLUSTER
          SET MAXCC=0
     DEFINE CLUSTER(NAME(VISS2.ISSGRPCK)        -
     RECSZ(900 1500)         -
     KEYS(6 0))       -
     DATA(NAME(VISS2.ISSGRPCK.KDATA)   -
     TRACKS(1 1)                       -
     CISZ(4096))                       -
     INDEX(NAME(VISS2.ISSGRPCK.INDEX)  -
     TRACKS(1 1)     -
     CISZ(2048))
/* 
//*                                                                             
//*********************************************************************         
//*****    COPY "CAPS" FLAT FILE TO VISS2.ISSGRPCK VSAM FILE                    
//*********************************************************************         
//REPLPRO2 EXEC PGM=IDCAMS,REGION=300K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//BACKUP   DD  DSN=P11.PPXD0$01.FLAT.MGROUP.CAPS,DISP=SHR                       
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGRPCR),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGRPCR),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//LISTIND2 EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGRPCL),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGRPCL),DISP=SHR                   C090MIG 
//*                                                                             
//**********************************************************************        
//VERIFY2  EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGRPCV),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGRPCV),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//*****    THE NEXT THREE STEPS WILL COPY THE FILE UP TO THE      *****         
//*****    TEST VSAM FILE THAT THE COMMISSION TEAM USES.          *****         
//*********************************************************************         
//*********************************************************************         
//*                                                                  **         
//*        JCL TO CREATE VISST.ISSGROUK VSAM FILE                    **         
//*                                                                  **         
//*********************************************************************         
//*****    DELETE AND DEFINE VISST.ISSGROUK.VSAM FILE                           
//*********************************************************************         
//DELDEFI3 EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROU1),DISP=SHR                 C090MIG 
//*SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROU1),DISP=SHR                   C090MIG
//SYSIN    DD *
     DELETE (VISST.ISSGROUK)  -
          CLUSTER
          SET MAXCC=0
     DEFINE CLUSTER(NAME(VISST.ISSGROUK)        -
     RECSZ(900 1500)         -
     KEYS(6 0))       -
     DATA(NAME(VISST.ISSGROUK.KDATA)   -
     TRACKS(1 1)                       -
     CISZ(4096))                       -
     INDEX(NAME(VISST.ISSGROUK.INDEX)  -
     TRACKS(1 1)     -
     CISZ(2048))
/*
//*                                                                             
//*********************************************************************         
//*****    COPY FLAT FILE TO VISST.ISSGROUK.VSAM FILE                           
//*********************************************************************         
//REPLPRO3 EXEC PGM=IDCAMS,REGION=300K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//BACKUP   DD  DSN=P11.PPXD0$01.MGROUP,DISP=SHR                                 
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROU2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROU2),DISP=SHR                   C090MIG 
//*                                                                             
//**********************************************************************        
//LISTIND3 EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROU3),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROU3),DISP=SHR                   C090MIG 
//*                                                                             
//**********************************************************************        
//VERIFY3  EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                      APRI2026                                                                            
//SYSPRINT DD  SYSOUT=*                                                        
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROU4),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROU4),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//******   STEPS PERFORMED IN CASE OF ABEND ONLY                *******         
//*********************************************************************         
//*********************************************************************         
//*********************************************************************         
//***      CREATE SORTED ENTITY FILE:IS1.XXXXXXXX.VSAM.MGROUP   *******         
//*********************************************************************         
//SORTB1   EXEC PGM=SORT,REGION=2048K,COND=ONLY                                 
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P11.PPXD0$01.VSAM.MGROUP.BAKUP(+1),DISP=SHR                  
//SORTOUT  DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,                                    
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PROD1,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=900,RECFM=FB)                       
//SYSIN   DD   DSN=SYS2.COMM.CTCLIB(PPXD0102),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------P#340710
//*  FTP IS1.XXXXXXXX.VSAM.MGROUP TO SYSA VIA MFT                       P#340710
//*---------------------------------------------------------------------P#340710
//*                                                                     P#340710
//FTP02   EXEC FTPSMFTP,REGION=2048K,COND=ONLY,                         P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PPXD0114)                             P#340710
//*                                                                     P#340710
//*********************************************************************         
//*****    DELETE AND DEFINE VISS2.ISSGROUK VSAM FILE                           
//*********************************************************************         
//DELDEFB1 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROUC),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROUC),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//*****    COPY FLAT FILE TO VISS2.ISSGROUK VSAM FILE                           
//*********************************************************************         
//REPLPRB1 EXEC PGM=IDCAMS,REGION=300K,COND=ONLY                                
//SYSPRINT DD  SYSOUT=*                                                         
//BACKUP   DD  DSN=P11.PPXD0$01.VSAM.MGROUP.BAKUP(+1),DISP=SHR                  
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROUR),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROUR),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//*********************************************************************         
//*****   CONVERT FLAT FILE TO CAPITAL LETTERS                                  
//*********************************************************************         
//MGRPCONB EXEC PGM=MGRPCASE,REGION=1024K,COND=ONLY                             
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP  DD SYSOUT=D                                                         
//MGROUPIN DD  DSN=P11.PPXD0$01.VSAM.MGROUP.BAKUP(+1),DISP=SHR                  
//MGRPOUT  DD  DSN=P11.PPXD0$01.FLAT.MGROUP.CAPS,                               
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PROD1,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,10),RLSE),                    RAINCODE
//             DCB=(RECFM=FB,LRECL=900)                                         
//*                                                                             
//*********************************************************************         
//*****    DELETE AND DEFINE VISS2.ISSGRPCK (CAPS) VSAM FILE                    
//*********************************************************************         
//DELDEFB2 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGRPCC),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGRPCC),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//*****    COPY "CAPS" FLAT FILE TO VISS2.ISSGRPCK VSAM FILE                    
//*********************************************************************         
//REPLPRB2 EXEC PGM=IDCAMS,REGION=300K,COND=ONLY                                
//SYSPRINT DD  SYSOUT=*                                                         
//BACKUP   DD  DSN=P11.PPXD0$01.FLAT.MGROUP.CAPS,DISP=SHR                       
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGRPCR),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGRPCR),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//*********************************************************************         
//*                                                                  **         
//*        JCL TO CREATE VISST.ISSGROUK VSAM FILE                    **         
//*                                                                  **         
//*********************************************************************         
//*****    DELETE AND DEFINE VISST.ISSGROUK.VSAM FILE                           
//*********************************************************************         
//DELDEFB3 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROU1),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROU1),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//*****    COPY FLAT FILE TO VISST.ISSGROUK.VSAM FILE                           
//*********************************************************************         
//REPLPRB3 EXEC PGM=IDCAMS,REGION=300K,COND=ONLY                                
//SYSPRINT DD  SYSOUT=*                                                         
//BACKUP   DD  DSN=P11.PPXD0$01.VSAM.MGROUP.BAKUP(+1),DISP=SHR                  
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(ISSGROU2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(ISSGROU2),DISP=SHR                   C090MIG 
//*                                                                             
//*********************************************************************         
//******   END OF STEPS PERFORMED IN CASE OF ABEND              *******         
//*********************************************************************         
//*********************************************************************         
//*                                                                             
//*-------------------------------------------------------------------* DP010441
//*------------- END OF MGROUP PROCESSING ----------------------------* DP010441
//*-------------------------------------------------------------------* DP010441
//********************************************************************* DP010441
//*              TRUN-AROUND STEPS                                    * DP010441
//********************************************************************* DP010441
//********************************************************************* DP010441
//***  CREATE IMAGE COPY OF TURNAROUND TABLESPACE                   *** DP010441
//********************************************************************* DP010441
//*TURNIMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=PPXD0$01,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI102)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M2)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBU10.CMSAU102.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(2500,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBU10.CMSAU102.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//*                                                                     RAINCODE
//BKUPSTE5 EXEC PGM=BKUPDB,PARM='CMS.TURN_TABLE'                        RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//********************************************************************* DP010441
//*****   UNLOAD TURN_TABLE                                             DP010441
//********************************************************************* DP010441
//UNLOAD  EXEC PGM=IKJEFT01,DYNAMNBR=20,REGION=1024K                    DP010441
//STEPLIB DD DSN=DB21.DBDC.DSNLOAD,DISP=SHR                             DP010441
//SYSTSPRT DD SYSOUT=*                                                  DP010441
//SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(CMSTUNLD),DISP=SHR                   DP010441
//SYSPRINT DD SYSOUT=*                                                  DP010441
//SYSUDUMP DD SYSOUT=*                                                  DP010441
//SYSREC00 DD DSN=P11.XXXXXXXX.TURN.TABLE.UNLD(+1),                     DP010441
//            DISP=(,CATLG,DELETE),                                     DP010441
//*           UNIT=PROD1,DCB=(MODELDCB),                                RAINCODE
//            UNIT=SYSDA,DCB=(MODELDCB),                                RAINCODE
//            SPACE=(TRK,(50,10),RLSE)                                  DP010441
//SYSPUNCH DD DSN=P10.PPXD0$01.TURN.TABLE.PNCH.T,                       DP010441
//            DISP=(,DELETE,DELETE),                                    DP010441
//*           UNIT=DISK,                                                RAINCODE
//            UNIT=SYSDA,                                               RAINCODE
//            SPACE=(TRK,(1,1))                                         DP010441
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(CMSTABL1),DISP=SHR                   DP010441
//*****                                                                 DP010441
//*---------------------------------------------------------------------DP010441
//********************************************************************* DP010441
//***** COMPARE THE LATEST TURNAROUND DATA TO THE PREVIOUS DAY'S DATA * DP010441
//********************************************************************* DP010441
//*SUPERC  EXEC PGM=ISRSUPC,                                            RAINCODE
//*            PARM=(DELTAL,LINECMP)                                    RAINCODE
//*NEWDD  DD DSN=P11.XXXXXXXX.TURN.TABLE.UNLD(+1),                      RAINCODE
//*          DISP=SHR                                                   RAINCODE
//*OLDDD  DD DSN=P11.XXXXXXXX.TURN.TABLE.UNLD(0),                       RAINCODE
//*          DISP=SHR                                                   RAINCODE
//*OUTDD  DD DSN=P11.PPXD0$01.TURN.COMPARE(+1),                         RAINCODE
//*          DISP=(NEW,CATLG),UNIT=SYSDA,                               RAINCODE
//*          SPACE=(13566,(50,100),RLSE),                               RAINCODE
//*          DCB=(BLKSIZE=13566)                                        RAINCODE
//*                                                                     DP010441
//SUPERC  EXEC PGM=SORT                                                 RAINCODE
//NEWDD  DD DSN=P11.XXXXXXXX.TURN.TABLE.UNLD(+1),                       RAINCODE
//          DISP=SHR                                                    RAINCODE
//OLDDD  DD DSN=P11.XXXXXXXX.TURN.TABLE.UNLD(0),                        RAINCODE
//          DISP=SHR                                                    RAINCODE
//OUTDD  DD DSN=P11.PPXD0$01.TURN.COMPARE(+1),                          RAINCODE
//          DISP=(NEW,CATLG),UNIT=SYSDA,                                RAINCODE
//          SPACE=(13566,(50,100),RLSE),                                RAINCODE
//          DCB=(BLKSIZE=13566)                                         RAINCODE
//SYSIN  DD *                                                           RAINCODE
  OPTION COPY                                                           RAINCODE
  JOINKEYS F1=NEWDD,FIELDS=(1,23,A)                                     RAINCODE
  JOINKEYS F2=OLDDD,FIELDS=(1,23,A)                                     RAINCODE
  JOIN UNPAIRED,F1,F2,ONLY                                              RAINCODE
  REFORMAT FIELDS=(F1:1,23,F2:1,23,?)                                   RAINCODE
  OUTFIL FNAMES=OUTDD                                                   RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//********************************************************************* DP010441
//***** CREATED THE REPORT TO BE NOTIFIED                             * DP010441
//********************************************************************* DP010441
//*                                                                     DP010441
//FINDDIF  EXEC PGM=FINDDIF,COND=(0,EQ,SUPERC)                          DP010441
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DP010441
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DP010441
//SYSPRINT DD  SYSOUT=*                                                 DP010441
//COMPDD  DD DSN=P11.PPXD0$01.TURN.COMPARE(+1),                         DP010441
//           DISP=SHR                                                   DP010441
//OUTFILE DD DSN=P10.PPXD0$01.TURN.COMPARE.REP.T,                       DP010441
//           DISP=(NEW,CATLG),UNIT=SYSDA,                               RAINCODE
//           SPACE=(TRK,(50,100),RLSE),                                 DP010441
//           DCB=(RECFM=FB,LRECL=80)                                    DP010441
//*                                                                     DP010441
//********************************************************************* DP010441
//***** TRANSMIT THE COMPARISON RESULTS TO SEND AN EMAIL NOTIFICATION * DP010441
//********************************************************************* DP010441
//*                                                                     DP010441
//*XMIT01   EXEC PGM=IKJEFT01,REGION=4096K,COND=(0,EQ,SUPERC)           RAINCODE
//*SYSTSPRT DD  SYSOUT=*                                                RAINCODE
//*SMTPMSG  DD  DSN=P11.PPXD0$01.TURN.MAIL.LIST,DISP=SHR                RAINCODE
//*         DD  DSN=P10.PPXD0$01.TURN.COMPARE.REP.T,DISP=SHR            RAINCODE
//**YSTSIN  DD  DSN=SYS2.CMN.CTCLIB(CMNXIT00),DISP=SHR                  RAINCODE
//*SYSTSIN  DD  DSN=SYS2.ESD.CTCLIB(CMNXIT00),DISP=SHR                  RAINCODE
//*  XMIT BOSTON.TCPSMTP FILE(SMTPMSG) NOPROLOG NOEPILOG                DP010441
//*                                                                     DP010441
//XMIT01   EXEC PGM=XMITIP,REGION=4096K,COND=(0,EQ,SUPERC)              RAINCODE
//*SYSTSPRT DD  SYSOUT=*                                                RAINCODE
//*SMTPMSG  DD  DSN=P11.PPXD0$01.TURN.MAIL.LIST,DISP=SHR                RAINCODE
//SMTPMSG  DD  DSN=P10.PPXD0$01.TURN.COMPARE.REP.T,DISP=SHR             RAINCODE
//SYSOUT   DD  SYSOUT=*
//*SYSTSIN  DD  DSN=SYS2.CMN.CTCLIB(CMNXIT00),DISP=SHR                  RAINCODE
//SYSTSIN  DD  DSN=SYS2.ESD.CTCLIB(CMNXIT00),DISP=SHR                   RAINCODE
//********************************************************************* 02IA2856
//***  CREATE IMAGE COPY OF ERA TABLESPACE                          *** 02IA2856
//********************************************************************* 02IA2856
//*ERA1IMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=PPXD0$01,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI106)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M6)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP104.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(2500,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP104.FIC.CPY(+1),          RAINCODE
//****      DISP=(,CATLG),SPACE=(TRK,(2500,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*         DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),            RAINCODE
//*         VOL=(,RETAIN)                                               RAINCODE
//*
//BKUPSTE6 EXEC PGM=BKUPDB,PARM='CMS.COMM_ERA_TABLE'                    RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                     02IA2856
//*ERA2IMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=PPXD0$01,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI107)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M7)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP105.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(2500,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP105.FIC.CPY(+1),          RAINCODE
//****      DISP=(,CATLG),SPACE=(TRK,(2500,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*         DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),            RAINCODE
//*         VOL=(,RETAIN)                                               RAINCODE
//*
//BKUPSTE7 EXEC PGM=BKUPDB,PARM='CMS.COMM_ERA_PRODUCTS'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*********************************************************************         
//* STEPS FOR THE MFC PROJECT                                           MJ040193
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
//*                                                                     RAINCODE
//*NEWDD DD DSN=P12.COMMXXXX.MFC.PROTLCS(0),DISP=SHR                    RAINCODE
//*OLDDD DD DSN=P12.PPXD0$01.MFC.PROTLCS(0),DISP=SHR                    RAINCODE
//*                                                                     RAINCODE
//COMPARE1 EXEC PGM=COMPARE                                             RAINCODE
//FILE1 DD DSN=P12.COMMXXXX.MFC.PROTLCS(0),DISP=SHR                     RAINCODE
//FILE2 DD DSN=P12.PPXD0$01.MFC.PROTLCS(0),DISP=SHR                     RAINCODE
//**********************************************************************DS078126
//RCGEN1 EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE1)    DS078126
//**********************************************************************DS078126
//*COMPARE2 EXEC PGM=ISRSUPC,PARM=(NOLISTL,LINECMP)                     RAINCODE
//*                                                                     RAINCODE
//*NEWDD DD DSN=P12.COMMXXXX.MFC.MGRPLCS(0),DISP=SHR                    RAINCODE
//*OLDDD DD DSN=P12.PPXD0$01.MFC.MGRPLCS(0),DISP=SHR                    RAINCODE
//*                                                                     RAINCODE
//*COMPARE2 EXEC PGM=COMPARE                                            NOVE1525 
//*FILE1 DD DSN=P12.COMMXXXX.MFC.MGRPLCS(0),DISP=SHR                    NOVE1525 
//*FILE2 DD DSN=P12.PPXD0$01.MFC.MGRPLCS(0),DISP=SHR                    NOVE1525 
//**********************************************************************DS078126
//*RCGEN2 EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE2)   NOVE1525
//**********************************************************************DS078126
//*COMPARE3 EXEC PGM=ISRSUPC,PARM=(NOLISTL,LINECMP)                     RAINCODE
//*                                                                     RAINCODE
//*NEWDD DD DSN=P12.COMMXXXX.MFCUSA.MGRPLCS(0),DISP=SHR                 RAINCODE
//*OLDDD DD DSN=P12.PPXD0$01.MFCUSA.MGRPLCS(0),DISP=SHR                 RAINCODE
//*                                                                     RAINCODE
//*COMPARE3 EXEC PGM=COMPARE                                            NOVE1525 
//*FILE1 DD DSN=P12.COMMXXXX.MFCUSA.MGRPLCS(0),DISP=SHR                 NOVE1525 
//*FILE2 DD DSN=P12.PPXD0$01.MFCUSA.MGRPLCS(0),DISP=SHR                 NOVE1525 
//*                                                                     DS078126
//**********************************************************************DS078126
//*RCGEN3 EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE3)   NOVE1525 
//**********************************************************************DS078126
//********************************************************************  04MJ6168
//* BACKUP P12.COMMXXXX.MFC.PROTLCS                                     04MJ6168
//********************************************************************  04MJ6168
//*SCUPPROT EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P12.COMMXXXX.MFC.PROTLCS,DISP=(OLD,DELETE,KEEP)     RAINCODE
//*SYSUT2   DD  DSN=P12.PPXD0$01.MFC.PROTLCS(+1),DISP=(,CATLG,DELETE),  RAINCODE
//*             SPACE=(TRK,(1000,50),RLSE),                             RAINCODE
//*             DCB=(LRECL=120,DSORG=PS,RECFM=FB)                       RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*                                                                     04MJ6168
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUPPROT EXEC PGM=SORT                                                RAINCODE
//SORTIN    DD DSN=P12.COMMXXXX.MFC.PROTLCS,DISP=(OLD,DELETE,KEEP)      RAINCODE
//SYSIN     DD *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//SORTOUT   DD  DSN=P12.PPXD0$01.MFC.PROTLCS(+1),DISP=(,CATLG,DELETE)   RAINCODE
//*             SPACE=(TRK,(1000,50),RLSE),                             RAINCODE
//*             DCB=(LRECL=120,DSORG=PS,RECFM=FB)                       RAINCODE
//SYSOUT    DD SYSOUT=*                                                 RAINCODE
//SYSPRINT  DD SYSOUT=*                                                 RAINCODE
//*
//********************************************************************  05MJ6513
//* RECREATE EMPTY GEN 1 AFTER P12.COMMXXXX.MFC.PROTLCS CLEANED UP      05MJ6513
//********************************************************************  05MJ6513
//*SCUPPTEM EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.COMMXXXX.MFC.PROTLCS.G0001V00,                  RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(1,1),RLSE),                                 RAINCODE
//*             DCB=(LRECL=120,DSORG=PS,RECFM=FB)                       RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*                                                                     05MJ6513
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//**********************************************************************RAINCODE
//SCUPPTEM EXEC PGM=IEFBR14                                             RAINCODE
//CREATE01  DD  DSN=P12.COMMXXXX.MFC.PROTLCS.G0001V00,                  RAINCODE
//              DISP=(,CATLG,DELETE),                                   RAINCODE
//              SPACE=(TRK,(1,1),RLSE),                                 RAINCODE
//              DCB=(LRECL=120,DSORG=PS,RECFM=FB)                       RAINCODE
//* STEPS FOR THE NEW MFC FILE                                          05AW9974
//********************************************************************  SD042285
//* BACKUP P12.COMMXXXX.MFCUSA.PROTLCS                                  SD042285
//********************************************************************  SD042285
//*CUPPRT2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                         SD042285
//*YSUT1   DD  DSN=P12.COMMXXXX.MFCUSA.PROTLCS,DISP=(OLD,DELETE,KEEP)   SD042285
//*YSUT2   DD  DSN=P12.PPXD0$01.MFCUSA.PROTLCS(+1),                     SD042285
//*            DISP=(,CATLG,DELETE),                                    SD042285
//*            SPACE=(TRK,(1000,50),RLSE),                              SD042285
//*            DCB=(LRECL=120,DSORG=PS,RECFM=FB)                        SD042285
//*YSPRINT DD  SYSOUT=*                                                 SD042285
//*                                                                     SD042285
//********************************************************************  SD042285
//* RECREATE EMPTY GEN 1 OF P12.COMMXXXX.MFCUSA.PROTLCS                 SD042285
//********************************************************************  SD042285
//*CUPPTM2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                         SD042285
//*YSUT1   DD  DUMMY                                                    SD042285
//*YSUT2   DD  DSN=P12.COMMXXXX.MFCUSA.PROTLCS.G0001V00,                SD042285
//*            DISP=(,CATLG,DELETE),                                    SD042285
//*            SPACE=(TRK,(1,1),RLSE),                                  SD042285
//*            DCB=(LRECL=120,DSORG=PS,RECFM=FB)                        SD042285
//*YSPRINT DD  SYSOUT=*                                                 SD042285
//*                                                                     SD042285
//********************************************************************  MJ014020
//* BACKUP P12.COMMXXXX.MFC.MGRPLCS                                     MJ014020
//********************************************************************  MJ014020
//*SCUPMGN1 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P12.COMMXXXX.MFC.MGRPLCS,DISP=(OLD,DELETE,KEEP)     RAINCODE
//*SYSUT2   DD  DSN=P12.PPXD0$01.MFC.MGRPLCS(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(1000,50),RLSE),                             RAINCODE
//*             DCB=(LRECL=150,DSORG=PS,RECFM=FB)                       RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*                                                                     MJ014020
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//*SCUPMGN1 EXEC PGM=SORT                                               NOVE1525 
//*SORTIN    DD DSN=P12.COMMXXXX.MFC.MGRPLCS,DISP=(OLD,DELETE,KEEP)     NOVE1525
//*SYSIN     DD *                                                       NOVE1525 
//*   SORT FIELDS=COPY                                                  NOVE1525   
//*                                                                     NOVE1525 
//*SORTOUT   DD  DSN=P12.PPXD0$01.MFC.MGRPLCS(+1),                      NOVE1525 
//*              DISP=(,CATLG,DELETE),                                  NOVE1525 
//*              SPACE=(TRK,(1000,50),RLSE),                            NOVE1525 
//*              DCB=(LRECL=150,DSORG=PS,RECFM=FB)                      NOVE1525 
//*SYSOUT    DD SYSOUT=*                                                NOVE1525 
//*SYSPRINT  DD SYSOUT=*                                                NOVE1525 
//********************************************************************  MJ014020
//* RECREATE EMPTY GEN 1 OF P12.COMMXXXX.MFC.MGRPLCS                    MJ014020
//********************************************************************  MJ014020
//*SCUPMGN2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.COMMXXXX.MFC.MGRPLCS.G0001V00,                  RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(1,1),RLSE),                                 RAINCODE
//*             DCB=(LRECL=150,DSORG=PS,RECFM=FB)                       RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//**********************************************************************RAINCODE
//*SCUPPTEM EXEC PGM=IEFBR14                                            NOVE1525 
//*CREATE01  DD  DSN=P12.COMMXXXX.MFC.MGRPLCS.G0001V00,                 NOVE1525 
//*              DISP=(,CATLG,DELETE),                                  NOVE1525 
//*              SPACE=(TRK,(1,1),RLSE),                                NOVE1525 
//*              DCB=(LRECL=150,DSORG=PS,RECFM=FB)                      NOVE1525 
//*                                                                     MJ014020
//********************************************************************  MJ014020
//* BACKUP P12.COMMXXXX.MFCUSA.MGRPLCS                                  MJ014020
//********************************************************************  MJ014020
//*SCUPMGU1 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P12.COMMXXXX.MFCUSA.MGRPLCS,DISP=(OLD,DELETE,KEEP)  RAINCODE
//*SYSUT2   DD  DSN=P12.PPXD0$01.MFCUSA.MGRPLCS(+1),                    RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(1000,50),RLSE),                             RAINCODE
//*             DCB=(LRECL=150,DSORG=PS,RECFM=FB)                       RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*                                                                     MJ014020
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//*SCUPMGU1 EXEC PGM=SORT                                               NOVE1525 
//*SORTIN    DD DSN=P12.COMMXXXX.MFCUSA.MGRPLCS,DISP=(OLD,DELETE,KEEP)  NOVE1525 
//*SYSIN     DD *                                                       NOVE1525 
//*  SORT FIELDS=COPY                                                   NOVE1525  
//*                                                                     NOVE1525 
//*SORTOUT   DD  DSN=P12.PPXD0$01.MFCUSA.MGRPLCS(+1),                   NOVE1525 
//*              DISP=(,CATLG,DELETE),                                  NOVE1525 
//*              SPACE=(TRK,(1000,50),RLSE),                            NOVE1525 
//*              DCB=(LRECL=150,DSORG=PS,RECFM=FB)                      NOVE1525 
//*SYSOUT    DD SYSOUT=*                                                NOVE1525 
//*SYSPRINT  DD SYSOUT=*                                                NOVE1525 
//********************************************************************  MJ014020
//* RECREATE EMPTY GEN 1 OF P12.COMMXXXX.MFCUSA.MGRPLCS                 MJ014020
//********************************************************************  MJ014020
//*SCUPMGU2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.COMMXXXX.MFCUSA.MGRPLCS.G0001V00,               RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(1,1),RLSE),                                 RAINCODE
//*             DCB=(LRECL=150,DSORG=PS,RECFM=FB)                       RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*                                                                     MJ014020
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//**********************************************************************RAINCODE
//*SCUPMGU2 EXEC PGM=IEFBR14                                            NOVE1525 
//*CREATE01  DD  DSN=P12.COMMXXXX.MFCUSA.MGRPLCS.G0001V00,              NOVE1525 
//*              DISP=(,CATLG,DELETE),                                  NOVE1525 
//*              SPACE=(TRK,(1,1),RLSE),                                NOVE1525 
//*              DCB=(LRECL=150,DSORG=PS,RECFM=FB)                      NOVE1525 
//********************************************************************* MJ040193
//* CREATE THE AGENT LOOK UP FILE TO LOAD THE LOOKUP TABLE.             05MJ6513
//********************************************************************* MJ040193
//AGTLKP   EXEC PGM=PWAGTLUP,REGION=2048K                               MJ040193
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MJ040193
//INPRIM   DD  DSN=DE1.DGAPC$03.PRIM1(0),DISP=SHR                       MJ040193
//OUTAGTL  DD  DSN=P12.PPXD0$01.AGTLKP(+1),                             MJ040193
//             DISP=(,CATLG,DELETE),SPACE=(CYL,(100,30),RLSE)           MJ040193
//SYSOUT   DD SYSOUT=*                                                  MJ040193
//SYSUDUMP DD SYSOUT=D                                                  MJ040193
//*****                                                                         
//*******************************************************************           
//* LOAD AGENT_LOOKUP TABLE                                             MJ040193
//*******************************************************************           
//*                                                                             
//*LOADA EXEC DB2JPLOA,SIZE=4096K,SYSTEM='DB21',                         MJ040193
//*          UID='AGTLLOAD',                                             MJ040193
//*          SYSREC='P12.PPXD0$01.AGTLKP(+1)',                           MJ040193
//*          SYSERR='P12.PPXD0$01.AGTLKP.SYSERR.T',                      MJ040193
//*          SYSMAP='P12.PPXD0$01.AGTLKP.SYSMAP.T',                      MJ040193
//*          SYSDISC='P12.PPXD0$01.AGTLKP.SYSDISC.T',                    MJ040193
//*          SYSUT1='P12.PPXD0$01.AGTLKP.SYSUT1.T',                      MJ040193
//*          SORTOUT='P12.PPXD0$01.AGTLKP.SORTOUT.T'                     MJ040193
//*DSNUPROC.SYSIN DD  DSN=SYS2.COMM.CTCLIB(LOADAGTL),DISP=SHR            MJ040193
//*                                                                             
//*****                                                                 MJ040193
//*****      MAKE IMAGE COPY OF THE 'AGENT_LOOKUP' TABLE                MJ040193
//*****                                                                 MJ040193
//*PRMIMG   EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=PPXD0$01,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI108)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M8)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.PPXD0$01.AGTLKP.FIC(+1),                RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(1000,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.PPXD0$01.AGTLKP.FIC.CPY(+1),            RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//*                                                                     RAINCODE
//*BKUPSTE8 EXEC PGM=BKUPDB,PARM='CMS.TAGENT_LOOKUP'                     RAINCODE
//*SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*****                                                                 MJ040193
//********************************************************************* DS080706
//*****  MGROUP AUTOMATION PROJECT STEPS ADDED AT THE END OF THE PROC * DS080706
//*****    CONVERT FLAT FILE TO SEMI-COLON DELIMITED FILE             * DS080706
//********************************************************************* DS080706
//*COMMDEL  EXEC PGM=PNOWMGVS,REGION=4096K                               DS080706
//*STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS080706
//*         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS080706
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS080706
//*SYSPRINT DD  SYSOUT=*                                                 DS080706
//*MGROUP   DD  DSN=P11.PPXD0$01.MGROUP,DISP=SHR,                        DS080706
//*             LABEL=(,SUL)                                             DS080706
//*DELMMGRP DD  DSN=P12.PPXD0$01.MVSAM.COMMADEL(+1),                     DS080706
//*             DISP=(,CATLG,DELETE),                                    DS080706
//*             UNIT=PROD1,                                             RAINCODE
//*             UNIT=SYSDA,                                              RAINCODE
//*             SPACE=(TRK,(100,10),RLSE),                               DS080706
//*             DCB=(MODELDCB,DSORG=PS,LRECL=948,RECFM=FB)               DS080706
//*SYSOUT   DD  SYSOUT=*                                                 DS080706
//*                                                                     DS080706
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE  P12.PPXD0$01.MVSAM.COMMADEL
//*---------------------------------------------------------------------  
//*EMTCHK01 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//*SYSUT1   DD  DSN=P12.PPXD0$01.MVSAM.COMMADEL(+1),DISP=SHR             RAINCODE
//*SYSIN    DD  *                                                        RAINCODE
//*  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
//*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//*RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK01),EVEN),PARM='U999'                 
//*  
//*FTPCOMD  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PPXD0107),DISP=SHR                 P#340710
//*** CD MGROUP_COMPENSATION                                            DS080706
//*** DIR                                                               DS080706
//*** PUT 'P12.PPXD0$01.MVSAM.COMMADEL(0)' MVSAM_Daily.txt              DS080706
//*** QUIT                                                              DS080706
//*FTPCOMD  EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//*         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//*         INPUT=SYS2.COMM.CTCLIB(PPXD0107)                             P#340710
//*                                                                     DS080706
//*RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMD)            P#340710
//*RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMD.MFTPROD)     P#340710
//*                                                                     DS080706
//********************************************************************  PM231100
//* HEADER RECORDS CHECKED FOR AUDITING PURPOSES FOR WEALTH             PM231100
//* TAKES IN .MFCW BASE.  !! IF RESTARTING, LOOK AT STEPS BELOW !!      PM231100
//********************************************************************  PM231100
//*BALANCE  EXEC PGM=PNOWMFCA,REGION=4096K,PARM='COM   P',COND=EVEN     PM304619
//*BALANCE  EXEC PGM=PNOWMFCA,REGION=4096K,PARM='COM   P'               PM304619
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          PM231100
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          PM231100
//*VERIFY   DD  DSN=P19.COMMXXXX.MFCW,DISP=SHR                          PM231100
//*MSD      DD  DSN=P19.COMMXXXX.SIIMFCW(0),DISP=SHR                    PM231100
//*PREVTRLR DD  DSN=P12.PPXD0$01.MFC.WLTHTRLR(0),DISP=SHR               PM231100
//*OUTTRLR  DD  DSN=P12.PPXD0$01.MFC.WLTHTRLR(+1),DISP=(,CATLG,DELETE), PM231100
//*             SPACE=(TRK,(1,1),RLSE),DCB=MODELDCB                     PM231100
//*OUTLCS   DD  DSN=P12.PPXD0$01.MFC.WLTHLCS(+1),DISP=(,CATLG,DELETE),  PM231100
//*             SPACE=(TRK,(1000,50),RLSE),DCB=MODELDCB                 PM231100
//*OUTSII   DD  DSN=P12.PPXD0$01.MFC.WLTHSII(+1),DISP=(,CATLG,DELETE),  PM231100
//*             SPACE=(TRK,(1000,50),RLSE),DCB=MODELDCB                 PM231100
//*SYSUDUMP DD  SYSOUT=D                                                PM231100
//*SYSABOUT DD  SYSOUT=*                                                PM231100
//*SYSDBOUT DD  SYSOUT=*                                                PM231100
//*SYSOUT   DD  SYSOUT=*                                                PM231100
//*                                                                     PM231100
//********************************************************************  PM231100
//* EMAIL1  -  EMAIL NOTIFICATION IF THE MFC-NSCC FILES ARE EMPTY    *  PM231100
//********************************************************************  PM231100
//*MAIL1    EXEC PGM=IKJEFT1B,REGION=4096K,COND=(4,NE,BALANCE)          PM231100
//*SYSEXEC  DD DISP=SHR,DSN=TSO.SSS.REXXLIB                             PM231100
//*SYSPRINT DD SYSOUT=*                                                 PM231100
//*SYSTSPRT DD SYSOUT=*                                                 PM231100
//*INSTRUCT DD DSN=SYS2.COMM.CTCLIB(PWMD0014),DISP=SHR                  PM231100
//*SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(PWMD1EML),DISP=SHR                  PM231100
//*                                                                     PM231100
