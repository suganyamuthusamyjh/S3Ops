//**********************************************************************00040022
//*                                                                    *00020022
//*  PROC:  PWMD1000                                                   *00030022
//*                                                                    *00040022
//*  PRODUCTION JOB: PWMD0$02                                          *00050022
//*                                                                    *00060022
//*  APPLICATION: DAILY COMMISSIONS                                    *00070022
//*                                                                    *00080022
//*  WHEN RUN:  DAILY                                                  *00090022
//*                                                                    *00100022
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *DS981158
//*                                                                    *00120022
//*  FUNCTION:  PNO ERRORS AND BALANCING                               *00150022
//*                                                                    *00150139
//*---------------------------------------------------------------------00150239
//*                                                                     00150339
//*   EFF/REV    PR.      CHGD                                          00150439
//*    DATE      NO.      BY                  REASON                    00150539
//*  --------  --------  -----------    ------------------------        00150639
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
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT            RAINCODE
//*                                     TO SUPPORT IN RAINCODE.         RAINCODE
//*  05/15/23  PM458803  COGNIZANT -    PROJECT: @LAST CONVERSION       AS458803
//*                      ANKANA SAHA    INTEGRATION(#458803)            AS458803
//*                      (SAHAANK)      - U/V/F CONVERSION              AS458803
//*  02/21/22  PM458803  COGNIZANT -    PROJECT: @LAST CONVERSION       AS458803
//*                      ANKANA SAHA    INTEGRATION(#458803)            AS458803
//*                      (SAHAANK)      - PNO/MDO CONVERSION            AS458803
//*                                     - COMMENT OUT PNO FILES         AS458803
//*  11/12/18  P#340710  RABINDRA       MFT CHANGES                     P#340710
//*  09/28/15  252962    SOMASHIS       SEPARATE LTC POLICIES FROM THE  PM252962
//*                      CHATTERJEE     PNO POLICIES AND CREATE A NEW   PM252962
//*                                     LTCDATA FILE.                   PM252962
//*                                                                     PM252962
//*  12/02/13  152834    KANAI DUTTA    DOCDIRECT/INFOPAC REPORT        PM152834
//*                                     RIS1L25 PNO GA/DAILY ERROR      PM152834
//*                                     LISTING.                        PM152834
//*  10/27/11   64939    CTS            CHANGED LRECL OF FEW FILES      CTS64939
//*                                     FOR COMPILER OPTION CHANGE.     CTS64939
//*  10/17/11   64939    CTS            ADDED NEW STEPLIB FOR           CTS64939
//*                                     COMPILER OPTION CHANGE.         CTS64939
//*  06/18/08  CQ42651   SHRISHANT      STOP PRINTING THE REPORT        SD042651
//*                                     P11.PWMD0$01.WDLLP              SD042651
//*  02/27/08  CQ20019   R LUNDIN       CREATE COMMA DELIMITED FILES    RL020019
//*                                     FROM THE PNO GENEDIT ERROR      RL020019
//*                                     RECORDS IN STEP PWMD0235 AND    RL020019
//*                                     FTP FILES IN NEW STEP PWMD0236  RL020019
//*  08/21/07  CQ31634   R LUNDIN       ADD DISTRIBUTION CHANNEL FILE   RL031634
//*                                     FOR PNO ERROR REPORTING         RL031634
//*  07/12/07  CQ31772   M JHA          ADD LIFEPRO VALIDATION ERROR    MJ031772
//*                                     REPORT TO INFOPAC               MJ031772
//*  04/02/07  CQ28495   R LUNDIN       REMOVE P11.PWGD0$02.DATEPARM(0) CQ028495
//*                                     INPUT FILE FROM STEP PWMD0211   CQ028495
//*                                     TO FIX INCORRECT DATE ON OUTPUT CQ028495
//*  09/12/05  CQ6839    SRIKANTA       STOP PRINTING THE REPORT        CQ006839
//*                                     P11.PWMD0$01.WDLUP TO C04       CQ006839
//*  03/19/04  CQ5593    VAL RICHARD    ADD STEP TO CREATE GA ERROR LIST04VR5593
//*                                     DATA AND ERROR TRLR FILES.      04VR5593
//*                                     ADD TWO STEPS TO COPY DATA AND  04VR5593
//*                                     TRLR FILES TO GDG FOR FTP       04VR5593
//*                                     PROCESS.                        04VR5593
//*  10/10/03  RPRC2271  CMP            ADD WDLLP TO INFOPAC RIS1L754   01OF0668
//*  08/03/01  C0100668  INDRASHREE     EARNED MASKS FOR LIFEPRO        01OF0668
//*                      (IMR OFFSITE)                                  01OF0668
//*  09/28/00  RPRC1390   J LABBE       MADE PERMANENT CHANGES MADE     00JL1390
//*                                     IN RPRC1357.                    00JL1390
//*  08/23/00  RPRC1357   J LABBE       INCREASED SPACE PARM FOR FILE   00JL1357
//*                                     P10.PWMD0$02.WD10.T(+1) IN      00JL1357
//*                                     STEPS PWMD0240 AND PWMD0245.    00JL1357
//*                                     INCREASED NUMBER OF SORTWORK    00JL1357
//*                                     FILES IN STEP PWDM0245.         00JL1357
//*                                     INCREASE SPACE PARM FOR FILE    00JL1357
//*                                     P10.PWMD0$02.WD111 (+1) IN      00JL1357
//*                                     STEP PWMD0250.                  00JL1357
//*  06/17/00  RPRC1310   R LUNDIN      INCREASE SPACE PARM FOR FILE    1310RL00
//*                                     P10.PWMD0$02.WD10.T(+2)         1310RL00
//*  04/25/00   MG990176 B SMITH        FIXED MISPLACED '/*' PROD PROB  DS990176
//*  04/21/00   MG990176 IMR            MA ELIMINATION PROJECT -        MG990176
//*                                 --  REMOVED STEP PWMD0205(DA ERROR  MG990176
//*                                     STEP) AND THE DA ERROR REPORT   MG990176
//*                                     (WD201) FROM INFOPAC.           MG990176
//*                                 --  REMOVED DA SPECIFIC STEP -      MG990176
//*                                     PWMD0225 AND WD112 FROM INFOPAC.MG990176
//*                                 --  DUMMIED WDDA IN STEP PWMD0220   MG990176
//*                                     & WDCM IN STEP PWMD0217.        DS990176
//*  08/23/99             R MACDONALD   INCREASE SPACE PARM FOR FILE    DS981158
//*                                     P10.PWMD0$02.WD10.T(+2)         DS981158
//*                                     TRK 1,1 TO TRK 5,1.             DS981158
//*  08/20/99             A MOSCATO     INCREASE SPACE PARM FOR FILE    DS981158
//*                                     P10.PWMD0$02.WD10.T FROM        DS981158
//*                                     TRK 1,1 TO TRK 15,1.            DS981158
//*  04/26/99  98-1158    BRYANT SMITH  CHANGES FOR THE BDAM TO VSAM    DS981158
//*  07/31/98     M932    C. POLITO     ADD WD111 TO INFOPAC AND COMMENT        
//*                                     OUT JESSCUP                             
//*  10/24/96     M647    C. POLITO     UPDATE NEW 5.2 VERSION OF      *00020022
//*                                     INFOPAC                        *00020022
//*  10/20/95     M421    K. CRONIN     CHANGE RCGEN STEP IN INFOPAC            
//*                                         TO ALLOW AN RC=12                   
//*  09/06/95  PR 950816  P. HARVEY     ADDED 4 REPORTS TO INFOPAC STEP         
//*                                     COMMENTED OUT JESSCUPS: JSCUP001        
//*                                     JSCUP002, JSCUP004 & JSCUP005.          
//*                                     CHGED MGR FROM ROSS VROOM TO            
//*                                     LINDA TOOMEY.                           
//*  05/14/93    M 533   A. CAMPBELL    ADD INFOPAC AND COMMENT                 
//*                                     OUT JSCUP003                            
//*  01/11/93    M 335   J. WARD        INCREASE  COPIES TO WD201,WD202.        
//*                                                                             
//*  09/24/92   PR 094   M. FELIZARDO   ADD MCOLI DATASET TO ALL PLACES 094MCF92
//*                                     THAT MGROUP APPEARS.            094MCF92
//*  03/06/92   PR 050   L. KNAPP       ADD ONE COPY OF DA AND GA       050LOK92
//*                                     ERROR LISTS.                    050LOK92
//*  02/03/92   PR 028   L. KNAPP       CHANGED STEPS COPY01 AND        028LOK91
//*                                     COPY01A TO ALLOW INPUT FILES    028LOK91
//*                                     TO BE SAVED IN RECFM=U ON DASD. 028LOK91
//*  11/01/91   PR 064   M. FELIZARDO   ADDED BACKUP OD DATALIFE        064MCF91
//*                                     MASTERS (P11.PWMD0$02.WDLM) AND 064MCF91
//*                                     PRINTING OF EARNED MARK REPORT  064MCF91
//*                                     (P11.PWMD0$01.WDLUP)            064MCF91
//*  06/24/91   PR 038   L. KNAPP       REMOVED REGION TABLE FILE       038LOK91
//*                                     FROM STEPS PWMD0205 AND         038LOK91
//*                                     PWMD0210.                       038LOK91
//*                                     REMOVED BLKSIZE AND ADDED       038LOK91
//*                                     DSORG=PS, WHERE APPROPRIATE.    038LOK91
//*                                     INCREASED REGION SIZE ON        038LOK91
//*                                     JESSCUP STEP.                   038LOK91
//*                                                                     038LOK91
//*  10/10/90   PR 198   P. DOYLE       CHANGED LABEL PROCESSING ON DA  198PDD90
//*                                     AND GA DAILY EDITTED MASTER     198PDD90
//*                                     ERROR LIST TO CORRECT DATE IN   198PDD90
//*                                     HEADING                         198PDD90
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       00151347
//*                                                                     00151439
//*  LAST UPDATED:  APRIL 5, 1988          BY:  S. BRASSARD            *00152039
//*                                                                    *00160022
//**********************************************************************00170022
//*                                                                     00180035
//*     THIS PROGRAM USES THE DYNAMIC SORTWK0 ALLOCATION METHOD         00200035
//*     SHOULD MORE OR LESS SPACE BE REQUIRED, INCLUDE A PARM           00210035
//*     IN THE FORMAT                                                   00220035
//*           SORT1=AXXYYYYYYYY                                         00230035
//*     A          A CONSTANT 'D' INDICATING DAILY PROCESSING           00240035
//*     XX         NUMBER OF SORTWK0'S                                  00250035
//*     YYYYYYYY   ESTIMATED FILE SIZE                                  00260035
//******************************************************************    00270035
//*     DEFAULTS: SORTWK0'S = 03, FILE-SIZE = 00000500                  00280035
//******************************************************************    00290035
//*                                                                     00300035
//          PROC SORT1=D0300000500,SORT2=0500005000                     00310000
//PWMD0200 EXEC PGM=IDCAMS,REGION=256K                                  00320038
//SYSPRINT DD  SYSOUT=*                                                 00330000
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD1004),DISP=SHR                  00340000
//*                                                                     00350000
//*                                                                     00360035
//*    DA ERROR LIST                                                    00370035
//*PWMD0205 EXEC PGM=PNOWDG01,REGION=4096K,PARM=&SORT1                  MG990176
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=ES1.LE.SCEERUN,DISP=SHR                             MG990176
//*SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                               MG990176
//*INERROR  DD  DSN=P11.PWMD0$01.WD05D(0),DISP=SHR,LABEL=(,SUL)         MG990176
//*ERRLIST  DD  DSN=P10.PWMD0$02.WD201(+1),DISP=(,CATLG,DELETE),        MG990176
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    MG990176
//*             DCB=(MODELDCB,LRECL=133,RECFM=FBA,DSORG=PS)             MG990176
//*SYSUDUMP DD  SYSOUT=D                                                MG990176
//*SYSOUT   DD  SYSOUT=*                                                MG990176
//*SORTMSG  DD  SYSOUT=*                                                MG990176
//*                                                                     MG990176
//*                                                                     MG990176
//*COMMENTED OUT DUE TO INFOPAC,;  9/95  POH  PR# 950816                00500000
//*GTP LIB STEP TAKEN OUT 4/99, PR#981158                               00570035
//*****************************************************************     00580035
//*     THIS PROGRAM USES THE DYNAMIC SORTWK0 ALLOCATION METHOD         00590035
//*     SHOULD MORE OR LESS SPACE BE REQUIRED, INCLUDE A PARM           00600035
//*     IN THE FORMAT                                                   00610035
//*           SORT1=AXXYYYYYYYY                                         00620035
//*     A          A CONSTANT 'D' INDICATING DAILY PROCESSING           00630035
//*     XX         NUMBER OF SORTWK0'S                                  00640035
//*     YYYYYYYY   ESTIMATED FILE SIZE                                  00650035
//******************************************************************    00660035
//*     DEFAULTS: SORTWK0'S = 03, FILE-SIZE = 00000500                  00670035
//******************************************************************    00680035
//*    GA ERROR LIST                                                    00690035
//PWMD0210 EXEC PGM=PNOWDG01,REGION=4096K,PARM=&SORT1,                  00700039
//          COND=(0,NE)                                                 00710035
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00730000
//INERROR  DD  DSN=P11.PWMD0$01.WD06D(0),DISP=SHR,LABEL=(,SUL)          00750035
//*ERRLIST  DD  DSN=P10.PWMD0$02.WD202(+1),DISP=(NEW,CATLG,DELETE),     PM152834
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    PM152834
//*             DCB=(MODELDCB,LRECL=134,RECFM=FB,DSORG=PS)              PM152834
//ERRLIFE  DD  DSN=P10.PWMD0$02.WD202.ERRLIFE(+1),                      PM152834
//             DISP=(NEW,CATLG,DELETE),                                 PM152834
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     PM152834
//             DCB=(MODELDCB,LRECL=134,RECFM=FB,DSORG=PS)               PM152834
//ERRLTC   DD  DSN=P10.PWMD0$02.WD202.ERRLTC(+1),                       PM152834
//             DISP=(NEW,CATLG,DELETE),                                 PM152834
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     PM152834
//             DCB=(MODELDCB,LRECL=134,RECFM=FB,DSORG=PS)               PM152834
//SYSUDUMP DD  SYSOUT=D                                                 00790000
//SYSOUT   DD  SYSOUT=*                                                 00800000
//SORTMSG  DD  SYSOUT=*                                                 00810000
//*                                                                     00820000
//******************************************************************    04VR5593
//* THIS STEP WILL CREATE A COMMISSION ERROR FILE CQ5593           *    04VR5593
//******************************************************************    04VR5593
//PWMD0211 EXEC PGM=PNOWCOMH,REGION=4096K,PARM=P,                       04VR5593
//          COND=(0,NE)                                                 04VR5593
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           04VR5593
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           04VR5593
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         04VR5593
//ERRMSGS  DD  DSN=P12.COMMXXXX.ERRMSGS,DISP=SHR                        04VR5593
//DATAIN   DD  DSN=P11.PWMD0$01.WD06D(0),                               04VR5593
//             DISP=SHR,LABEL=(,SUL)                                    04VR5593
//*     VSAM CHANNEL-INFO FILE                                          RL031634
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         RL031634
//DATAOUT  DD  DSN=P12.PWMD0$02.PNODATA(+1),                            04VR5593
//             DISP=(,CATLG),                                           04VR5593
//             SPACE=(CYL,(300,300),RLSE),                              04VR5593
//             DCB=(MODELDCB,LRECL=175,RECFM=FB,DSORG=PS)               04VR5593
//DATAOUT1 DD  DSN=P12.PWMD0$02.LTCDATA(+1),                            PM252962
//             DISP=(,CATLG),                                           PM252962
//             SPACE=(CYL,(300,300),RLSE),                              PM252962
//             DCB=(MODELDCB,LRECL=175,RECFM=FB,DSORG=PS)               PM252962
//TRLROUT  DD  DSN=P12.PWMD0$02.PNOTRLR(+1),                            04VR5593
//             DISP=(,CATLG),                                           04VR5593
//             SPACE=(TRK,(10,15),RLSE),                                04VR5593
//             DCB=(MODELDCB,LRECL=175,RECFM=FB,DSORG=PS)               04VR5593
//SYSUDUMP DD  SYSOUT=D                                                 04VR5593
//SYSOUT   DD  SYSOUT=*                                                 04VR5593
//SORTMSG  DD  SYSOUT=*                                                 04VR5593
//*                                                                     04VR5593
//*COMMENTED OUT DUE TO INFOPAC;  9/95  POH  PR# 950816                 00830035
//*GTPLIB STEP TAKEN OUT 4/99, PR#981158                                DS981158
//*****************************************************************     00910035
//*     THIS PROGRAM USES THE DYNAMIC SORTWK0 ALLOCATION METHOD         00920035
//*     SHOULD MORE OR LESS SPACE BE REQUIRED, INCLUDE A PARM           00930035
//*     IN THE FORMAT                                                   00940035
//*           SORT2=XXYYYYYYYY                                          00950035
//*     XX         NUMBER OF SORTWK0'S                                  00960035
//*     YYYYYYYY   ESTIMATED FILE SIZE                                  00970035
//******************************************************************    00980035
//*     DEFAULTS: SORTWK0'S = 05, FILE-SIZE = 00005000                  00990035
//******************************************************************    01000035
//*    HIGHLIGHTS LISTING                                               01010035
//PWMD0215 EXEC PGM=PNOW0204,REGION=4096K,PARM=&SORT2,                  01020039
//          COND=(0,NE)                                                 01030035
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                01050000
//CLERKFIL DD  DSN=P11.PWMD0$01.WD09D(0),DISP=SHR,LABEL=(,SUL)          01060035
//HILIGHTS DD  DSN=P10.PWMD0$02.WD203(+1),DISP=(,CATLG,DELETE),         01070000
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     01080000
//             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)               038LOK91
//SYSUDUMP DD  SYSOUT=D                                                 01100000
//SORTMSG  DD  SYSOUT=*                                                 01110000
//SYSOUT   DD  SYSOUT=*                                                 01120000
//*                                                                     01130035
//*COMMENTED OUT DUE TO INFOPAC                                         01140000
//*GTPLIB SEPT TAKEN OUT 4/99, PR#981158                                DS981158
//*                                                                     01210035
//*    MASTER SELECTION FOR CLIENT CARDS                                AS458803
//*PWMD0217 EXEC PGM=PNOWCSLM,REGION=4096K,COND=(0,NE)                  AS458803
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          AS458803
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          AS458803
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        AS458803
//*INMAST   DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,LABEL=(,SUL),      AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*DAMAST   DD  DUMMY,DSN=P11.PWMD0$02.WDCM(+1),DISP=(,CATLG,DELETE),   AS458803
//*             UNIT=SYSDA,SPACE=(TRK,(500,50),RLSE),                   AS458803
//*             DCB=(MODELDCB,RECFM=VB,LRECL=4249,DSORG=PS)             AS458803
//*GAMAST   DD  DSN=P11.PWMD0$02.WGCM(+1),DISP=(,CATLG,DELETE),         AS458803
//*             UNIT=SYSDA,SPACE=(TRK,(500,50),RLSE),                   AS458803
//*             DCB=(MODELDCB,RECFM=VB,LRECL=4249,DSORG=PS)             AS458803
//*    OBMT FILE                                                        AS458803
//*OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                   AS458803
//*SYSUDUMP DD  SYSOUT=D                                                AS458803
//*SYSPRINT DD  SYSOUT=*                                                AS458803
//*SYSOUT   DD  SYSOUT=*                                                AS458803
//*                                                                     DS981158
//* VERIFY STEP FOR OBMT IN CASE OF ABEND                               DS981158
//VEROBMT  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWDOBT2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWDOBT2),DISP=SHR                    C090MIG8
//*                                                                     01400035
//PWMD0220 EXEC PGM=PNOW0200,REGION=4096K,COND=(0,NE)                   01410000
//*STEPLIB  DD  DSN=SYS1.LINKLIB,DISP=SHR                               00210015
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01420000
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01420000
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01420000
//INERROR  DD  DSN=P11.PWMD0$01.WD05D(0),DISP=SHR                       01430000
//*MASTIN   DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,LABEL=(,SUL),      AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*MASTIN   DD  DSN=P12.PWMD0$01.PNOVLI.LABEL(+0),DISP=SHR,             AS458803
//MASTIN   DD  DSN=VL2.VCOMDR$A.PVUL.LABEL,DISP=SHR,                    UV458803
//             LABEL=(,SUL),                                            AS458803
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   AS458803
//         DD  DSN=P11.PWMD0$01.PDLC.T,DISP=SHR,LABEL=(,SUL),           064MCF91
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01440042
//         DD  DSN=P11.PWMD0$01.PDLCO.T,DISP=SHR,LABEL=(,SUL),          094MCF92
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01440042
//LABLMAST DD  DSN=P10.PWMD0$02.WDLB.T,DISP=(,CATLG,DELETE),            01460043
//             LABEL=(,SUL),UNIT=SYSDA,SPACE=(TRK,(01,01),RLSE),        01470035
//             DCB=(MODELDCB,DSORG=PS,RECFM=VB,LRECL=4249,BLKSIZE=4253) 01480000
//*MASTOUT  DD  DUMMY,DSN=P10.PWMD0$02.WDDA.T,DISP=(,CATLG,DELETE),     MG990176
//MASTOUT  DD  DSN=P10.PWMD0$02.WDDA.T1,DISP=(,CATLG,DELETE),           MG990176
//             LABEL=(,SUL),UNIT=SYSDA,SPACE=(TRK,(041,041),RLSE),      01500035
//*            DCB=(MODELDCB,DSORG=PS,RECFM=U,BLKSIZE=4253)             038LOK91
//             DCB=(MODELDCB,RECFM=VB,LRECL=4249,BLKSIZE=4253)          038LOK91
//SYSOUT   DD  SYSOUT=*                                                 01520035
//SYSUDUMP DD  SYSOUT=D                                                 01530035
//*                                                                     01540000
//*******************************************************************           
//SORT     EXEC PGM=SORT                                                        
//SORTIN   DD  DSN=P10.PWMD0$02.WDDA.T1,DISP=SHR                                
//SORTOUT  DD  DSN=P10.PWMD0$02.WDDA.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(041,041),RLSE),                                      
//             DCB=(MODELDCB,RECFM=VB,LRECL=4249,BLKSIZE=4253)                  
//SYSOUT   DD  SYSOUT=*                                                 01540000
//SYSPRINT DD  SYSOUT=*                                                 01540000
//SYSIN    DD  *                                                        01540000
      SORT FIELDS=COPY,SKIPREC=1                                        01540000
