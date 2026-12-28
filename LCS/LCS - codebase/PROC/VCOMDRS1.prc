//**********************************************************************        
//*                                                                    *        
//*  PROC:  VCOMDRS1, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: VCOMDR$1                                          *        
//*                                                                    *        
//*  APPLICATION: DAILY COMMISSIONS                                    *        
//*                                                                    *        
//*  WHEN RUN:  DAILY                                                  *        
//*                                                                    *DS981158
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  VLI MAIN PROCESSING                                    *        
//*                                                                    *        
//**********************************************************************        
//*                                                                             
//* DATE       PR   CHGD                                                        
//* UPDATED    NO.  BY            STEP(S), REASON, ETC.                         
//* --------  ----  ------------  ------------------------------------ 
//* 01/20/25 012025 COGNIZANT-    CONVERSION CHANGES FOR LCS            SA012025
//*                 SAI HYNDAVI                                         SA012025
//*                 (LUMBUSA)                                           SA012025
//* 05/15/23 458803 COGNIZANT-    PPM-458803 @LAST RELEASE FOR U/V/F    UV458803
//*                 ANKANA SAHA                                         UV458803
//*                 (SAHAANK)                                           UV458803
//* 09/21/20 168570 COGNIZANT-    ADD CVE RATE SCHEDULE                 US168570
//*                 ANKANA SAHA   FOR AGENTS WITH NO LINE               US168570
//*                 (SAHAANK)     OF CREDIT.                            US168570
//* 11/12/18 340710 RABINDRA  -   MFT CHANGES                           P#340710
//*                                                                     P#340710
//* 11/13/17 400627 SOMASHIS  -   COMPARE THE PREVIOUS NIGHT'S WMA      PM400627
//*                 (CHATSOM) -   HEADER RECORD TO THE CURRENT          PM400627
//*                 COGNIZANT     NIGHT'S WMA HEADER RECORD TO          PM400627
//*                               INSURE THEY ARE NOT DUPLCATES.        PM400627
//*                               NEW JOB PWVD0$01 IS INTRODUCED        PM400627
//*                               FOR THIS. ALL THE AUDIT,              PM400627
//*                               VALIDATION AND CORRESPONDING          PM400627
//*                               RCGEN STEPS FOR DATALIFE AND          PM400627
//*                               POLICYLINK HAVE BEEN MOVED TO         PM400627
//*                               THE NEW JOB. FILE NAMES HAVE          PM400627
//*                               BEEN MODIFIED ACCORDINGLY.            PM400627
//* 07/23/13 149212 KANAI DUTTA   ADD GAL VSAM FILE TO DETERMINE        PM149212
//*                               ACTIVE CONTRACT CODE.                 PM149212
//* 11/16/12 122708 SAGAR SAXENA  CHANGES DUE TO DECOMMISSION OF        PM122708
//*                               GARB FILE                             PM122708
//* 12/09/10 102617 KANAI DUTTA   MCCAMISH MGIUL 2012:                  KD102617
//*                               MGIULERR DD NAME IS BEING ADDED       KD102617
//*                               DUE TO CHANGE IN MODULE PNOWUV00      KD102617
//*                               WHICH IS MODIFIED TO REFLECT          KD102617
//*                               MGIUL12 CHANGES.                      KD102617
//* 11/09/10 064930 D.SAHA        ADD GARB FILE TO PNOWUV00 STEP        DS064930
//* 02/11/08 038323 MUDIT N       DUMMY OUT TOP AGENT FILE.             MN038323
//* 10/01/07 034600 M JHA         PROC CHANGES TO REMOVE THE            MJ034600
//*                               LABEL=SUL FOR SEQDEL FILE.            MJ034600
//* 08/24/07 032415 SHRISHANT     PROC CHANGES TO ADD SEQUENCE          SD032415
//*                               DELETE REPORT FOR PNO\LTC.            SD032415
//* 01/30/07 020019 R LUNDIN      ADD STEPS VCOLUPCD AND FTP1 TO        RL020019
//*                               CREATE COMMA DELIMITED VERSION OF     RL020019
//*                               MVL2 EARNED MARK REPORT AND FTP TO    RL020019
//*                               WHMM2489 SERVER                       RL020019
//* 10/05/05 051753 KISHOR M      ADDED A DUMMY DATASET FOR CHANGES     05KM1753
//*                               RELATED TO CVUL PRODUCT               05KM1753
//* 07/21/05 056513 HARSH .S      ADDED A DUMMY DATASET FOR CHANGES     05HS6513
//*                               RELATED TO PVUL PRODUCT               05HS6513
//* 01/22/04 045598 K. HOCKER     UPDATE STEPLIB ON VCOM0301 STEP       04KH5598
//* 11/26/03 035283 G. VOGLER     ADD THE PXUL MASTER TO THE MASTER     03GV5283
//*                               CONCATENATION LIST.                   03GV5283
//* 04/30/03 034037 M. KILROY     ADD ACCOUNTING BALANCING STEPS        03MK4037
//*                               USING NEW MODULE PNOWCONT.            03MK4037
//* 07/27/02 022939 J. FILLION    ADD TWO NEW DD NAMES TO VCOM0300      02JF2939
//*                               THAT WILL LOAD TABLES FOR PER-SUL     02JF2939
//* 07/03/02 023061 M. M.KILROY   ADD DUMMY TO SYOUT01 IN STEP VCOM0300 02MK3061
//* 04/08/02 021798 R. BABU       ADD PERF ULI MASTER                   02OF1798
//* 01/28/02 010720 R. BABU       ERA REDESIGN                          01OF0720
//* 11/05/01 010738 R. BABU       ADD ULI BOLI                          01OF0738
//* 03/26/01 010492 D. LANE       ADD CHANNEL-INFO LOOKUP FILE          01DL0492
//* 06/09/00 000173 BRYANT SMITH  DUMMY OUT TCHKFILE (VCO8) DUE TO      DS000173
//*                                     MA ELIMINATION PROJECT          DS000173
//*  06/05/00   000175   DEEPU          ADD THE NEW VSAM FILE MAASOFDT. DP000175
//*                                (THIS IS A NEWLY CREATED VSAM FILE   DP000175
//*                                 WHICH CONTAINS THE ISSUE-START-DATE DP000175
//*                                 FOR THE CONVERTED MA AGENTS)        DP000175
//* 04/21/00 MG990176   IMR             MA ELIMINATION PROJECT -        MG990176
//*                                 -   DUMMIED FRACTURE FILE (VCO2) &  MG990176
//*                                     ERRDA (VCO5).                   MG990176
//*                                 -   NEW PROFILE EXTRACT.            MG990176
//* 03/28/00 990971 R. BABU       NEW PRODUCT MVL2 FROM POLICY LINK     99RB0971
//* 03/09/00 990943 R. BABU       NEW PRODUCT MEVL3                     99RB0943
//* 04/20/99 981158 D. BRYANT-SMITH CHANGES FOR THE BDAM TO VSAM        DS981158
//* 03/30/99 980970 IMR           BDAM TO VSAM CONVERSION.                      
//* 09/14/98  0838  D. LANE       ADD VUL2 FROM TRIMARK.                        
//* 11/17/97  1277  D. LANE       ADD MUL FROM TRIMARK.                         
//* 10/17/97  M844  R. LUNDIN     INCREASE SPACE;STEP VCOM0300 - ERRGA          
//* 07/21/97  M808  M. FELIZARDO  INCREASE SPACE;STEP SCUPMAST                  
//* 05/19/97  0318  D. WILSON     ADD VUL FROM TRIMARK.                         
//* 04/14/97  0315  N. D'ORTONA   ADD DATALIFE CAREER ULI ESTPROT.              
//* 03/10/97  0013  D. LANE       ADDED VSAM AGENT-SERVICE-FEE FILE.            
//* 01/23/97  60045 M. FELIZARDO  ARLS LICENSING FILE                           
//* 10/31/96  1152  D. LANE       FINAL INSTALL OF TRIMARK MEVL.                
//* 10/21/96  1152  D. LANE       PARTIAL INSTALL OF TRIMARK MEVL.              
//* 07/01/96  0316  D. LANE       ADD TRIMARK ULI-COLI.                         
//* 02/01/96  475   T. SHIPLEY    ADD TOP AGENT FILE                            
//* 06/07/95  095 L.MCRAE-LABERGE INCREASE TRACKS ON FRACTURE FILE VCO2         
//* 03/02/95  M215  G. REILLY     ADD VC07.T TO IDCAMS PER SWAT PROBLEM         
//* 12/27/94  102   R. JEROME     ADD TRIMARK VARIABLE COLI.  CHANGE            
//*                               CONCATENATION ORDER IN SCUPMAST SO            
//*                               LOBS ARE IN ASCENDING ORDER.                  
//*  3/02/94  112   A. ROISMAN    ADD VEP PROCESSING                            
//* 07/18/94  135   M. FELIZARDO  CHANGE UDXE3 FROM A VL0 TO VL1                
//* 01/05/94  135   M. FELIZARDO  ADD THE CHANGES FOR CHARTER LIFE              
//* 12/17/93  112   A. ROISMAN    ADD VEP PROCESSING                            
//* 07/23/93  100   L. MCRAE      DOCUMENT RE-RUN PROCEDURE.                    
//*                               ADDED STEP 0301. PR 100.                      
//* 04/07/93  468   D. CATERINO   REMOVED PNO2.LOKLINK AS FIRST LINKLIB         
//*                               ON STEP VCOM0300.                             
//* 02/22/93  175   M. FELIZARDO  ADDED PNO2.LOKLINK AS FIRST LINKLIB           
//*                               ON STEP VCOM0300.                             
//* 08/20/92  093   L. KNAPP      DUE TO LRECL CHANGE IN GA & DA ERROR          
//*                               FILES, CHANGED DCB'S.                         
//* 06/17/92  071   L. KNAPP      REMOVED TOP AGENT FILE FROM VCOM0300          
//*                               AS IT WAS NO LONGER NEEDED IN FLEXV           
//*                               BONUS PROCESSING.                             
//* 05/15/92  045   M. FELIZARDO  ADDED MGROUP VSAM FILE AND VERIFY             
//*                               STEP (IN CASE OF ABENDS).                     
//* 02/04/92  032   L. KNAPP      ALLOW PROC TO ACCEPT TOP AGENT FILE           
//*                               AS A GDG.                                     
//* 09/25/91  055   M. FELIZARDO  ADDED TOP AGENT FILE TO STEP VCOM0300         
//*                               FILE NAME: P18.PWMD0$01.PWTAF                 
//* 08/12/91  048   M. FELIZARDO  STEP = SCUPMAST, SIGNATURE 5000               
//*                               CHANGES.                                      
//*                               VL1.VULDP$D1.UDXE  MBLOB 5 RECORDS.           
//*                               VL1.VULDP$D1.UDXE1 ULI RECODS ONLY.           
//*                               VL1.VULDP$D1.UDXE2 SIG 5000 RECORDS.          
//*                               THIS PROC DOES NOT PROCESS SIG 5000.          
//**********************************************************************        
//* UPDATE      BY                                                     *        
//*                                                                    *        
//*                                                                    *        
//*  UPDATED:  JULY 28, 1989  BY:  R. LUNDIN  ADDED TIME=&MINS TO      *        
//*                                                STEP VCOM0300       *        
//*  UPDATED:  JAN 25, 1989   BY:  R. OPHIR: STEPS VCOM0100 AND        *        
//*                                                SCUPMAST ADDED      *        
//*  UPDATED:  JUNE 20, 1988  BY:  S MATZ                              *        
//*                                                                    *        
//**********************************************************************        
//*                                                                             
//          PROC SNAPCHK='NO'                                                   
//*                                                                             
//*----------------------------------------------------------------             
//*  UNCATALOG TEMPORARY DATASETS VL1.VCOMDR$1.VDXEUDXE.T                       
//*                               VL1.VCOMDR$1.VCOM.T                           
//*                               VL0.VCOMDR$1.VCO7.T                           
//*----------------------------------------------------------------             
//VCOM0100 EXEC PGM=IDCAMS,REGION=512K                                          
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDR01),DISP=SHR                          
//SYSPRINT DD  SYSOUT=*                                                         
//*----------------------------------------------------------------             
//*                                                                             
//*  VCOM0102                                                           03MK4037
//*  PNOWCONT BALANCING PROGRAM WILL VERIFY THAT THE COUNT FILE         03MK4037
//*  AND MASTER FILE DATES AND COUNTS MATCH FOR :                       03MK4037
//*  NON TRAD VLI FILE MASTER   VL1.VDSPDX$0.VDXE.Y2K                   03MK4037
//*  NON TRAD CONT FILE         VL2.VDSPDX$0.COMMFILE(0).               03MK4037
//*  IF ANY COUNTS OR DATES DO NOT MATCH THE FOLLOWING ABENDS OCCUR:    03MK4037
//*    10  - EMPTY COUNT FILE                                           03MK4037
//*    15  - DATES  DO NOT MATCH                                        03MK4037
//*    16  - COUNTS DO NOT MATCH                                        03MK4037
//*    31  - BOTH DATES AND COUNTS DO NOT MATCH                         03MK4037
//****************************************************                  03MK4037
//*VCOM0102 EXEC PGM=PNOWCONT,REGION=2400K                              UV458803
//*                                                                     UV458803
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          UV458803
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          UV458803
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        UV458803
//*                                                                     UV458803
//*INFILE   DD  DSN=VL1.VDSPDX$0.VDXE.Y2K(0),DISP=SHR,                  UV458803
//*             LABEL=(,SUL),                                           UV458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  UV458803
//*COMMCNT  DD  DSN=VL2.VDSPDX$0.COMMFILE(0),DISP=SHR                   UV458803
//*                                                                     UV458803
//*SYSPRINT DD  SYSOUT=*                                                UV458803
//*SYSOUT   DD  SYSOUT=*,DCB=(LRECL=133,RECFM=FBSA)                     UV458803
//*SYSUDUMP DD  SYSOUT=*                                                UV458803
//*                                                                     03MK4037
//*  VCOM0103                                                           03MK4037
//*  PNOWCONT BALANCING PROGRAM WILL VERIFY THAT THE COUNT FILE         03MK4037
//*  AND MASTER FILE DATES AND COUNTS MATCH FOR :                       03MK4037
//*  UDXE1 VLI FILE MASTER      VL1.VULDP$D1.UDXE1.Y2K(0)               03MK4037
//*  UDXE1 CONT FILE            VL2.VULDP$D1.COMMFIL1                   03MK4037
//*  IF ANY COUNTS OR DATES DO NOT MATCH THE FOLLOWING ABENDS OCCUR:    03MK4037
//*    10  - EMPTY COUNT FILE                                           03MK4037
//*    15  - DATES  DO NOT MATCH                                        03MK4037
//*    16  - COUNTS DO NOT MATCH                                        03MK4037
//*    31  - BOTH DATES AND COUNTS DO NOT MATCH                         03MK4037
//****************************************************                  03MK4037
//*VCOM0103 EXEC PGM=PNOWCONT,REGION=2400K                              UV458803
//*                                                                     UV458803
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          UV458803
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          UV458803
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        UV458803
//*                                                                     UV458803
//*INFILE   DD  DSN=VL1.VULDP$D1.UDXE1.Y2K(0),DISP=SHR,                 UV458803
//*             LABEL=(,SUL),                                           UV458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  UV458803
//*COMMCNT  DD  DSN=VL2.VULDP$D1.COMMFIL1(0),DISP=SHR                   UV458803
//*                                                                     UV458803
//*SYSPRINT DD  SYSOUT=*                                                UV458803
//*SYSOUT   DD  SYSOUT=*,DCB=(LRECL=133,RECFM=FBSA)                     UV458803
//*SYSUDUMP DD  SYSOUT=*                                                UV458803
//*                                                                     03MK4037
//*  VCOM0104                                                           03MK4037
//*  PNOWCONT BALANCING PROGRAM WILL VERIFY THAT THE COUNT FILE         03MK4037
//*  AND MASTER FILE DATES AND COUNTS MATCH FOR :                       03MK4037
//*  UDXE1 VLI FILE MASTER      VL1.VULDP$D1.UDXE3.Y2K(0)               03MK4037
//*  UDXE1 CONT FILE            VL2.VULDP$D1.COMMFIL3                   03MK4037
//*  IF ANY COUNTS OR DATES DO NOT MATCH THE FOLLOWING ABENDS OCCUR:    03MK4037
//*    10  - EMPTY COUNT FILE                                           03MK4037
//*    15  - DATES  DO NOT MATCH                                        03MK4037
//*    16  - COUNTS DO NOT MATCH                                        03MK4037
//*    31  - BOTH DATES AND COUNTS DO NOT MATCH                         03MK4037
//****************************************************                  03MK4037
//*VCOM0104 EXEC PGM=PNOWCONT,REGION=2400K                              UV458803
//*                                                                     UV458803
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          UV458803
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          UV458803
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        UV458803
//*                                                                     UV458803
//*INFILE   DD  DSN=VL1.VULDP$D1.UDXE3.Y2K(0),DISP=SHR,                 UV458803
//*             LABEL=(,SUL),                                           UV458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  UV458803
//*COMMCNT  DD  DSN=VL2.VULDP$D1.COMMFIL3(0),DISP=SHR                   UV458803
//*                                                                     UV458803
//*SYSPRINT DD  SYSOUT=*                                                UV458803
//*SYSOUT   DD  SYSOUT=*,DCB=(LRECL=133,RECFM=FBSA)                     UV458803
//*SYSUDUMP DD  SYSOUT=*                                                UV458803
//*                                                                     UV458803
//*----------------------------------------------------------------             
//* THIS STEP WILL READ THE CHARTER ULI RECORDS AND CREATE ADDITIONAL           
//* RECORDS IF AND WHEN REQUIRED.                                               
//*----------------------------------------------------------------             
//*VCOM0110 EXEC PGM=PNOWULCV,REGION=4096K                              UV458803
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          UV458803
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          UV458803
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        UV458803
//*                                                                     UV458803
//*MASTDD   DD  DSN=VL1.VULDP$D1.UDXE3.Y2K(0),                          UV458803
//*             DISP=SHR,                                               UV458803
//*             LABEL=(,SUL),                                           UV458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  UV458803
//*                                                                     UV458803
//*MASTER   DD  DSN=VL1.VCOMDR$1.VCOM.T,                                UV458803
//*             LABEL=(,SUL),                                           UV458803
//*             UNIT=DISK,                                              UV458803
//*             DISP=(,CATLG,DELETE),                                   UV458803
//*             SPACE=(TRK,(60,10),RLSE),                               UV458803
//*             DCB=(RECFM=U,BLKSIZE=4253)                              UV458803
//*                                                                     UV458803
//*SYSUDUMP  DD SYSOUT=D                                                UV458803
//*SYSPRINT  DD SYSOUT=*                                                UV458803
//*SYSOUT    DD SYSOUT=*                                                UV458803
//*                                                                             
//* COMMENT OUT VDO8 FILE--NO LONGER BEING USED                         DS000173
//*CUPDA   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                        DS000173
//*YSPRINT DD  SYSOUT=*                                                 DS000173
//*YSUT1   DD  DSN=VL1.XXXXXXXX.VCO8(0),DISP=SHR                        DS000173
//*YSUT2   DD  DSN=VL1.XXXXXXXX.VCO8(+1),DISP=(,CATLG,DELETE),          DS000173
//*            UNIT=PROD1,                                              DS000173
//*            DCB=(MODELDCB,LRECL=240,RECFM=F,DSORG=PS),               DS000173
//*            SPACE=(TRK,(1,1),RLSE)                                   DS000173
//*                                                                             
//**SCUPGA   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                      RAINCODE
//SCUPGA   EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*
//*SYSUT1   DD  DSN=VL1.XXXXXXXX.VCO8G(0),DISP=SHR                      RAINCODE
//SORTIN   DD  DSN=VL1.XXXXXXXX.VCO8G(0),DISP=SHR                       RAINCODE
//*SYSUT2   DD  DSN=VL1.XXXXXXXX.VCO8G(+1),DISP=(,CATLG,DELETE),        RAINCODE
//SORTOUT   DD  DSN=VL1.XXXXXXXX.VCO8G(+1),DISP=(,CATLG,DELETE),        RAINCODE
//*             UNIT=SYSDA,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             DCB=(MODELDCB,LRECL=240,RECFM=F,DSORG=PS),
//             SPACE=(TRK,(1,1),RLSE)
//SYSIN    DD *
   SORT FIELDS=COPY
