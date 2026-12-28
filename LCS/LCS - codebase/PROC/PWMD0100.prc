//*                                                                    *        
//*  PROC:  PWMD0100, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWMD0$01                                          *        
//*                                                                    *        
//*  APPLICATION: PNO DAILY COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN:  DAILY                                                  *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  LAST UPDATED:                                                              
//*  DATE       PR #     PROGRAMMER     COMMENTS                                
//*  -------    -------- -------------- -------------------------------- 
//* 15/11/25  M-GROUP   COGNIZANT       REMOVED USA & MNY FILES AS PART NOVE1525
//*                                     OF MGROUP MODERNIZATION PROJECT NOVE1525
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT, EZTPA00   RAINCODE
//*                                     TO COBOL PROGRAM, IKJEFT1B TO   RAINCODE
//*                                     XMITIP TO SUPPORT IN RAINCODE.  RAINCODE
//*  09/19/23   CO-XXXXX  COGNIZANT -   EDIT FOR TO PREVENT DUAL        UV458803
//*                       SUMON DAS     SUBMISSION ON LCS JOBS          UV458803
//*                       (DASSUMD)     SO THAT DUPLICATE FILE DOESN'T  UV458803
//*                                     GET PROCESSED                   UV458803
//*  05/15/23   PM458803  COGNIZANT -   PROJECT: @LAST CONVERSION       UV458803
//*                       ANKANA SAHA   INTEGRATION(#458803)            UV458803
//*                       (SAHAANK)     - U/V/F   CONVERSION            UV458803
//*                                     - USE LABEL FROM MCCAMISH FILE  UV458803
//*  02/21/22   PM458803  COGNIZANT -   PROJECT: @LAST CONVERSION       AS458803
//*                       ANKANA SAHA   INTEGRATION(#458803)            AS458803
//*                       (SAHAANK)     - PNO/MDO CONVERSION            AS458803
//*                                     - COMMENT OUT PNO FILES         AS458803
//*  07/15/19   P#340710  RABINDRA      MFT SET UP CHANGE FOR MFT       P#340710
//*                                     PROJECT FOR FTP STEP FTPMGRP    P#340710
//*  02/18/19   US74252   DURBA K       DECOMMISSION ANNUITY            DK74252 
//*                       (KANJIDU)     PROCESSING.                     DK74252 
//*                       -COGNIZANT                                    DK74252 
//*  02/18/19   P#340710  RABINDRA      MFT SET UP CHANGE FOR MFT       P#340710
//*                                     PROJECT                         P#340710
//*  05/02/16   16-261238 ANKANA SAHA   CREATE MGROUP TABLE TO          AS261238
//*                                     CORRECTLY ASSIGN AGENTS         AS261238
//*                                     WHEN MULTIPLES EXIST.           AS261238
//*  01/18/16   16-250852 SNEHA PATHAK  ALL JHFN OVERRIDE RATES CHANGES PM250852
//*                                     CHANGES FOR ALL PRODUCTS IN ALL PM250852
//*                                     DURATIONS- INTRODUCTION OF CVS1 PM250852
//*                                     FILE FOR RATE PROCESSING OF LIFEPM250852
//*                                     POLICIES.                       PM250852
//*  07/13/15   15-218449/ANKANA SAHA   MCCAMISH PIUL15 AND AIUL15 WITH AS218449
//*                218443               HER RIDER                       AS218449
//*  05/07/15   15-231100 VINIT KUMAR   MOVING SII FEED GENERATION OUT  PM231100
//*                                     OF PWMD0$01                     PM231100
//*  11/16/12   12-122708 SAGAR SAXENA  CHANGES DUE TO DECOMMISSION OF  PM122708
//*                                     GARB FILE                       PM122708
//*  04/13/11   10-71051 D SAHA         ADDED STEPS FOR NEW CUSTOM      DS071051
//*                                     CAREIII PRODUCT.                DS071051
//*  11/16/10   10-64937 PRIYANKA       ASSIGN CONTRACT CODE TO JHFN    PP064937
//*                                     OVERRIDE TRANSACTIONS.          PP064937
//*  01/19/11   CQI69517 MANDOSA        INCREASE SPACE TO AVOID         CQI69517
//*                                     SPACE ABEND PROBLEM             CQI69517
//*  11/09/10   10-64930 D.SAHA         ADD GARB FILE TO PNOW0000 STEP  DS064930
//*  05/05/10   10-60914 SHRISHANT      ADD CHANNEL FILE TO COMMISSION  SD060914
//*                                     RECORD STEP EXMFCCM.            SD060914
//*  02/03/10   10-54657 MUDIT          MODIFY TIME PARAMETER ON THE    MN054657
//*                                     VALMFCW AND EXMFCCM STEPS.      MN054657
//*  11/26/09   09-56601 SHRISHANT      MOVED IDCAMS STEP TO DELETE     SD056601
//*                                     TEMP. FILES AT THE BOTTOM OF    SD056601
//*                                     PROC.                           SD056601
//*  08/31/09   09-50905 SHRISHANT      REMOVE STEPS TO PROCESS ADJUST- SD052905
//*                                     MENT SHEET AND CHANGE THE       SD052905
//*                                     GENERATION OF OUTPUTS TO ZERO.  SD052905
//*  03/16/09   09-42285 SHRISHANT      CHANGES TO PROCESS COMBINE FILE SD042285
//*                                     FOR AGENCY/TRUECOMP.            SD042285
//*  12/29/08   07-07741  M JHA         JHFN COMP REDESIGN CHANGES      MJ070741
//*  11/06/08   CQ41361  ASHAY A        CHANGES IN RESPONSE TO          AA041361
//*                                     LTC MAY PROJECT                 AA041361
//*  04/02/08   CQ36579  MUDIT N        MODIFY RECORD LENGTH OF EMPTY   MN036579
//*                                     GENERATIONS OF MFC ERROR FILES  MN036579
//*  04/01/08   CQ36579  NILESH J       ADDED A NEW SORT STEP TO SORT   NJ036579
//*                                     TRAN ERROR FILES IN LOB, POLICY NJ036579
//*                                     ORDER AND THEN USED AS A INPUT  NJ036579
//*                                     TO ERROR REPORT PROGRAM         NJ036579
//*  03/06/08  08-36121   SHRISHANT     MODIFY SPACE ON SUMMREPT STEP   SD036121
//*                                     FOR THE OUTPUT REPORT FILE.     SD036121
//*  02/26/08  08-36712   MADHURI V     ADD WHOLE SALE ERROR REPORT TO  MV036712
//*                                     INFOPAC.                        MV036712
//*  02/22/08  08-36581   SHRISHANT     VALIDITY ADJUSTMENT REPORT.     SD036581
//*  02/22/08  08-36582   SHRISHANT     ADD RECONCILIATION REPORT FOR   SD036582
//*                                     LIFE CASES.                     SD036582
//*  02/11/08  08-38323   MUDIT N       DUMMY OUT TOP AGENT FILE.       MN038323
//*  01/31/08  07-36532   SHRISHANT     ADD REPORT FOR AGENCY POLICIES. SD036532
//*  01/30/08  08-33302   SHRISHANT     MODIFY MFC ERROR REPORT.        SD033302
//*  01/18/07  08-37716   MUDIT N       PROC CHANGES TO ADD THE SALVAGE MN037716
//*                                     LOOKUP VSAM FILE.               MN037716
//*  10/01/07  07-34600   M JHA         PROC CHANGES TO REMOVE THE      MJ034600
//*                                     LABEL=SUL FOR SEQDEL FILE.      MJ034600
//*  08/24/07  07-32415   SHRISHANT     PROC CHANGES TO ADD SEQUENCE    SD032415
//*                                     DELETE REPORT FOR PNO\LTC.      SD032415
//*  06/04/07  07-30746   MUDIT N       PROC CHANGES TO CORRECT LRECL   MN030746
//*                                     FOR UPLOAD CONV FILE TO PREVENT MN030746
//*                                     PRODUCITON PROBLEMS.            MN030746
//*  06/04/07  07-18830   AMITESH K     JHFN WHOLESALE PROJECT.         AK018830
//*  01/23/07  06-19749   MUDIT N       ADD CHANNEL FILE TO MAINLINE    MN012819
//*                                     PROCESSING.                     MN012819
//*  01/23/07  06-19749   MUDIT N       CHANGES TO COPYLIB CREATING     MN019749
//*                                     MCCAMISH VSAM FILES.            MN019749
//*  12/06/06  06-19749   AWB           CHANGES FOR REPLACEMENT PROJECT AW019749
//*  08/16/06  0365       AMITESH K     ADDED STEP FOR GLTC MONTHLY RUN 06AK0365
//*  05/30/06  15459      K KELLEY      ADD SUMMARY REPORT (PWMFCWL2)   MJ014020
//*  05/22/06  14020      M JHA         CHANGE THE LRECL OF             MJ014020
//*                                     P12.PWGWMF$1.MFC.PROTERR        MJ014020
//*  05/20/06  14020      M JHA         MGROUP FEED PROJECT             MJ014020
//*  12/15/05   05-10551 AMITESH K      ADD GAPC VSAM FILE IN STEP     *05A10551
//*                                     VALDADJ.                       *05A10551
//*  12/01/05   05-9974  AWB            MODIFIED THE STEP VALMFCP AND  *05AW9974
//*                                     ADDED PWMFCGA2 TO CREATE THE   *05AW9974
//*                                     VSAM FILE TO BE ACCESSED IN    *05AW9974
//*                                     VALMFCP STEP.                  *05AW9974
//*  01/18/06   06-12284 M JHA          ADD VSAM FILE TO VALMFCW STEP  *MJ012284
//*                                     FOR ANNUITY EXCHANGE POLICIES  *MJ012284
//*  12/15/05   05-11747 M JHA          ADD VSAM FILE TO VALMFCW STEP  *MJ011747
//*  11/21/05   05-9974  AWB            MODIFIED THE STEP VALMFCP AND  *05AW9974
//*                                     ADDED AUDMFC1 & AUDMFC2 STEPS  *05AW9974
//*  10/11/05   05-5876  M JHA          REMOVE COND ON STEP PWMDSRT1   *05AK5876
//*  09/26/05   05-5876  AMITESH K      ADD STEP TO CONVERT GAPC INTO  *05AK5876
//*                                     VSAM FILE AND USE IN THE       *05AK5876
//*                                     VALMFCP STEP.                  *05AK5876
//*  08/08/05   05-5059  AMITESH K      ADD STEP TO CONVERT PROTCONV   *05AK5059
//*                                     FILE INTO COMA DELEMETED FILE  *05AK5059
//*  08/29/05   05-6513  M JHA          UNDO THE CHANGES DONE ON 8/26  *05MJ6513
//*                                     - REMOVE EMPTY FILE CREATION   *05MJ6513
//*                                     AND CHANGED THE LRECL SCUPPROF *05MJ6513
//*  08/26/05   05-6513  M JHA          ADD THE CREATION OF THE EMPTY  *05MJ6513
//*                                     GENERATION OF THE MFC FILE     *05MJ6513
//*  08/24/05   05-6513  M JHA          ADDED IDCAM STEP TO DELETE     *05KM6513
//*                                     TEMP FILE AND ALSO CHANGED     *05KM6513
//*                                     SOME OF THE CONDITION CODES    *05KM6513
//*  07/08/05   05-6513  KISHOR M       ADDED STEPS FOR FRIDAY RUN     *05KM6513
//*                                     OF PVUL                        *05KM6513
//*  06/06/05   05-6513  AMITESH K      ADDED STEPS FOR NEW MCCAMISH   *05AK6513
//*                                     PRODUCT PVUL.                  *05AK6513
//*  11/09/04   04-6378  J FILLION      INCREASE LENGTH ON ERROR FILE  *04JF6378
//*                                     FOR MFC DAY 4 CHANGES.         *04JF6378
//*  11/09/04   04-6377  L APRUZZESE    ADD RECONCILIATION REPORT TO   *04LA6377
//*                                     PROGRAM PWMFCWLT & DELETED     *04LA6377
//*                                     STEP MFCNSCC                   *04LA6377
//** 11/08/04   04-6352  M JHA          ADD STEPS FOR E-MAIL            04MJ6352
//**                                    NOTIFICATION.                   04MJ6352
//** 10/15/04   04-6249  KEITH HOCKER   ADD COMM-OPTION FIELD           04KH6249
//**                                    TO WEALTH CONVERSION &          04KH6249
//**                                    ERROR FILES                     04KH6249
//*  10/13/04   04MJ6351 M JHA          CHANGED THE INPUT FILE IN THE  *04MJ6351
//*                                     STEP MFCNSCC FROM              *04MJ6351
//*                                     P19.COMMXXXX.MFCW TO           *04MJ6351
//*                                     P12.PWMD0$01.MFC.WLTHLCS       *04MJ6351
//*  08/30/04   04JF0373 J FILLION      ADD NEW STEPS FOR MFC DAY 2    *04JF0373
//*                                     ADJUSTMENT PROCESS             *04JF0373
//*  08/17/04   04LA5948 L APRUZZESE    ADD MFC RECONCILIATION REPORT  *        
//*                                     STEP MFCNSCC                   *        
//*  05/14/04   04-5940  M JHA          ADD DATE FILE TO STEP EXMFCCM  *CQ045940
//*  04/20/04   04-0193  M JHA          ADD STEPS FOR THE MFC PROJECT  *MJ040193
//*  07/12/03   RPRC2218 RICK LUNDIN    ADDED MISSING STEPLIB TO STEP  *RPRC2218
//*                                     PWMD0155 AND UPDATED STEP      *RPRC2218
//*                                     PWMD0120'S ABEND INSTRUCTIONS  *RPRC2218
//*  04/30/03   03MK4037 MARK KILROY    ADD NEW PNO BALANCING STEP AND *03MK4037
//*                                     PROGRAM PNOWCONT               *03MK4037
//*  01/28/02   01OF0720 RISHI          ERA REDESIGN                   *01OF0720
//*  07/25/01   01OF0668 BIMAL/         CONCATENATE VALID LIFE PRO MAS-*01OF0668
//*                      INDRASHREE     TERS FILE. ALSO CREATE EARNED  *01OF0668
//*                                     MARK UPDATE FILE               *01OF0668
//*  01/19/01            LABBE          INCREASED PRIMARY SPACE         JL000133
//*                                     PARAMETER ON COMMDD TO 2500     JL000133
//*                                     IN STEP PWMD0120.  LOOK FOR     JL000133
//*                                     01JL1529 IN COLS 73-80.         JL000133
//*  06/09/00   000173   BRYANT SMITH   DUMMY OUT TCHKFILE (WD08D) DUE  DS000173
//*                                     TO MA ELIMINATION PROJECT       DS000173
//*  06/05/00   000175   DEEPU          ADD THE NEW VSAM FILE MAASOFDT. DP000175
//*                                (THIS IS A NEWLY CREATED VSAM FILE   DP000175
//*                                 WHICH CONTAINS THE ISSUE-START-DATE DP000175
//*                                 FOR THE CONVERTED MA AGENTS)        DP000175
//*  05/12/00            LABBE          INCREASED PRIMARY SPACE         JL000133
//*                                     PARAMETER ON COMMDD TO 2500     JL000133
//*                                     IN STEP PWMD0120.  LOOK FOR     JL000133
//*                                     JL000133 IN COLS 73-80.         JL000133
//*  04/21/00   MG990176 IMR            MA ELIMINATION PROJECT -        MG990176
//*                                  -- DUMMIED FRACTURE FILE (WD02)    MG990176
//*                                  -- NEW GA PROFILE FILE BEING USED. MG990176
//*  12/21/99   RPRC1164 LUNDIN         CATLG WD03D/INCR SPACE LTC STEPSRL991164
//*  11/23/99   990921   DEEPU          LTC LIMITED PAY                 DP990921
//*  08/03/99   990577   IMR            BDAM TO VSAM CONVERSION         DS981158
//*  04/26/99   981158   BRYANT SMITH   CHANGES FOR THE BDAM TO VSAM    DS981158
//*  03/30/99   980970   IMR            BDAM TO VSAM CONVERSION                 
//*  10/19/98            P. NOEL        INCREASE SPACE DD COMMDD                
//*                                     PER INFO MANAGER                        
//*  03/10/97   97-0013  D. LANE        ADDED VSAM AGENT-SERVICE-FEE            
//*                                     FILE.                                   
//*  01/23/97   960045  M. FELIZARDO    CONVERT LICSEN FILE TO VSAM             
//*                JUL 22, 1993            BY:  LESLIE MCRAE           *        
//*                                        DOCUMENT RE-RUN PROCEDURE   *        
//*                                        ADDED STEP 0155. PR# 100.   *        
//*                MAY 20, 1993            BY:  DAVID CATERINO         *        
//*                                        INCREASED SPACE PARM W/IN   *        
//*                                        PWMD0120.                   *        
//*                                        OP SUPP MEMO BANG #M559     *        
//*                                                                    *        
//*                MARCH 25, 1993          BY:  LESLIE MCRAE           *        
//*                                        REMOVED PNO2.LOKLINK AS     *        
//*                                        FIRST STEPLIB TO STEP       *        
//*                                        PWMD0120.                   *        
//*                FEBRUARY  22, 1993      BY:  MARIA-CLARA FELIZARDO  *        
//*                                        ADDED PNO2.LOKLINK AS FIRST *        
//*                                        STEPLIB TO STEP PWMD0120.   *        
//*                                        CHANGED STEP PWMD0100 TO    *        
//*                                        SCUPDA SO THAT FIRST STEP   *        
//*                                        NAME IS DIFFERENT FROM PROC *        
//*                                        NAME.                       *        
//*                SEPTEMBER 24, 1992      BY:  MARIA-CLARA FELIZARDO  *        
//*                                        ADDED MCOLI DATASET NAME TO *        
//*                                        STEP PWMD0120.              *        
//*                AUGUST  20, 1992        BY:  LOUISE KNAPP           *        
//*                                        DUE TO LRECL CHANGE IN      *        
//*                                        ERROR FILE, MODIFY DCB'S.   *        
//*                MARCH   16, 1992        BY:  MARIA FELIZARDO        *        
//*                                        ADD ENTITITY VSAM FILE      *        
//*                                        AND VERIFY STEP FOR SAME.   *        
//*                FEBRUARY 4, 1992        BY:  LOUISE KNAPP           *        
//*                                        ALLOW PROC TO ACCEPT TOP    *        
//*                                        AGENT FILE AS A GDG         *        
//*                JANUARY 28, 1992        BY:  MARIA-CLARA FELIZARDO  *        
//*                                        REMOVED PNO2.AHRLLIB AS A   *        
//*                                        STEPLIB TO STEP PWMD0120    *        
//*                NOVEMBER 15, 1991       BY:  MARIA-CLARA FELIZARDO  *        
//*                                 ADDED PNO2.AHRLLIB AS A STEPLIB TO *        
//*                                 STEP PWMD0120                      *        
//*                 NOVEMBER 1, 1991       BY:  MARIA-CLARA FELIZARDO  *        
//*                 JULY 28, 1989          BY:  RICK LUNDIN            *        
//*                                             ADDED TIME=&MINS       *        
//*                                             TO STEP PWMD0120       *        
//*                                                                    *        
//*       UPDATED:  DECEMBER 5, 1988       BY:  MARIA-CLARA FELIZARDO  *        
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#454138
//*                                                                    *01OF0668
//*  FUNCTION:  PNO  MAIN PROCESSING                                   *        
//*                                                                    *        
//**********************************************************************        
//* COMMENT OUT WD08D FILE--NO LONGER BEING USED.                       DS000173
//*                                                                             
//          PROC SNAPCHK='NO',MINS=1439                                 MN054657
//*CUPDA   EXEC PGM=SCUP,REGION=64K,PARM=SELECT                         DS000173
//*YSUT1   DD  DSN=P11.XXXXXXXX.WD08D(0),DISP=SHR                       DS000173
//*YSUT2   DD  DSN=P11.XXXXXXXX.WD08D(+1),DISP=(,CATLG,DELETE),         DS000173
//*            UNIT=SYSDA,SPACE=(TRK,(15,1),RLSE),                      DS000173
//*            DCB=(MODELDCB,LRECL=240,RECFM=F,DSORG=PS)                DS000173
//*YSPRINT DD  SYSOUT=*                                                 DS000173
//*                                                                             
//*  PWMD0102                                                           03MK4037
//*  PNOWCONT BALANCING PROGRAM WILL VERIFY THAT THE COUNT FILE         03MK4037
//*  AND MASTER FILE DATES AND COUNTS MATCH FOR :                       03MK4037
//*  TRAD PNO FILE MASTER       P11.XXXXXXXX.PDPW.Y2K.T                 03MK4037
//*  TRAD PNO COUNT FILE        P12.PDISP$00.COMMFILE(0)                03MK4037
//*  IF ANY COUNTS OR DATES DO NOT MATCH THE FOLLOWING ABENDS OCCUR:    03MK4037
//*    10  - EMPTY COUNT FILE                                           03MK4037
//*    15  - DATES  DO NOT MATCH                                        03MK4037
//*    16  - COUNTS DO NOT MATCH                                        03MK4037
//*    31  - BOTH DATES AND COUNTS DO NOT MATCH                         03MK4037
//****************************************************                  03MK4037
//*PWMD0102 EXEC PGM=PNOWCONT,REGION=2400K                              AS458803
//*                                                                     AS458803
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          AS458803
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          AS458803
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        AS458803
//*                                                                     AS458803
//*INFILE   DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,                   AS458803
//*             LABEL=(,SUL),                                           AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*COMMCNT  DD  DSN=P12.PDISP$00.COMMFILE(0),DISP=SHR                   AS458803
//*                                                                     AS458803
//*SYSPRINT DD  SYSOUT=*                                                AS458803
//*SYSOUT   DD  SYSOUT=*,DCB=(LRECL=133,RECFM=FBSA)                     AS458803
//*SYSUDUMP DD  SYSOUT=*                                                AS458803
//*                                                                     AS458803
//*SCUPGA   EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P11.XXXXXXXX.WD08G(0),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P11.XXXXXXXX.WD08G(+1),DISP=(,CATLG,DELETE),        RAINCODE
//*                                                                     00002418
//**********************************************************************DS078126
//*AUDIT CHECKS TO COMPARE CURRENT MFC.PROTCONV TO PRIOR VERSION       *DS078126
//*ONLY THE BELOW RETURN CODE IS CONSIDERED ACCEPTABLE:                *DS078126
//*               RC=01 - MISMATCH                                     *DS078126
//*INVALID RETURN CODES THAT WILL CAUSE A FORCED ABEND ARE:            *DS078126
//*               RC=00 - MATCH                                        *DS078126
//*               RC=28 - IF BOTH FILES ARE EMPTY WITHOUT TRAILER REC  *DS078126
//**********************************************************************DS078126
//LISTGDG  EXEC PGM=IDCAMS                                              RAINCODE
//SYSOUT   DD  DSN=&&TEMP00,DISP=(,PASS,DELETE),                        RAINCODE
//             SPACE=(TRK,(9,9),RLSE),UNIT=DISK,                        06RJ0111
//             DCB=(RECFM=FB,LRECL=80,BLKSIZE=0)                                
//SYSIN  DD  *                                                          RAINCODE
  LISTCAT ENT('P12.PWGWMF$1.MFC.PROTCONV') GDG ALL                      RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//SORT001  EXEC PGM=SORT,COND=(0,NE,LISTGDG)                            RAINCODE