//*                                                                     01540000
//*                                                                     01550000
//*PWMD0225 EXEC PGM=PNOW0210,PARM='DA',COND=(0,NE),REGION=4096K        MG990176
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=P11.TRADDATE.LINKLIB,DISP=SHR                       MG990176
//*         DD  DSN=ES1.LE.SCEERUN,DISP=SHR                             MG990176
//*MSTINPUT DD  DSN=P10.PWMD0$02.WDLB.T,DISP=(OLD,KEEP,KEEP),           MG990176
//*             LABEL=(,SUL),DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)     MG990176
//*         DD  DSN=P10.PWMD0$02.WDDA.T,DISP=(OLD,KEEP,KEEP),           MG990176
//*             LABEL=(,SUL),DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)     MG990176
//*RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                 MG990176
//*SYSOUT00 DD  DSN=NULLFILE,DCB=(RECFM=FBA,LRECL=133,BLKSIZE=3990)     MG990176
//*SYSOUT01 DD  DSN=P10.PWMD0$02.WD112(+1),DISP=(,CATLG,DELETE),        MG990176
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    MG990176
//*             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)             MG990176
//*SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SYSUDUMP DD  SYSOUT=D                                                MG990176
//*SYSOUT   DD  SYSOUT=*                                                MG990176
//*                                                                     01720000
//*COMMENTED OUT DUE TO INFOPAC;  9/95  POH  PR# 950186                 01730035
//*GTPLIB STEP TAKEN OUT 4/99, PR#981158                                038LOK91
//*                                                                     01800035
//PWMD0230 EXEC PGM=PNOW0200,REGION=4096K,COND=(0,NE)                   01810000
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//INERROR  DD  DSN=P11.PWMD0$01.WD06D(0),DISP=SHR                       01830000
//*MASTIN   DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,LABEL=(,SUL),      AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*MASTIN   DD  DSN=P12.PWMD0$01.PNOVLI.LABEL(+0),DISP=SHR,             AS458803
//MASTIN   DD  DSN=VL2.VCOMDR$A.PVUL.LABEL,DISP=SHR,                    UV458803
//             LABEL=(,SUL),                                            AS458803
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   AS458803
//         DD  DSN=P11.PWMD0$01.PDLC.T,DISP=SHR,LABEL=(,SUL),           064MCF91
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01440042
//         DD  DSN=P11.PWMD0$01.PDLCO.T,DISP=SHR,LABEL=(,SUL),          094MCF92
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01440042
//*LABLMAST DD  DUMMY,DCB=(RECFM=U,BLKSIZE=4253)                        01860035
//LABLMAST DD  DUMMY,DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                01860035
//*MASTOUT  DD  DSN=P10.PWMD0$02.WDGA.T,DISP=(,CATLG,DELETE),          01870043
//MASTOUT  DD  DSN=P10.PWMD0$02.WDGA.T1,DISP=(,CATLG,DELETE),           01870043
//             LABEL=(,SUL),UNIT=SYSDA,SPACE=(TRK,(041,041),RLSE),      01880035
//*            DCB=(MODELDCB,DSORG=PS,RECFM=U,BLKSIZE=4253)             01890000
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      01890000
//SYSOUT   DD  SYSOUT=*                                                 01900035
//SYSUDUMP DD  SYSOUT=D                                                 01910035
//*                                                                     01920000
//*******************************************************************           
//SORT     EXEC PGM=SORT                                                01920000
//SORTIN   DD  DSN=P10.PWMD0$02.WDGA.T1,DISP=SHR                        01920000
//SORTOUT  DD  DSN=P10.PWMD0$02.WDGA.T,                                 01920000
//             DISP=(,CATLG,DELETE),                                    01920000
//             SPACE=(CYL,(60,25),RLSE),                                01920000
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      01920000
//SYSOUT   DD  SYSOUT=*                                                 01920000
//SYSPRINT DD  SYSOUT=*                                                 01920000
//SYSIN    DD  *                                                        01920000
      SORT FIELDS=COPY,SKIPREC=1                                        01920000
