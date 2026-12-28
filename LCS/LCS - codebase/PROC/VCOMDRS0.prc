//**********************************************************************00010007
//*                                                                    *00020007
//*  PROC:  VCOMDRS0                                                   *00030010
//*                                                                    *00040007
//*  PRODUCTION JOB: VCOMDR$1                                          *00050013
//*                                                                    *00060007
//*  APPLICATION: DISPERSION FOR:  VEP                                 *96ND0315
//*                                V-COLI                              *96ND0315
//*                                U-COLI                              *96ND0315
//*                                ULI-BOLI                            *01OF0738
//*                                MEVL                                *96ND0315
//*                                CAREER UEP                          *96ND0315
//*                                VUL, VUL2                           *98DL0838
//*                                MGROUP UEP                          *96DW0317
//*                                MUL                                  97DL1277
//*                                                                    *00080007
//*  WHEN RUN:  DAILY                                                  *00090007
//*                                                                    *00100007
//*  PROJECT LEADER: ROSS VROOM                                        *102RPJ94
//*                                                                    *00120007
//*  FUNCTION:  1) VALIDATE & CONVERT FILES RECEIVED FROM THE DATALIFE *96ND0315
//*                VEP FEED INTO MASTER RECORDS.                       *102RPJ94
//*             2) BACKS UP THE INPUT FILES.                           *00150207
//*             3) BACKS UP THE OUTPUT FILES.                          *00150307
//*             4) PERFORMS ABOVE 3 FUNCTIONS FOR TRIMARK VARIABLE     *102RPJ94
//*                COLI RECORDS                                        *102RPJ94
//*             5) PERFORMS ABOVE 3 FUNCTIONS FOR TRIMARK ULI          *96DL0316
//*                COLI RECORDS                                        *96DL0316
//*             6) PERFORMS ABOVE 3 FUNCTIONS FOR TRIMARK MEVL RECORDS *95DL1152
//*             7) PERFORMS ABOVE 3 FUNCTIONS FOR DATALIFE UEP RECORDS *96ND0315
//*             8) PERFORMS ABOVE 3 FUNCTIONS FOR TRIMARK VUL RECORDS  *96DL0318
//*             9) PERFORMS ABOVE 3 FUNCTIONS FOR TRIMARK MUL RECORDS  *97DL1277
//*            10) PERFORMS ABOVE 3 FUNCTIONS FOR TRIMARK VUL2 RECORDS *98DL0838
//*            11) PERFORMS ABOVE 3 FUNCTIONS FOR MAGNASTAR--ONLY      *DS000402
//*                COMM RECS ARE CREATED, NOT MASTERS, AND ARE PULLED  *DS000402
//*                INTO PWGW0100.                                      *DS000402
//*            12) PERFORMS ABOVE 3 FUNCTIONS FOR ULI BOLI RECORDS     *01OF0738
//*                                                                    *00150407
//*---------------------------------------------------------------------00150507
//*                                                                     00150607
//*   EFF/REV    PR.      CHGD                                          00150707
//*    DATE      NO.      BY                  REASON                    00150807
//*  --------  --------  -----------    ------------------------        00150907
//*  01/20/25  012025    COGNIZANT-     CONVERSION CHANGES FOR LCS      SA012025
//*                      SAI HYNDAVI                                    SA012025
//*                      (LUMBUSA)                                      SA012025
//*  11/13/17  400627    SOMASHIS  -    COMPARE THE PREVIOUS NIGHT'S WMAPM400627
//*                      (CHATSOM) -    HEADER RECORD TO THE CURRENT    PM400627
//*                      COGNIZANT      NIGHT'S WMA HEADER RECORD TO    PM400627
//*                                     INSURE THEY ARE NOT DUPLCATES.  PM400627
//*                                     NEW JOB PWVD0$01 IS INTRODUCED  PM400627
//*                                     FOR THIS. ALL THE AUDIT,        PM400627
//*                                     VALIDATION AND CORRESPONDING    PM400627
//*                                     RCGEN STEPS FOR DATALIFE AND    PM400627
//*                                     POLICYLINK HAVE BEEN MOVED TO   PM400627
//*                                     THE NEW JOB. FILE NAMES HAVE    PM400627
//*                                     BEEN MODIFIED ACCORDINGLY.      PM400627
//*  08/14/09  09-47238  ASHAY A        ADDED AUDIT STEPS FOR DATALIFE *AA047238
//*                                     PRODUCTS VEP (VSCM) AND        *AA047238
//*                                     UEP (ULCM).                    *AA047238
//*  09/16/08  08-40161  MUDIT          ADD NEW OUTPUT FILES IN AUDIT  *MN040161
//*                                     STEPS TO REMOVE TRAILER RECORDS*MN040161
//*                                     FROM INPUT FILES TO VALIDATION *MN040161
//*                                     PROGRAMS.                      *MN040161
//*  09/15/08  08-40161  ASHAY A        ADDED AUDIT STEPS FOR BLCM,    *AA040161
//*                                     MVCM,M3CM MGCM,MUCM,MLCM,SVCM, *AA040161
//*                                     UCCM AND VCCM FILES            *AA040161
//*  01/30/07  06-20019  R LUNDIN       UPDATE STEP VALIDL1 TO CREATE   RL020019
//*                                     COMMA DELIMITED VERSION OF THE  RL020019
//*                                     MVL2 COMM ERROR LIST            RL020019
//*  04/19/04  04-6197   HARSH.S        CHANGE LRECL OF VCCM FILE FROM  04HS6197
//*                                     275 TO 300 FOR LCS RELEASE 10   04HS6197
//*  03/05/04  04-5687   K. HOCKER      REMOVE LRECL - FILE CHANGING    04KH5687
//*  11/26/03  03-5283   G. VOGLER      MCCAMISH 8.5 - ADDED NEW        03GV5283
//*                                     SORT STEP TO SEPERATE MUL       03GV5283
//*                                     AND PXUL.                       03GV5283
//*                                     CHANGED THE FILE NAME IN THE    03GV5283
//*                                     EXISTING MUL VALIDATION STEP.   03GV5283
//*                                     ADD VALIDATION AND CONVERSION   03GV5283
//*                                     STEPS FOR NEW PXUL PRODUCT.     03GV5283
//*                                     ADD NEW OUTPUT PXUL INVALID     03GV5283
//*                                     FILE TO SCUPERR STEP.           03GV5283
//*  10/29/03  03-5283   L.KUPOVICH     RELEASE 1.0 EXPAND RECORD       03LK5283
//*                                     LENGTH OF P11.UMULC$D2.MUCM     03LK5283
//*                                     FROM 350 TO 450 BYTES           03LK5283
//*  10/04/03  03-1415   L.KUPOVICH     MCCAMISH 8.5 EXPAND RECORD      03LK1415
//*                                     LENGTH OF P11.UMULC$D2.MUCM     03LK1415
//*                                     FROM 300 TO 350 BYTES           03LK1415
//*  06/06/03  03-04802  DEEPU PYLEE    MVUL98 REPRICING                03DP4802
//*  04/30/03  RPRC2170  M.RAZZANO      REMOVE PERIOD FROM OTCYCL       03JF4036
//*                                     FILE NAME. (IT WAS DSN=.VL2)    03JF4036
//*  04/28/03  03-4036   J.FILLION      ADDED NEW BALANCE STEP          03JF4036
//*                                     FOR POLICYLINK AUDIT PROCEDURES 03JF4036
//*  03/31/03  03-4210   R. JEROME      CHANGED THE LRECL FOR           03RJ4210
//*                                     DATALIFE FILE.                  03RJ4210
//*  12/08/02  02-3355   INDHU          CHANGED THE LRECL FOR           02JF3683
//*                                     MAGNASTAR FILE.                 02JF3683
//*  10/14/02  02-3863   FILLION        ADDED MVL2 AND PERF-UL ERROR    02JF3683
//*                      (ITS SOUTH)    FILES TO SCUPERR STEP ALSO      02JF3683
//*                                     CHANGE PERF-UL INVALID FILE     02JF3683
//*                                     LRECL TO 151 TO CONFORM WITH    02JF3683
//*                                     OTHER FILES.                    02JF3683
//*  04/16/02  02-1462   FILLION        INCREASED LRECL FOR MTCOMM3     02JF1462
//*                      (ITS SOUTH)    AND MTCOMM8 DO TO RECORD        02JF1462
//*                                     EXPANSION.                      02JF1462
//*                                                                     02JF1462
//*  03/01/02  02-1798   FILLION        ADDED NEW STEPS TO HANDLE       02JF1798
//*                      (ITS SOUTH)    POLICYLINK PERF-UL PRODUCT      02JF1798
//*                                                                             
//*  10/31/01  01-0738   HARSH          INSTALL ULI SINGLE PREMIUM      01OF0738
//*                      (IMR OFFSITE)  BOLI FROM MCCAMISH              01OF0738
//*  07/12/00  01-0649   ANURADHA       MCCAMISH 5.0 RELEASE            01OF0649
//*                      (IMR OFFSITE)                                  01OF0649
//*  12/08/00  00-0402   B. SMITH       INSTALL MAGNASTAR               DS000402
//*  10/08/00  00-0253   R. BABU        MVL2.02 BYPASS TRAIL            00RB0253
//*                                     TRANSACTIONS ( TRAN 501 & 502 ) 00RB0253
//*  08/23/00  00-0299   R. BABU        SEPARATE MVL2 ERROR LISTING     00RB0299
//*  06/12/00  00-0137   R. BABU        LRECL INCREASED FOR VCOLI FILE  00RB0137
//*                                     AS TWO NEW FIELDS ADDED FOR     00RB0137
//*                                     VCOLI DEFERED TRANSACTIONS.     00RB0137
//*  03/31/00  RPRC1250  R. LUNDIN      ADD MISSING SYSIN IN MTCOMMA    00RL1250
//*  03/28/00  99-0971   R. BABU        NEW PRODUCT MVL2 FROM POLICY    99RB0971
//*                                     LINK                            99RB0971
//*  03/22/00  00-0030   R. BABU        ERRLIST TO INFOPAC              00RB0030
//*                                     GTPLIBS DELETED                 00RB0030
//*  03/09/00  99-0943   R. BABU        NEW PRODUCT MEVL3               99RB0943
//*  02/28/00  99-0979   C. HANSON      CHANGE MUL LRECL FOR NAR TRAIL  99CLH979
//*  03/22/99  99-0161   BRYANT SMITH   DELETE P11.UMULS$T4.MUCM        99DS0161
//*  09/14/98  98-0838   D. LANE        ADD VUL2 FROM TRIMARK.          98DL0838
//*  01/13/98  98-0027   D. LANE        VUL COPYAREA EXPANSION.         98DL0027
//*  11/17/97  97-1277   D. LANE        ADD MUL FROM TRIMARK.           97DL1277
//*  10/28/97  97-1296   D. WILSON      CHANGE CAREER UEP FILENAME      97DW1296
//*  07/14/97  97-0317   D. WILSON      ADD MUEP FROM BEACON.           96DW0317
//*  05/19/97  97-0318   D. WILSON      ADD VUL FROM TRIMARK.           96DL0318
//*  04/15/97  96-0315   D. LANE        FIX UEP INSTALL ERRORS.         96ND0315
//*  04/14/97  96-0315   N. D'ORTONA    ADD CAREER UEP FROM DATALIFE.   96ND0315
//*  03/28/97  97-0354   G. PENSZYNSKI  CORRECT GTPLIB FOR VCOL,UCOLI,  97DL0354
//*                                     MEVL. RENAME JESSCUP STEPS.     97DL0354
//*  01/15/97  97-0076   D. LANE        ELIMINATE DUPLICATE STEPNAMES.  97DL0076
//*  10/31/96  95-1152   D. LANE        ADD MEVL FROM TRIMARK           95DL1152
//*  07/01/96  96-0316   D. LANE        ADD ULI COLI FROM TRIMARK       96DL0316
//*  12/14/94  102RPJ94  R. JEROME      ADD VARIABLE COLI FROM TRIMARK  102RPJ94
//*                                                                     00151007
//*---------------------------------------------------------------------00151107
//********************************************************************* 00151307
//*  DELETE STRAY NON-GENERATIONAL OUTPUT FILES                         00151409
//********************************************************************* 00151507
//SCRTCH1  EXEC PGM=IDCAMS,REGION=256K                                  00151707
//SYSPRINT DD  SYSOUT=*                                                 00151807
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRSA),DISP=SHR                  00151914
//*                                                                     00152007
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH VARIABLE COLI RECORDS                * AA040161
//********************************************************************* AA040161
//*AUDVCCM  EXEC PGM=PNOWVCCM,REGION=4096K                              SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*MCCMIN   DD  DSN=P11.UVCOL$D2.VCCM,DISP=SHR                          SA012025
//*OLDDATE  DD  DSN=VL2.VCOMDR$1.VCCM.DATEFILE(0),DISP=SHR              SA012025
//*NEWDATE  DD  DSN=VL2.VCOMDR$1.VCCM.DATEFILE(+1),                     SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(5,1),RLSE)                                  SA012025
//*OUTPUT   DD  DSN=VL2.VCOMDR$1.VCCM.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,1),RLSE)                                 SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDVCCM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF VARIABLE COLI INPUT   AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//*RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,AUDVCCM),PARM='U999'               SA012025
//*                                                                     AA040161
//**********************************************************************AA040161
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH ULI COLI RECORDS                     * AA040161
//********************************************************************* AA040161
//*AUDUCCM  EXEC PGM=PNOWUCCM,REGION=4096K                              SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*MCCMIN   DD  DSN=P11.UUCOL$D2.UCCM,DISP=SHR                          SA012025
//*OLDDATE  DD  DSN=VL2.VCOMDR$1.UCCM.DATEFILE(0),DISP=SHR              SA012025
//*NEWDATE  DD  DSN=VL2.VCOMDR$1.UCCM.DATEFILE(+1),                     SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(5,1),RLSE)                                  SA012025
//*OUTPUT   DD  DSN=VL2.VCOMDR$1.UCCM.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,1),RLSE)                                 SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDUCCM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH ULI COLI    AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//*RCGENC2 EXEC PGM=RCGEN,COND=(0,EQ,AUDUCCM),PARM='U999'               SA012025
//*                                                                     AA040161
//**********************************************************************AA040161
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH ULI BOLI RECORDS                     * AA040161
//********************************************************************* AA040161
//*AUDBLCM  EXEC PGM=PNOWBLCM,REGION=4096K                              SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*MCCMIN   DD  DSN=P11.UBOLI$D2.BLCM,DISP=SHR                          SA012025
//*OLDDATE  DD  DSN=VL2.VCOMDR$1.BLCM.DATEFILE(0),DISP=SHR              SA012025
//*NEWDATE  DD  DSN=VL2.VCOMDR$1.BLCM.DATEFILE(+1),                     SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(5,1),RLSE)                                  SA012025
//*OUTPUT   DD  DSN=VL2.VCOMDR$1.BLCM.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,1),RLSE)                                 SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDBLCM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH BOLI INPUT  AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//*RCGENC3 EXEC PGM=RCGEN,COND=(0,EQ,AUDBLCM),PARM='U999'               SA012025
//*                                                                     AA040161
//**********************************************************************AA040161
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH MEVL RECORDS                           AA040161
//********************************************************************* AA040161
//*AUDMVCM  EXEC PGM=PNOWMVCM,REGION=4096K                              SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*MCCMIN   DD  DSN=P11.UMEVL$D2.MVCM,DISP=SHR                          SA012025
//*OLDDATE  DD  DSN=VL2.VCOMDR$1.MVCM.DATEFILE(0),DISP=SHR              SA012025
//*NEWDATE  DD  DSN=VL2.VCOMDR$1.MVCM.DATEFILE(+1),                     SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(5,1),RLSE)                                  SA012025
//*OUTPUT   DD  DSN=VL2.VCOMDR$1.MVCM.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,1),RLSE)                                 SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMVCM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH MEVL INPUT  AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//*RCGENC4 EXEC PGM=RCGEN,COND=(0,EQ,AUDMVCM),PARM='U999'               SA012025
//*                                                                     AA040161
//**********************************************************************AA040161
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH MEVL3 RECORDS                        * AA040161
//********************************************************************* AA040161
//*AUDM3CM  EXEC PGM=PNOWM3CM,REGION=4096K                              SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*MCCMIN   DD  DSN=P11.UMEV3$D2.M3CM,DISP=SHR                          SA012025
//*OLDDATE  DD  DSN=VL2.VCOMDR$1.M3CM.DATEFILE(0),DISP=SHR              SA012025
//*NEWDATE  DD  DSN=VL2.VCOMDR$1.M3CM.DATEFILE(+1),                     SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(5,1),RLSE)                                  SA012025
//*OUTPUT   DD  DSN=VL2.VCOMDR$1.M3CM.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,1),RLSE)                                 SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDM3CM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH MEVL3       AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//*RCGENC5 EXEC PGM=RCGEN,COND=(0,EQ,AUDM3CM),PARM='U999'               SA012025
//*                                                                     AA040161
//**********************************************************************AA040161
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH VUL RECORDS                          * AA040161
//********************************************************************* AA040161
//*AUDSVCM  EXEC PGM=PNOWSVCM,REGION=4096K                              SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*          DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                         SA012025
//*MCCMIN   DD  DSN=P11.USVUL$D2.SVCM,DISP=SHR                          SA012025
//*OLDDATE  DD  DSN=VL2.VCOMDR$1.SVCM.DATEFILE(0),DISP=SHR              SA012025
//*NEWDATE  DD  DSN=VL2.VCOMDR$1.SVCM.DATEFILE(+1),                     SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(5,1),RLSE)                                  SA012025
//*OUTPUT   DD  DSN=VL2.VCOMDR$1.SVCM.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,1),RLSE)                                 SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDSVCM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH VUL INPUT   AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//*RCGENC6 EXEC PGM=RCGEN,COND=(0,EQ,AUDSVCM),PARM='U999'               SA012025
//*                                                                     AA040161
//**********************************************************************AA040161
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH M-ULI SINGLE LIFE RECORDS            * AA040161
//********************************************************************* AA040161
//*AUDMUCM  EXEC PGM=PNOWMUCM,REGION=4096K                              SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*MCCMIN   DD  DSN=P11.UMULC$D2.MUCM,DISP=SHR                          SA012025
//*OLDDATE  DD  DSN=VL2.VCOMDR$1.MUCM.DATEFILE(0),DISP=SHR              SA012025
//*NEWDATE  DD  DSN=VL2.VCOMDR$1.MUCM.DATEFILE(+1),                     SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(5,1),RLSE)                                  SA012025
//*OUTPUT   DD  DSN=VL2.VCOMDR$1.MUCM.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,1),RLSE)                                 SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMUCM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MUL INPUT             AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//*RCGENC7 EXEC PGM=RCGEN,COND=(0,EQ,AUDMUCM),PARM='U999'               SA012025
//*                                                                     AA040161
//**********************************************************************AA040161
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH VUL2 RECORDS                         * AA040161
//********************************************************************* AA040161
//*AUDMLCM  EXEC PGM=PNOWMLCM,REGION=4096K                              SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*MCCMIN   DD  DSN=P11.UMVUL$D2.MLCM,DISP=SHR                          SA012025
//*OLDDATE  DD  DSN=VL2.VCOMDR$1.MLCM.DATEFILE(0),DISP=SHR              SA012025
//*NEWDATE  DD  DSN=VL2.VCOMDR$1.MLCM.DATEFILE(+1),                     SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(5,1),RLSE)                                  SA012025
//*OUTPUT   DD  DSN=VL2.VCOMDR$1.MLCM.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,1),RLSE)                                 SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMLCM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH VUL2 INPUT  AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//*RCGENC8 EXEC PGM=RCGEN,COND=(0,EQ,AUDMLCM),PARM='U999'               SA012025
//*                                                                     AA040161
//**********************************************************************AA040161
//********************************************************************* AA040161
//* RUN AUDIT STEP FOR MC-CAMISH MAGNASTAR RECORDS                    * AA040161
//********************************************************************* AA040161
//AUDMGCM  EXEC PGM=PNOWMGCM,REGION=4096K                               AA040161
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AA040161
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AA040161
//MCCMIN   DD  DSN=P11.UMGNA$D2.MGCM,DISP=SHR                           AA040161
//OLDDATE  DD  DSN=VL2.VCOMDR$1.MGCM.DATEFILE(0),DISP=SHR               AA040161
//NEWDATE  DD  DSN=VL2.VCOMDR$1.MGCM.DATEFILE(+1),                      AA040161
//             DISP=(,CATLG,DELETE),                                    AA040161
//             SPACE=(TRK,(5,1),RLSE)                                   AA040161
//OUTPUT   DD  DSN=VL2.VCOMDR$1.MGCM.T,                                 MN040161
//             DISP=(,CATLG,DELETE),                                    MN040161
//             SPACE=(TRK,(50,1),RLSE)                                  MN040161
//SYSOUT   DD  SYSOUT=*                                                 AA040161
//SYSUDUMP DD  SYSOUT=D                                                 AA040161
//********************************************************************* AA040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMGCM IS NOT EQUAL  AA040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      AA040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MAGNASTAR INPUT       AA040161
//********************************************************************* AA040161
//*                                                                     AA040161
//RCGENC9 EXEC PGM=RCGEN,COND=(0,EQ,AUDMGCM),PARM='U999'                AA040161
//*                                                                     AA040161
//********************************************************************* 99RB0971
//*  CONVERT MVL2 RECORDS TO MASTERS FOR COMMISSIONS.                   99RB0971
//**********************************************************************99RB0971
//CONVRL1 EXEC PGM=PNOWM2LC,REGION=4096K,COND=(0,NE)                    99RB0971
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           99RB0971
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                           99RB0971
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         99RB0971
//*                                                                     99RB0971
//SYSUDUMP  DD SYSOUT=D                                                 99RB0971
//SYSPRINT  DD SYSOUT=*                                                 99RB0971
//SYSOUT    DD SYSOUT=*                                                 99RB0971
//*                                                                     99RB0971
//MVL2REC   DD DSN=VL1.PWVD0$01.MVL2.VALID.T,                           PM400627
//             DISP=SHR                                                 99RB0971
//*                                                                     99RB0971
//MASTOUTS  DD DSN=VL1.VCOMDR$1.MVL2MSTR.T1,                            99RB0971
//             UNIT=SYSDA,                                              99RB0971
//             LABEL=(,SUL),                                            99RB0971
//             DISP=(,CATLG,DELETE),                                    99RB0971
//             SPACE=(TRK,(160,50),RLSE),                               99RB0971
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253)                     RAINCODE
//             DCB=(MODELDCB,RECFM=VB,BLKSIZE=0,LRECL=4249)             RAINCODE
//*                                                                             
//SORT     EXEC PGM=SORT                                                        
//SORTIN   DD  DSN=VL1.VCOMDR$1.MVL2MSTR.T1,DISP=SHR                            
//SORTOUT  DD  DSN=VL1.VCOMDR$1.MVL2MSTR.T,                                     
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(160,50),RLSE),                                       
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                              
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  *                                                                
      SORT FIELDS=COPY,SKIPREC=1                                                