//SORTIN DD DSN=&&TEMP00,DISP=SHR                                       RAINCODE
//SORTOUT  DD DSN=&&TEMP01,DISP=(,PASS,DELETE),                         RAINCODE
//             SPACE=(TRK,(9,9),RLSE),UNIT=DISK,                        RAINCODE
//             DCB=(RECFM=FB,LRECL=80,BLKSIZE=0)                        RAINCODE
//SYSIN DD *                                                            RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
  INCLUDE COND=(24,07,CH,EQ,C'NONVSAM')                                 RAINCODE
/*                                                                      RAINCODE
//VERGDG   EXEC PGM=IDCAMS,COND=(0,NE,LISTGDG)                          RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//INDD     DD  DISP=SHR,DSN=&&TEMP01                                    RAINCODE
//SYSIN   DD  *                                                         RAINCODE
  PRINT INFILE(INDD) CHARACTER COUNT(2)                                 RAINCODE
/*                                                                      RAINCODE
//**********************************************************************DS078126
//* P12.PWGWMF$1.MFC.PROTCONV HAS GDG LIMIT = 2                         DS078126
//* VERGDG.RC = 4 MEANS GDG HAS 1 GENERATION                            RAINCODE
//* VERGDG.RC = 0 MEANS GDG HAS 2 GENERATION, THEN PERFOM BELOW COMPARE RAINCODE
//**********************************************************************DS078126
// IF (VERGDG.RC = 0) THEN                                              RAINCODE
//COMPARE1 EXEC PGM=COMPARE                                             RAINCODE
//FILE1    DD  DSN=P12.PWGWMF$1.MFC.PROTCONV(+0),DISP=SHR               RAINCODE
//FILE2    DD  DSN=P12.PWGWMF$1.MFC.PROTCONV(-1),DISP=SHR               RAINCODE
//RCGEN1   EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE1)  RAINCODE
// ENDIF                                                                        
//**********************************************************************DS078126
//SCUPGA   EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SORTIN   DD  DSN=P11.XXXXXXXX.WD08G(0),DISP=SHR                       RAINCODE
//SORTOUT   DD  DSN=P11.XXXXXXXX.WD08G(+1),DISP=(,CATLG,DELETE),        RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(15,1),RLSE),                              
//             DCB=(MODELDCB,LRECL=240,RECFM=F,DSORG=PS)                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT DD  SYSOUT=*                                                   RAINCODE
//SYSIN    DD *                                                         RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*  TAKE OUT REFERENCE TO SCUPDA AS STEP HAS BEEN REMOVED              DS000173
//*WMD0110  EXEC PGM=PNOWS504,COND=((0,NE,SCUPDA),(0,NE,SCUPGA))        DS000173
//PWMD0110  EXEC PGM=PNOWS504,COND=(0,NE,SCUPGA)                        DS000173
//*      SPACE FOR BDAM FILE WORK504                                            
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//WORK504  DD  DSN=P10.PWMD0$01.WD07.T,UNIT=SYSDA,                              
//             SPACE=(10921,(12)),DISP=(,PASS,DELETE),                          
//             DCB=(MODELDCB,LRECL=10921,RECFM=F,DSORG=PS)                      
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***         
//*PWMDLABL EXEC PGM=PNOWVLI0,REGION=4096K                              AS458803
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          AS458803
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          AS458803
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        AS458803
//*INERROR  DD  DUMMY                                                   AS458803
//*MASTIN   DD  DSN=VL1.VDSPDX$0.VDXE.Y2K(0),DISP=SHR,LABEL=(,SUL),     AS458803
//*            DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   AS458803
//*LABLMAST DD  DSN=P12.PWMD0$01.PNOVLI.LABEL(+1),DISP=(,CATLG,DELETE), AS458803
//*             LABEL=(,SUL),UNIT=SYSDA,SPACE=(TRK,(01,01),RLSE),       AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*MASTOUT  DD  DSN=P12.PWMD0$01.VCOG.T,DISP=(,CATLG,DELETE),           AS458803
//*MASTOUT  DD  DSN=P12.PWMD0$01.VCOG.T1,DISP=(,CATLG,DELETE),          AS458803
//*             UNIT=SYSDA,SPACE=(TRK,(041,041),RLSE),                  AS458803
//*            DCB=(RECFM=U,BLKSIZE=4253)                               AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     RAINCODE
//*SYSOUT   DD  SYSOUT=*                                                AS458803
//*SYSUDUMP DD  SYSOUT=D                                                AS458803
//*******************************************************************           
//*                                                                     AS458803
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***         
//****                                                            *****         
//*    !!!!!!  I M P O R T A N T  N O T E  B E L O W  !!!!!!          *         
//****                                                            *****         
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***         
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***         
//* IF THIS NEXT STEP (PWMD0120) GOES OUT YOU MUST DO THE FOLLOWING:  *         
//*                                                                   *         
//*     1) DELETE THE CURRENT GENERATION OF P11.XXXXXXXX.WD08G        *         
//*        AND FILE P10.PWMD0$01.WD07.T WHICH WERE CREATED IN THIS    *         
//*        JOB PRIOR TO THE ABEND.                                    *         
//*                                                                   *         
//*     2) REMOVE THE ASTERISK'S FROM STEP PWMD0155                   *         
//*         THIS WILL EXECUTE PNOMI500 WITH THE PARM 'OY' WHICH WILL  *         
//*         'UNDO' ANY UPDATES TO THE VDAP FILE WHICH MAY HAVE BEEN   *         
//*         MADE THE FIRST TIME THROUGH.                              *         
//*                                                                   *         
//*     3) VERIFY THAT THE FIRST PROC IN THE JOB CARD PWMD0000 RAN    *         
//*        SUCCESSFULLY - IF IT HAS COMMENT OUT ITS EXECUTION IN THE  *         
//*        ESP JOBCARD & RESTART THE JOB AT THE TOP OF THIS PROC.     *         
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***         
//*                                                                             
//PWMD0120 EXEC PGM=PNOW0000,REGION=4M,PARM=&SNAPCHK,                           
//             COND=(0,NE,PWMD0110)                                  
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//**   BEFORE RE-STARTING THIS STEP PLEASE SEE IMPORTANT NOTE ABOVE  **         
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//*                                                                             
//*   P N O 2   D A I L Y   C O M M I S S I O N   P R O C E S S I N G           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//*MASTDD   DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,                   AS458803
//*             LABEL=(,SUL),                                           AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*MASTDD   DD  DSN=P12.PWMD0$01.PNOVLI.LABEL(+1),DISP=SHR,             AS458803
//MASTDD   DD  DSN=VL2.VCOMDR$A.PVUL.LABEL,DISP=SHR,                    UV458803
//             LABEL=(,SUL),                                            AS458803
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   AS458803
//         DD  DSN=P11.PWMD0$01.PDLC.T,DISP=SHR,                                
//             LABEL=(,SUL),                                                    
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//         DD  DSN=P11.PWMD0$01.PDLCO.T,DISP=SHR,                               
//             LABEL=(,SUL),                                                    
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//         DD  DSN=P10.PWMD0$01.PDVLP.T,DISP=SHR,                       01OF0668
//             LABEL=(,SUL),                                            01OF0668
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01OF0668
//*                                                                             
//MDODAIF  DD  DUMMY,                                                           
//             DCB=(MODELDCB,RECFM=FB,LRECL=74,BLKSIZE=12950)                   
//*                                                                             
//*        GA COMMISSION FILE - GOES TO PWGW0$01                        DP990921
//*-----------------------------------------------------------------    DP990921
//*--- LTC LIMITED PAY: THE WD01 FILE IS CHANGED TO '.T' FILE, WHICH    DP990921
//*--- WILL BE USED IN SUBSEQUENT STEPS. AFTER PROCESSING, THE FINAL    DP990921
//*--- OUTPUT FILE WILL HAVE THE ORIGINAL NAME, P11.PWMD0$01.WD01.      DP990921
//*--- THE UNIT=TAPEA IS CHANGED TO UNIT=SYSDA                          DP990921
//COMMDD   DD  DSN=P10.PWMD0$01.WD01.T,DISP=(,CATLG,DELETE),            DP990921
//***          UNIT=SYSDA,LABEL=(,SUL),SPACE=(TRK,(1500,50),RLSE),      DP990921
//             UNIT=SYSDA,LABEL=(,SUL),SPACE=(TRK,(2500,50),RLSE),      01JL1529
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               DP990921
//*-----------------------------------------------------------------    DP990921
//*                                                                     SD032415
//*        PNO\LTC SEQUENCE DELETE REPORT                               SD032415
//SEQDEL   DD  DSN=P12.PWMD0$01.SEQDEL.REPORT(+1),                      SD032415
//             DISP=(,CATLG,DELETE),                                    SD032415
//             SPACE=(TRK,(2500,50),RLSE),                              SD032415
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=81)                SD032415
//*                                                                     SD032415
//*        AGY PREMIUM TOTALS - GOES TO PWGW0$03                                
//TOTSDD   DD  DSN=P11.PWMD0$01.WD04D(+1),UNIT=SYSDA,                           
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,RECFM=FB,LRECL=4800,DSORG=PS),                     
//             SPACE=(TRK,(15,1),RLSE)                                          
//*                                                                             
//*        IDP UPDATES - GOES TO PNMD0$01                                       
//IDPDD    DD  DSN=P10.PWMD0$01.WD03D.T,                                RL991164
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         RL991164
//             LABEL=(,SUL),                                                    
//             DCB=(MODELDCB,RECFM=VB,LRECL=111,DSORG=PS),                      
//             SPACE=(TRK,(25,17),RLSE)                                         
//*                                                                             
//*DATALIFE EARNED MARK UPDATE                                                  
//DLUPDAT  DD  DSN=P11.PWMD0$01.WDLUP(+1),                                      
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                                 
//             SPACE=(TRK,(25,17),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)                      
//*                                                                             
//*EARNED MARK FILE FOR LIFEPRO                                         01OF0668
//LIFEPRO  DD  DSN=P11.PWMD0$01.WDLLP(+1),                              01OF0668
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         01OF0668
//*            SPACE=(TRK,(25,17),RLSE),                                CQI69517
//             SPACE=(TRK,(600,15),RLSE),                               CQI69517
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              01OF0668
//*                                                                             
//*        DA ERROR FILE - GOES TO PWDW0$07                                     
//ERRDA    DD  DSN=P11.PWMD0$01.WD05D(+1),UNIT=SYSDA,                           
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS),                      
//             SPACE=(TRK,(30,15),RLSE)                                         
//*                                                                             
//*        GA ERROR FILE - GOES TO PWGW0$01                                     
//ERRGA    DD  DSN=P11.PWMD0$01.WD06D(+1),UNIT=SYSDA,                           
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS),                      
//             SPACE=(TRK,(30,15),RLSE)                                         
//*                                                                             
//*        DA FRACTURED RECORD FILE - GOES TO PWDW0$01                          
//FRACTURE DD  DUMMY,DSN=P11.PWMD0$01.WD02(+1),UNIT=TAPEA,              MG990176
//             DISP=(,CATLG,DELETE),SPACE=(TRK,(900,450),RLSE),                 
//             DCB=(MODELDCB,RECFM=VB,LRECL=4757,DSORG=PS),                     
//             LABEL=(,SUL)                                                     
//*                                                                             
//*       HIGHLIGHT OF SPECIAL TRANSACTIONS..510,511 - GOES TO PWMD0$02         
//HILITE   DD  DSN=P11.PWMD0$01.WD09D(+1),DISP=(,CATLG,DELETE),                 
//             LABEL=(,SUL),                                                    
//             UNIT=SYSDA,SPACE=(TRK,(30,2),RLSE),                              
//             DCB=(MODELDCB,RECFM=FBS,LRECL=24,DSORG=PS)                       
//*                                                                             
//* ERISAS RECORDS - GOES TO OERISP$1                                           
//ERISAS   DD  DSN=P11.XXXXXXXX.WDEA.Y2K(+1),DISP=(,CATLG,DELETE),              
//             LABEL=(,SUL),                                                    
//             UNIT=SYSDA,SPACE=(TRK,(32,16),RLSE),                             
//             DCB=(MODELDCB,RECFM=FB,LRECL=64,DSORG=PS)                        
//*                                                                             
//NWERRGA  DD  DSN=P12.PWMD0$01.ER06D(+1),                              AA041361
//             DISP=(,CATLG,DELETE),                                    AA041361
//             SPACE=(TRK,(50,50),RLSE),                                AA041361
//             LABEL=(,SUL),                                            AA041361
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=175)               AA041361
//*                                                                     AA041361
//*                                                                             
//*     P N O W S N A P    J C L                                                
//*                                                                             
//RECDES00 DD  DUMMY                                                            
//*                                                                             
//OUTDES00 DD  DUMMY                                                            
//*                                                                             
//SYSOUT00 DD  SYSOUT=*,DCB=(RECFM=FBA,LRECL=148,BLKSIZE=2960)                  
//SYSOUT01 DD  SYSOUT=*,                                                        
//             DCB=(RECFM=FBA,LRECL=148,BLKSIZE=2960)                           
//*                                                                             
//RANGECDS DD  DDNAME=SYSIN1                                                    
//*                                                                             
//SYSIN1   DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                          
//*                                                                             
//*    I / O    A C C E S S   M O D    J C L                                    
//*                                                                             
//*    PROFILE EXTRACT                                                  DS981158
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,DISP=SHR                   DS981158
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            MG990176
//*                                                                     DS981158
//*    GAIF  PROFILE                                                    DS981158
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                    DS981158
//*                                                                     DS981158
//*    GARB  FILE                                                       DS064930
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD  DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                     PM122708
//*                                                                     DS064930
//* THE FOLLOWING IS THE TOP AGENTS FILE. THE AGENTS ON THIS FILE ARE           
//* EXEMPT FROM EARNED CHARGE BACKS ON TRADITIONAL PRODUCTS.                    
//*                                                                             
//*AS OF FEBRUARY 2008 THE TOP AGENT PROGRAM IS BEING DISCONTINUED SO   MN038323
//*THAT NO AGENT IS NOW EXEMPT FROM EARNED CHARGE-BACKS.                MN038323
//*                                                                     MN038323
//TOPAGT   DD  DUMMY,DISP=SHR                                           MN038323
//*OPAGT   DD  DSN=P18.PWMD0$01.PWTAF(0),DISP=SHR                       MN038323
//*                                                                             
//*   RECORD TOTALS COUNT FILE                                                  
//PNOMIVD  DD  DSN=VISS2.XXXXXXXX.VDAP,DISP=OLD                         DS981158
//*                                                                             
//*    WORK  504 FILE                                                           
//WORK504  DD  DSN=P10.PWMD0$01.WD07.T,DISP=(OLD,DELETE,KEEP),                  
//             DCB=(OPTCD=R,DSORG=PS)                                           
//*                                                                             
//*    DA TOTAL CHK FILE                                                        
//*    DUMMIED OUT TCHKFILE DUE TO ELIMINATION OF PNOWF014 FROM COMM    DS000173
//TCHKFILE DD  DUMMY,DSN=P11.XXXXXXXX.WD08D(+1),DISP=SHR,               DS000173
//*            DCB=(OPTCD=R,BLKSIZE=240)                                        
//             DCB=(BLKSIZE=240)                                                
//*                                                                             
//*    GA TOTAL CHK FILE                                                        
//GATOTFIL DD  DSN=P11.XXXXXXXX.WD08G(+1),DISP=SHR,                             
//             DCB=(BLKSIZE=240)                                        DS981158
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*    LICENSE FILE                                                             
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                                      
//*                                                                             
//*    VSAM AGENT-SERVICE-FEE FILE                                              
//VSAMSFEE  DD DSN=VDUS2.SAGTFEEK,DISP=SHR                                      
//*                                                                             
//*    VSAM CHANNEL-INFO FILE                                           MN012819
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         MN012819
//*                                                                     MN012819
//*    VSAM MGROUP ENTITY FILE                                                  
//VSAMGRUP  DD DSN=VISS2.ISSGROUK,DISP=SHR                                      
//*                                                                             
//*    PPARS FACTOR FILE                                                        
//PPRMFCTK  DD DSN=VISS2.PPRMFCTK,DISP=SHR                                      
//*                                                                             
//*                                                                             
//* FILE CONTAINING THE AS-OF-DATE (ISSUE-START-DATE) FOR THE MA AGENTS DP000175
//MAASOFDT  DD DSN=VDUS2.MAAGENTS.ASOFDT,DISP=SHR                       DP000175
//*                                                                             
//*---------------------------------------------------------------------        
//*VERIFY  STEP FOR THE VSAM CLUSTER                                            
//*---------------------------------------------------------------------        
//*MAASOFDT FILE                                                        DP000175
//VERMAASD EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DP000175
//SYSPRINT DD SYSOUT=*                                                  DP000175
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWMAPV),DISP=SHR                  C090MIG5
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PNOWMAPV),DISP=SHR                    C090MIG5
//*                                                                     DS981158
//*GAIF FILE                                                                    
//VERWR001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG8
//*                                                                     DS981158
//*VDAP FILE                                                            DS981158
//VERVDAP1 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVVDAPT1),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVVDAPT1),DISP=SHR                    C090MIG8
//*                                                                     DS981158
//*PROFILE FILE                                                         DS981158
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 DS981158
//*                                                                     DS981158
//*-------------------------------------------------------------------  DP990921
//*THE STEP LTCSCUP1 SELECTS THE LTC LIMITED PAY RECORDS FROM THE       DP990921
//*COMMISSION-RECORD FILE.                                              DP990921
//*-------------------------------------------------------------------  DP990921
//*LTCSCUP1 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//LTCSCUP1 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 DP990921
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=P10.PWMD0$01.WD01.T,                                RAINCODE
//SORTIN   DD  DSN=P10.PWMD0$01.WD01.T,                                 RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    DP990921
//*SYSUT2   DD  DSN=P10.PWMD0$01.WD01.LPAYIN.T,                         RAINCODE
//SORTOUT   DD  DSN=P10.PWMD0$01.WD01.LPAYIN.T,                         RAINCODE
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         DP990921
//             LABEL=(,SUL),                                            DP990921
//             DCB=(MODELDCB),                                          DP990921
//             SPACE=(TRK,(500,17),RLSE)                                DP990921
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD001A),DISP=SHR                  DP990921
//*                                                                             
//*  SELECT VALUE=(E,:9C:,209,1,E,:000091000C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000091003C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000096500C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000096503C:,269,5)                   RAINCODE
//*                                                                     DP990921
//*                                                                     DP990921
//*-------------------------------------------------------------------  DS071051
//*THE STEP LTCSCP1A SELECTS THE LTC LIMITED PAY RECORDS FROM THE       DS071051
//*COMMISSION-RECORD FILE.                                              DS071051
//*-------------------------------------------------------------------  DS071051
//*LTCSCP1A EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//LTCSCP1A EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 DS071051
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=P10.PWMD0$01.WD01.T,                                RAINCODE
//SORTIN   DD  DSN=P10.PWMD0$01.WD01.T,                                 RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    DS071051
//*SYSUT2   DD  DSN=P10.PWMD0$01.WD01A.LPAYIN.T,                        RAINCODE
//SORTOUT   DD  DSN=P10.PWMD0$01.WD01A.LPAYIN.T,                        RAINCODE
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         DS071051
//             LABEL=(,SUL),                                            DS071051
//             DCB=(MODELDCB),                                          DS071051
//             SPACE=(TRK,(500,17),RLSE)                                DS071051
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD001C),DISP=SHR                  DS071051
//*                                                                             
//*  SELECT VALUE=(E,:9C:,209,1,E,:000092000C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000092003C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000097500C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000097503C:,269,5)                   RAINCODE
//*                                                                     DS071051
//*-------------------------------------------------------------------  DP990921
//*THE STEP LTCSCUP2 PURGES THE LTC LIMITED PAY RECORDS FROM THE        DP990921
//*COMMISSION-RECORD FILE.                                              DP990921
//*-------------------------------------------------------------------  DP990921
//*LTCSCUP2 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//LTCSCUP2 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 DP990921
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=P10.PWMD0$01.WD01.T,                                RAINCODE
//SORTIN   DD  DSN=P10.PWMD0$01.WD01.T,                                 RAINCODE
//             DISP=(SHR,DELETE,KEEP),LABEL=(,SUL)                      DP990921
//*SYSUT2   DD  DSN=P10.PWMD0$01.WD01.NONLPAY.T,                        RAINCODE
//SORTOUT   DD  DSN=P10.PWMD0$01.WD01.NONLPAY.T,                        RAINCODE
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         DP990921
//             LABEL=(,SUL),                                            DP990921
//             DCB=(MODELDCB),                                          DP990921
//             SPACE=(TRK,(1600,17),RLSE)                               RL991164
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD001B),DISP=SHR                  DP990921
//*                                                                             
//*  PURGE  VALUE=(E,:9C:,209,1,E,:000091000C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000091003C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000096500C:,269,5),                  RAINCODE
//*               (E,:9C:,209,1,E,:000096503C:,269,5)                   RAINCODE
//*                                                                     DP990921
//*-------------------------------------------------------------------  DS071051
//*THE STEP LTCSCP2A PURGES THE LTC LIMITED PAY RECORDS FROM THE        DS071051
//*COMMISSION-RECORD FILE.                                              DS071051
//*-------------------------------------------------------------------  DS071051
//*LTCSCP2A EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//LTCSCP2A EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 DS071051
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=P10.PWMD0$01.WD01.NONLPAY.T,                        RAINCODE
//SORTIN   DD  DSN=P10.PWMD0$01.WD01.NONLPAY.T,                         RAINCODE
//             DISP=(SHR,DELETE,KEEP),LABEL=(,SUL)                      DS071051
//*SYSUT2   DD  DSN=P10.PWMD0$01.WD01A.NONLPAY.T,                       RAINCODE
//SORTOUT   DD  DSN=P10.PWMD0$01.WD01A.NONLPAY.T,                       RAINCODE
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         DS071051
//             LABEL=(,SUL),                                            DS071051
//             DCB=(MODELDCB),                                          DS071051
//             SPACE=(TRK,(1600,17),RLSE)                               DS071051
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD001D),DISP=SHR                  DS071051
//*                                                                             
//*  PURGE  VALUE=(E,:9C:,209,1,E,:000092000C:,269,5),                  PWMD001B
//*               (E,:9C:,209,1,E,:000092003C:,269,5),                  PWMD001B
//*               (E,:9C:,209,1,E,:000097500C:,269,5),                  PWMD001B
//*               (E,:9C:,209,1,E,:000097503C:,269,5)                   PWMD001B
//*                                                                     DS071051
//*-------------------------------------------------------------------  DP990921
//*THE STEP LPAYSTEP DO THE LIMITED PAY PROCESSING FOR THE SELECTED     DP990921
//*RECORDS.                                                             DP990921
//*-------------------------------------------------------------------  DP990921
//LPAYSTEP EXEC PGM=PNOWLPAY                                            DP990921
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DP990921
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DP990921
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DP990921
//COMMIS   DD  DSN=P10.PWMD0$01.WD01.LPAYIN.T,DISP=(SHR,DELETE,KEEP)    DP990921
//         DD  DSN=P10.PWMD0$01.WD01A.LPAYIN.T,DISP=(SHR,DELETE,KEEP)   DS071051
//COMMOUT  DD  DSN=P10.PWMD0$01.WD01.LPAYOUT.T,                         DP990921
//             DISP=(,CATLG,DELETE),                                    DP990921
//             UNIT=SYSDA,LABEL=(,SUL),SPACE=(TRK,(1500,100),RLSE),     RL991164
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               DP990921
//SYSOUT   DD  SYSOUT=*                                                 DP990921
//SYSUDUMP DD  SYSOUT=D                                                 DP990921
//*                                                                     DP990921
//*-------------------------------------------------------------------  DP990921
//*THE STEP LTCSCUP3 MERGES THE NON-LIMITED-PAY RECORDS AND THE         DP990921
//*PROCESSED LIMITED PAY RECORDS INTO THE ORIGINAL COMMISSION-REC FILE  DP990921
//*-------------------------------------------------------------------  DP990921
//*LTCSCUP3 EXEC PGM=SCUP,REGION=512K,PARM='SELECT'                     RAINCODE
//LTCSCUP3 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 DP990921
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=P10.PWMD0$01.WD01.NONLPAY.T,                        DS071051
//*SYSUT1   DD  DSN=P10.PWMD0$01.WD01A.NONLPAY.T,                       RAINCODE
//SORTIN   DD  DSN=P10.PWMD0$01.WD01A.NONLPAY.T,                        RAINCODE
//             DISP=(SHR,DELETE,KEEP),LABEL=(,SUL)                      DP990921
//         DD  DSN=P10.PWMD0$01.WD01.LPAYOUT.T,                         DP990921
//             DISP=(SHR,DELETE,KEEP),LABEL=(,SUL)                      DP990921
//*SYSUT2   DD  DSN=P11.PWMD0$01.WD01NE(+1),DISP=(,CATLG,DELETE),       RAINCODE
//SORTOUT   DD  DSN=P11.PWMD0$01.WD01NE(+1),DISP=(,CATLG,DELETE),       RAINCODE
//             UNIT=TAPEA,LABEL=(,SUL),SPACE=(TRK,(2500,200),RLSE),     RL991164
//             DCB=(MODELDCB)                                           DP990921
//SYSIN    DD  *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                     DP990921
//PNOWRATE EXEC PGM=PNOWRLTC,REGION=4096K                               AA041361
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AA041361
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AA041361
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AA041361
//COMMIS   DD  DSN=P11.PWMD0$01.WD01NE(+1),DISP=SHR,                    AA041361
//             LABEL=(,SUL)                                             AA041361
//COMMOUT  DD  DSN=P12.PWMD0$01.NWC01NE(+1),                            AA041361
//             DISP=(,CATLG,DELETE),                                    AA041361
//             LABEL=(,SUL),SPACE=(TRK,(1500,100),RLSE),                AA041361
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               AA041361
//SYSOUT   DD  SYSOUT=*                                                 AA041361
//SYSUDUMP DD  SYSOUT=D                                                 AA041361
//*                                                                     DP990921
//********************************************************************* 01OF0720
//* THIS STEP CREATES ERA ELEMENTS                                    * 01OF0720
//********************************************************************* 01OF0720
//*                                                                     01OF0720
//PNOWERAP EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K                   RAINCODE
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           01OF0720
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0720
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0720
//SYSOUT   DD  SYSOUT=*                                                 01OF0720
//SYSTSPRT DD  SYSOUT=*                                                 01OF0720
//SYSUDUMP DD  SYSOUT=D                                                 01OF0720
//CHANNEL  DD  DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                        01OF0720
//*OMMIS   DD  DSN=P11.PWMD0$01.WD01NE(+1),DISP=SHR,                    01OF0720
//COMMIS   DD  DSN=P12.PWMD0$01.NWC01NE(+1),DISP=SHR,                   AA041361
//             LABEL=(,SUL)                                             AA041361
//COMMOUT  DD  DSN=P11.PWMD0$01.WD01(+1),                               01OF0720
//             DISP=(,CATLG,DELETE),                                    01OF0720
//             UNIT=TAPEA,SPACE=(TRK,(2500,250),RLSE),                  01OF0720
//             DCB=(RECFM=FB,LRECL=679),LABEL=(,SUL)                    01OF0720
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PNOWCERA),DISP=SHR                  01OF0720
//*                                                                     01OF0720
//*********************************************************************         
//* FOLLOWING STEP WILL SCUP THE TEMPORARY FILE (LRECL=111) TO        *         
//* WD03D FILE OF LRECL=4249                                          *         
//*********************************************************************         
//*SCUPWD03 EXEC PGM=SCUP,REGION=512K,PARM='SELECT'                     RAINCODE
//SCUPWD03 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=P10.PWMD0$01.WD03D.T,                               RAINCODE
//SORTIN   DD  DSN=P10.PWMD0$01.WD03D.T,                                RAINCODE
//             DISP=(SHR,DELETE,KEEP),LABEL=(,SUL)                      RL991164
//*SYSUT2   DD  DSN=P11.PWMD0$01.WD03D(+1),                             RAINCODE
//SORTOUT   DD  DSN=P11.PWMD0$01.WD03D(+1),                             RAINCODE
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                                 
//             LABEL=(,SUL),                                                    
//             DCB=(MODELDCB,RECFM=VB,LRECL=4249,BLKSIZE=4253),                 
//             SPACE=(TRK,(25,17),RLSE)                                         
//SYSIN    DD  *                                                        RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*  THIS IS A VERIFY STEP IN CASE OF ABEND--FACTOR FILE                        
//PWMD0140 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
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
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//*  THIS STEP IS PURPOSELY COMMENTED OUT.  IT IS TO BE RUN ONLY      *         
//*  WHEN THE JOB HAS GONE OUT AND MUST BE RESTARTED.                 *         
//*             (SEE COMMENT ABOVE STEP PWMD0120)                     *         
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//*                                                                             
//*PWMD0155 EXEC PGM=PNOMI500,REGION=128K,PARM=OY,COND=(0,NE,PWMD0120)          
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          DS981158
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                
//*VDAPFILE DD  DSN=VISS2.XXXXXXXX.VDAP,DISP=OLD                        DS981158
//*TRANFILE DD  DSN=P11.PWMD0$01.WD03D,DISP=SHR                         DS981158
//*SYSOUT   DD  SYSOUT=*                                                DS981158
//*SYSUDUMP DD  SYSOUT=*                                                DS981158
//*                                                                     DS981158
//********************************************************************* DS981158
//*                                                                     AS458803
//*PWMD0160 EXEC PGM=PNOMI500,REGION=4M,PARM=O,COND=(0,NE,PWMD0120)     AS458803
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          AS458803
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        AS458803
//*VDAPFILE DD  DSN=VISS2.XXXXXXXX.VDAP,DISP=OLD                        AS458803
//*TRANFILE DD  DSN=P11.PWMD0$01.WD03D,DISP=SHR                         AS458803
//*SYSOUT   DD  SYSOUT=*                                                AS458803
//*SYSUDUMP DD  SYSOUT=*                                                AS458803
//*                                                                     DS981158
//*---------------------------------------------------------------------DS981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    DS981158
//*---------------------------------------------------------------------DS981158
//*VERVDAP2 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                       AS458803
//*SYSPRINT DD SYSOUT=*                                                 AS458803
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVVDAPT1),DISP=SHR                 AS458803
//***************************************************************       MJ040193
//* ADD STEPS FOR MFC PROJECT                                           MJ040193
//********************************************************************* MJ040193
//**********************************************************************SD056601
//*CLEAN1   EXEC PGM=IDCAMS,REGION=2048K                                SD056601
//*SYSPRINT DD   SYSOUT=*                                               SD056601
//*SYSIN    DD   DSN=SYS2.COMM.CTCLIB(PWMDVUL9),DISP=SHR                SD056601
//***************************************************************       SD056601
//* EXTRACT THE INFORMATION FROM MCCAMISH FILE                          05AK6513
//********************************************************************* 05AK6513
//PWMFCAGT EXEC PGM=PWMFCAGT,DYNAMNBR=20,REGION=4096K,TIME=60           05AK6513
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AK6513
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AK6513
//INPUT    DD  DSN=VL2.VCOMDR$A.PVUL.AGTL(-2),DISP=SHR                  05AK6513
//         DD  DSN=VL2.VCOMDR$A.PVUL.AGTL(-1),DISP=SHR                  05AK6513
//         DD  DSN=VL2.VCOMDR$A.PVUL.AGTL(0),DISP=SHR                   05AK6513
//OUTPUT   DD  DSN=P12.PWMD0$01.PVUL.SEQNO.T,                           05AK6513
//             DISP=(,CATLG,DELETE),                                    05AK6513
//             SPACE=(TRK,(900,300),RLSE)                               05AK6513
//SYSOUT   DD  SYSOUT=*                                                 05AK6513
//SYSUDUMP DD  SYSOUT=D                                                 05AK6513
//*                                                                     05AK6513
//***************************************************************       05AK6513
//* CREATE THE MCCAMISH VSAM FILE                                       05AK6513
//********************************************************************* 05AK6513
//DEFINE1  EXEC PGM=IDCAMS,REGION=2048K                                 05AK6513
//SYSPRINT DD SYSOUT=*                                                  05AK6513
//*YSIN DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL1),DISP=SHR                     05AK6513
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWMDVUL1),DISP=SHR                      MN019749
//*                                                                     05AK6513
//DEFAIX   EXEC PGM=IDCAMS,REGION=2048K                                 05AK6513
//SYSPRINT DD SYSOUT=*                                                  05AK6513
//*YSIN DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL2),DISP=SHR                     05AK6513
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWMDVUL2),DISP=SHR                      MN019749
//*SYSIN DD  *                                                                  
//*DEFINE ALTERNATEINDEX(NAME(VISS2.PWMD0$01.PVUL.MCCAM.AIX)  -                 
//*    RELATE(VISS2.PWMD0$01.PVUL.MCCAM)                      -                 
//*    KEY(16 6)                                              -                 
//*    RECORDSIZE(6016 6016)                                  -                 
//*    SHAREOPTIONS(2 3)                                      -                 
//*    FREESPACE(0 0)                                         -                 
//*    NONUNIQUEKEY                                           -                 
//*    UPGRADE)                                               -                 
//*                                                                     05AK6513
//*                                                                     RAINCODE
//* MOVED REPRO AFTER AIX CREATION TO LOAD THE DATA PROPERLY            RAINCODE
//*                                                                     RAINCODE
//REPRO2   EXEC PGM=IDCAMS,REGION=2048K                                 05AK6513
//SYSPRINT DD SYSOUT=*                                                  05AK6513
//INDD     DD DSN=P12.PWMD0$01.PVUL.SEQNO.T,DISP=SHR                    05AK6513
//OUTDD    DD DSN=VISS2.PWMD0$01.PVUL.MCCAM,DISP=SHR                    05AK6513
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL3),DISP=SHR                  05AK6513
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMDVUL3),DISP=SHR                   MN019749
//*                                                                     05AK6513
//*BINDINX  EXEC PGM=IDCAMS,REGION=2048K                                05AK6513
//*SYSPRINT DD SYSOUT=*                                                 05AK6513
//**IDCUT1   DD DUMMY                                                   05AK6513
//*IDCUT2   DD DUMMY                                                    05AK6513
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL4),DISP=SHR                  05AK6513
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMDVUL4),DISP=SHR                  MN019749
//*SYSIN DD  *                                                                  
//*    BLDINDEX INDATASET(VISS2.PWMD0$01.PVUL.MCCAM)       -                    
//*        OUTDATASET(VISS2.PWMD0$01.PVUL.MCCAM.AIX)       -                    
//*        INTERNALSORT                                                         
//*                                                                             
//*                                                                     05AK6513
//*PATH     EXEC PGM=IDCAMS,REGION=2048K                                05AK6513
//*SYSPRINT DD SYSOUT=*                                                 05AK6513
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL5),DISP=SHR                  05AK6513
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMDVUL5),DISP=SHR                          
//*SYSIN DD  *                                                          MN019749
//*  DEFINE PATH(NAME(VISS2.PWMD0$01.PVUL.MCCAM.PATH)          -                
//*      PATHENTRY(VISS2.PWMD0$01.PVUL.MCCAM.AIX)              -                
//*      UPDATE)                                                                
//*                                                                             
//*                                                                     05AK6513
//***************************************************************       05AK5876
//* CREATE THE GAPC VSAM FILE                                           05AK5876
//********************************************************************* 05AK5876
//PWMFCGAP EXEC PGM=PWMFCGAP,DYNAMNBR=20,REGION=4096K                   05AK5876
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AK5876
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AK5876
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05AK5876
//INPUT    DD  DSN=DE1.DGAPC$03.CCSG.Y2K(0),DISP=SHR                    05AK5876
//OUTPUT   DD  DSN=P12.PWMD0$01.CCSG.Y2K.T,                             05AK5876
//             DISP=(,CATLG,DELETE),                                    05AK5876
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE)                      05AK5876
//SYSUDUMP DD  SYSOUT=*                                                 05AK5876
//SYSOUT   DD  SYSOUT=*                                                 05AK5876
//*                                                                     05AK5876
//*                                                                     05AK5876
//*******************************************************************   05AK5876
//* SORT THE EXTRACTED GAPC FILE ON FIRST 28 BYTE                   *   05AK5876
//*******************************************************************   05AK5876
//PWMDSRT1 EXEC PGM=SORT,REGION=640K                                    05AK5876
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                05AK5876
//SYSPRINT DD  SYSOUT=*                                                 05AK5876
//SYSOUT   DD  SYSOUT=*                                                 05AK5876
//SORTIN   DD  DSN=P12.PWMD0$01.CCSG.Y2K.T,DISP=SHR                     05AK5876
//SORTOUT  DD  DSN=P12.PWMD0$01.CCSG.Y2K.SRT.T,                         05AK5876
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
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0016),DISP=SHR                  05AK5876
//*                                                                     05AK5876
//DEFGAPC  EXEC PGM=IDCAMS,REGION=2048K                                 05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWMD0017),DISP=SHR                      05AK5876
//*                                                                     05AK5876
//DEFAIXG  EXEC PGM=IDCAMS,REGION=2048K                                 05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//*SYSIN DD DSN=SYS2.COMM.CTCLIB(PWMD0019),DISP=SHR                     05AK5876
//SYSIN   DD   *                                                                
    DEFINE ALTERNATEINDEX(NAME(VISS2.PWMD0$01.GAPC.Y2K.AIX)  -                  
       RELATE(VISS2.PWMD0$01.GAPC.Y2K)                       -                  
       KEY(6 3)                                              -                  
       RECORDSIZE(28006 28006)                               -                  
       SHAREOPTIONS(2 3)                                     -                  
       FREESPACE(0 0)                                        -                  
       NONUNIQUEKEY                                          -                  
       UPGRADE)                                              -                  
//*                                                                     05AK5876
//* MOVED REPRO AFTER AIX CREATION TO LOAD THE DATA PROPERLY            RAINCODE
//*                                                                     05AK5876
//REPROG   EXEC PGM=IDCAMS,REGION=2048K                                 05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//INDD     DD DSN=P12.PWMD0$01.CCSG.Y2K.SRT.T,DISP=SHR                  05AK5876
//OUTDD    DD DSN=VISS2.PWMD0$01.GAPC.Y2K,DISP=SHR                      05AK5876
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0018),DISP=SHR                   05AK5876
//*
//*BININXG  EXEC PGM=IDCAMS,REGION=2048K                                05AK5876
//*SYSPRINT DD SYSOUT=*                                                 05AK5876
//*IDCUT1   DD DUMMY                                                    05AK5876
//*IDCUT2   DD DUMMY                                                    05AK5876
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0020),DISP=SHR                  05AK5876
//*                                                                     05AK5876
//*PATHG    EXEC PGM=IDCAMS,REGION=2048K                                05AK5876
//*SYSPRINT DD SYSOUT=*                                                 05AK5876
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0021),DISP=SHR                  05AK5876
//*                                                                     05AK5876
//***************************************************************       05AW9974
//* CREATE THE AGLKP AGENT LOOK UP VSAM FILE                            05AW9974
//********************************************************************* 05AW9974
//PWMFCGA2 EXEC PGM=PWMFGAP2,DYNAMNBR=20,REGION=4096K                   05AW9974
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AW9974
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AW9974
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05AW9974
//INPUT    DD  DSN=DE1.DGAPC$03.CCSG.Y2K(0),DISP=SHR                    05AW9974
//OUTPUT   DD  DSN=P12.PWMD0$01.CCSG.AGLKP.T,                           05AW9974
//             DISP=(,CATLG,DELETE),                                    05AW9974
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE)                      05AW9974
//SYSUDUMP DD  SYSOUT=*                                                 05AW9974
//SYSOUT   DD  SYSOUT=*                                                 05AW9974
//*                                                                     05AW9974
//*                                                                     05AW9974
//*******************************************************************   05AW9974
//* SORT THE EXTRACTED GAPC FILE ON FIRST 34 BYTE                   *   05AW9974
//*******************************************************************   05AW9974
//PWMDSRT2 EXEC PGM=SORT,REGION=640K                                    05AW9974
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                05AW9974
//SYSPRINT DD  SYSOUT=*                                                 05AW9974
//SYSOUT   DD  SYSOUT=*                                                 05AW9974
//SORTIN   DD  DSN=P12.PWMD0$01.CCSG.AGLKP.T,DISP=SHR                   05AW9974
//SORTOUT  DD  DSN=P12.PWMD0$01.CCSG.AGLKP.SRT.T,                       05AW9974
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
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0023),DISP=SHR                  05AW9974
//*                                                                     05AW9974
//DEFGAPC2 EXEC PGM=IDCAMS,REGION=2048K                                 05AW9974
//SYSPRINT DD SYSOUT=*                                                  05AW9974
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWMD0024),DISP=SHR                      05AW9974
//*                                                                     05AW9974
//DEFAIXG2 EXEC PGM=IDCAMS,REGION=2048K                                 05AW9974
//SYSPRINT DD SYSOUT=*                                                  05AW9974
//*SYSIN DD DSN=SYS2.COMM.CTCLIB(PWMD0026),DISP=SHR                     05AW9974
//SYSIN DD  *                                                                   
    DEFINE ALTERNATEINDEX(NAME(VISS2.PWMD0$01.GAPC.AGLKP.AIX)      -            
        RELATE(VISS2.PWMD0$01.GAPC.AGLKP)                     -                 
        KEY(12 6)                                             -                 
        RECORDSIZE(34012 34012)                               -                 
        SHAREOPTIONS(2 3)                                     -                 
        FREESPACE(0 0)                                        -                 
        NONUNIQUEKEY                                          -                 
        UPGRADE)                                              -                 
//*                                                                             
//* MOVED REPRO AFTER AIX CREATION TO LOAD THE DATA PROPERLY            RAINCODE
//*                                                                             
//REPROG2  EXEC PGM=IDCAMS,REGION=2048K                                 05AW9974
//SYSPRINT DD SYSOUT=*                                                  05AW9974
//INDD     DD DSN=P12.PWMD0$01.CCSG.AGLKP.SRT.T,DISP=SHR                05AW9974
//OUTDD    DD DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                    05AW9974
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0025),DISP=SHR                   05AW9974
//*                                                                     05AW9974
//*BININXG2 EXEC PGM=IDCAMS,REGION=2048K                                05AW9974
//*SYSPRINT DD SYSOUT=*                                                 05AW9974
//*IDCUT1   DD DUMMY                                                    05AW9974
//*IDCUT2   DD DUMMY                                                    05AW9974
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0027),DISP=SHR                  05AW9974
//*                                                                     05AW9974
//*PATHG2   EXEC PGM=IDCAMS,REGION=2048K                                05AW9974
//*SYSPRINT DD SYSOUT=*                                                 05AW9974
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0028),DISP=SHR                  05AW9974
//*                                                                     05AW9974
//********************************************************************* 05AW9974
//* ADDED TWO NEW AUDIT STEPS FOR THE  EXISTING MFC PROTECTION FILE     05AW9974
//* AND THE NEW ADDITIONAL MFC PROTECTION FILE                          05AW9974
//********************************************************************* 05AW9974
//AUDMFC1  EXEC PGM=PWMFCPR1,REGION=4096K,PARM='TRUCOMP'                05AW9974
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AW9974
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AW9974
//INPUT    DD  DSN=P12.PPXD0$01.MFC.PROTLCS(0),DISP=SHR                 05AW9974
//OUTPUT   DD  DSN=P12.PWMD0$01.MFCMNY.PROT(+1),                        05AW9974
//             DISP=(,CATLG,DELETE),                                    05AW9974
//             SPACE=(TRK,(900,300),RLSE)                               05AW9974
//WSALEER  DD  DSN=P12.PWMD0$01.MFCMNY.WSLERR(+1),                      AK018830
//             DISP=(,CATLG,DELETE),                                    AK018830
//             SPACE=(TRK,(900,300),RLSE)                               AK018830
//SYSUDUMP DD  SYSOUT=D                                                 05AW9974
//SYSABOUT DD  SYSOUT=*                                                 05AW9974
//SYSDBOUT DD  SYSOUT=*                                                 05AW9974
//SYSOUT   DD  SYSOUT=*                                                 05AW9974
//*                                                                     05AW9974
//********************************************************************* 05AW9974
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMFC1 IS NOT        05AW9974
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE         05AW9974
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MFC INPUT    05AW9974
//********************************************************************* 05AW9974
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
//*NPUT    DD  DSN=P12.PPXD0$01.MFCUSA.PROTLCS(0),DISP=SHR              SD042285
//*UTPUT   DD  DSN=P12.PWMD0$01.MFCUSA.PROT(+1),                        SD042285
//*            DISP=(,CATLG,DELETE),                                    SD042285
//*            SPACE=(TRK,(900,300),RLSE)                               SD042285
//*SALEER  DD  DSN=P12.PWMD0$01.MFCUSA.WSLERR(+1),                      SD042285
//*            DISP=(,CATLG,DELETE),                                    SD042285
//*            SPACE=(TRK,(900,300),RLSE)                               SD042285
//*YSUDUMP DD  SYSOUT=D                                                 SD042285
//*YSABOUT DD  SYSOUT=*                                                 SD042285
//*YSDBOUT DD  SYSOUT=*                                                 SD042285
//*YSOUT   DD  SYSOUT=*                                                 SD042285
//*                                                                     SD042285
//********************************************************************* SD042285
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMFC2 IS NOT        SD042285
//* EQUAL TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE         SD042285
//* MISMATCH IN THE COUNTS/TOTALS IN THE TRAILOR RECORDOF MFCUSA FILE   SD042285
//********************************************************************* SD042285
//*                                                                     SD042285
//*CGENC2 EXEC PGM=RCGEN,COND=(0,EQ,AUDMFC2),PARM='U999'                SD042285
//*                                                                     SD042285
//********************************************************************* SD042285
//* ADDED TWO NEW AUDIT STEPS FOR THE  MFC MGROUP FILE                  MJ014020
//********************************************************************* MJ014020
//*AUDMGP1  EXEC PGM=PWMFCMG1,REGION=4096K                              NOVE1525
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          NOVE1525
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          NOVE1525
//*INPUT    DD  DSN=P12.PPXD0$01.MFC.MGRPLCS(0),DISP=SHR                NOVE1525
//*OUTPUT   DD  DSN=P12.PWMD0$01.MFCMNY.MGRPROT(+1),                    NOVE1525
//*             DISP=(,CATLG,DELETE),                                   NOVE1525
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525
//*WSALEER  DD  DSN=P12.PWMD0$01.MFCMNY.MGWSLERR(+1),                   NOVE1525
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
//*INPUT    DD  DSN=P12.PPXD0$01.MFCUSA.MGRPLCS(0),DISP=SHR             NOVE1525
//*OUTPUT   DD  DSN=P12.PWMD0$01.MFCUSA.MGRPROT(+1),                    NOVE1525
//*             DISP=(,CATLG,DELETE),                                   NOVE1525
//*             SPACE=(TRK,(900,300),RLSE)                              NOVE1525
//*WSALEER  DD  DSN=P12.PWMD0$01.MFCUSA.MGWSLERR(+1),                   NOVE1525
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
//RCGENC2 EXEC PGM=RCGEN,COND=(0,EQ,FTPMGRP),PARM='U999'                P#340710
//*RCGENC2 EXEC PGM=RCGEN,COND=(0,EQ,FTPMGRP.MFTPROD),PARM='U999'       P#340710
//********************************************************************  04RJ0193
//SKIPMGRP EXEC PGM=SORT                                                AS261238
//SYSOUT   DD  SYSOUT=*                                                 AS261238
//SYSPRINT DD  SYSOUT=*                                                 AS261238
//*SORTIN   DD  DSN=P12.PWMD0$01.MGRP.TABLE(+1),DISP=SHR                RAINCODE
//SORTIN   DD  DSN=P12.PWMD0$01.MGRP.TABLE(0),DISP=SHR                  RAINCODE
//SORTOUT  DD  DSN=&&TEMP3,                                             AS261238
//             DISP=(NEW,PASS),SPACE=(TRK,(900,900),RLSE),              AS261238
//             DCB=(MODELDCB,DSORG=PS,LRECL=250,RECFM=FB)               AS261238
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
//SYSPRINT DD  SYSOUT=*                                                 AS261238
//SYSOUT   DD  SYSOUT=*                                                 AS261238
//SORTIN   DD  DSN=&&TEMP3,DISP=SHR                                     AS261238
//SORTOUT  DD  DSN=&&TEMP4,                                             AS261238
//             DISP=(NEW,PASS),SPACE=(TRK,(900,900),RLSE),              AS261238
//             DCB=(MODELDCB,DSORG=PS,LRECL=250,RECFM=FB)               AS261238
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0056),DISP=SHR                  AS261238
//*   SORT FIELDS=(6,9,CH,A,16,1,CH,A)                                  AS261238
//*                                                                     AS261238
//********************************************************************* MJ040193
//********************************************************************* MJ040193
//* VALIDATE THE MFC PROTECTION FILES                                   MJ040193
//* FOR INPUT TO COMMISSION MAINLINE                                    MJ040193
//********************************************************************* MJ040193
//VALMFCP  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           RAINCODE
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           MJ040193
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MJ040193
//INPUT    DD  DSN=P12.PWMD0$01.MFCMNY.PROT(+1),DISP=SHR                05AW9974
//*        DD  DSN=P12.PWMD0$01.MFCUSA.PROT(+1),DISP=SHR         AGENCY SD042285
//*         DD  DSN=P12.PWMD0$01.MFCMNY.MGRPROT(+1),DISP=SHR            NOVE1525
//*         DD  DSN=P12.PWMD0$01.MFCUSA.MGRPROT(+1),DISP=SHR            NOVE1525
//MGRP     DD  DSN=&&TEMP4,DISP=SHR                                     AS261238
//*MGRP1    DD  DSN=P12.PWMD0$01.MGRP.TABLE(+1),DISP=SHR                RAINCODE
//MGRP1    DD  DSN=P12.PWMD0$01.MGRP.TABLE(0),DISP=SHR                  RAINCODE
//AGTFILE  DD  DSN=VISS2.PWMD0$01.PVUL.MCCAM,DISP=SHR                   05AK6513
//*AGTFILE1 DD  DSN=VISS2.PWMD0$01.PVUL.MCCAM.PATH,DISP=SHR             05AK6513
//GAPFILE  DD  DSN=VISS2.PWMD0$01.GAPC.Y2K,DISP=SHR                     05AK5876
//*GAPFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.Y2K.PATH,DISP=SHR               05AK5876
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   05AW9974
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             05AW9974
//CVS1FILE DD  DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                     PM250852
//OUTPUT   DD  DSN=P12.PWMD0$01.MFC.PROTCONV(+1),                       MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(TRK,(900,300),RLSE)                               MJ040193
//ERRVALD  DD  DSN=P12.PWMD0$01.MFC.PROTERR(+1),                        MJ040193
//             DISP=(,CATLG,CATLG),                                     MJ040193
//             SPACE=(TRK,(900,300),RLSE)                               MJ040193
//WSALEERR DD  DSN=P12.PWMD0$01.MFC.WSALEERR(+1),                       AK018830
//             DISP=(,CATLG,CATLG),                                     AK018830
//             SPACE=(TRK,(900,300),RLSE)                               AK018830
//OUTERROR DD  DSN=P12.PWMD0$01.MFC.PROT.ERR.DATA(+1),                  04JF0373
//             DISP=(,CATLG,DELETE),                                    04JF0373
//             SPACE=(TRK,(900,300),RLSE)                               04JF0373
//MGRPEROR DD  DSN=P12.PWMD0$01.MFC.MGRPERR(+1),                        AS261238
//             DISP=(,CATLG,DELETE),                                    AS261238
//             SPACE=(TRK,(900,300),RLSE),                              AS261238
//             DCB=(MODELDCB,DSORG=PS,LRECL=120,RECFM=FB)               AS261238
//*    LICENSE FILE                                                     05AK6513
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                              05AK6513
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              MJ014020
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//SYSTSPRT DD  SYSOUT=*                                                 MJ040193
//SYSUDUMP DD  SYSOUT=D                                                 MJ040193
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0005),DISP=SHR                  MJ040193
//*                                                                     MJ040193
//**DSN SYSTEM(DB21) RETRY(0) TEST(0)                                   MJ040193
//**RUN PROGRAM(PWMFCPRO) PLAN(PWMFCPRO)                                MJ040193
//**END                                                                 MJ040193
//*                                                                     MJ040193
//*-------------------------------------------------------------------- AS261238
//* CHECK MGROUP ERROR REPORT TO SEE WHETHER IT IS EMPTY.               AS261238
//*-------------------------------------------------------------------- AS261238
//SKIPMGER EXEC PGM=SORT                                                AS261238
//SYSOUT   DD SYSOUT=*                                                  AS261238
//SYSPRINT DD SYSOUT=*                                                  AS261238
//SORTIN   DD DSN=P12.PWMD0$01.MFC.MGRPERR(+1),DISP=OLD                 AS261238
//SORTOUT  DD DSN=&&TEMP5,DISP=(NEW,PASS),                              AS261238
//            DCB=(MODELDCB,DSORG=PS,LRECL=120,RECFM=FB)                AS261238
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0060),DISP=SHR                   AS261238
//*                                                                     AS261238
//*   SORT FIELDS=COPY,SKIPREC=1                                        AS261238
//*                                                                     AS261238
//*EMTCHK01 EXEC PGM=JHMTCHEK                                           RAINCODE
//*SYSUT1   DD  DSN=&&TEMP5,DISP=SHR                                    RAINCODE
//EMTCHK01 EXEC PGM=IDCAMS                                              RAINCODE
//SYSUT1   DD  DSN=&&TEMP5,DISP=SHR                                     RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*                                                                     AS261238
//*-------------------------------------------------------------------- AS261238
//* IF MGROUP ERROR REPORT IS NOT EMPTY SEND THE ERROR REPORT TO        AS261238
//* BUSINESS FOR CORRECTION AND SEND AN EMAIL TO NOTIFY THEM.           AS261238
//*-------------------------------------------------------------------- AS261238
//* 1) FTP STEP TO PUT THE MGROUP ERROR REPORT TO THE FELIX SERVER.     AS261238
//* THIS REPORT CONTAINS THE RECORDS WHICH HAVE ERRONEOUS VALUES IN THE AS261238
//* 'Value' COLUMN OF MGROUP SPREADSHEET. THE ERRONEOUS VALUE ALONG WITHAS261238
//* A MESSAGE OF WHAT CORRECT VALUE IT CAN HAVE IS DISPLAYED IN THIS    AS261238
//* REPORT.                                                             AS261238
//* THE ERROR REPORT TO BE PUT IN THE SERVER IS MGRP_TABLE_ERROR.CSV    AS261238
//*-------------------------------------------------------------------- AS261238
//*                                                                     AS261238
// IF (EMTCHK01.RC = 0) THEN                                            AS261238
//*FTPMGRPR EXEC PGM=FTP,REGION=2048K,PARM='FELIX  (EXIT'               P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P12.PWMD0$01.MFCP.NETRC,DISP=SHR                    P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMD0057),DISP=SHR                 P#340710
//FTPMGRPR EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMD0057)                             P#340710
//*                                                                     AS261238
//RCGENC3 EXEC PGM=RCGEN,COND=(0,EQ,FTPMGRPR),PARM='U999'               P#340710
//*RCGENC3 EXEC PGM=RCGEN,COND=(0,EQ,FTPMGRPR.MFTPROD),PARM='U999'      P#340710
//*                                                                     AS261238
//*-------------------------------------------------------------------- AS261238
//* 2) IF MGROUP ERROR REPORT IS NOT EMPTY, EMAIL IS SENT TO BUSINESS.  AS261238
//*-------------------------------------------------------------------- AS261238
//EMAIL1   EXEC PGM=XMITIP                                              RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSTSPRT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//INSTRUCT DD  DSN=SYS2.COMM.CTCLIB(PWMD0058),DISP=SHR                  RAINCODE
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0059),DISP=SHR                  RAINCODE
// ENDIF                                                                AS261238
//*                                                                     AS261238
//*                                                                     AS261238
//SRTVALD EXEC PGM=SORT,REGION=2548K                                    SD036582
//SYSOUT   DD  SYSOUT=*                                                 SD036582
//SORTIN   DD  DSN=P12.PWMD0$01.MFC.PROTCONV(+1),                       SD036582
//             DISP=SHR                                                 SD036582
//SORTOUT  DD  DSN=P12.PWMD0$01.MFC.PROTCONV.SORT.T,                    SD036582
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
//INPUT    DD  DSN=P12.PWMD0$01.MFC.PROTCONV.SORT.T,DISP=SHR            SD036582
//SUMMRPT  DD  DSN=P12.PWMD0$01.MFC.LIFEREPT(+1),                       SD036582
//             DISP=(,CATLG,DELETE),                                    SD036582
//             SPACE=(CYL,(5,5),RLSE)                                   SD036582
//SYSOUT   DD  SYSOUT=*                                                 SD036582
//SYSUDUMP DD  SYSOUT=*                                                 SD036582
//*                                                                     SD036582
//*                                                                     SD036582
//*---------------------------------------------------------------------05AK6513
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    05AK6513
//*---------------------------------------------------------------------05AK6513
//VERMCCH  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        05AK6513
//SYSPRINT DD SYSOUT=*                                                  05AK6513
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL6),DISP=SHR                  C090MIG3
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWMDVUL6),DISP=SHR                    C090MIG3
//*                                                                     05AK6513
//VERGAPC  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0022),DISP=SHR                   05AK5876
//*                                                                     05AW9974
//VERGAP2  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        05AW9974
//SYSPRINT DD SYSOUT=*                                                  05AW9974
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0029),DISP=SHR                   05AW9974
//*                                                                     05AK5876
//VERLICE  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        05AK6513
//SYSPRINT DD SYSOUT=*                                                  05AK6513
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWMDVUL7),DISP=SHR                  C090MIG3
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWMDVUL7),DISP=SHR                    C090MIG3
//*                                                                     RAINCODE
//********************************************************************  04RJ0193
//* BACKUP P19.COMMXXXX.MFCW TO P12.PWMD0$01.WFCWBU(+1)                 04RJ0193
//********************************************************************  04RJ0193
//*SCUPBAL  EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P19.COMMXXXX.MFCW,DISP=(OLD,DELETE,KEEP)            RAINCODE
//*SYSUT2   DD  DSN=P12.PWMD0$01.MFCWBU(+1),DISP=(,CATLG,DELETE),       RAINCODE
//SCUPBAL  EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SORTIN   DD  DSN=P19.COMMXXXX.MFCW,DISP=(OLD,DELETE,KEEP)             RAINCODE
//SORTOUT   DD  DSN=P12.PWMD0$01.MFCWBU(+1),DISP=(,CATLG,DELETE),       RAINCODE
//             SPACE=(TRK,(1000,50),RLSE),                              04RJ0193
//             DCB=(LRECL=300,DSORG=PS,RECFM=FB)                        04RJ0193
//SYSPRINT DD  SYSOUT=*                                                 04RJ0193
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
     SORT FIELDS=COPY                                                   RAINCODE
/*                                                                      RAINCODE
//*                                                                     04RJ0193
//********************************************************************  04RJ0193
//* RECREATE EMPTY GEN 1 AFTER .MFCW CLEANED UP BY PREV DISP PARAMTER   04RJ0193
//********************************************************************  04RJ0193
//*SCUPMPTY EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P19.COMMXXXX.MFCW.G0001V00,DISP=(,CATLG,DELETE),    RAINCODE
//SCUPMPTY EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT  DD  DSN=P19.COMMXXXX.MFCW.G0001V00,DISP=(,CATLG,DELETE),     RAINCODE
//             SPACE=(TRK,(1,1),RLSE),                                  04RJ0193
//             DCB=(LRECL=300,DSORG=PS,RECFM=FB)                        04RJ0193
//SYSPRINT DD  SYSOUT=*                                                 04RJ0193
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                     04RJ0193
//**********************************************************************MJ070741
//* THE STEP VSAMSTEP DELETE AND DEFINES THE GARB FILE WHICH WILL BE    MJ070741
//* USED FOR IDENTIFYING JHFN AND NON-JHFN AGENCIES.                    MJ070741
//* GARB FILE HAS BEEN REPLACED WITH CVS1.Y2K WEF 06-APR-2013           PM122708
//**********************************************************************MJ070741
//VSAMSTEP EXEC PGM=IDCAMS,REGION=128K                                  MJ070741
//SYSPRINT DD  SYSOUT=*                                                 MJ070741
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0041),DISP=SHR                  MJ070741
//**********************************************************************MJ070741
//* THE STEP REPRO1 COPIES THE GARB FLAT FILE TO THE VSAM FILE TO BE    MJ070741
//* USED FOR IDENTIFYING JHFN AND NON-JHFN AGENCIES.                    MJ070741
//* GARB FILE HAS BEEN REPLACED WITH CVS1.Y2K WEF 06-APR-2013           PM122708
//**********************************************************************MJ070741
//REPRO1   EXEC PGM=IDCAMS,REGION=128K                                  MJ070741
//SYSPRINT DD SYSOUT=*                                                  MJ070741
//*INDD     DD DSN=DE1.DGAPR$07.GARB(0),DISP=SHR                        PM122708
//INDD     DD DSN=IS1.UCVSU$01.CVS1.Y2K(0),DISP=SHR                     PM122708
//*OUTDD    DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//OUTDD    DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM122708
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VCOMDRX5),DISP=SHR                  C090MIG1
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VCOMDRX5),DISP=SHR                    C090MIG1
//**********************************************************************MJ070741
//* THE STEP RCGEN1 WILL FORCE AN ABEND IF THE ABOVE REPRO1 STEP IS     MJ070741
//* NOT SUCCESSFUL.                                                     MJ070741
//**********************************************************************MJ070741
//RCGEN1  EXEC PGM=RCGEN,COND=(0,EQ,REPRO1),PARM='U999'                 MJ070741
//**********************************************************************MJ070741
//*                                                                     MJ040193
//********************************************************************* MJ040193
//* CONVERT THE MFC WEALTH FILE TO THE FLAT FILE FOR INPUT TO           MJ040193
//* COMMISSION MAINLINE                                                 MJ040193
//*                                                                     MJ040193
//* NOTE: IN THE STEP VALMFCW THE GARB FILE HAS BEEN ADDED. THIS FILE   MJ070741
//*       WILL BE USED TO IDENTIFY JHFN/NON JFHN AGENCIES. THE          MJ070741
//*       COMMISSION RATES ARE DIFFERENT FOR JHFN AND NON JHFN AGENCIES.MJ070741
//********************************************************************* MJ040193
//*VALMFCW  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=240         DK74252 
//*STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                          DK74252 
//*         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                          DK74252 
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          DK74252 
//*         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          DK74252 
//*INPUT    DD  DSN=P12.PWMD0$01.MFC.WLTHLCS(+1),DISP=SHR               DK74252 
//*INPUT    DD  DSN=P12.PPXD0$01.MFC.WLTHLCS(0),DISP=SHR                DK74252 
//*EXGFILE  DD  DSN=VISS2.PWMD0$01.NSCC.EXCHNG,DISP=SHR                 DK74252 
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         DK74252 
//*CVS1FILE DD  DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                    DK74252 
//*OUTPUT   DD  DSN=P12.PWMD0$01.MFC.WLTHCONV(+1),                      DK74252 
//*             DISP=(,CATLG,DELETE),                                   DK74252 
//*             SPACE=(TRK,(900,300),RLSE)                              DK74252 
//*ERROR    DD  DSN=P12.PWMD0$01.MFC.WLTHERR(+1),                       DK74252 
//*            DISP=(,CATLG,CATLG),                                     DK74252 
//*            SPACE=(TRK,(900,300),RLSE)                               DK74252 
//*OUTERROR DD  DSN=P12.PWMD0$01.MFC.WLTH.ERR.DATA(+1),                 DK74252 
//*             DISP=(,CATLG,DELETE),                                   DK74252 
//*             SPACE=(TRK,(900,300),RLSE)                              DK74252 
//*REPORT   DD  DSN=P12.PWMD0$01.MFC.RECONRPT(+1),                      DK74252 
//*             DISP=(,CATLG,DELETE),                                   DK74252 
//*             SPACE=(TRK,(900,300),RLSE)                              DK74252 
//*RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR           DK74252 
//*SYSOUT   DD  SYSOUT=*                                                DK74252 
//*SYSTSPRT DD  SYSOUT=*                                                DK74252 
//*SYSUDUMP DD  SYSOUT=D                                                DK74252 
//*SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0006),DISP=SHR                 DK74252 
//*                                                                     DK74252 
//**DSN SYSTEM(DB21) RETRY(0) TEST(0)                                   DK74252 
//**RUN PROGRAM(PWMFCWLT) PLAN(PWMFCWLT)                                DK74252 
//**END                                                                 DK74252 
//*                                                                     DK74252 
//********************************************************************* MJ070741
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP VALMFCW  IS GREATER   MJ070741
//* THAN 8. IF THE GARB FILE IS NOT PROPER, IT WILL PUT A RETURN CODE   MJ070741
//* OF 12.                                                              MJ070741
//********************************************************************* MJ070741
//*                                                                     DK74252 
//*RCGENC1 EXEC PGM=RCGEN,COND=(8,GE,VALMFCW),PARM='U999'               DK74252 
//*                                                                     DK74252 
//*---------------------------------------------------------------------MJ070741
//*VERIFY  STEP FOR THE VSAM CLUSTERS - GARB                            MJ070741
//*---------------------------------------------------------------------MJ070741
//VERWR002 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        MJ070741
//SYSPRINT DD SYSOUT=*                                                  MJ070741
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(GARBVRFY),DISP=SHR                   MJ070741
//*                                                                     MJ070741
//*---------------------------------------------------------------------MJ070741
//**********************************************************************        
//* COMMENT OUT WD08D FILE--NO LONGER BEING USED.                       DS000173
//**********************************************************************MJ070741
//********************************************************************* 04JF0373
//* COMBINE THE PROTECTION AND WEALTH ERROR DATA FILE INTO ONE        * 04JF0373
//********************************************************************* 04JF0373
//PWMFCHDR EXEC PGM=PWMFCHDR,DYNAMNBR=20,REGION=4096K,TIME=60           04JF0373
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           04JF0373
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           04JF0373
//INPUT    DD  DSN=P12.PWMD0$01.MFC.PROT.ERR.DATA(+1),DISP=SHR          04JF0373
//         DD  DSN=P12.PWGWMF$1.MFC.PROT.ERR.DATA(0),DISP=SHR           05KM6513
//*        DD  DSN=P12.PWMD0$01.MFC.WLTH.ERR.DATA(+1),DISP=SHR          DK74252 
//OUTPUT   DD  DSN=P12.PWMD0$01.MFC.COMB.ERR.DATA(+1),                  04JF0373
//             DISP=(,CATLG,DELETE),                                    04JF0373
//             SPACE=(TRK,(900,300),RLSE)                               04JF0373
//SYSOUT   DD  SYSOUT=*                                                 04JF0373
//SYSUDUMP DD  SYSOUT=D                                                 04JF0373
//*                                                                             
//*******************************************************************   NJ036579
//* SORT THE TRANSACTION ERROR FILE ON LOB, POLICY NUMBER ORDER     *   NJ036579
//*******************************************************************   NJ036579
//SORTCP EXEC PGM=SORT,REGION=4096K                                     NJ036579
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                NJ036579
//SORTIN   DD  DSN=P12.PWMD0$01.MFC.PROTERR(+1),DISP=SHR                NJ036579
//         DD  DSN=P12.PWGWMF$1.MFC.PROTERR(0),DISP=SHR                 NJ036579
//*        DD  DSN=P12.PWMD0$01.MFC.WLTHERR(+1),DISP=SHR                DK74252 
//SORTOUT  DD  DSN=P12.PWMD0$01.MFC.ERRSRT.T,                           NJ036579
//             DISP=(,CATLG,DELETE),                                    NJ036579
//             SPACE=(TRK,(4000,1000),RLSE)                             NJ036579
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       NJ036579
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       NJ036579
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       NJ036579
//SYSOUT   DD  SYSOUT=*                                                 NJ036579
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0038),DISP=SHR                  NJ036579
//********************************************************************* MJ040193
//* CREATE THE ERROR REPORT FROM THE TRANSACTION ERROR FILE FOR         MJ040193
//* PROTECTION AND WEALTH.                                              MJ040193
//********************************************************************* MJ040193
//ERRRPT   EXEC PGM=PWMFERPT,REGION=4096K                               MJ040193
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MJ040193
//*ERRDD    DD  DSN=P12.PWMD0$01.MFC.PROTERR(+1),DISP=SHR               MJ040193
//*         DD  DSN=P12.PWGWMF$1.MFC.PROTERR,DISP=SHR                   05KM6513
//*         DD  DSN=P12.PWMD0$01.MFC.WLTHERR(+1),DISP=SHR               DK74252 
//ERRDD    DD  DSN=P12.PWMD0$01.MFC.ERRSRT.T,DISP=SHR                   NJ036579
//REPDD    DD  DSN=P12.PWMD0$01.MFC.ERRRPT(+1),                         MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(CYL,(1,5),RLSE)                                   MJ040193
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//SYSUDUMP DD  SYSOUT=D                                                 MJ040193
//*                                                                             
//********************************************************************* AK018830
//********************************************************************* AK018830
//ERRRPT1  EXEC PGM=PWMFWSER,REGION=4096K                               AK018830
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AK018830
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AK018830
//ERRDD    DD  DSN=P12.PWMD0$01.MFCMNY.WSLERR(+1),DISP=SHR              AK018830
//*        DD  DSN=P12.PWMD0$01.MFCUSA.WSLERR(+1),DISP=SHR              SD042285
//*         DD  DSN=P12.PWMD0$01.MFCMNY.MGWSLERR(+1),DISP=SHR           NOVE1525
//*         DD  DSN=P12.PWMD0$01.MFCUSA.MGWSLERR(+1),DISP=SHR           NOVE1525 
//         DD  DSN=P12.PWMD0$01.MFC.WSALEERR(+1),DISP=SHR               AK018830
//         DD  DSN=P12.PWGWMF$1.MFC.WSALERR(0),DISP=SHR                 AK018830
//REPDD    DD  DSN=P12.PWMD0$01.MFC.WSALE.ERRRPT(+1),                   AK018830
//             DISP=(,CATLG,DELETE),                                    AK018830
//             SPACE=(CYL,(1,5),RLSE)                                   AK018830
//SYSOUT   DD  SYSOUT=*                                                 AK018830
//SYSUDUMP DD  SYSOUT=D                                                 AK018830
//*                                                                             
//********************************************************************* MJ040193
//* FTP STEP TO PUT THE FILE P12.PWMD0$01.MFC.COMB.ERR.DATA(+1) DOWN  * 04JF0373
//* DOWN TO THE FELIX/COMM SERVER                                     * 04JF0373
//********************************************************************* 04JF0373
//*FTPPUT   EXEC PGM=FTP,REGION=2048K,PARM='FELIX  (EXIT'               P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P12.PWMD0$01.MFCP.NETRC,DISP=SHR                    P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMD0010),DISP=SHR                 P#340710
//FTPPUT   EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMD0010)                             P#340710
//*                                                                     04JF0373
//*RCGENF1 EXEC PGM=RCGEN,COND=(0,EQ,FTPPUT),PARM='U999'                P#340710
//RCGENF1 EXEC PGM=RCGEN,COND=(0,EQ,FTPPUT.MFTPROD),PARM='U999'         P#340710
//*                                                                     SD052905
//********************************************************************* SD052905
//********************************************************************* 05AK5059
//* CONVERT THE VALID MFC RECORD FILES TO THE COMA DELIMITED FILE       05AK5059
//********************************************************************* 05AK5059
//CONVDLM  EXEC PGM=PWMFCDLM,DYNAMNBR=20,REGION=4096K,TIME=60           05AK5059
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AK5059
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AK5059
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05AK5059
//INMFC    DD  DSN=P12.PWMD0$01.MFC.PROTCONV(+1),DISP=SHR               05AK5059
//         DD  DSN=P12.PWGWMF$1.MFC.PROTCONV(0),DISP=SHR                05AK5059
//*        DD  DSN=P12.PWMD0$01.MFC.WLTHCONV(+1),DISP=SHR               DK74252 
//         DD  DSN=P12.PPXD0$02.MFCUPLD.CONVDATA(0),DISP=SHR            SD052905
//OUTDELM  DD  DSN=P12.PWMD0$01.MFC.PROTCONV.DELM(+1),                  05AK5059
//             DISP=(,CATLG,DELETE),                                    05AK5059
//             SPACE=(TRK,(200,200),RLSE)                               05AK5059
//SYSUDUMP DD  SYSOUT=*                                                 05AK5059
//SYSOUT   DD  SYSOUT=*                                                 05AK5059
//*                                                                     05AK5059
//********************************************************************* 05AK5059
//* FTP STEP TO PUT THE FILE P12.PWMD0$01.MFC.PROTCONV.DELM(+1) DOWN  * 05AK5059
//* DOWN TO THE FELIX/COMM SERVER                                     * 05AK5059
//********************************************************************* 05AK5059
//*FTPPUT1  EXEC PGM=FTP,REGION=2048K,PARM='FELIX  (EXIT'               P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P12.PWMD0$01.MFCP.NETRC,DISP=SHR                    P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMD0015),DISP=SHR                 P#340710
//FTPPUT1  EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMD0015)                             P#340710
//*                                                                     SD052905
//*RCGENF2 EXEC PGM=RCGEN,COND=(0,EQ,FTPPUT1),PARM='U999'               P#340710
//RCGENF2 EXEC PGM=RCGEN,COND=(0,EQ,FTPPUT1.MFTPROD),PARM='U999'        P#340710
//*                                                                     SD052905
//********************************************************************* MN037716
//PWMFCGA3 EXEC PGM=PWMFGAP3,DYNAMNBR=20,REGION=4096K                   MN037716
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MN037716
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MN037716
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MN037716
//INPUT    DD  DSN=DE1.DGAPC$03.CCSG.Y2K(0),DISP=SHR                    MN037716
//OUTPUT   DD  DSN=P12.PWMD0$01.CCSG.SALKP.T,                           MN037716
//             DISP=(,CATLG,DELETE),                                    MN037716
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE)                      MN037716
//SYSUDUMP DD  SYSOUT=*                                                 MN037716
//SYSOUT   DD  SYSOUT=*                                                 MN037716
//*                                                                     MN037716
//*                                                                     MN037716
//*******************************************************************   MN037716
//* SORT THE EXTRACTED SALV FILE ON FIRST 34 BYTE                   *   MN037716
//*******************************************************************   MN037716
//PWMDSRT2 EXEC PGM=SORT,REGION=640K                                    MN037716
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                MN037716
//SYSPRINT DD  SYSOUT=*                                                 MN037716
//SYSOUT   DD  SYSOUT=*                                                 MN037716
//SORTIN   DD  DSN=P12.PWMD0$01.CCSG.SALKP.T,DISP=SHR                   MN037716
//SORTOUT  DD  DSN=P12.PWMD0$01.CCSG.SALKP.SRT.T,                       MN037716
//             DISP=(,CATLG,DELETE),                                    MN037716
//             SPACE=(CYL,(15,15),RLSE)                                 MN037716
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MN037716
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0030),DISP=SHR                  MN037716
//*                                                                     MN037716
//* CREATE THE ERROR REPORT FOR JHFN WHOLESALE FEED.                    AK018830
//DEFSALV2 EXEC PGM=IDCAMS,REGION=2048K                                 MN037716
//SYSPRINT DD SYSOUT=*                                                  MN037716
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PWMD0031),DISP=SHR                      MN037716
//*                                                                     MN037716
//DEFAIXG2 EXEC PGM=IDCAMS,REGION=2048K                                 MN037716
//SYSPRINT DD SYSOUT=*                                                  MN037716
//*SYSIN DD DSN=SYS2.COMM.CTCLIB(PWMD0033),DISP=SHR                     MN037716
//SYSIN   DD   *                                                                
   DEFINE ALTERNATEINDEX(NAME(VISS2.PWMD0$01.SALV.AGLKP.AIX)      -             
    RELATE(VISS2.PWMD0$01.SALV.AGLKP)                     -                     
    KEY(9 9)                                              -                     
    RECORDSIZE(34012 34012)                               -                     
    SHAREOPTIONS(2 3)                                     -                     
    FREESPACE(0 0)                                        -                     
    NONUNIQUEKEY                                          -                     
    UPGRADE)                                              -                     
//*                                                                     MN037716
//* MOVED REPRO AFTER AIX CREATION TO LOAD THE DATA PROPERLY            RAINCODE
//*                                                                     RAINCODE
//REPROG2  EXEC PGM=IDCAMS,REGION=2048K                                 MN037716
//SYSPRINT DD SYSOUT=*                                                  MN037716
//INDD     DD DSN=P12.PWMD0$01.CCSG.SALKP.SRT.T,DISP=SHR                MN037716
//OUTDD    DD DSN=VISS2.PWMD0$01.SALV.AGLKP,DISP=SHR                    MN037716
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0032),DISP=SHR                   MN037716
//*                                                                     MN037716
//*BININXG2 EXEC PGM=IDCAMS,REGION=2048K                                MN037716
//*SYSPRINT DD SYSOUT=*                                                 MN037716
//*IDCUT1   DD DUMMY                                                    MN037716
//*IDCUT2   DD DUMMY                                                    MN037716
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0034),DISP=SHR                  MN037716
//*                                                                     MN037716
//*PATHG2   EXEC PGM=IDCAMS,REGION=2048K                                MN037716
//*SYSPRINT DD SYSOUT=*                                                 MN037716
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0035),DISP=SHR                  MN037716
//*                                                                     MN037716
//********************************************************************* MJ040193
//* CRAETE THE COMMISSION RECORD FROM THE PROTECTION AND THE WEALTH     MJ040193
//* FILE.                                                               MJ040193
//********************************************************************* MJ040193
//EXMFCCM  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=240          MN054657
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           MJ040193
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MJ040193
//INMFC    DD  DSN=P12.PWMD0$01.MFC.PROTCONV(+1),DISP=SHR               MJ040193
//         DD  DSN=P12.PWGWMF$1.MFC.PROTCONV(0),DISP=SHR                05KM6513
//         DD  DSN=P12.PWMMGL$1.GLTC.CONV,DISP=SHR                      06AK0365
//*        DD  DSN=P12.PWMD0$01.MFC.WLTHCONV(+1),DISP=SHR               DK74252 
//         DD  DSN=P12.PPXD0$02.MFCUPLD.CONVDATA(0),DISP=SHR            SD052905
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                    CQ045940
//OUTCOMM  DD  DSN=P12.PWMD0$01.MFCCOMM(+1),LABEL=(,SUL),               MJ040193
//             DISP=(,CATLG,DELETE),SPACE=(TRK,(100,30),RLSE)           MJ040193
//ERRVALD  DD  DSN=P12.PWMD0$01.MFC.COMMERR(+1),                        MJ040193
//             DISP=(,CATLG,DELETE),SPACE=(TRK,(100,30),RLSE)           MJ040193
//*                                                                     MJ040193
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            MJ040193
//*                                                                     MJ040193
//*  SALVAGE LOOK UP FILE                                               MN037716
//SALFILE  DD  DSN=VISS2.PWMD0$01.SALV.AGLKP,DISP=SHR                   MN037716
//*SALFILE1 DD  DSN=VISS2.PWMD0$01.SALV.AGLKP.PATH,DISP=SHR             MN037716
//*                                                                     MN037716
//*  MGROUP VSAM FILE                                                   MJ040193
//VSAMGRUP  DD  DSN=VISS2.ISSGROUK,DISP=SHR                             MJ040193
//*                                                                     MJ040193
//*  GAIF  PROFILE                                                      MJ040193
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                    MJ040193
//*                                                                     MJ040193
//*  GARB FILE                                                          PP064937
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM122708
//*    LICENSE FILE                                                     MJ040193
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                              MJ040193
//*                                                                     MJ040193
//*    VSAM CHANNEL-INFO FILE                                           SD060914
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         SD060914
//*                                                                     SD060914
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//SYSTSPRT DD  SYSOUT=*                                                 MJ040193
//SYSUDUMP DD  SYSOUT=D                                                 MJ040193
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0007),DISP=SHR                  MJ040193
//**                                                                    MJ040193
//**DSN SYSTEM(DB21) RETRY(0) TEST(0)                                   MJ040193
//**RUN PROGRAM(PWMFCCM1) PLAN(PWMFCCM1)                                MJ040193
//**END                                                                         
//**                                                                    MJ040193
//********************************************************************  04RJ0193
//*---------------------------------------------------------------------MN037716
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    MN037716
//*---------------------------------------------------------------------MN037716
//VERSAL2  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        MN037716
//SYSPRINT DD SYSOUT=*                                                  MN037716
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0036),DISP=SHR                   MN037716
//*                                                                     05AK5876
//*SCUPPROF EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//SCUPPROF EXEC PGM=SORT,REGION=64K                                     RAINCODE
//*SYSUT1   DD  DSN=P12.PWMD0$01.MFC.PROTCONV(+1),DISP=SHR              RAINCODE
//SORTIN   DD  DSN=P12.PWMD0$01.MFC.PROTCONV(+1),DISP=SHR               RAINCODE
//         DD  DSN=P12.PWGWMF$1.MFC.PROTCONV(0),DISP=SHR                04MJ6513
//         DD  DSN=P12.PWMMGL$1.GLTC.CONV,DISP=SHR                      06AK0365
//*        DD  DSN=P12.PWMD0$01.MFC.WLTHCONV(+1),DISP=SHR               DK74252 
//         DD  DSN=P12.PPXD0$02.MFCUPLD.CONVDATA(0),DISP=SHR            SD052905
//*SYSUT2   DD  DSN=P12.PWMD0$01.MFC.CONV(+1),DISP=(,CATLG,DELETE),     RAINCODE
//SORTOUT   DD  DSN=P12.PWMD0$01.MFC.CONV(+1),DISP=(,CATLG,DELETE),     RAINCODE
//             SPACE=(TRK,(1000,50),RLSE),                              04MJ6513
//             DCB=(LRECL=132,DSORG=PS,RECFM=FB)                        04MJ6513
//SYSPRINT DD  SYSOUT=*                                                 04MJ6513
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                     04MJ6513
//*******************************************************************   MJ040193
//* SORT THE MFC COMMISSION FILE IN AGENCY, AGENT, LOB, POLICY SORT *   MJ040193
//* ORDER.                                                          *   MJ040193
//*******************************************************************   MJ040193
//SORTCP EXEC PGM=SORT,REGION=4096K                                     MJ040193
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                MJ040193
//SORTIN   DD  DSN=P12.PWMD0$01.MFCCOMM(+1),DISP=SHR                    MJ040193
//SORTOUT  DD  DSN=P12.PWMD0$01.MFCCOMR.T,                              MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(TRK,(4000,1000),RLSE),                            MJ040193
//             DCB=(RECFM=FB,LRECL=679,BLKSIZE=27839)                   MJ040193
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       MJ040193
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0008),DISP=SHR                  MJ040193
//*                                                                     MJ040193
//*******************************************************************   MJ040193
//* EZTRIEVE PROGRAM TO CREATE THE MANULIFE COMMISSION RECORD FILE  *   MJ040193
//* THAT ARE PAID. NO PAY 23 AND 07 ARE EXCLUDED ALONG WITH CAOVBKDN*   MJ040193
//* THAT EQUAL = 3 OR 4 OR 6 OR 7                                   *           
//*******************************************************************   MJ040193
//*EZ0100   EXEC PGM=EZTPA00,REGION=0K                                  RAINCODE
//EZ0100   EXEC PGM=SORT,REGION=0K                                      RAINCODE
//*EXTVFM   DD  UNIT=SYSDA,SPACE=(4096,(100,100))                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 MJ040193
//*SYSSNAP  DD  SYSOUT=*                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,1)                                 MJ040193
//*EZTVFM   DD  UNIT=SYSDA,SPACE=(4096,(900,900))                       RAINCODE
//*COMMREC  DD  DSN=P12.PWMD0$01.MFCCOMR.T,DISP=(SHR,DELETE,KEEP)       RAINCODE
//SORTIN   DD  DSN=P12.PWMD0$01.MFCCOMR.T,DISP=(SHR,DELETE,KEEP)        RAINCODE
//DUMMY    DD  DUMMY                                                    MJ040193
//*COMM1REC DD  DSN=P12.PWMD0$01.MFCCOMR(+1),                           RAINCODE
//SORTOUT  DD  DSN=P12.PWMD0$01.MFCCOMR(+1),                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(TRK,(4000,1000),RLSE),                            MJ040193
//             DCB=(RECFM=FB,LRECL=679,BLKSIZE=27839)                   MJ040193
//SYSIN  DD  DSN=SYS2.COMM.CTCLIB(EZTPA001),DISP=SHR                    MJ040193
//*                                                                             
//*******************************************************************   MJ040193
//* WRITE THE COMMISSION REPORT AND THE EXCEL FILE ******************   MJ040193
//* TO ANOTHER COMMISSION FILE  *************************************   MJ040193
//*******************************************************************   MJ040193
//EXCOMRPT EXEC PGM=IKJEFT1B,REGION=4096K                               MJ040193
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           MJ040193
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MJ040193
//INDD     DD  DSN=P12.PWMD0$01.MFCCOMR(+1),                            MJ040193
//             DISP=SHR,                                                MJ040193
//             DCB=(RECFM=FB,LRECL=679,BLKSIZE=27839)                   MJ040193
//OUTFILE  DD  DSN=P12.PWMD0$01.MFCCOMR.REPT(+1),                       MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(CYL,(5,15),RLSE),                                 MJ040193
//             DCB=(MODELDCB,DSORG=PS,RECFM=FBA,LRECL=133)              MJ040193
//EXCELDD  DD  DSN=P12.PWMD0$01.MFCCOMR.EXCLREPT(+1),                   MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(CYL,(5,15),RLSE),                                 MJ040193
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=78)                MJ040193
//*                                                                     MJ040193
//SYSTSPRT DD  SYSOUT=*                                                 MJ040193
//SYSUDUMP DD  SYSOUT=*                                                 MJ040193
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//*                                                                     MJ040193
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0009),DISP=SHR                  MJ040193
//*SYSTSIN  DD  *                                                       MJ040193
//*DSN SYSTEM(DB21) RETRY(0) TEST(0)                                    MJ040193
//*RUN PROGRAM(PWMFCRPT) PLAN(PWMFCRPT)                                 MJ040193
//* END                                                                 MJ040193
//*                                                                             
//*--------------------------------------------------------------*              
//*SUMMREPT EXEC PGM=PWMFCWL2,REGION=512K                               DK74252 
//*STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          DK74252 
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        DK74252 
//*INPUT    DD  DSN=P12.PWMD0$01.MFC.WLTHLCS(+1),DISP=SHR               DK74252 
//*INPUT    DD  DSN=P12.PPXD0$01.MFC.WLTHLCS(0),DISP=SHR                DK74252 
//*SUMMRPT  DD  DSN=P12.PWMD0$01.MFC.WLTHSUMM(+1),                      DK74252 
//*             DISP=(,CATLG,DELETE),                                   DK74252 
//*             SPACE=(TRK,(650,2),RLSE),                               DK74252 
//*             DCB=(MODELDCB)                                          DK74252 
//*SYSOUT   DD  SYSOUT=*                                                DK74252 
//*SYSABOUT DD  SYSOUT=D                                                DK74252 
//*SYSDBOUT DD  SYSOUT=D                                                DK74252 
//*SYSUDUMP DD  SYSOUT=D                                                DK74252 
//*                                                                     SD036532
//********************************************************************* SD036532
//*  GENERATE RAW SUMMERY REPORT FOR AGENCY POLICIES.                   SD036532
//********************************************************************* SD036532
//AGYREPT  EXEC PGM=PWAGYRPT,REGION=512K                                SD036532
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD036532
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD036532
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SD036532
//INPUT    DD  DSN=P12.PWMD0$01.MFCMNY.PROT(+1),DISP=SHR                SD036532
//*        DD  DSN=P12.PWMD0$01.MFCUSA.PROT(+1),DISP=SHR        AGENCY  SD042285
//*         DD  DSN=P12.PWMD0$01.MFCMNY.MGRPROT(+1),DISP=SHR            NOVE1525
//*         DD  DSN=P12.PWMD0$01.MFCUSA.MGRPROT(+1),DISP=SHR            NOVE1525
//SUMMRPT  DD  DSN=P12.PWMD0$01.MFC.AGENCY.SUMMREPT(+1),                SD036532
//             DISP=(,CATLG,DELETE),                                    SD036532
//             SPACE=(CYL,(5,5),RLSE)                                   SD036532
//SYSOUT   DD  SYSOUT=*                                                 SD036532
//SYSABOUT DD  SYSOUT=D                                                 SD036532
//SYSDBOUT DD  SYSOUT=D                                                 SD036532
//SYSUDUMP DD  SYSOUT=D                                                 SD036532
//*                                                                     SD036532
//********************************************************************* 05KM6513
//*  DELETE ALL GENERATIONS OF FILES COMING FROM PWGWMF$1               05KM6513
//********************************************************************* 05KM6513
//SCRTCH1  EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE,SCUPPROF)             05KM6513
//SYSPRINT DD  SYSOUT=*                                                 05KM6513
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMDVUL8),DISP=SHR                  05KM6513
//********************************************************************* 05KM6513
//*  CREATE EMPTY GENERATION OF THE FILES COMING FROM PWGWMF$1          05KM6513
//********************************************************************* 05KM6513
//**********************C090-MIGRATION******************************************
//*PVULF1   EXEC  PGM=SCUP,REGION=512K,                                 05KM6513
//*         PARM='SELECT',COND=(0,NE,SCRTCH1)                           05KM6513
//*SYSUT1   DD  DUMMY                                                   05KM6513
//*SYSUT2   DD  DSN=P12.PWGWMF$1.MFC.PROTCONV.G0001V00,                 05KM6513
//PVULF1   EXEC  PGM=SORT,REGION=512K,                                          
//         COND=(0,NE,SCRTCH1)                                                  
//SORTIN   DD  DUMMY                                                            
//SORTOUT   DD  DSN=P12.PWGWMF$1.MFC.PROTCONV.G0001V00,                         
//**********************C090-MIGRATION*****************************             
//             UNIT=SYSDA,                                              05KM6513
//             DISP=(,CATLG,DELETE),                                    05KM6513
//             SPACE=(TRK,(1,1),RLSE),                                  05KM6513
//             DCB=(MODELDCB,RECFM=FB,LRECL=132,DSORG=PS)               05KM6513
//**********************C090-MIGRATION*****************************             
//SYSIN    DD  *                                                                
     SORT FIELDS=COPY                                                           
/*                                                                              
//**********************C090-MIGRATION*****************************             
//SYSPRINT DD  SYSOUT=*                                                 05KM6513
//********************************************************************* 05KM6513
//*PVULF2   EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE,SCRTCH1)                           RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGWMF$1.MFC.PROTERR.G0001V00,                  RAINCODE
//PVULF2   EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//          COND=(0,NE,SCRTCH1)                                         RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT   DD  DSN=P12.PWGWMF$1.MFC.PROTERR.G0001V00,                  RAINCODE
//             UNIT=SYSDA,                                              05KM6513
//             DISP=(,CATLG,DELETE),                                    05KM6513
//             SPACE=(TRK,(1,1),RLSE),                                  05KM6513
//             DCB=(MODELDCB,RECFM=FB,LRECL=160,DSORG=PS)               MN036579
//SYSPRINT DD  SYSOUT=*                                                 05KM6513
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//**********************************************************************05KM6513
//*PVULF3   EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE,SCRTCH1)                           RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGWMF$1.MFC.PROT.ERR.DATA.G0001V00,            RAINCODE
//PVULF3   EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//         COND=(0,NE,SCRTCH1)                                          RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT   DD  DSN=P12.PWGWMF$1.MFC.PROT.ERR.DATA.G0001V00,            RAINCODE
//             UNIT=SYSDA,                                              05KM6513
//             DISP=(,CATLG,DELETE),                                    05KM6513
//             SPACE=(TRK,(1,1),RLSE),                                  05KM6513
//*            DCB=(MODELDCB,RECFM=FB,LRECL=187,DSORG=PS)               AS218449
//             DCB=(MODELDCB,RECFM=FB,LRECL=200,DSORG=PS)               AS218449
//SYSPRINT DD  SYSOUT=*                                                 05KM6513
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//********************************************************************* AK018830
//*WSALE1   EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE,SCRTCH1)                           RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGWMF$1.MFC.WSALERR.G0001V00,                  RAINCODE
//WSALE1   EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//         COND=(0,NE,SCRTCH1)                                          RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT   DD  DSN=P12.PWGWMF$1.MFC.WSALERR.G0001V00,                  RAINCODE
//             UNIT=SYSDA,                                              AK018830
//             DISP=(,CATLG,DELETE),                                    AK018830
//             SPACE=(TRK,(1,1),RLSE),                                  AK018830
//             DCB=(MODELDCB,RECFM=FB,LRECL=160,DSORG=PS)               MN036579
//SYSPRINT DD  SYSOUT=*                                                 AK018830
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//**********************************************************************AK018830
//********************************************************************* 06AK0365
//*  DELETE ALL GENERATIONS OF GLTC FILE COMING FROM PWMMGL$1           06AK0365
//********************************************************************* 06AK0365
//SCRTGL1  EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE,SCUPPROF)             06AK0365
//SYSPRINT DD  SYSOUT=*                                                 06AK0365
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMDGLT1),DISP=SHR                  06AK0365
//********************************************************************* 06AK0365
//*  CREATE EMPTY GENERATION OF THE GLTC FILES COMING FROM PWMMGL$1     06AK0365
//********************************************************************* 06AK0365
//*SCUPGLT  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE,SCRTGL1)                           RAINCODE
//SCUPGLT  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//               COND=(0,NE,SCRTGL1)                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWMMGL$1.GLTC.CONV.G0001V00,                    RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT   DD  DSN=P12.PWMMGL$1.GLTC.CONV.G0001V00,                    RAINCODE
//             UNIT=SYSDA,                                              06AK0365
//             DISP=(,CATLG,DELETE),                                    06AK0365
//             SPACE=(TRK,(1,1),RLSE),                                  06AK0365
//             DCB=(MODELDCB,RECFM=FB,LRECL=132,DSORG=PS)               06AK0365
//SYSPRINT DD  SYSOUT=*                                                 06AK0365
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//**********************************************************************05KM6513
//*---------------------------------------------------------------------SD056601
//* ADD STEP TO DELETE TEMPORARY FILES                                  SD056601
//*---------------------------------------------------------------------SD056601
//CLEAN1   EXEC PGM=IDCAMS,REGION=2048K                                 SD056601
//SYSPRINT DD   SYSOUT=*                                                SD056601
//SYSIN    DD   DSN=SYS2.COMM.CTCLIB(PWMDVUL9),DISP=SHR                 SD056601
//*                                                                     SD056601
//**********************************************************************MJ040193
//*              INFOPAC STEP                                          *MJ040193
//* RIS1L804    MFC COMMISSION REPORT                                  *MJ040193
//*                                                                    *MJ040193
//* RIS1L805    MFC VALIDATION ERROR REPORT                            *MJ040193
//*                                                                    *MJ040193
//* RIS1L806    MFC COMMISSION MAINLINE ERROR REPORT                   *MJ040193
//*                                                                    *04JF0373
//* RIS1L807    MFC VALIDITY ERROR REPORT FROM ADJUSTMENTS             *04JF0373
//*                                                                    *04JF0373
//* RIS1L806    MFC TRANSACTION ADJUSTMENT REPORT                      *04JF0373
//**********************************************************************MJ040193
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWMDIP01',      MJ040193
//         PFIX1='VDEB2.PWMD0$01',RUN='PWMDCD01',SYSOUT='*',            MJ040193
//         PFIX2='P12.PWMD0$01'                                         MJ040193
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWMD0$01),FREE=CLOSE                   MJ040193
//INFOPAC.RIS1L804 DD  DSN=P12.PWMD0$01.MFCCOMR.REPT(+1),DISP=SHR       MJ040193
//INFOPAC.RIS1L805 DD  DSN=P12.PWMD0$01.MFC.ERRRPT(+1),DISP=SHR         MJ040193
//INFOPAC.RIS1L806 DD  DSN=P12.PWMD0$01.MFC.COMMERR(+1),DISP=SHR        MJ040193
//*INFOPAC.RIS1L849 DD  DSN=P12.PWMD0$01.MFC.RECONRPT(+1),DISP=SHR      DK74252 
//INFOPAC.RIS1L749 DD  DSN=P12.PPXD0$02.MFCUPLD.ERROR(0),DISP=SHR       SD052905
//INFOPAC.RIS1L750 DD  DSN=P12.PPXD0$02.MFCUPLD.TRANRPT(0),DISP=SHR     SD052905
//*NFOPAC.RIS1L850 DD  DSN=P12.PWMD0$01.MFC.RECONERR(+1),DISP=SHR       04LA6377
//*INFOPAC.RIS1L915 DD  DSN=P12.PWMD0$01.MFC.WLTHSUMM(+1),DISP=SHR      DK74252 
//INFOPAC.RIS1L983 DD  DSN=P12.PWMD0$01.SEQDEL.REPORT(+1),DISP=SHR      SD032415
//INFOPAC.RIS1L993 DD DSN=P12.PWMD0$01.MFC.AGENCY.SUMMREPT(+1),DISP=SHR SD036532
//INFOPAC.RIS1L996 DD  DSN=P12.PWMD0$01.MFC.LIFEREPT(+1),DISP=SHR       SD036582
//INFOPAC.RIS1L995 DD  DSN=P12.PPXD0$02.MFCUPLD.RECONRPT(0),DISP=SHR    SD052905
//INFOPAC.RIS1L994 DD  DSN=P12.PWMD0$01.MFC.WSALE.ERRRPT(+1),DISP=SHR   MV036712
//*                                                                     MJ040193
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMD0$01.MFCCOMR.REPT(+1),                           P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//**********************************************************************        
//**********************************************************************P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMD0$01.MFC.ERRRPT(+1),                             P#454138
//       INFRM=FRM3                                                     P#454138
//*                                                                     P#454138
//RCGENIP2 EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//***********************************************************************       
//**********************************************************************P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMD0$01.MFC.COMMERR(+1),                            P#454138
//       INFRM=FRM4                                                     P#454138
//*                                                                     P#454138
//RCGENIP3 EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//***********************************************************************       
//**********************************************************************P#454138
//**CAVW04  EXEC CADELIV,IGEN=SHR,                                      DK74252 
//**       INDSN=P12.PWMD0$01.MFC.RECONRPT(+1),                         DK74252 
//**       INFRM=FRM5                                                   DK74252 
//**                                                                    DK74252 
//**RCGENIP4 EXEC PGM=RCGEN,COND=(0,EQ,CAVW04.PSTEP01),PARM='U999'      DK74252 
//**                                                                    DK74252 
//**********************************************************************        
//**********************************************************************DK74252 
//**CAVW05  EXEC CADELIV,IGEN=SHR,                                      DK74252 
//**       INDSN=P12.PWMD0$01.MFC.WLTHSUMM(+1),                         DK74252 
//**       INFRM=FRM6                                                   DK74252 
//**                                                                    DK74252 
//*RCGENIP5 EXEC PGM=RCGEN,COND=(0,EQ,CAVW05.PSTEP01),PARM='U999'       DK74252 
//*                                                                     DK74252 
//**********************************************************************        
//**********************************************************************P#454138
//CAVW06  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMD0$01.SEQDEL.REPORT(+1),                          P#454138
//       INFRM=FRM8                                                     P#454138
//*                                                                     P#454138
//RCGENIP6 EXEC PGM=RCGEN,COND=(0,EQ,CAVW06.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//**********************************************************************        
//**********************************************************************P#454138
//CAVW07  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMD0$01.MFC.AGENCY.SUMMREPT(+1),                    P#454138
//       INFRM=FRMC                                                     P#454138
//*                                                                     P#454138
//RCGENIP7 EXEC PGM=RCGEN,COND=(0,EQ,CAVW07.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//**********************************************************************        
//**********************************************************************P#454138
//CAVW08  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMD0$01.MFC.LIFEREPT(+1),                           P#454138
//       INFRM=FRMA                                                     P#454138
//*                                                                     P#454138
//RCGENIP8 EXEC PGM=RCGEN,COND=(0,EQ,CAVW08.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//**********************************************************************        
//**********************************************************************P#454138
//CAVW09  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMD0$01.MFC.WSALE.ERRRPT(+1),                       P#454138
//       INFRM=FRM9                                                     P#454138
//*                                                                     P#454138
//RCGENIP9 EXEC PGM=RCGEN,COND=(0,EQ,CAVW09.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW010 EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PPXD0$02.MFCUPLD.ERROR(0),                           P#454138
//       INFRM=FRMD                                                     P#454138
//*                                                                     P#454138
//RCGENI10 EXEC PGM=RCGEN,COND=(0,EQ,CAVW010.PSTEP01),PARM='U999'       P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW011 EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PPXD0$02.MFCUPLD.TRANRPT(0),                         P#454138
//       INFRM=FRME                                                     P#454138
//*                                                                     P#454138
//RCGENI11 EXEC PGM=RCGEN,COND=(0,EQ,CAVW010.PSTEP01),PARM='U999'       P#454138
//**                                                                    P#454138
//**********************************************************************P#454138
//CAVW012 EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PPXD0$02.MFCUPLD.RECONRPT(0),                        P#454138
//       INFRM=FRMF                                                     P#454138
//*                                                                     P#454138
//RCGENI12 EXEC PGM=RCGEN,COND=(0,EQ,CAVW012.PSTEP01),PARM='U999'       P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//**********************************************************************P#454138
//**********************************************************************        
//** RIS1O369    MGROUP TABLE/SPREADSHEET ERROR REPORT                 *AS261238
//** MGROUP TABLE/SPREADSHEET ERROR REPORT WILL BE LOADED TO INFOPAC   *AS261238
//* ONLY IF THERE ARE DATA IN THE ERROR REPORT.                        *P#454138
//**********************************************************************P#454138
// IF (EMTCHK01.RC = 0) THEN                                            P#454138
//IPAC02   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWMDIP01',      P#454138
//         PFIX1='VDEB2.PWMD0$01',RUN='PWMDCD01',SYSOUT='*',            P#454138
//         PFIX2='P12.PWMD0$01'                                         P#454138
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWMD0$01),FREE=CLOSE                   P#454138
//INFOPAC.RIS1O369 DD  DSN=P12.PWMD0$01.MFC.MGRPERR(+1),DISP=SHR        P#454138
//**********************************************************************P#454138
//CAVW10  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMD0$01.MFC.MGRPERR(+1),                            P#454138
//       INFRM=FRMB                                                     P#454138
//*                                                                     P#454138
//RCGENI10 EXEC PGM=RCGEN,COND=(0,EQ,CAVW10.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
// ENDIF                                                                        
//**********************************************************                     