//*                                                                     01930000
//*                                                                     01930000
//PWMD0235 EXEC PGM=PNOW0210,PARM='GA',COND=(0,NE),REGION=4096K         01940039
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//*        DD  DSN=P11.TRADDATE.LINKLIB,DISP=SHR                                
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//MSTINPUT DD  DSN=P10.PWMD0$02.WDLB.T,DISP=(OLD,DELETE,KEEP),          01960043
//             LABEL=(,SUL),DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)      01590035
//         DD  DSN=P10.PWMD0$02.WDGA.T,DISP=(OLD,DELETE,KEEP),          01980043
//             LABEL=(,SUL),DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)      198PDD90
//RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                  02000035
//SYSOUT00 DD  DSN=NULLFILE,DCB=(RECFM=FBA,LRECL=133,BLKSIZE=3990)      02010035
//SYSOUT01 DD  DSN=P10.PWMD0$02.WD113(+1),DISP=(,CATLG,DELETE),         02020000
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     02030000
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              02040000
//OUTBASIC DD  DSN=P12.PWMD0$02.OUTBASIC(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR004 DD  DSN=P12.PWMD0$02.OUTTR004(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR005 DD  DSN=P12.PWMD0$02.OUTTR005(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR082 DD  DSN=P12.PWMD0$02.OUTTR082(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR083 DD  DSN=P12.PWMD0$02.OUTTR083(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR110 DD  DSN=P12.PWMD0$02.OUTTR110(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR111 DD  DSN=P12.PWMD0$02.OUTTR111(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR131 DD  DSN=P12.PWMD0$02.OUTTR131(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR132 DD  DSN=P12.PWMD0$02.OUTTR132(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       02050035
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       02060035
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       02070035
//SYSUDUMP DD  SYSOUT=D                                                 02080035
//SYSOUT   DD  SYSOUT=*                                                 02090035
//*                                                                     02100000
//************************************************************          RL020019
//* SEND DAILY PNO GENEDIT ERROR FILES TO WHMM2489 SERVER    *          RL020019
//************************************************************          RL020019
//*FTP1     EXEC  PGM=FTP,REGION=2048K,PARM='WHMM2489  (EXIT'           P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMD1006),DISP=SHR                 P#340710
//*                                                                     RL020019
//* CD COMMHIST                                                         RL020019
//* DIR                                                                 RL020019
//* PUT 'P12.PWMD0$02.OUTBASIC(0)' PNO_BASIC.TXT                        RL020019
//* PUT 'P12.PWMD0$02.OUTTR004(0)' PNO_TRLR_4.TXT                       RL020019
//* PUT 'P12.PWMD0$02.OUTTR005(0)' PNO_TRLR_5.TXT                       RL020019
//* PUT 'P12.PWMD0$02.OUTTR082(0)' PNO_TRLR_82.TXT                      RL020019
//* PUT 'P12.PWMD0$02.OUTTR083(0)' PNO_TRLR_83.TXT                      RL020019
//* PUT 'P12.PWMD0$02.OUTTR110(0)' PNO_TRLR_110.TXT                     RL020019
//* PUT 'P12.PWMD0$02.OUTTR111(0)' PNO_TRLR_111.TXT                     RL020019
//* PUT 'P12.PWMD0$02.OUTTR131(0)' PNO_TRLR_131.TXT                     RL020019
//* PUT 'P12.PWMD0$02.OUTTR132(0)' PNO_TRLR_132.TXT                     RL020019
//* QUIT                                                                RL020019
//FTP1     EXEC FTPSMFTP,REGION=2048K,                                 P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                   P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMD1006)                            P#340710
//*                                                                    RL020019
//RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP1)               P#340710
//*RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP1.MFTPROD)       P#340710
//*                                                                     RL020019
//*                                                                     RL020019
//*COMMENTED OUT DUE TO INFOPAC;  9/95  POH  PR# 950816                 02110035
//*GTPLIB STEP TAKEN OUT 4/99, PR#981158                                DS981158
//*                                                                     02180000
//*   DAILY AGENCY PREMIUM BALANCE                                      02190035
//*     THIS PROGRAM PUTS OUT A RETURN-CODE                             02200035
//*     OF 4 IF THE AGENCIES ARE IN BALANCE                             02210035
//PWMD0240 EXEC PGM=PNOW0201,REGION=6M,COND=(0,NE)                      038LOK91
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//*   POST BALANCE                                                      02240035
//DD1      DD  DSN=P11.PADDY$04.ADAP(0),DISP=SHR                        02250000
//*   DAILY COMMISSION                                                  02260035
//DD2      DD  DSN=P11.PWMD0$01.WD04D(0),DISP=SHR                       02270000
//*   DAILY MASTER FROM PLATEAU II                                      02280035
//DD3      DD  DUMMY                                                    AS458803
//*DD3      DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,LABEL=(,SUL),      AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*   OUT OF BALANCE FILE                                               02310035
//DD4      DD  DSN=P10.PWMD0$02.WD10.T(+1),DISP=(,CATLG,DELETE),        02320045
//             DCB=(MODELDCB,RECFM=FB,LRECL=21,DSORG=PS),UNIT=SYSDA,    038LOK91
//             SPACE=(TRK,(135,1),RLSE),LABEL=(,SUL)                    00JL1357
//SYSOUT   DD  SYSOUT=*                                                 02350000
//SYSUDUMP DD  SYSOUT=D                                                 02360000
//*                                                                     02370000
//*                                                                     02380000
//*   THIS STEP MAY BE BYPASSED IF                                      02390035
//*   ALL AGENCIES ARE IN BALANCE                                       02400035
//PWMD0245 EXEC PGM=PNOW0202,REGION=4096K,COND=(0,NE,PWMD0240)          02410039
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                02430000
//INBALDD  DD  DSN=P10.PWMD0$02.WD10.T(+1),DISP=(OLD,DELETE,KEEP),      02440045
//             LABEL=(,SUL)                                             02450000
//SRTBALDD DD  DSN=P10.PWMD0$02.WD10.T(+2),DISP=(,CATLG,DELETE),        02460045
//             UNIT=SYSDA,SPACE=(TRK,(135,1),RLSE),LABEL=(,SUL),        00JL1357
//             DCB=(MODELDCB,RECFM=FBS,LRECL=21,DSORG=PS)               038LOK91
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               02490000
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               02500000
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               02510000
//SORTWK04 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               00JL1357
//SORTWK05 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               00JL1357
//SORTWK06 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               00JL1357
//SYSOUT   DD  SYSOUT=*                                                 02520035
//SYSUDUMP DD  SYSOUT=D                                                 02530035
//*                                                                     02540000
//*                                                                     02550000
//*  THIS STEP WILL RUN WHETHER THE AGENCIES ARE IN BALANCE OR NOT.     02560035
//*  IF THEY ARE IN BALANCE, IT WILL EDIT STATEMENT TO THAT AFFECT.     02570035
//PWMD0250 EXEC PGM=PNOW0203,COND=(5,LT,PWMD0240),REGION=4096K          02580035
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//INDD     DD  DSN=P10.PWMD0$02.WD10.T,DISP=(OLD,DELETE,KEEP),          02600045
//             LABEL=(,SUL)                                             02610000
//OUTDD    DD  DSN=P10.PWMD0$02.WD111(+1),DISP=(,CATLG,DELETE),         02620000
//             UNIT=PRINT,SPACE=(TRK,(500,30),RLSE),LABEL=(,SUL),       00JL1357
//*            DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              CTS64939
//             DCB=(MODELDCB,RECFM=FB,LRECL=121,DSORG=PS)               CTS64939
//SYSOUT   DD  SYSOUT=*                                                 02650035
//SYSUDUMP DD  SYSOUT=D                                                 02660035
//* GTPLIB STEP TAKEN OUT 4/99, PR#981158                               DS981158
//*                                                                     064MCF91
//*JSCUP007 EXEC PGM=JESSCUP,REGION=320K,COND=(0,NE,PWMD0250)           CQ006839
//*INPUT    DD  DSN=P11.PWMD0$01.WDLUP(0),DISP=OLD,DCB=RECFM=FBA        CQ006839
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,CHARS=(P15)          CQ006839
//*GTPLIB   DD  DSN=JH.GTPLIB(WDLUP),DISP=SHR                           CQ006839
//*SYSPRINT DD  SYSOUT=*                                                CQ006839
//*                                                                     064MCF91
//*                                                                     064MCF91
//*PRINTING OF LIFEPRO                                                          
//*JSCUP008 EXEC PGM=JESSCUP,REGION=320K,COND=(0,NE,PWMD0250)           SD042651
//*INPUT    DD  DSN=P11.PWMD0$01.WDLLP(0),DISP=OLD,DCB=RECFM=FBA        SD042651
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,CHARS=(P15)          SD042651
//*GTPLIB   DD  DSN=JH.GTPLIB(WDLLP),DISP=SHR                           SD042651
//*SYSPRINT DD  SYSOUT=*                                                SD042651
//*                                                                     01OF0668
//**********************************************                        02750035
//*        BACKUP DATA SETS ONTO TAPE          *                        02760035
//**********************************************                        02770035
//*COPY01   EXEC PGM=SCUP,PARM='SELECT',REGION=128K                     AS458803
//*SYSUT1   DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,LABEL=(,SUL)       AS458803
//*SYSUT2   DD  DSN=P11.PWMD0$02.WDMI(+1),                              AS458803
//*             DISP=(,CATLG,DELETE),                                   AS458803
//*             LABEL=(,SUL),                                           AS458803
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253),                    AS458803
//*             UNIT=TAPEA,                                             AS458803
//*             SPACE=(TRK,(3000,1500),RLSE)                            AS458803
//*SYSPRINT DD  SYSOUT=*                                                AS458803
//*                                                                     02830035
//*COPY01A  EXEC PGM=SCUP,PARM='SELECT',REGION=128K                     RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.PDLC.T,DISP=SHR,                       RAINCODE
//COPY01A  EXEC PGM=SORT,REGION=128K                                    RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.PDLC.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             01440042
//         DD  DSN=P11.PWMD0$01.PDLCO.T,DISP=SHR,                       094MCF92
//             LABEL=(,SUL)                                             01440042
//*SYSUT2   DD  DSN=P11.PWMD0$02.WDLM(+1),                              RAINCODE
//*SORTOUT   DD  DSN=P11.PWMD0$02.WDLM(+1),                             RAINCODE
//SORTOUT   DD  DSN=P11.PWMD0$02.WDLM1(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    028LOK92
//             LABEL=(,SUL),                                            028LOK92
//*            DCB=(MODELDCB,RECFM=U,BLKSIZE=4253),                     028LOK92
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0),                     028LOK92
//             UNIT=TAPEA,                                              028LOK92
//             SPACE=(TRK,(30,15),RLSE)                                 028LOK92
//SYSPRINT DD  SYSOUT=*                                                 064MCF91
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD *                                                         RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*******************************************************************           
//SORT     EXEC PGM=SORT                                                01920000
//SORTIN   DD  DSN=P11.PWMD0$02.WDLM1(+1),DISP=SHR                      01920000
//SORTOUT  DD  DSN=P11.PWMD0$02.WDLM(+1),                               01920000
//             DISP=(,CATLG,DELETE),                                    01920000
//             SPACE=(CYL,(60,25),RLSE),                                01920000
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      01920000
//SYSOUT   DD  SYSOUT=*                                                 01920000
//SYSPRINT DD  SYSOUT=*                                                 01920000
//SYSIN    DD  *                                                        01920000
      SORT FIELDS=COPY,SKIPREC=1                                        01920000