/*                                                                              
//********************************************************************  02JF1798
//*  CONVERT PERF-UL RECORDS TO MASTERS FOR COMMISSIONS.                02JF1798
//********************************************************************  02JF1798
//CONVRL2 EXEC PGM=PNOWUPFC,REGION=4096K,COND=(0,NE)                    02JF1798
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           02JF1798
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                           02JF1798
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         02JF1798
//*                                                                     02JF1798
//SYSUDUMP  DD SYSOUT=D                                                 02JF1798
//SYSPRINT  DD SYSOUT=*                                                 02JF1798
//SYSOUT    DD SYSOUT=*                                                 02JF1798
//*                                                                     02JF1798
//PFULREC    DD DSN=VL1.PWVD0$01.UPF.VALID.T,                           PM400627
//             DISP=SHR                                                 02JF1798
//*                                                                     02JF1798
//MASTOUTS  DD DSN=VL1.VCOMDR$1.UPFMSTR.T1,                             02JF1798
//             LABEL=(,SUL),                                            02JF1798
//             DISP=(,CATLG,DELETE),                                    02JF1798
//             SPACE=(TRK,(160,50),RLSE),                               02JF1798
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253)                     RAINCODE
//             DCB=(MODELDCB,RECFM=VB,BLKSIZE=0,LRECL=4249)             RAINCODE
//**********************************************************************        
//SORT     EXEC PGM=SORT                                                        
//SORTIN   DD  DSN=VL1.VCOMDR$1.UPFMSTR.T1,DISP=SHR                             
//SORTOUT  DD  DSN=VL1.VCOMDR$1.UPFMSTR.T,                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(160,50),RLSE),                                       
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                              
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  *                                                                
      SORT FIELDS=COPY,SKIPREC=1                                                
/*                                                                              
//********************************************************************* 99RB0971
//*  BACKUP LEVERAGE MVL2 COMMISSION FILES                              99RB0971
//********************************************************************* 99RB0971
//*COPYL1  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYL1  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              99RB0971
//*                                                                     99RB0971
//SYSUDUMP  DD SYSOUT=D                                                 99RB0971
//SYSPRINT  DD SYSOUT=*                                                 99RB0971
//SYSOUT    DD SYSOUT=*                                                 99RB0971
//*                                                                     99RB0971
//*SYSUT1    DD DSN=RE1.PLNKD$00.COMM.CONV,                             RAINCODE
//SORTIN    DD DSN=RE1.PLNKD$00.COMM.CONV,                              RAINCODE
//             DISP=SHR                                                 99RB0971
//*                                                                     99RB0971
//*SYSUT2    DD DSN=VL1.VCOMDR$1.MVL2BKUP(+1),                          RAINCODE
//SORTOUT    DD DSN=VL1.VCOMDR$1.MVL2BKUP(+1),                          RAINCODE
//             UNIT=SYSDA,                                              99RB0971
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     99RB0971
//             SPACE=(TRK,(160,50),RLSE)                                99RB0971
//SYSIN      DD *                                                       RAINCODE
          SORT FIELDS=COPY                                              RAINCODE
/*                                                                      RAINCODE
//*                                                                     99RB0971
//********************************************************************* 00320007
//*  CONVERT VEP RECORDS TO MASTERS FOR COMMISSIONS.                    00330009
//**********************************************************************00340007
//CONVRT1 EXEC PGM=PNOWVDLC,REGION=4096K                                PM400627
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00380018
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00380018
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00380018
//*                                                                     00400007
//SYSUDUMP  DD SYSOUT=D                                                 00410007
//SYSPRINT  DD SYSOUT=*                                                 00420007
//SYSOUT    DD SYSOUT=*                                                 00430007
//*                                                                     00440007
//DLIFRECS  DD DSN=VL0.PWVD0$01.VDVC.T,                                 PM400627
//             DISP=SHR                                                 00460007
//*                                                                     00470007
//MASTOUTS  DD DSN=VL0.VCOMDR$1.VDLC.T1,                                00480013
//             UNIT=SYSDA,                                              00490007
//             LABEL=(,SUL),                                            00500007
//             DISP=(,CATLG,DELETE),                                    00510007
//             SPACE=(TRK,(60,10),RLSE),                                00520007
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253)                     RAINCODE
//             DCB=(MODELDCB,RECFM=VB,BLKSIZE=0,LRECL=4249)             RAINCODE
//*                                                                     00540007
//SORT     EXEC PGM=SORT                                                        
//SORTIN   DD  DSN=VL0.VCOMDR$1.VDLC.T1,DISP=SHR                                
//SORTOUT  DD  DSN=VL0.VCOMDR$1.VDLC.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                              
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  *                                                                
      SORT FIELDS=COPY,SKIPREC=1                                                
/*                                                                              
//********************************************************************* 00733107
//*  SCUP ERROR LIST TO GDG                                             00733209
//*  VL0.PWVD0$01.VDRC.T - VEP ERROR LIST                               PM400627
//********************************************************************* 00733407
//*SCUP01   EXEC PGM=SCUP,PARM='SELECT',REGION=256K                     RAINCODE
//SCUP01   EXEC PGM=SORT,REGION=256K                                    RAINCODE
//*                                                                     00733707
//SYSUDUMP DD  SYSOUT=D                                                 00733807
//SYSPRINT DD  SYSOUT=*                                                 00733907
//SYSOUT   DD  SYSOUT=*                                                 00734007
//*                                                                     00735007
//*SYSUT1   DD  DSN=VL0.PWVD0$01.VDRC.T,                                RAINCODE
//SORTIN   DD  DSN=VL0.PWVD0$01.VDRC.T,                                 RAINCODE
//             DISP=SHR                                                 00737007
//*                                                                     00738007
//*SYSUT2   DD  DSN=VL1.VCOMDR$1.VDXR(+1),                              RAINCODE
//SORTOUT   DD  DSN=VL1.VCOMDR$1.VDXR(+1),                              RAINCODE
//             UNIT=SYSDA,                                              00740007
//             DISP=(,CATLG,DELETE),                                    00750021
//             SPACE=(TRK,(05,2),RLSE),                                 00760021
//             DCB=(MODELDCB)                                           00760121
//SYSIN     DD *                                                        RAINCODE
      SORT FIELDS=COPY                                                  RAINCODE
/*                                                                      RAINCODE
//*                                                                     00760213
//********************************************************************* 00550007
//*  BACKUP DATALIFE VEP COMMISSION FILES                               00560009
//********************************************************************* 00570007
//*COPY2C  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY2C  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE,CONVRT1)                                      00600007
//*                                                                     00610007
//SYSUDUMP  DD SYSOUT=D                                                 00620007
//SYSPRINT  DD SYSOUT=*                                                 00630007
//SYSOUT    DD SYSOUT=*                                                 00640007
//*                                                                     00650007
//*SYSUT1    DD DSN=P11.UVSUR$D1.VSCM,                                  RAINCODE
//SORTIN    DD DSN=P11.UVSUR$D1.VSCM,                                   RAINCODE
//             DISP=SHR                                                 00670007
//*                                                                     00680007
//*SYSUT2    DD DSN=VL1.VCOMDR$1.VDBC(+1),                              RAINCODE
//SORTOUT    DD DSN=VL1.VCOMDR$1.VDBC(+1),                              RAINCODE
//             UNIT=SYSDA,                                              00700007
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     00710019
//             SPACE=(TRK,(60,10),RLSE)                                 00720016
//SYSIN      DD *                                                       RAINCODE
      SORT FIELDS=COPY                                                  RAINCODE
/*                                                                      RAINCODE
//*******************************************************************   00610007
//*    VARIABLE COLI SECTION                                            102RPJ94
//*******************************************************************   102RPJ94
//* VALIDATE TRIMARK'S VARIABLE COLI RECORDS                            102RPJ94
//*    VL1.VCOMDR$1.VTVALID.T - VALID RECORDS                           102RPJ94
//*    VL1.VCOMDR$1.VTNOTVAL(+1) - ERROR REPORT                         102RPJ94
//*******************************************************************   102RPJ94
//*VALTRI1  EXEC PGM=PNOWVTRV,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//**NVALID  DD  DSN=P11.UVCOL$D2.VCCM,DISP=SHR                          SA012025
//*UNVALID  DD  DSN=VL2.VCOMDR$1.VCCM.T,DISP=SHR                        SA012025
//*VALID    DD  DSN=VL1.VCOMDR$1.VTVALID.T,                             SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,50),RLSE)                                SA012025
//*NOTVALID DD  DSN=VL1.VCOMDR$1.VTNOTVAL(+1),                          SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=MODELDCB                                            SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     102RPJ94
//*******************************************************************   102RPJ94
//* CONVERT VALID VARIABLE COLI RECORDS INTO MASTERS                    102RPJ94
//*******************************************************************   102RPJ94
//*CNVTRI1  EXEC PGM=PNOWVTRC,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*TRIRECS  DD  DSN=VL1.VCOMDR$1.VTVALID.T,                             SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL1.VCOMDR$1.VTVALIDO.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     102RPJ94
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL1.VCOMDR$1.VTVALIDO.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.VTVALIDO.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*    SORT FIELDS=COPY,SKIPREC=1                                       SA012025         
//*                                                                     SA012025         
//********************************************************************* 102RPJ94
//*  BACKUP TRIMARK VARIABLE COLI COMMISSION FILES                      102RPJ94
//********************************************************************* 102RPJ94
//*COPYT1  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*COPYT1  EXEC PGM=SORT,REGION=256K,                                   SA012025
//*             COND=(0,NE)                                             SA012025
//**SYSUT1    DD DSN=P11.UVCOL$D2.VCCM,                                 SA012025
//*SORTIN    DD DSN=P11.UVCOL$D2.VCCM,                                  SA012025
//*             DISP=SHR                                                SA012025
//**SYSUT2    DD DSN=VL1.VCOMDR$1.VTBKUP(+1),                           SA012025
//*SORTOUT    DD DSN=VL1.VCOMDR$1.VTBKUP(+1),                           SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    SA012025
//*             SPACE=(TRK,(60,10),RLSE)                                SA012025
//*SYSUDUMP  DD SYSOUT=D                                                SA012025
//*SYSPRINT  DD SYSOUT=*                                                SA012025
//*SYSOUT    DD SYSOUT=*                                                SA012025
//*SYSIN     DD *                                                       SA012025
//*      SORT FIELDS=COPY                                               SA012025
//*                                                                     SA012025
//*                                                                     00763107
//*******************************************************************   96DL0316
//*    ULI COLI SECTION                                                 96DL0316
//*******************************************************************   96DL0316
//* VALIDATE TRIMARK'S ULI COLI RECORDS                                 96DL0316
//*    VL1.VCOMDR$1.VALID.T - VALID RECORDS                             96DL0316
//*    VL1.VCOMDR$1.NOTVAL(+1) - ERROR REPORT                           96DL0316
//*******************************************************************   96DL0316
//*VALTRI2  EXEC PGM=PNOWUTRV,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//**COLIN   DD  DSN=P11.UUCOL$D2.UCCM,DISP=SHR                          SA012025
//*UCOLIN   DD  DSN=VL2.VCOMDR$1.UCCM.T,DISP=SHR                        SA012025
//*UCOLIVLD DD  DSN=VL1.VCOMDR$1.VALID.T,                               SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,50),RLSE)                                SA012025
//*UCOLIERR DD  DSN=VL1.VCOMDR$1.NOTVAL(+1),                            SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=MODELDCB                                            SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     96DL0316
//*******************************************************************   96DL0316
//* CONVERT VALID ULI COLI RECORDS INTO MASTERS                         96DL0316
//*******************************************************************   96DL0316
//*CNVTRI2  EXEC PGM=PNOWUTRC,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*UCOLIREC DD  DSN=VL1.VCOMDR$1.VALID.T,                               SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL1.VCOMDR$1.ULIMASTR.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     96DL0316
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL1.VCOMDR$1.ULIMASTR.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.ULIMASTR.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*   SORT FIELDS=COPY,SKIPREC=1                                        SA012025        
//*                                                                     SA012025         
//********************************************************************* 96DL0316
//*  BACKUP TRIMARK ULI COLI COMMISSION FILES                           96DL0316
//********************************************************************* 96DL0316
//*COPYT2  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*COPYT2  EXEC PGM=SORT,REGION=256K,                                   SA012025
//*             COND=(0,NE)                                             SA012025
//**SYSUT1    DD DSN=P11.UUCOL$D2.UCCM,                                 SA012025
//*SORTIN    DD DSN=P11.UUCOL$D2.UCCM,                                  SA012025
//*             DISP=SHR                                                SA012025
//**SYSUT2    DD DSN=VL1.VCOMDR$1.UTBKUP(+1),                           SA012025
//*SORTOUT    DD DSN=VL1.VCOMDR$1.UTBKUP(+1),                           SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    SA012025
//*             SPACE=(TRK,(60,10),RLSE)                                SA012025
//*SYSUDUMP  DD SYSOUT=D                                                SA012025
//*SYSPRINT  DD SYSOUT=*                                                SA012025
//*SYSOUT    DD SYSOUT=*                                                SA012025
//*SYSIN     DD *                                                       SA012025
//*      SORT FIELDS=COPY                                               SA012025
//*                                                                     SA012025
//*                                                                     95DL1152
//*******************************************************************   01OF0738
//*    ULI BOLI SECTION                                                 01OF0738
//*******************************************************************   01OF0738
//* VALIDATE MCCAMISH'S ULI BOLI RECORDS                                01OF0738
//*    VL1.VCOMDR$1.UBVALID.T    - VALID RECORDS                        01OF0738
//*    VL1.VCOMDR$1.UBNOTVAL(+1) - ERROR REPORT                         01OF0738
//*******************************************************************   01OF0738
//*VALUBL1  EXEC PGM=PNOWUBLV,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//**BOLIN   DD  DSN=P11.UBOLI$D2.BLCM,DISP=SHR                          SA012025
//*UBOLIN   DD  DSN=VL2.VCOMDR$1.BLCM.T,DISP=SHR                        SA012025
//*UBOLIVLD DD  DSN=VL1.VCOMDR$1.UBVALID.T,                             SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,50),RLSE)                                SA012025
//*UBOLIERR DD  DSN=VL1.VCOMDR$1.UBNOTVAL(+1),                          SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=MODELDCB                                            SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     01OF0738
//*******************************************************************   01OF0738
//* CONVERT VALID ULI BOLI RECORDS INTO MASTERS                         01OF0738
//*******************************************************************   01OF0738
//*CNVUBL2  EXEC PGM=PNOWUBLC,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*UBOLIREC DD  DSN=VL1.VCOMDR$1.UBVALID.T,                             SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL1.VCOMDR$1.UBLMASTR.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     01OF0738
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL1.VCOMDR$1.UBLMASTR.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.UBLMASTR.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*    SORT FIELDS=COPY,SKIPREC=1                                       SA012025         
//*                                                                     SA012025         
//********************************************************************* 01OF0738
//*  BACKUP MCCAMISH ULI BOLI COMMISSION FILES                          01OF0738
//********************************************************************* 01OF0738
//*COPYU2  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*COPYU2  EXEC PGM=SORT,REGION=256K,                                   SA012025
//*             COND=(0,NE)                                             SA012025
//**SYSUT1    DD DSN=P11.UBOLI$D2.BLCM,                                 SA012025
//*SORTIN    DD DSN=P11.UBOLI$D2.BLCM,                                  SA012025
//*             DISP=SHR                                                SA012025
//**SYSUT2    DD DSN=VL1.VCOMDR$1.UBBKUP(+1),                           SA012025
//*SORTOUT    DD DSN=VL1.VCOMDR$1.UBBKUP(+1),                           SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    SA012025
//*             SPACE=(TRK,(60,10),RLSE)                                SA012025
//*SYSUDUMP  DD SYSOUT=D                                                SA012025
//*SYSPRINT  DD SYSOUT=*                                                SA012025
//*SYSOUT    DD SYSOUT=*                                                SA012025
//*SYSIN     DD *                                                       SA012025
//*  SORT FIELDS=COPY                                                   SA012025
//*                                                                     SA012025
//*                                                                     01OF0738
//*******************************************************************   95DL1152
//*    MEVL SECTION                                                     95DL1152
//*******************************************************************   95DL1152
//* VALIDATE TRIMARK'S MEVL RECORDS                                     95DL1152
//*    VL1.VCOMDR$1.MVLVAL.T - VALID RECORDS                            95DL1152
//*    VL1.VCOMDR$1.MVLINVAL(+1) - ERROR REPORT                         95DL1152
//*******************************************************************   95DL1152
//*VALTRI3  EXEC PGM=PNOWMVLV,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//**EVLIN   DD  DSN=P11.UMEVL$D2.MVCM,DISP=SHR                          SA012025
//*MEVLIN   DD  DSN=VL2.VCOMDR$1.MVCM.T,DISP=SHR                        SA012025
//*MEVLVALD DD  DSN=VL1.VCOMDR$1.MVLVAL.T,                              SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,50),RLSE)                                SA012025
//*MEVLERR  DD  DSN=VL1.VCOMDR$1.MVLINVAL(+1),                          SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=MODELDCB                                            SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     95DL1152
//*******************************************************************   95DL1152
//* CONVERT VALID MEVL RECORDS INTO MASTERS                             95DL1152
//*******************************************************************   95DL1152
//*CNVTRI3  EXEC PGM=PNOWMVLC,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*MEVLREC  DD  DSN=VL1.VCOMDR$1.MVLVAL.T,                              SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL1.VCOMDR$1.MVLMASTR.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//**                                                                    SA012025
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL1.VCOMDR$1.MVLMASTR.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.MVLMASTR.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*    SORT FIELDS=COPY,SKIPREC=1                                       SA012025         
//*                                                                     SA012025         
//********************************************************************* 95DL1152
//*  BACKUP TRIMARK MEVL COMMISSION FILES                               95DL1152
//********************************************************************* 95DL1152
//*COPYT3  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*COPYT3  EXEC PGM=SORT,REGION=256K,                                   SA012025
//*             COND=(0,NE)                                             SA012025
//**SYSUT1    DD DSN=P11.UMEVL$D2.MVCM,                                 SA012025
//*SORTIN    DD DSN=P11.UMEVL$D2.MVCM,                                  SA012025
//*             DISP=SHR                                                SA012025
//**SYSUT2    DD DSN=VL1.VCOMDR$1.MVLBKUP(+1),                          SA012025
//*SORTOUT    DD DSN=VL1.VCOMDR$1.MVLBKUP(+1),                          SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    SA012025
//*             SPACE=(TRK,(60,10),RLSE)                                SA012025
//*SYSUDUMP  DD SYSOUT=D                                                SA012025
//*SYSPRINT  DD SYSOUT=*                                                SA012025
//*SYSOUT    DD SYSOUT=*                                                SA012025
//*SYSIN     DD *                                                       SA012025
//*      SORT FIELDS=COPY                                               SA012025
//*                                                                     SA012025
//*                                                                     95DL1152
//*******************************************************************   99RB0943
//* VALIDATE TRIMARK'S MEVL3 RECORDS                                    99RB0943
//*    VL1.VCOMDR$1.MVL3VAL.T - VALID RECORDS                           99RB0943
//*    VL1.VCOMDR$1.MVL3INVL(+1) - ERROR REPORT                         99RB0943
//*******************************************************************   99RB0943
//*VALTRI3A EXEC PGM=PNOWMV3V,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//**EV3IN   DD  DSN=P11.UMEV3$D2.M3CM,DISP=SHR                          SA012025
//*MEV3IN   DD  DSN=VL2.VCOMDR$1.M3CM.T,DISP=SHR                        SA012025
//*MEV3VALD DD  DSN=VL1.VCOMDR$1.MVL3VAL.T,                             SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=401,DSORG=PS)              SA012025
//*MEV3ERR  DD  DSN=VL1.VCOMDR$1.MVL3INVL(+1),                          SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=151,DSORG=PS)              SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     99RB0943
//*******************************************************************   99RB0943
//* CONVERT VALID MEVL3 RECORDS INTO MASTERS                            99RB0943
//*******************************************************************   99RB0943
//*CNVTRI3A EXEC PGM=PNOWMV3C,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*MEV3REC  DD  DSN=VL1.VCOMDR$1.MVL3VAL.T,                             SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL1.VCOMDR$1.MVL3MSTR.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     99RB0943
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL1.VCOMDR$1.MVL3MSTR.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.MVL3MSTR.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*     SORT FIELDS=COPY,SKIPREC=1                                      SA012025          
//*                                                                     SA012025         
//********************************************************************* 99RB0943
//*  BACKUP TRIMARK MEVL3 COMMISSION FILES                              99RB0943
//********************************************************************* 99RB0943
//*COPYT3A EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*COPYT3A EXEC PGM=SORT,REGION=256K,                                   SA012025
//*             COND=(0,NE)                                             SA012025
//**SYSUT1    DD DSN=P11.UMEV3$D2.M3CM,                                 SA012025
//*SORTIN    DD DSN=P11.UMEV3$D2.M3CM,                                  SA012025
//*             DISP=SHR                                                SA012025
//**SYSUT2    DD DSN=VL1.VCOMDR$1.MVL3BKUP(+1),                         SA012025
//*SORTOUT    DD DSN=VL1.VCOMDR$1.MVL3BKUP(+1),                         SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    SA012025
//*             SPACE=(TRK,(60,10),RLSE)                                SA012025
//*SYSUDUMP  DD SYSOUT=D                                                SA012025
//*SYSPRINT  DD SYSOUT=*                                                SA012025
//*SYSOUT    DD SYSOUT=*                                                SA012025
//*SYSIN     DD *                                                       SA012025
//*           SORT FIELDS=COPY                                          SA012025
//*                                                                     SA012025
//*                                                                     99RB0943
//********************************************************************* 96ND0315
//*  CONVERT UEP RECORDS TO MASTERS FOR COMMISSIONS.                    96ND0315
//**********************************************************************96ND0315
//CONVRT2 EXEC PGM=PNOWUDLC,REGION=4096K                                PM400627
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           96ND0315
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           96ND0315
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         96ND0315
//*                                                                     96ND0315
//SYSUDUMP  DD SYSOUT=D                                                 96ND0315
//SYSPRINT  DD SYSOUT=*                                                 96ND0315
//SYSOUT    DD SYSOUT=*                                                 96ND0315
//*                                                                     96ND0315
//UEPREC    DD DSN=VL1.PWVD0$01.UEPVALID.T,                             PM400627
//             DISP=SHR                                                 96ND0315
//*                                                                     96ND0315
//MASTOUTS  DD DSN=VL1.VCOMDR$1.UEPMASTR.T1,                            96ND0315
//             UNIT=SYSDA,                                              96ND0315
//             LABEL=(,SUL),                                            96ND0315
//             DISP=(,CATLG,DELETE),                                    96ND0315
//             SPACE=(TRK,(60,10),RLSE),                                96ND0315
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253)                     RAINCODE
//             DCB=(MODELDCB,RECFM=VB,BLKSIZE=0,LRECL=4249)             RAINCODE
//*                                                                     96ND0315
//SORT     EXEC PGM=SORT                                                        
//SORTIN   DD  DSN=VL1.VCOMDR$1.UEPMASTR.T1,DISP=SHR                            
//SORTOUT  DD  DSN=VL1.VCOMDR$1.UEPMASTR.T,                                     
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                              
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  *                                                                
      SORT FIELDS=COPY,SKIPREC=1                                                
/*                                                                              
//********************************************************************* 96ND0315
//*  BACKUP DATALIFE UEP COMMISSION FILE                                96ND0315
//********************************************************************* 96ND0315
//*COPY3C  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY3C  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE,CONVRT2)                                      96ND0315
//*                                                                     96ND0315
//SYSUDUMP  DD SYSOUT=D                                                 96ND0315
//SYSPRINT  DD SYSOUT=*                                                 96ND0315
//SYSOUT    DD SYSOUT=*                                                 96ND0315
//*                                                                     96ND0315
//*SYSUT1    DD DSN=P11.UULEP$D1.ULCM,                                  RAINCODE
//SORTIN    DD DSN=P11.UULEP$D1.ULCM,                                   RAINCODE
//             DISP=SHR                                                 96ND0315
//*                                                                     96ND0315
//*SYSUT2    DD DSN=VL1.VCOMDR$1.UEPBKUP(+1),                           RAINCODE
//SORTOUT    DD DSN=VL1.VCOMDR$1.UEPBKUP(+1),                           RAINCODE
//             UNIT=SYSDA,                                              96ND0315
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     96ND0315
//             SPACE=(TRK,(60,10),RLSE)                                 96ND0315
//SYSIN     DD *                                                        RAINCODE
     SORT FIELDS=COPY                                                   RAINCODE
/*                                                                      RAINCODE
//*                                                                     96ND0315
//*******************************************************************   96DL0318
//*    VUL SECTION                                                      96DL0318
//*******************************************************************   96DL0318
//* VALIDATE TRIMARK'S VUL RECORDS                                      96DL0318
//*    VL1.VCOMDR$1.VULVAL.T - VALID RECORDS                            96DL0318
//*    VL1.VCOMDR$1.VULINVAL(+1) - ERROR REPORT                         96DL0318
//*******************************************************************   96DL0318
//*VALTRI4  EXEC PGM=PNOWVULV,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//**ULIN    DD  DSN=P11.USVUL$D2.SVCM,DISP=SHR                          SA012025
//*VULIN    DD  DSN=VL2.VCOMDR$1.SVCM.T,DISP=SHR                        SA012025
//*VULVALD  DD  DSN=VL1.VCOMDR$1.VULVAL.T,                              SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,50),RLSE)                                SA012025
//*VULERR   DD  DSN=VL1.VCOMDR$1.VULINVAL(+1),                          SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=MODELDCB                                            SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     96DL0318
//*******************************************************************   96DL0318
//* CONVERT VALID VUL RECORDS INTO MASTERS                              96DL0318
//*******************************************************************   96DL0318
//*CNVTRI4  EXEC PGM=PNOWVULC,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*VULREC   DD  DSN=VL1.VCOMDR$1.VULVAL.T,                              SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL1.VCOMDR$1.VULMASTR.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     SA012025
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL1.VCOMDR$1.VULMASTR.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.VULMASTR.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*   SORT FIELDS=COPY,SKIPREC=1                                        SA012025        
//*                                                                     SA012025         
//********************************************************************* 96DL0318
//*  BACKUP TRIMARK VUL COMMISSION FILES                                96DL0318
//********************************************************************* 96DL0318
//*COPYT4  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*COPYT4  EXEC PGM=SORT,REGION=256K,                                   SA012025
//*             COND=(0,NE)                                             SA012025
//**SYSUT1    DD DSN=P11.USVUL$D2.SVCM,                                 SA012025
//*SORTIN    DD DSN=P11.USVUL$D2.SVCM,                                  SA012025
//*             DISP=SHR                                                SA012025
//**SYSUT2    DD DSN=VL1.VCOMDR$1.VULBKUP(+1),                          SA012025
//*SORTOUT    DD DSN=VL1.VCOMDR$1.VULBKUP(+1),                          SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    SA012025
//*             SPACE=(TRK,(60,10),RLSE)                                SA012025
//*SYSUDUMP  DD SYSOUT=D                                                SA012025
//*SYSPRINT  DD SYSOUT=*                                                SA012025
//*SYSOUT    DD SYSOUT=*                                                SA012025
//*SYSIN     DD *                                                       SA012025
//*           SORT FIELDS=COPY                                          SA012025
//*                                                                     SA012025
//*                                                                     96DL0318
//*******************************************************************   03GV5283
//*    SORT STEP TO SEPERATE MUL AND PXUL .                             03GV5283
//*******************************************************************   03GV5283
//*                                                                     03GV5283
//*SORT2    EXEC PGM=SORT,REGION=2548K                                  SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//**ORTIN   DD  DSN=P11.UMULC$D2.MUCM,DISP=SHR                          SA012025
//*SORTIN   DD  DSN=VL2.VCOMDR$1.MUCM.T,DISP=SHR                        SA012025
//*SORTOF1  DD  DSN=VL2.VCOMDR$1.MUL.T,                                 SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(CYL,(1,5),RLSE)                                  SA012025
//*SORTOF2  DD  DSN=VL2.VCOMDR$1.PXUL.T,                                SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(CYL,(1,5),RLSE)                                  SA012025
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRSE),DISP=SHR                 SA012025
//*                                                                     03GV5283
//*******************************************************************   97DL1277
//*    M-ULI SINGLE LIFE 'MUL' SECTION                                  97DL1277
//*******************************************************************   97DL1277
//* VALIDATE TRIMARK'S MUL RECORDS                                      97DL1277
//*    VL1.VCOMDR$1.MULVALID.T   - VALID RECORDS                        97DL1277
//*    VL1.VCOMDR$1.MULINVAL(+1) - ERROR REPORT                         97DL1277
//*******************************************************************   97DL1277
//*VALTRI5  EXEC PGM=PNOWMULV,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*MULIN    DD  DSN=VL2.VCOMDR$1.MUL.T,DISP=SHR                         SA012025
//*MULVALID DD  DSN=VL1.VCOMDR$1.MULVALID.T,                            SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,50),RLSE)                                SA012025
//*MULERR   DD  DSN=VL1.VCOMDR$1.MULINVAL(+1),                          SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=MODELDCB                                            SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     97DL1277                                                                             
//*******************************************************************   97DL1277
//* CONVERT VALID MUL RECORDS INTO MASTERS                              97DL1277
//*******************************************************************   97DL1277
//*CNVTRI5  EXEC PGM=PNOWMULC,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*MULREC   DD  DSN=VL1.VCOMDR$1.MULVALID.T,                            SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL1.VCOMDR$1.MULMASTR.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     97DL1277
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL1.VCOMDR$1.MULMASTR.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.MULMASTR.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*      SORT FIELDS=COPY,SKIPREC=1                                     SA012025           
//*                                                                     SA012025         
//********************************************************************* 97DL1277
//*  BACKUP TRIMARK MUL COMMISSION FILES                                97DL1277
//********************************************************************* 97DL1277
//*COPYT5  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*COPYT5  EXEC PGM=SORT,REGION=256K,                                   SA012025
//*             COND=(0,NE)                                             SA012025
//**SYSUT1    DD DSN=P11.UMULC$D2.MUCM,                                 SA012025
//*SORTIN    DD DSN=P11.UMULC$D2.MUCM,                                  SA012025
//*             DISP=SHR                                                SA012025
//**SYSUT2    DD DSN=VL1.VCOMDR$1.MULBKUP(+1),                          SA012025
//*SORTOUT    DD DSN=VL1.VCOMDR$1.MULBKUP(+1),                          SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    SA012025
//*             SPACE=(TRK,(60,10),RLSE)                                SA012025
//*SYSUDUMP  DD SYSOUT=D                                                SA012025
//*SYSPRINT  DD SYSOUT=*                                                SA012025
//*SYSOUT    DD SYSOUT=*                                                SA012025
//*SYSIN     DD *                                                       SA012025
//*           SORT FIELDS=COPY                                          SA012025
//*                                                                     SA012025
//*                                                                     97DL1277
//*******************************************************************   03GV5283
//*    PXUL SECTION                                                     03GV5283
//*******************************************************************   03GV5283
//* VALIDATE PXUL RECORDS FROM MCCAMISH.                                03GV5283
//*    VL2.VCOMDR$1.PXUL.VALID.T - VALID RECORDS                        03GV5283
//*    VL2.VCOMDR$1.PXUL.INVALID(+1) - ERROR REPORT                     03GV5283
//*******************************************************************   03GV5283
//*VALPXUL  EXEC PGM=PNOWPXUV,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*PXULIN   DD  DSN=VL2.VCOMDR$1.PXUL.T,DISP=SHR                        SA012025
//*PXULVALD DD  DSN=VL2.VCOMDR$1.PXUL.VALID.T,                          SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,50),RLSE)                                SA012025
//*PXULERR  DD  DSN=VL2.VCOMDR$1.PXUL.INVALID(+1),                      SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=MODELDCB                                            SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     03GV5283
//*******************************************************************   03GV5283
//* CONVERT VALID PXUL RECORDS INTO MASTERS                             03GV5283
//*******************************************************************   03GV5283
//*CNVPXUL  EXEC PGM=PNOWPXUC,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*PXULREC  DD  DSN=VL2.VCOMDR$1.PXUL.VALID.T,                          SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL2.VCOMDR$1.PXULMSTR.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     03GV5283
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL2.VCOMDR$1.PXULMSTR.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL2.VCOMDR$1.PXULMSTR.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*    SORT FIELDS=COPY,SKIPREC=1                                       SA012025         
//*                                                                     SA012025         
//*******************************************************************   98DL0838
//*    VUL2 SECTION                                                     98DL0838
//*******************************************************************   98DL0838
//* VALIDATE TRIMARK'S VUL GPB=06 RECORDS                               98DL0838
//*    VL1.VCOMDR$1.VUL2VAL.T - VALID RECORDS                           98DL0838
//*    VL1.VCOMDR$1.VUL2INV(+1) - ERROR REPORT                          98DL0838
//*******************************************************************   98DL0838
//*VALTRI6  EXEC PGM=PNOWVU2V,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//**ULIN    DD  DSN=P11.UMVUL$D2.MLCM,DISP=SHR                          SA012025
//*VULIN    DD  DSN=VL2.VCOMDR$1.MLCM.T,DISP=SHR                        SA012025
//*VULVALD  DD  DSN=VL1.VCOMDR$1.VUL2VAL.T,                             SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(50,50),RLSE)                                SA012025
//*VULERR   DD  DSN=VL1.VCOMDR$1.VUL2INV(+1),                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             SPACE=(TRK,(50,50),RLSE),                               SA012025
//*             DCB=MODELDCB                                            SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     98DL0838
//*******************************************************************   98DL0838
//* CONVERT VALID VUL2 RECORDS INTO MASTERS                             98DL0838
//*******************************************************************   98DL0838
//*CNVTRI6  EXEC PGM=PNOWVU2C,REGION=4096K,COND=(0,NE)                  SA012025
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          SA012025
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        SA012025
//*VULREC   DD  DSN=VL1.VCOMDR$1.VUL2VAL.T,                             SA012025
//*             DISP=SHR                                                SA012025
//*MASTOUTS DD  DSN=VL1.VCOMDR$1.VUL2MSTR.T1,                           SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025
//**             DCB=(RECFM=U,BLKSIZE=4253)                             SA012025
//*             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                     SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSABOUT DD  SYSOUT=D                                                SA012025
//*SYSDBOUT DD  SYSOUT=D                                                SA012025
//*SYSUDUMP DD  SYSOUT=D                                                SA012025
//*                                                                     98DL0838
//*SORT     EXEC PGM=SORT                                               SA012025         
//*SORTIN   DD  DSN=VL1.VCOMDR$1.VUL2MSTR.T1,DISP=SHR                   SA012025         
//*SORTOUT  DD  DSN=VL1.VCOMDR$1.VUL2MSTR.T,                            SA012025         
//*             DISP=(,CATLG,DELETE),                                   SA012025         
//*             SPACE=(CYL,(60,25),RLSE),                               SA012025         
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                     SA012025         
//*SYSOUT   DD  SYSOUT=*                                                SA012025         
//*SYSPRINT DD  SYSOUT=*                                                SA012025         
//*SYSIN    DD  *                                                       SA012025         
//*    SORT FIELDS=COPY,SKIPREC=1                                       SA012025         
//*                                                                     SA012025         
//********************************************************************* 98DL0838
//*  BACKUP TRIMARK VUL2 COMMISSION FILES                               98DL0838
//********************************************************************* 98DL0838
//*COPYT6  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*COPYT6  EXEC PGM=SORT,REGION=256K,                                   SA012025
//*             COND=(0,NE)                                             SA012025
//**SYSUT1    DD DSN=P11.UMVUL$D2.MLCM,                                 SA012025
//*SORTIN    DD DSN=P11.UMVUL$D2.MLCM,                                  SA012025
//*             DISP=SHR                                                SA012025
//**SYSUT2    DD DSN=VL1.VCOMDR$1.VUL2BKUP(+1),                         SA012025
//*SORTOUT    DD DSN=VL1.VCOMDR$1.VUL2BKUP(+1),                         SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    SA012025
//*             SPACE=(TRK,(60,10),RLSE)                                SA012025
//*SYSUDUMP  DD SYSOUT=D                                                SA012025
//*SYSPRINT  DD SYSOUT=*                                                SA012025
//*SYSOUT    DD SYSOUT=*                                                SA012025
//*SYSIN     DD *                                                       SA012025
//*           SORT FIELDS=COPY                                          SA012025
//*                                                                     SA012025
//*                                                                     98DL0838
//*******************************************************************   98DL0838
//*    MAGNASTAR SECTION                                                98DL0838
//*******************************************************************   DS000402
//* CREATE MAGNASTAR'S  GPB=16 COMMISSION RECORDS                       DS000402
//*    VL1.VCOMDR$1.MGNAVAL(+1) VALID RECORDS                           DS000402
//*    VL1.VCOMDR$1.MGNA.NOTVAL(+1) - ERROR REPORT                      DS000402
//*******************************************************************   DS000402
//MAGNA    EXEC PGM=PNOWMGNA,REGION=4096K,COND=(0,NE)                   DS000402
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS000402
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS000402
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS000402
//*SINFLAT DD  DSN=P11.UMGNA$D2.MGCM,DISP=SHR                           MN040161
//MSINFLAT DD  DSN=VL2.VCOMDR$1.MGCM.T,DISP=SHR                         MN040161
//*                                                                     00300002
//MSOUTCOM DD  DSN=VL1.VCOMDR$1.MGNAVAL(+1),                            DS000402
//             DISP=(,CATLG,DELETE),                                    DS000402
//             LABEL=(,SUL),                                            00380000
//             SPACE=(TRK,(300,150),RLSE),                              00380000
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               00380000
//*                                                                     00300002
//MSNOTVAL DD  DSN=VL1.VCOMDR$1.MGNA.NOTVAL(+1),                        DS000402
//             DISP=(,CATLG,DELETE),                                    DS000402
//             UNIT=SYSDA,                                              DS000402
//             SPACE=(TRK,(50,50),RLSE),                                DS000402
//             DCB=(MODELDCB,RECFM=FBA,LRECL=151,DSORG=PS)              DS000402
//*  PROFILE                                                            00300002
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR,           00300002
//             DCB=(OPTCD=R,BLKSIZE=7015)                               00300002
//*  MGROUP VSAM FILE                                                   00300002
//VSAMGRUP  DD  DSN=VISS2.ISSGROUK,DISP=SHR                             00300002
//*  GAIF  FILE                                                         00300002
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR,                   00300002
//             DCB=(OPTCD=R,BLKSIZE=8602)                               00300002
//*                                                                     00300002
//SYSOUT   DD  SYSOUT=*                                                 DS000402
//SYSABOUT DD  SYSOUT=D                                                 DS000402
//SYSDBOUT DD  SYSOUT=D                                                 DS000402
//SYSUDUMP DD  SYSOUT=D                                                 DS000402
//*                                                                     DS000402
//********************************************************************* DS000402
//*  BACKUP MAGNASTAR COMMISSION FILES                                  DS000402
//********************************************************************* DS000402
//*COPYT7  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYT7  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              DS000402
//*SYSUT1    DD DSN=P11.UMGNA$D2.MGCM,                                  RAINCODE
//SORTIN    DD DSN=P11.UMGNA$D2.MGCM,                                   RAINCODE
//             DISP=SHR                                                 DS000402
//*SYSUT2    DD DSN=VL1.VCOMDR$1.MGNABK(+1),                            RAINCODE
//SORTOUT    DD DSN=VL1.VCOMDR$1.MGNABK(+1),                            RAINCODE
//             UNIT=SYSDA,                                              DS000402
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     DS000402
//             SPACE=(TRK,(60,10),RLSE)                                 DS000402
//SYSUDUMP  DD SYSOUT=D                                                 DS000402
//SYSPRINT  DD SYSOUT=*                                                 DS000402
//SYSOUT    DD SYSOUT=*                                                 DS000402
//SYSIN     DD *                                                        RAINCODE
             SORT FIELDS=COPY                                           RAINCODE
/*                                                                      RAINCODE
//*                                                                     DS000402
//********************************************************************* 00RB0030
//*  SCUP ALL THE VALIDITY ERRORS INTO A SINGLE FILE WHICH              00RB0030
//*  WILL BE SENT TO INFOPAC IN THE JOB VCOMDR$2                        00RB0030
//********************************************************************* 00RB0030
//*SCUPERR  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                    RAINCODE
//SCUPERR  EXEC PGM=SORT,REGION=256K,                                   RAINCODE
//           COND=(0,NE)                                                00RB0030
//*                                                                     00RB0030
//SYSUDUMP DD  SYSOUT=D                                                 00RB0030
//SYSPRINT DD  SYSOUT=*                                                 00RB0030
//SYSOUT   DD  SYSOUT=*                                                 00RB0030
//*                                                                     00RB0030
//*SYSUT1   DD  DSN=VL1.VCOMDR$1.VDXR(+1),DISP=SHR                      RAINCODE
//SORTIN   DD  DSN=VL1.VCOMDR$1.VDXR(+1),DISP=SHR                       RAINCODE
//*         DD  DSN=VL1.VCOMDR$1.VTNOTVAL(+1),DISP=SHR                  SA012025
//*         DD  DSN=VL1.VCOMDR$1.NOTVAL(+1),DISP=SHR                    SA012025
//*         DD  DSN=VL1.VCOMDR$1.UBNOTVAL(+1),DISP=SHR                  SA012025
//*         DD  DSN=VL1.VCOMDR$1.MVLINVAL(+1),DISP=SHR                  SA012025
//*         DD  DSN=VL1.VCOMDR$1.MVL3INVL(+1),DISP=SHR                  SA012025
//         DD  DSN=VL1.PWVD0$01.UEPINVAL(0),DISP=SHR                    PM400627
//*         DD  DSN=VL1.VCOMDR$1.VULINVAL(+1),DISP=SHR                  SA012025
//*         DD  DSN=VL1.VCOMDR$1.MULINVAL(+1),DISP=SHR                  SA012025
//*         DD  DSN=VL1.VCOMDR$1.VUL2INV(+1),DISP=SHR                   SA012025
//         DD  DSN=VL1.VCOMDR$1.MGNA.NOTVAL(+1),DISP=SHR                DS000402
//         DD  DSN=VL1.PWVD0$01.MVL2.INVALID(0),DISP=SHR                PM400627
//         DD  DSN=VL1.PWVD0$01.UPF.INVALID(0),DISP=SHR                 PM400627
//*         DD  DSN=VL2.VCOMDR$1.PXUL.INVALID(+1),DISP=SHR              SA012025
//*                                                                     00RB0030
//*SYSUT2   DD  DSN=VL1.VCOMDR$1.ERRLIST(+1),                           RAINCODE
//SORTOUT   DD  DSN=VL1.VCOMDR$1.ERRLIST(+1),                           RAINCODE
//             UNIT=SYSDA,                                              00RB0030
//             DISP=(,CATLG,DELETE),                                    00RB0030
//             SPACE=(TRK,(25,2),RLSE),                                 00RB0030
//             DCB=(MODELDCB)                                           00RB0030
//SYSIN     DD *                                                        RAINCODE
             SORT FIELDS=COPY                                           RAINCODE
/*                                                                      RAINCODE
//*                                                                     00RB0030
//********************************************************************* 00762307
//*  SCRATCH DATALIFE AND TRIMARK DATASETS                              102RPJ94
//*  DELETE ALL GENERATIONS OF INPUT FILES                              00762509
//********************************************************************* 00762607
//SCRTCH3  EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE)                      96ND0315
//SYSPRINT DD  SYSOUT=*                                                 00762907
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRSB),DISP=SHR                  00763014
//*                                                                     00763107
//********************************************************************* 00767908
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       00768009
//*  MTCOMM1 -  VEP COMMISSION FILE                                     00768109
//********************************************************************* 00768208
//*MTCOMM1  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UVSUR$D1.VSCM.G0001V00,                         RAINCODE
//MTCOMM1  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//                       COND=(0,NE)                                    RAINCODE
//*                                                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//*                                                                     RAINCODE
//SORTOUT   DD  DSN=P11.UVSUR$D1.VSCM.G0001V00,                         RAINCODE
//             UNIT=SYSDA,                                              00769000
//             DISP=(,CATLG,DELETE),                                    00769100
//             SPACE=(TRK,(1,1),RLSE),                                  00769219
//             DCB=(MODELDCB,RECFM=FB,LRECL=581,DSORG=PS)               03RJ4210
//SYSPRINT DD  SYSOUT=*                                                 00769400
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
             SORT FIELDS=COPY                                           RAINCODE
/*                                                                      RAINCODE
//*                                                                     00770000
//********************************************************************* 102RPJ94
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       102RPJ94
//*  MTCOMM2 -  TRIMARK VARIABLE COLI COMMISSION FILE                   102RPJ94
//********************************************************************* 102RPJ94
//*MTCOMM2  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UVCOL$D2.VCCM.G0001V00,                         RAINCODE
//*MTCOMM2  EXEC  PGM=SORT,REGION=512K,                                 SA012025
//*                       COND=(0,NE)                                   SA012025
//**                                                                    SA012025
//*SORTIN   DD  DUMMY                                                   SA012025
//**                                                                    SA012025
//*SORTOUT  DD  DSN=P11.UVCOL$D2.VCCM.G0001V00,                         SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,1),                                          SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=300,DSORG=PS)              SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSIN    DD  *                                                       SA012025
//*    SORT FIELDS=COPY                                                 SA012025
//*                                                                     SA012025
//*                                                                     102RPJ94
//********************************************************************* 96DL0316
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       96DL0316
//*  MTCOMM3 -  TRIMARK ULI COLI COMMISSION FILE                        96DL0316
//********************************************************************* 96DL0316
//*MTCOMM3  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UUCOL$D2.UCCM.G0001V00,                         RAINCODE
//*MTCOMM3  EXEC  PGM=SORT,REGION=512K,                                 SA012025
//*                       COND=(0,NE)                                   SA012025
//**                                                                    SA012025
//*SORTIN   DD  DUMMY                                                   SA012025
//**                                                                    SA012025
//*SORTOUT  DD  DSN=P11.UUCOL$D2.UCCM.G0001V00,                         SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,1),                                          SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=275,DSORG=PS)              SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSIN    DD  *                                                       SA012025
//*    SORT FIELDS=COPY                                                 SA012025
//*                                                                     SA012025
//*                                                                     95DL1152
//********************************************************************* 01OF0738
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       01OF0738
//*  MTCOM3 -  MCCAMISH ULI BOLI COMMISSION FILE                        01OF0738
//********************************************************************* 01OF0738
//*MTCOM3A  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UBOLI$D2.BLCM.G0001V00,                         RAINCODE
//*MTCOM3A  EXEC  PGM=SORT,REGION=512K,                                 SA012025
//*                       COND=(0,NE)                                   SA012025
//**                                                                    SA012025
//*SORTIN   DD  DUMMY                                                   SA012025
//**                                                                    SA012025
//*SORTOUT  DD  DSN=P11.UBOLI$D2.BLCM.G0001V00,                         SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,1),                                          SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=300,DSORG=PS)              SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSIN    DD  *                                                       SA012025
//*    SORT FIELDS=COPY                                                 SA012025
//*                                                                     SA012025
//*                                                                     01OF0738
//********************************************************************* 95DL1152
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       95DL1152
//*  MTCOMM4 -  TRIMARK MEVL COMMISSION FILE                            95DL1152
//********************************************************************* 95DL1152
//*MTCOMM4  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UMEVL$D2.MVCM.G0001V00,                         RAINCODE
//*MTCOMM4  EXEC  PGM=SORT,REGION=512K,                                 SA012025
//*                       COND=(0,NE)                                   SA012025
//**                                                                    SA012025
//*SORTIN   DD  DUMMY                                                   SA012025
//**                                                                    SA012025
//*SORTOUT  DD  DSN=P11.UMEVL$D2.MVCM.G0001V00,                         SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,1),                                          SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=400,DSORG=PS)              SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSIN    DD  *                                                       SA012025
//*    SORT FIELDS=COPY                                                 SA012025
//*                                                                     SA012025
//*                                                                     96DL0316
//********************************************************************* 99RB0943
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       99RB0943
//*  MTCOM4A -  TRIMARK MEVL3 COMMISSION FILE                           99RB0943
//********************************************************************* 99RB0943
//*MTCOM4A  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UMEV3$D2.M3CM.G0001V00,                         RAINCODE
//*MTCOM4A  EXEC  PGM=SORT,REGION=512K,                                 SA012025
//*                       COND=(0,NE)                                   SA012025
//**                                                                    SA012025
//*SORTIN   DD  DUMMY                                                   SA012025
//**                                                                    SA012025
//*SORTOUT  DD  DSN=P11.UMEV3$D2.M3CM.G0001V00,                         SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,1),                                          SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=401,DSORG=PS)              SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSIN    DD  *                                                       SA012025
//*    SORT FIELDS=COPY                                                 SA012025
//*                                                                     SA012025
//*                                                                     99RB0943
//********************************************************************* 96ND0315
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILE                        96ND0315
//*  MTCOMM5 -  UEP COMMISSION FILE                                     96ND0315
//********************************************************************* 96ND0315
//*MTCOMM5  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UULEP$D1.ULCM.G0001V00,                         RAINCODE
//MTCOMM5  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//                       COND=(0,NE)                                    RAINCODE
//*                                                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//*                                                                     RAINCODE
//SORTOUT  DD  DSN=P11.UULEP$D1.ULCM.G0001V00,                          RAINCODE
//             UNIT=SYSDA,                                              96ND0315
//             DISP=(,CATLG,DELETE),                                    96ND0315
//             SPACE=(TRK,(1,1),RLSE),                                  96ND0315
//             DCB=(MODELDCB,RECFM=FB,LRECL=581,DSORG=PS)               03RJ4210
//SYSPRINT DD  SYSOUT=*                                                 96ND0315
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY                                                  RAINCODE
/*                                                                      RAINCODE
//*                                                                     96ND0315
//********************************************************************* 96DL0318
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       96DL0318
//*  MTCOMM6 -  TRIMARK VUL COMMISSION FILE                             96DL0318
//********************************************************************* 96DL0318
//*MTCOMM6  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.USVUL$D2.SVCM.G0001V00,                         RAINCODE
//*MTCOMM6  EXEC  PGM=SORT,REGION=512K,                                 SA012025
//*                       COND=(0,NE)                                   SA012025
//**                                                                    SA012025
//*SORTIN   DD  DUMMY                                                   SA012025
//**                                                                    SA012025
//*SORTOUT  DD  DSN=P11.USVUL$D2.SVCM.G0001V00,                         SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,1),                                          SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=450,DSORG=PS)              SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSIN    DD  *                                                       SA012025
//*    SORT FIELDS=COPY                                                 SA012025
//*                                                                     SA012025
//*                                                                     96DW0317
//********************************************************************* 97DL1277
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILE                        97DL1277
//*  MTCOMM8 -  MUL / PXUL COMMISSION FILE                              03GV5283
//********************************************************************* 97DL1277
//*MTCOMM8  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UMULC$D2.MUCM.G0001V00,                         RAINCODE
//*MTCOMM8  EXEC  PGM=SORT,REGION=512K,                                 SA012025
//*                       COND=(0,NE)                                   SA012025
//**                                                                    SA012025
//*SORTIN   DD  DUMMY                                                   SA012025
//**                                                                    SA012025
//*SORTOUT  DD  DSN=P11.UMULC$D2.MUCM.G0001V00,                         SA012025
//*             UNIT=SYSDA,                                             SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,(1,1),RLSE),                                 SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=450,DSORG=PS)              SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSIN    DD  *                                                       SA012025
//*    SORT FIELDS=COPY                                                 SA012025
//*                                                                     SA012025
//*                                                                     97DL1277
//********************************************************************* 98DL0838
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       98DL0838
//*  MTCOMM9 -  TRIMARK VUL2 COMMISSION FILE                            98DL0838
//********************************************************************* 98DL0838
//*MTCOMM9  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UMVUL$D2.MLCM.G0001V00,                         RAINCODE
//*MTCOMM9  EXEC  PGM=SORT,REGION=512K,                                 SA012025
//*                       COND=(0,NE)                                   SA012025
//**                                                                    SA012025
//*SORTIN   DD  DUMMY                                                   SA012025
//**                                                                    SA012025
//*SORTOUT  DD  DSN=P11.UMVUL$D2.MLCM.G0001V00,                         SA012025
//*             DISP=(,CATLG,DELETE),                                   SA012025
//*             SPACE=(TRK,1),                                          SA012025
//*             DCB=(MODELDCB,RECFM=FB,LRECL=350,DSORG=PS)              SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SYSIN    DD  *                                                       SA012025
//*    SORT FIELDS=COPY                                                 SA012025
//*                                                                     SA012025
//*                                                                     98DL0838
//********************************************************************          
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                               
//*  MTCOMMA -  POLICY LINK MVL2 COMMISSION FILE                                
//********************************************************************          
//*MTCOMMA  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=RE1.PLNKD$00.COMM.CONV.G0001V00,                    RAINCODE
//MTCOMMA  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//               COND=(0,NE)                                            RAINCODE
//*                                                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//*                                                                     RAINCODE
//SORTOUT   DD  DSN=RE1.PLNKD$00.COMM.CONV.G0001V00,                    RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,1),                                                   
//             DCB=(MODELDCB,RECFM=FB,LRECL=589,DSORG=PS)                       
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY                                                  RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//********************************************************************  DS000402
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       DS000402
//*  FOR MGCM - MAGNASTAR COMMISSION FILE                               DS000402
//********************************************************************  DS000402
//*MTMGNA   EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.UMGNA$D2.MGCM.G0001V00,                         RAINCODE
//MTMGNA   EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//                       COND=(0,NE)                                    RAINCODE
//*                                                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//*                                                                     RAINCODE
//SORTOUT   DD  DSN=P11.UMGNA$D2.MGCM.G0001V00,                         RAINCODE
//             DISP=(,CATLG,DELETE),                                    DS000402
//             SPACE=(TRK,1),                                           DS000402
//             DCB=(MODELDCB,RECFM=FB,LRECL=350,DSORG=PS)               02IA3355
//SYSPRINT DD  SYSOUT=*                                                 DS000402
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY                                                  RAINCODE
/*                                                                      RAINCODE
//****************************************************                                                                    