/*
//*
//**********************************************************************
//*      THIS STEP WILL ALLOCATE A TEMP DATASET FOR USE IN THE PROC
//**********************************************************************
//*      SPACE FOR BDAM FILE WORK504
//VCOM0200 EXEC  PGM=PNOWS504,COND=(0,NE),REGION=4096K
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//*WORK504  DD  DSN=VL0.VCOMDR$1.VCO7.T,UNIT=DISK,                       RAINCODE
//WORK504  DD  DSN=VL0.VCOMDR$1.VCO7.T,UNIT=SYSDA,                       RAINCODE
//             SPACE=(10921,(12)),DISP=(,PASS,DELETE),
//             DCB=(LRECL=10921,RECFM=F,DSORG=PS)
//SYSPRINT DD  SYSOUT=*
//*
//*------------------------------------------------------------------
//*       STEP SCUPMAST WAS ADDED TO SIMPLIFY POSSIBLE OVERRIDES
//*                  ON VCOMDRS1 AND VCOMDRS2
//*        DATASETS CONCATENATED IN ASCENDING LOB ORDER
//*------------------------------------------------------------------
//*SCUPMAST EXEC PGM=SCUP,REGION=960K,PARM=SELECT,COND=(0,NE)           RAINCODE
//SCUPMAST EXEC PGM=SORT,REGION=960K,COND=(0,NE)                        RAINCODE
//SYSPRINT DD  SYSOUT=*
//*SYSUT1   DD  DSN=VL1.VDSPDX$0.VDXE.Y2K(0),DISP=SHR,                 RAINCODE
//*SORTIN   DD  DSN=VL1.VDSPDX$0.VDXE.Y2K(0),DISP=SHR,                 RAINCODE
//*             LABEL=(,SUL)
//SORTIN   DD  DSN=VL0.VCOMDR$1.VDLC.T,DISP=SHR,
//             LABEL=(,SUL)
//*         DD  DSN=VL1.VCOMDR$1.VTVALIDO.T,                            SA012025
//*             DISP=SHR,                                               SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VCOMDR$1.MVLMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//         DD  DSN=VL1.VCOMDR$1.MVL2MSTR.T,DISP=SHR,                    99RB0971
//             LABEL=(,SUL)                                             99RB0971
//*         DD  DSN=VL1.VCOMDR$1.MVL3MSTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VCOMDR$1.VULMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VCOMDR$1.VUL2MSTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VULDP$D1.UDXE1.Y2K(0),DISP=SHR,
//*             LABEL=(,SUL)
//*         DD  DSN=VL1.VCOMDR$1.VCOM.T,DISP=SHR,
//*             LABEL=(,SUL)
//*         DD  DSN=VL1.VCOMDR$1.ULIMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//         DD  DSN=VL1.VCOMDR$1.UEPMASTR.T,DISP=SHR,
//             LABEL=(,SUL)
//*         DD  DSN=VL1.VCOMDR$1.MULMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VCOMDR$1.UBLMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//         DD  DSN=VL1.VCOMDR$1.UPFMSTR.T,DISP=SHR,                     02OF1798
//             LABEL=(,SUL)                                             02OF1798
//*         DD  DSN=VL2.VCOMDR$1.PXULMSTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*SYSUT2   DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,DISP=(,CATLG,DELETE),       RAINCODE
//SORTOUT   DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,DISP=(,CATLG,DELETE),       RAINCODE
//             LABEL=(,SUL),
//*             UNIT=DISK,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249),                     RAINCODE
//             SPACE=(TRK,(1500,300),RLSE)
//SYSIN    DD *
    SORT FIELDS=COPY
/*
//********************************************************************
//********************************************************************  RAINCODE
//*SORT     EXEC PGM=SORT                                               RAINCODE
//*SORTIN   DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T1,DISP=SHR                   RAINCODE
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,                            RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(60,25),RLSE),                               RAINCODE
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     RAINCODE
//*SYSOUT   DD  SYSOUT=*                                                RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  *                                                       RAINCODE
//*           SORT FIELDS=COPY,SKIPREC=1                                RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//*
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*
//****                                                             ****
//*      !!!!!!  I M P O R T A N T  N O T E  B E L O W  !!!!!!        *
//****                                                             ****
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***
//* IF THIS NEXT STEP (VCOM0300) GOES OUT YOU MUST DO THE FOLLOWING:  *
//*                                                                   *
//*     1) DELETE THE CURRENT GENERATIONS OF BOTH:                    *
//*             VL1.XXXXXXXX.VCO8 AND VL1.XXXXXXXX.VCO8G              *
//*               WHICH WERE CREATED IN THIS JOB PRIOR TO ABEND.      *
//*                                                                   *
//*     2) REMOVE THE ASTERISK'S FROM STEP VCOM0301                   *
//*         THIS WILL EXECUTE VLIMI500 WITH THE PARM 'OY' WHICH WILL  *
//*         'UNDO' ANY UPDATES TO THE VDAP FILE WHICH MAY HAVE BEEN   *
//*         MADE THE FIRST TIME THROUGH.                              *
//*                                                                   *
//*     3) RESTART AT THE TOP OF THE PROC.                            *
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***
//*
//VCOM0300 EXEC PGM=PNOWUV00,REGION=4M,PARM=&SNAPCHK,COND=(0,NE)
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*
//**   BEFORE RE-STARTING THIS STEP PLEASE SEE IMPORTANT NOTE ABOVE  **
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*
//*   VLI   D A I L Y   C O M M I S S I O N   P R O C E S S I N G
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//*
//MASTDD   DD  DSN=VL2.VCOMDR$A.PVUL.LABEL,DISP=SHR,
//             LABEL=(,SUL),
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)
//         DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,DISP=SHR,
//             LABEL=(,SUL),
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)
//*
//*        GA COMMISSION FILE - GOES TO PWGW0$01
//COMMDD   DD  DSN=VL1.XXXXXXXX.VCO1NE(+1),DISP=(,CATLG,DELETE),        01OF0720
//             LABEL=(,SUL),
//*             UNIT=PROD1,SPACE=(TRK,(900,450),RLSE),                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(900,450),RLSE),                   RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)
//*                                                                     SD032415
//*        VLI\ULI SEUQENCE DELETE REPORT                               SD032415
//SEQDEL   DD  DSN=VL2.VCOMDR$1.SEQDEL.REPORT(+1),                      SD032415
//*             DISP=(,CATLG,DELETE),UNIT=PROD1,                        RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(900,450),RLSE),                              SD032415
//             DCB=(MODELDCB,RECFM=FB,LRECL=81,DSORG=PS)                SD032415
//*                                                                     SD032415
//*        AGY PREMIUM TOTALS - GOES TO PWGW0$03
//*TOTSDD   DD  DSN=VL1.XXXXXXXX.VCO4(+1),UNIT=PROD1,                   RAINCODE
//TOTSDD   DD  DSN=VL1.XXXXXXXX.VCO4(+1),UNIT=SYSDA,                    RAINCODE
//             LABEL=(,SUL),
//             DISP=(,CATLG,DELETE),
//             DCB=(MODELDCB,RECFM=F,LRECL=4800,DSORG=PS),
//             SPACE=(TRK,(1,0),RLSE)
//*
//*        IDP UPDATES - GOES TO PNMD0$01
//*IDPDD    DD  DSN=&VCO3,UNIT=PROD1,                                   RAINCODE
//IDPDD    DD  DSN=&VCO3,UNIT=SYSDA,                                    RAINCODE
//             LABEL=(,SUL),
//             DISP=(,PASS),
//             DCB=(MODELDCB,RECFM=VB,LRECL=108,DSORG=PS),
//             SPACE=(TRK,(5,1),RLSE)
//*
//*        DATALIFE VEP & UEP UPDATES REPORT
//DLUPDAT  DD  DSN=VL0.VCOMDR$1.VCOUP(+1),DISP=(,CATLG,DELETE),
//*             LABEL=(,SUL),UNIT=PROD1,                                RAINCODE
//             LABEL=(,SUL),UNIT=SYSDA,                                 RAINCODE
//             SPACE=(TRK,(100,100),RLSE),
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)
//*
//*        TRIMARK MEVL UPDATES REPORT
//TRUPDAT  DD  DSN=VL0.VCOMDR$1.VCOTUP(+1),DISP=(,CATLG,DELETE),
//*             LABEL=(,SUL),UNIT=PROD1,                                RAINCODE
//             LABEL=(,SUL),UNIT=SYSDA,                                 RAINCODE
//             SPACE=(TRK,(100,100),RLSE),
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)
//*                                                                     99RB0971
//*        LEVERAGE MVL2 UPDATES REPORT                                 99RB0971
//LVUPDAT  DD  DSN=VL0.VCOMDR$1.VCOLUP(+1),DISP=(,CATLG,DELETE),        99RB0971
//             LABEL=(,SUL),UNIT=SYSDA,                                 99RB0971
//             SPACE=(TRK,(100,100),RLSE),                              99RB0971
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              99RB0971
//*                                                                     05KM1753
//*        PVUL UPDATES REPORT                                          05KM1753
//MCUPDAT  DD  DUMMY,DISP=(,CATLG,DELETE),                              05KM1753
//             LABEL=(,SUL),UNIT=SYSDA,                                 05KM1753
//             SPACE=(TRK,(100,100),RLSE),                              05KM1753
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              05KM1753
//*                                                                     05KM1753
//*        DA ERROR FILE - GOES TO PWDW0$07
//ERRDA    DD  DUMMY,DSN=VL1.XXXXXXXX.VCO5(+1),UNIT=SYSDA,              MG990176
//             LABEL=(,SUL),
//             DISP=(,CATLG,DELETE),
//             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS),
//             SPACE=(TRK,(2,2),RLSE)
//*
//*        GA ERROR FILE - GOES TO PWGW0$03
//ERRGA    DD  DSN=VL1.XXXXXXXX.VCO6(+1),UNIT=SYSDA,
//             LABEL=(,SUL),
//             DISP=(,CATLG,DELETE),
//             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS),
//             SPACE=(TRK,(25,10),RLSE)
//*
//*      PVUL ERROR FILE - GOES TO PWMFPVER                             05HS6513
//PVULERR  DD  DUMMY,UNIT=SYSDA,                                        05HS6513
//             LABEL=(,SUL),                                            05HS6513
//             DISP=(,CATLG,DELETE),                                    05HS6513
//             DCB=(MODELDCB,RECFM=FB,LRECL=207,DSORG=PS),              05HS6513
//             SPACE=(TRK,(25,10),RLSE)                                 05HS6513
//*                                                                     05HS6513
//*
//MGIULERR DD  DUMMY,UNIT=SYSDA,                                        KD102617
//             LABEL=(,SUL),                                            KD102617
//             DISP=(,CATLG,DELETE),                                    KD102617
//             DCB=(MODELDCB,RECFM=FB,LRECL=207,DSORG=PS),              KD102617
//             SPACE=(TRK,(25,10),RLSE)                                 KD102617
//*                                                                     KD102617
//*        DA FRACTURED RECORD FILE - GOES TO PWDWC$05
//FRACTURE DD  DUMMY,DSN=VL1.XXXXXXXX.VCO2(+1),DISP=(,CATLG,DELETE),    MG990176
//             LABEL=(,SUL),
//             DCB=(MODELDCB,RECFM=VB,LRECL=4757,DSORG=PS),
//             UNIT=SYSDA,SPACE=(TRK,(900,450),RLSE)
//*
//*       HIGHLIGHT OF SPECIAL TRANSACTIONS..510,511
//HILITE   DD  DSN=VL1.XXXXXXXX.VCO9(+1),DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),
//             UNIT=SYSDA,SPACE=(TRK,(5,1),RLSE),
//             DCB=(MODELDCB,RECFM=FBS,LRECL=24,DSORG=PS)
//*
//* ERISAS RECORDS - GOES TO OERISP$1
//ERISAS   DD  DSN=VL1.XXXXXXXX.VCOE.Y2K(+1),DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),UNIT=SYSDA,
//             SPACE=(TRK,(16,16),RLSE),
//             DCB=(MODELDCB,RECFM=FB,LRECL=64,DSORG=PS)
//* TOP AGENT FILE                                                      MN038323
//*AS OF FEBRUARY 2008 THE TOP AGENT PROGRAM IS BEING DISCONTINUED      MN038323
//*SO THAT NO AGENT ON THE TOP AGENT FILE IS EXEMPT FROM EARNED CHARGE  MN038323
//*BACK. KEEPING THIS IN MIND THE TOP AGENT FILE IS BEING DUMMIED OUT   MN038323
//*                                                                     MN038323
//TOPAGT   DD  DUMMY,DISP=SHR                                           MN038323
//*OPAGT   DD  DSN=P18.PWMD0$01.PWTAF(0),DISP=SHR                       MN038323
//*
//*    I / O    A C C E S S   M O D    J C L
//*
//*    PROFILE EXTRACT                                                  DS981158
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,DISP=SHR                   MG990176
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            MG990176
//*
//*    GAIF  PROFILE                                                    DS981158
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                    DS981158
//*
//*    RECORD TOTALS COUNT FILE
//VLIMIVD  DD  DSN=VISS2.VMRGD$02.VDAP,DISP=SHR
//*
//*    GAL FILE TO DETERMINE ACTIVE CONTRACT                            PM149212
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   PM149212
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             PM149212
//*    GARB  FILE                                                       DS064930
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD  DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                     PM122708
//*                                                                     DS064930
//INTLAGT1  DD DSN=VISS2.VCOMDR$A.INTLAGT1.PAYROLL,                     US168570
//             DISP=SHR                                                 US168570
//*    WORK  504 FILE
//WORK504  DD  DSN=VL0.VCOMDR$1.VCO7.T,DISP=(OLD,DELETE,KEEP),
//             DCB=(BLKSIZE=10921)
//*
//RECDES00 DD  DUMMY
//*
//OUTDES00 DD  DUMMY
//*
//SYSOUT00 DD  SYSOUT=*,
//             DCB=(RECFM=FBA,LRECL=148,BLKSIZE=2960)
//*
//SYSOUT01 DD  DUMMY,SYSOUT=*,                                          02MK3061
//             DCB=(RECFM=FBA,LRECL=148,BLKSIZE=2960)
//*
//RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR
//*
//*    DA TOTAL CHK FILE
//*    DUMMY OUT TCHKFILE DUE TO ELIMINATION OF PNOWF014 FROM COMM      DS000173
//TCHKFILE DD  DUMMY,DSN=VL1.XXXXXXXX.VCO8(+1),DISP=SHR,                DS000173
//             DCB=(BLKSIZE=240)
//*
//*    GA TOTAL CHK FILE
//GATOTFIL DD  DSN=VL1.XXXXXXXX.VCO8G(+1),DISP=SHR,
//             DCB=(BLKSIZE=240)
//*
//*    LICENSE FILE
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR
//*
//*    VSAM AGENT-SERVICE-FEE FILE
//VSAMSFEE  DD DSN=VDUS2.SAGTFEEK,DISP=SHR
//*
//*    VSAM CHANNEL-INFO FILE                                           01DL0492
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         01DL0492
//*                                                                     01DL0492
//*    VSAM MGROUP ENTITY FILE
//VSAMGRUP  DD DSN=VISS2.ISSGROUK,DISP=SHR
//*
//*
//*    PPARS FACTOR FILE
//PPRMFCTK DD  DSN=VISS2.PPRMFCTK,DISP=SHR
//*
//* FILE CONTAINING THE AS-OF-DATE (ISSUE-START-DATE) FOR THE MA AGENTS DP000175
//MAASOFDT  DD DSN=VDUS2.MAAGENTS.ASOFDT,DISP=SHR                       DP000175
//*
//NONNYDD  DD  DSN=VL1.COMMXXXX.RATES.NONNY(0),DISP=SHR                 02JF2939
//*                                                                     02JF2939
//NEWYRKDD DD  DSN=VL1.COMMXXXX.RATES.NY(0),DISP=SHR                    02JF2939
//*                                                                     02JF2939
//SYSOUT   DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=D
//*
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//*---------------------------------------------------------------------
//*VERIFY  STEP FOR THE VSAM CLUSTER
//*---------------------------------------------------------------------
//*MAASOFDT FILE                                                        DP000175
//VERMAASD EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DP000175
//SYSPRINT DD SYSOUT=*                                                  DP000175
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWMAPV),DISP=SHR                  C090MIG5
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PNOWMAPV),DISP=SHR                    C090MIG5
//*                                                                     DP000175
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 MG990176
//*
//VERWR001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG8
//*
//VERVDAP1 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVVDAPN1),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVVDAPN1),DISP=SHR                    C090MIG
//*
//*********************************************************************
//* FOLLOWING STEP WILL SCUP THE TEMPORARY FILE (LRECL=108) TO        *
//* VCO3 FILE OF LRECL=4249                                           *
//*********************************************************************
//*SCUPVCO3 EXEC PGM=SCUP,REGION=512K,PARM='SELECT'                     RAINCODE
//SCUPVCO3 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*
//*SYSUT1   DD  DSN=&VCO3,                                              RAINCODE
//SORTIN   DD  DSN=&VCO3,                                               RAINCODE
//             DISP=SHR,LABEL=(,SUL)
//*SYSUT2   DD  DSN=VL1.VCOMDR$1.VCO3(+1),UNIT=SYSDA,                   RAINCODE
//SORTOUT   DD  DSN=VL1.VCOMDR$1.VCO3(+1),UNIT=SYSDA,                   RAINCODE
//             LABEL=(,SUL),
//             DISP=(,CATLG,DELETE),
//             DCB=(MODELDCB,RECFM=VB,LRECL=4249,BLKSIZE=4253),
//             SPACE=(TRK,(5,1),RLSE)
//SYSIN    DD *
   SORT FIELDS=COPY
/*
//*
//*
//*  THIS IS A VERIFY STEP IN CASE OF ABEND
//VERIFY   EXEC PGM=IDCAMS,REGION=512K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PPRMFCTV),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PPRMFCTV),DISP=SHR                    C090MIG
//*
//*
//*  THIS IS A VERIFY STEP FOR THE VSAM ENTITY FILE IN CASE OF ABEND
//PWMD0150 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(ISSGROUV),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(ISSGROUV),DISP=SHR                    C090MIG
//*
//*  THIS IS A VERIFY STEP FOR THE VSAM LICENSE FILE IN CASE OF ABEND
//VERIFY   EXEC PGM=IDCAMS,REGION=320K,COND=ONLY
//SYSPRINT DD SYSOUT=*
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWAGTV),DISP=SHR                  C090MIG
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PNOWAGTV),DISP=SHR                    C090MIG
//*
//*
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*
//*  THIS STEP IS PURPOSELY COMMENTED OUT.  IT IS TO BE RUN ONLY      *
//*  WHEN THE JOB HAS GONE OUT AND MUST BE RESTARTED.                 *
//*             (SEE COMMENT ABOVE STEP VCOM0300)                     *
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*
//*
//*VCOM0301 EXEC PGM=VLIMI500,REGION=512K,PARM=OY
//**STEPLIB DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           04KH5598
//**     DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                              04KH5598
//*VDAPFILE DD DSN=VISS2.VMRGD$02.VDAP,DISP=SHR                         DS981158
//*TRANFILE DD  DSN=VL1.VCOMDR$1.VCO3,DISP=SHR
//*SYSOUT   DD  SYSOUT=*
//*SYSUDUMP DD  SYSOUT=*
//*
//*********************************************************************
//*
//VCOM0302 EXEC PGM=VLIMI500,REGION=4M,PARM=O
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//VDAPFILE DD  DSN=VISS2.VMRGD$02.VDAP,DISP=SHR                         DS981158
//TRANFILE DD  DSN=VL1.VCOMDR$1.VCO3,DISP=SHR
//SYSOUT   DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=*
//*
//*---------------------------------------------------------------------DS981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    DS981158
//*---------------------------------------------------------------------DS981158
//VERVDAP2 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VVVDAPN1),DISP=SHR                 C090MIG8
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VVVDAPN1),DISP=SHR                   C090MIG8
//*            DISP=SHR                                                 DS981158
//*-----------------------------------------------------                DS981158
//****************************************************************      DS981158
//**  UNEXPANSION BRIDGE FOR VL1.XXXXXXXX.VCOE.Y2K(+1)           *
//**  VL1.XXXXXXXX.VCOE(+1) IS THE ORIGINAL UNEXPANDED VERSION.  *
//****************************************************************
//BRDGVCOE EXEC PGM=UXPDWDIE,REGION=4M
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//INFILE   DD  DSN=VL1.XXXXXXXX.VCOE.Y2K(+1),
//             DISP=SHR,
//             LABEL=(,SUL)
//OUTFILE  DD  DSN=VL1.XXXXXXXX.VCOE(+1),
//             DISP=(,CATLG,DELETE),
//             LABEL=(,SUL),UNIT=SYSDA,
//             SPACE=(TRK,(50,50),RLSE),
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=62)
//SYSOUT   DD  SYSOUT=*
//SYSUDUMP DD  SYSOUT=D
//*
//******************************************************************    01OF0720
//* THIS STEP CREATES ERA ELEMENTS                                 *    01OF0720
//******************************************************************    01OF0720
//*
//PNOWERAV EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K                   RAINCODE
//*PNOWERAV EXEC PGM=XMITIP,DYNAMNBR=20,REGION=4096K                    RAINCODE
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           01OF0720
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0720
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0720
//SYSOUT   DD  SYSOUT=*                                                 01OF0720
//SYSTSPRT DD  SYSOUT=*                                                 01OF0720
//SYSUDUMP DD  SYSOUT=D                                                 01OF0720
//CHANNEL  DD  DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                        01OF0720
//COMMIS   DD  DSN=VL1.XXXXXXXX.VCO1NE(+1),DISP=SHR,                    01OF0720
//             LABEL=(,SUL)                                             01OF0720
//COMMOUT  DD  DSN=VL1.XXXXXXXX.VCO1(+1),                               01OF0720
//             DISP=(,CATLG,DELETE),                                    01OF0720
//             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                  01OF0720
//             DCB=(RECFM=FB,LRECL=679),LABEL=(,SUL)                    01OF0720
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PNOWCERA),DISP=SHR                  01OF0720
//*                                                                     01OF0720
//************************************************************          RL020019
//***** PREPARE COMMA DELIMITED FILE FROM VCOLUP FILE                   RL020019
//************************************************************          RL020019
//VCOLUPCD EXEC PGM=PNOW0053,REGION=4096K                               RL020019
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           RL020019
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RL020019
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         RL020019
//SYSOUT   DD  SYSOUT=*                                                 RL020019
//SYSUDUMP DD  SYSOUT=D                                                 RL020019
//INMVL2   DD  DSN=VL0.VCOMDR$1.VCOLUP(+1),DISP=SHR                     RL020019
//OUTMVL2  DD  DSN=VL2.VCOMDR$1.VCOLUP.CD(+1),                          RL020019
//             DISP=(,CATLG,DELETE),                                    RL020019
//             UNIT=SYSDA,SPACE=(TRK,(10,10),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=37,DSORG=PS)                RL020019
//*                                                                     RL020019
//********************************************************************* RL020019
//* FTP STEP TO PUT FILES VL2.PWVD0$01.MVL2.INVALID.CD(0) AND         * PM400627
//* VL2.VCOMDR$1.VCOLUP.CD(+1) TO SERVER WHMM2489                     * RL020019
//********************************************************************* RL020019
//*FTP1     EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.BOSSXXXX.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(VCOMFT00),DISP=SHR                 P#340710
//*** CD COMMHIST                                                       RL020019
//*** DIR                                                               RL020019
//*** PUT 'VL2.PWVD0$01.MVL2.INVALID.CD(0)' MVL2_COMM_ERR.TXT           PM400627
//*** PUT 'VL2.VCOMDR$1.VCOLUP.CD(0)' MVL2_EARNED_MARK.TXT              RL020019
//*** QUIT                                                              RL020019
//FTP1     EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(VCOMFT00)                             P#340710
//*                                                                     RL020019
//*RCGENFT1 EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTP1)               P#340710
//RCGENFT1 EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTP1.MFTPROD)        P#340710