//*                                                                     01930000
//*                                                                     03250035
//*                                                                     02830035
//CLEANUP  EXEC PGM=IDCAMS,REGION=256K,                                 064MCF91
//          COND=(0,NE,COPY01A)                                         AS458803
//SYSPRINT DD  SYSOUT=*                                                 064MCF91
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD1005),DISP=SHR                  064MCF91
//*                                                                     00350000
//**************************************************************        03310035
//* BE CAUTIOUS WHEN ADDING STEPS WITH COND= TO THIS PROC.     *        03320035
//* STEP PWMD0240 PUTS OUT A RETURN CODE OF '4' WHEN THE       *        03330035
//* AGENCIES ARE IN BALANCE.  ANY LATER STEP WITH COND=(0,NE)  *        03340035
//* AND NO STEPNAME WILL THEREFORE BE BYPASSED.                *        03350035
//**************************************************************        03360035
//********************************************************************* 00010002
//*                       INFOPAC STEPS                               * 00020002
//*                                                                   * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//********************************************************************* 00060002
//*                                                                     00070002
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWMDIP02',      00010004
//         PFIX1='VDEB2.PWMD0$02',RUN='PWMDCD02',SYSOUT='*',            00020001
//         PFIX2='DE0.PWMD0$02'                                         00030000
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWMD0$02),FREE=CLOSE                   00260002
//*                                                                     00480002
//**********************************************************************00490002
//* RIS1L082(WD203) PNO COMMISSION HI-LIGHTS      *  NO PACKETS        *00500002
//* RIS1L254(WD112) PNO DA ERROR LISTING GENEDITS *  PACKETS           *00500002
//* RIS1L255(WD113) PNO GA ERROR LISTING GENEDITS *  PACKETS           *00500002
//* RIS1L256(WD201) PNO DA ERROR LISTING          *  PACKETS           *00500002
//* RIS1L257(WD202) PNO GA ERROR LISTING          *  PACKETS           *00500002
//* RIS1L327(WD111) PNO OUT OF BALANCE LIST       *  PACKETS           *00500002
//**********************************************************************00520002
//INFOPAC.RIS1L082 DD  DSN=P10.PWMD0$02.WD203(+1),DISP=SHR              00530002
//*INFOPAC.RIS1L254 DD  DSN=P10.PWMD0$02.WD112(+1),DISP=SHR             MG990176
//INFOPAC.RIS1L255 DD  DSN=P10.PWMD0$02.WD113(+1),DISP=SHR              00530002
//*INFOPAC.RIS1L256 DD  DSN=P10.PWMD0$02.WD201(+1),DISP=SHR             MG990176
//*INFOPAC.RIS1L257 DD  DSN=P10.PWMD0$02.WD202(+1),DISP=SHR             PM152834
//INFOPAC.RIS1L257 DD  DSN=P10.PWMD0$02.WD202.ERRLIFE(+1),DISP=SHR      PM152834
//INFOPAC.RIS1O347 DD  DSN=P10.PWMD0$02.WD202.ERRLTC(+1),DISP=SHR       PM152834
//INFOPAC.RIS1L327 DD  DSN=P10.PWMD0$02.WD111(+1),DISP=SHR              00530002
//INFOPAC.RIS1255P DD  DSN=P10.PWMD0$02.WD113(+1),DISP=SHR              00530002
//INFOPAC.RIS1L754 DD  DSN=P11.PWMD0$01.WDLLP(0),DISP=SHR               00540002
//INFOPAC.RIS1L974 DD  DSN=P11.PWMD0$01.PDRLP(0),DISP=SHR               MJ031772
//*                                                                     00550002
//*                                                                     00560002
//*                                                                     00570002
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *           00580002
//* OPERATOR FOR RCGEN1:                                                00590002
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE         00600002
//* NOTIFY SWAT/OWNERS THAT PWMD0$02 ENCOUNTERED PROBLEMS               00610002
//* IN THE IDCAMS/INFOPAC STEPS.                                        00620002
//*                                                                     00630002
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'       00640002
//**====================================================================00650002
//CAVW01  EXEC CADELIV,IGEN=SHR,                                       P#454138
//       INDSN=P10.PWMD0$02.WD203(+1),                                 P#454138
//       INFRM=FRM1                                                    P#454138
//*                                                                    P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U888'       P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                       P#454138
//       INDSN=P10.PWMD0$02.WD113(+1),                                 P#454138
//       INFRM=FRM2                                                    P#454138
//*                                                                    P#454138
//RCGENIP2  EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U888'      P#454138
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                       P#454138
//       INDSN=P10.PWMD0$02.WD202.ERRLIFE(+1),                         P#454138
//       INFRM=FRM3                                                    P#454138
//*                                                                    P#454138
//RCGENIP3  EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U888'      P#454138
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW04  EXEC CADELIV,IGEN=SHR,                                       P#454138
//       INDSN=P10.PWMD0$02.WD111(+1),                                 P#454138
//       INFRM=FRM4                                                    P#454138
//*                                                                    P#454138
//RCGENIP4  EXEC PGM=RCGEN,COND=(0,EQ,CAVW04.PSTEP01),PARM='U888'      P#454138
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW05  EXEC CADELIV,IGEN=SHR,                                       P#454138
//       INDSN=P10.PWMD0$02.WD202.ERRLTC(+1),                          P#454138
//       INFRM=FRM5                                                    P#454138
//*                                                                    P#454138
//RCGENIP5  EXEC PGM=RCGEN,COND=(0,EQ,CAVW05.PSTEP01),PARM='U888'      P#454138
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW06  EXEC CADELIV,IGEN=SHR,                                       P#454138
//       INDSN=P10.PWMD0$02.WD113(+1),                                 P#454138
//       INFRM=FRM6                                                    P#454138
//*                                                                    P#454138
//RCGENIP6  EXEC PGM=RCGEN,COND=(0,EQ,CAVW06.PSTEP01),PARM='U888'      P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW07  EXEC CADELIV,IGEN=SHR,                                       P#454138
//       INDSN=P11.PWMD0$01.WDLLP(0),                                  P#454138
//       INFRM=FRM7                                                    P#454138
//*                                                                    P#454138
//RCGENIP7  EXEC PGM=RCGEN,COND=(0,EQ,CAVW07.PSTEP01),PARM='U888'      P#454138
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW08  EXEC CADELIV,IGEN=SHR,                                       P#454138
//       INDSN=P11.PWMD0$01.PDRLP(0),                                  P#454138
//       INFRM=FRM8                                                    P#454138
//*                                                                    P#454138
//RCGENIP8  EXEC PGM=RCGEN,COND=(0,EQ,CAVW08.PSTEP01),PARM='U888'      P#454138
//*                                                                     P#454138
