//**********************************************************************00010019
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  PRATEEK    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           SRIVASTAVA 2. ADD CA VIEW STEP                         *  P#454138
//**********************************************************************00009601
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//*  10/24/96  C. POLITO UPDATE NEW 5.2 VERSION OF INFOPAC.            *00012024
//*  M647                                                              *00013024
//**********************************************************************00014024
//*                                                                    *00012024
//*  PROC:  PWGW0300, ON SYS2.PNO2.PROCLIB                             *00013024
//*                                                                    *00014024
//*  PRODUCTION JOB: PWGW0$03                                          *00015024
//*                                                                    *00016024
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *00017024
//*                                                                    *00018024
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *00019024
//*                                                                    *00019124
//*  PROJECT LEADER:  ROSS VROOM                                       *00019224
//*                                                                    *00019324
//*  FUNCTION:  CREATE DISPERSEMENT REGISTER / CASHBOOK WARRANT        *00019424
//*                                                                    *00019524
//*---------------------------------------------------------------------00020124
//*                                                                     00020224
//*       EFF/REV    PR.      CHGD                                      00020324
//*        DATE      NO.      BY               REASON                   00020424
//*      --------  --------  -----------    --------------              00020524
//*  08/11/23   RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*      05/15/23  PM458803  COGNIZANT -  PROJECT: @LAST CONVERSION     UV458803
//*                          ANKANA SAHA  INTEGRATION(#458803)          UV458803
//*                          (SAHAANK)    - U/V/F CONVERSION            UV458803
//*                                                                     UV458803
//*      10/15/15  PM250973  SNEHA       CHANGE PRINT OPTION IN         PM250973
//*                                      INFOPAC SO SOME OF THE REPORTS PM250973
//*                                      NO LONGER AUTOMATICALLY PRINT  PM250973
//*      10/27/11   64939     CTS         CHANGED LRECL OF FEW FILES    CTS64939
//*                                       FOR COMPILER OPTION CHANGE.   CTS64939
//*      10/17/11   64939     CTS         ADDED NEW STEPLIB FOR         CTS64939
//*                                       COMPILER OPTION CHANGE.       CTS64939
//*      06/11/09   CQ-52044  SUJATHA     DISCONTINUE ALL MICRO FICHE   CQI52044
//*      12/29/08   07-07741  M JHA       JHFN COMP REDESIGN CHANGES    MJ070741
//*      07/09/07   31761      M JHA      CHANGES TO THE PROC TO FIX    MJ031761
//*                                       PRODUCTION PROBLEM            MJ031761
//*      06/14/07   28963      K KELLEY   RUN PNOWGMDC TWICE            CQ028963
//*                                       (NON-VARIABLE AND VARIABLE)   CQ028963
//*      08/11/06   17810      MUDIT N    ADD CONTROL CARD IN STEP      MN017810
//*                                       PWGW0380 TO BE USED IN MODULE MN017810
//*                                       PNOWGMDC TO POPULATE PRODUCT  MN017810
//*                                       NAMES ON WWGMO REPORT.        MN017810
//*      06/20/06   17805      MUDIT N    ADD STEPS TO CREATE NEW       MN017805
//*                                       FILES USED TO PRODUCE THE     MN017805
//*                                       MGROUP OVER-RIDE REPORT.      MN017805
//*      05/16/05   17522      MUDIT N    MODIFY RECORD LENGTH FOR      MN017522
//*                                       MGROUP OVR REPORT FILE IN     MN017522
//*                                       STEP PWGW0380.                MN017522
//*      09/05/05  050534   HARSH S        REMOVE IVA PROCESSING        05HS0534
//*      12/18/04  04-6248  HARSH          ADDED COMM FILE (WWGJ)       04HS6248
//*                                        IN A NEW SORT STEP (SORT3)   04HS6248
//*                                        TO FEED STEP PWGW0370        04HS6248
//*                                        TO INCLUDE PRODUCER NAME & # 04HS6248
//*                                        IN THE OVR. ERROR FILE       04HS6248
//*      02/03/00  99-1039  R. BABU        MSC OVERRIDE REPORT PROD     99RB1039
//*                                        PROBLEM.SO SORT CHANGE       99RB1039
//*      05/17/99  98-1158  J. MACDONALD   CHANGES FOR THE BDAM TO VSAM JM981158
//*                                        PROJECT CHANGE (PART OF Y2K) JM981158
//*      03/30/09   980970   IMR           BDAM TO VSAM CONVERSION              
//*      03/05/99   99-0335  T. SHIPLEY    CHANGES SO NEW OVERRIDE      99TS0335
//*                                        REPORT CAN ALSO RUN YTD      99TS0335
//*      01/28/99   99-0090  D. LANE       REMOVE 'Y2K' FROM MGROUP     99DL0090
//*                                        VSAM FILENAME.               99DL0090
//*      01/18/99   98-1062  T. SHIPLEY    ADD NEW MGROUP OVERRIDE RPT  98TS1062
//*      06/23/98   98-0423  D. LANE       ADD SORTWORKS TO PWGW0330    98DL0423
//*                                        AND PWGW0360 TO ACCOMMODATE  98DL0423
//*                                        VOLUME FOR PC WEEK.          98DL0423
//*      07/26/96   961002   M. FELIZARDO  INCREASE SPACE PARAMETERS.   138MCF93
//*      03/14/95   M227     A. CAMPBELL   ADD DXUTIL STEP FOR WWGMI.   138MCF93
//*      03/08/95   M220     A. CAMPBELL   REMOVE DXUTIL STEP FOR WWGI  138MCF93
//*                                        AND WWGMI. ADD VDIRECT STEP. 138MCF93
//*      10/07/93   PR 138   M. FELIZARDO  CHANGED NAME OF VARIABLE     138MCF93
//*                                        POST BALANCE DATASET TO      138MCF93
//*                                        VL0.VCOMDR$2.CVPB            138MCF93
//*      08/20/92   PR 93    L. KNAPP      CHANGED LRECL ON BACKUP OF   093LOK92
//*                                        GA ERROR FILES.              093LOK92
//*      04/10/92   PR 99    M. FELIZARDO  REMOVE ERROR REFRENCES FROM  099MCF91
//*                                        STEP PWGW0360.               099MCF91
//*      04/01/92   PR 50    L. KNAPP      ADD COPIES OF MGROUP OVER-   050LOK92
//*                                        RIDE REPORT.                 050LOK92
//*      03/23/92   PR 50    L. KNAPP      DXUTIL STEPS GIG             050LOK92
//*      03/20/92   PR 50    L. KNAPP      STEP NAMES FOR DXUTIL STEPS  050LOK92
//*      03/20/92   PR 99    M. FELIZARDO  ADD CHANGES FOR MGROUP       099MCF91
//*                                        OVERRIDE REPORT(S).          099MCF91
//*      08/05/91   PR 54    M. FELIZARDO  REMOVE BLKSIZE, INSERT DSORG,054MCF91
//*                                        WHERE APPROPRIATE.  ADJUST   054MCF91
//*                                        REGION SIZES.                054MCF91
//*                                                                             
//*      07/12/91   PR 54    L. KNAPP      REMOVE BLKSIZE, INSERT DSORG,054LOK91
//*                                        WHERE APPROPRIATE.  ADJUST   054LOK91
//*                                        REGION SIZES.                054LOK91
//*                                                                             
//*         9/90    PR 187   L. KNAPP      ADAPT DATA SET AND PRINT ON  187LOK90
//*                                        ANACOMP MICROFICHE EQUIPMENT:187LOK90
//*                                        P11.PWGW0$03.WWGI(+1)        187LOK90
//*                                                                     187LOK90
//*                                        STEP REMOVED:  PWGW0360      187LOK90
//*                                                                     187LOK90
//*       01/02/90  PR 253   R. OPHIR      INCREASE SYNCSORT REGIONS    00021128
//*                                                                     00021228
//*         07/89   PR 87    R. OPHIR      HANCORE FILES WERE ADDED ON  00021425
//*                                        STEPS PWGW0320, 330, 370     00021525
//*                                                                     00021625
//*         04/88   PR 77    R. OPHIR      STEP PWGW0360 WAS CHANGED    00021724
//*                                        DATASET P11.PWGW0$03.WWGI IS 00021824
//*                                        CREATED ON DISK FOR FICHE    00021924
//**********************************************************************00070119
//**********************************************************************00070119
//*                                                                     00070227
//         PROC SORT=3000220000,                                        099MCF91
//             SORT1=3000220000                                         099MCF91
//*                                                                     00070427
//**********************************************************************00070524
//*---------------------------------------------------------------------00070723
//*        UNCATALOG TEMPORARY DATASETS                                 00070823
//*---------------------------------------------------------------------00070923
//*                                                                     00071023
//PWGW0300 EXEC PGM=IDCAMS,REGION=768K                                  054MCF91
//SYSPRINT DD  SYSOUT=*                                                 00071219
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0301),DISP=SHR                  00071319
//*                                                                     00071419
//*---------------------------------------------------------------------00071523
//*        ACCUMULATE DAILY TOTALS, PRODUCE OVERRIDE,                   00071623
//*        SUMMARY AND OUT-OF-BALANCE REPORTS FOR PNO                   00071723
//*---------------------------------------------------------------------00071823
//*                                                                     00071923
//PWGW0310 EXEC PGM=PNOWGW20,REGION=4M                                  054MCF91
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00072119
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00072119
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00072119
//*                                                                     00073019
//IN1      DD  DSN=P11.PWMD0$01.WD04D,DISP=SHR                          00074019
//IN2      DD  DSN=P11.PADDY$04.ADAP,DISP=SHR                           00075019
//*                                                                     00076019
//OUT1     DD  DSN=P10.PWGW0$03.WWGF(+1),DISP=(,CATLG,DELETE),          00077019
//             SPACE=(TRK,(200,50),RLSE),                               96MF1002
//             DCB=(MODELDCB,LRECL=4800,DSORG=PS,RECFM=F)               054LOK91
//* THIS IS THE COMMISSION TOTALS BACKUP.                               00090019
//*                                                                     00100019
//COMMOUT  DD  DSN=P10.PWGW0$03.WWGFD.T,DISP=(,CATLG,DELETE),           00110031
//             DCB=(LRECL=4800,DSORG=PS,RECFM=F),                       054LOK91
//             SPACE=(TRK,(200,50),RLSE)                                96MF1002
//* THESE ARE THE WEEKLY TOTALS FOR COMMISSIONS.                        00140019
//*                                                                     00150019
//OUT2     DD  DSN=P10.PWGW0$03.WWGG(+1),DISP=(,CATLG,DELETE),          00160019
//             SPACE=(TRK,(200,50),RLSE),                               96MF1002
//             DCB=(MODELDCB,LRECL=4800,DSORG=PS,RECFM=F)               054LOK91
//* THIS IS THE BACKUP FOR POST BALANCE TOTALS                          00200019
//*                                                                     00210019
//PBOUT    DD  DSN=P10.PWGW0$03.WWGGD.T,DISP=(,CATLG,DELETE),           00220031
//             DCB=(LRECL=4800,DSORG=PS,RECFM=F),                       054LOK91
//             SPACE=(TRK,(200,50),RLSE)                                96MF1002
//*                                                                     00250019
//SYSOUT   DD  SYSOUT=*                                                 00260019
//SYSUDUMP DD  SYSOUT=D                                                 00270019
//*                                                                     00280019
//*---------------------------------------------------------------------00280123
//*        ACCUMULATE DAILY TOTALS, PRODUCE OVERRIDE,                   00281023
//*        SUMMARY AND OUT-OF-BALANCE REPORTS FOR VLI                   00282024
//*---------------------------------------------------------------------00283023
//*                                                                     00284023
//PWGW0320 EXEC PGM=PNOWGW20,REGION=4M,COND=(0,NE)                      054MCF91
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00300019
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00300019
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00300019
//*                                                                     00340019
//IN1      DD  DSN=VL1.XXXXXXXX.VCO4,DISP=SHR                           00350019
//*IN2      DD  DSN=VL0.VCOMDR$2.CVPB,DISP=SHR                          138MCF93
//IN2      DD  DUMMY,DISP=SHR                                           UV458803
//******************* HANCORE IS NOT SENDING US*************************00363024
//** A BALANCE LIKE WE GET FOR VLI SO WE DON'T HAVE A FILE TO COMPARE **00370024
//**** WITH. IF THEY WILL DECIDE TO SEND US, WE'LL TAKE COMMENT OUT ****00370224
//**********************************************************************00370324
//*                                                                     00370424
//*-------THIS IS THE COMMISSION TOTALS BACKUP------------------------- 00371023
//OUT1     DD  DSN=P10.PWGW0$03.VCOF(+1),DISP=(,CATLG,DELETE),          00380019
//             SPACE=(TRK,(200,50),RLSE),                               96MF1002
//             DCB=(MODELDCB,LRECL=4800,DSORG=PS,RECFM=F)               054LOK91
//*                                                                     00430019
//*-------THESE ARE THE WEEKLY TOTALS FOR COMMISSIONS------------------ 00431023
//COMMOUT  DD  DSN=P10.PWGW0$03.VCOFD.T,DISP=(,CATLG,DELETE),           00440031
//             DCB=(LRECL=4800,DSORG=PS,RECFM=F),                       054LOK91
//             SPACE=(TRK,(200,50),RLSE)                                96MF1002
//*                                                                     00480019
//*-------THIS IS THE BACKUP FOR VLI/HANCORE POST BALANCE TOTALS--------00481023
//OUT2     DD  DSN=P10.PWGW0$03.VCOG(+1),DISP=(,CATLG,DELETE),          00490019
//             SPACE=(TRK,(200,50),RLSE),                               96MF1002
//             DCB=(MODELDCB,LRECL=4800,DSORG=PS,RECFM=F)               054LOK91
//*                                                                     00540019
//PBOUT    DD  DSN=P10.PWGW0$03.VCOGD.T,DISP=(,CATLG,DELETE),           00550031
//             DCB=(LRECL=4800,DSORG=PS,RECFM=F),                       054LOK91
//             SPACE=(TRK,(200,50),RLSE)                                96MF1002
//*                                                                     00580019
//SYSOUT   DD  SYSOUT=*                                                 00590019
//SYSUDUMP DD  SYSOUT=D                                                 00600019
//*                                                                     00610019
//*******************************************************************   00611027
//*   PNOWGW15 USES THE DYNAMIC SORTWORK ALLOCATION METHOD              00612027
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM              00613027
//*   IN THE FORMAT                                                     00614027
//*          SORT=XXYYYYYYYY                                            00615027
//*   XX         NUMBER OF SORTWORKS                                    00616027
//*   YYYYYYYY   ESTIMATED FILE SIZE                                    00617027
//*******************************************************************   00618027
//*   DEFAULTS  SORTWORKS 24 FILE-SIZE 00150000                         00619027
//*******************************************************************   00619127
//*                                                                     00619227
//PWGW0330 EXEC PGM=PNOWGW15,REGION=4096K,COND=(0,NE),                  054MCF91
//             PARM=&SORT                                               00630019
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00640019
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00640019
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00640019
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00650019
//*                                                                     00660019
//*SORTWK01 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK03 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK04 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK05 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK06 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK07 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK08 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK09 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED UNIT=DISK WITH UNIT=SYSDA                                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*                                                                     98DL0423
//INCOMM   DD  DSN=P12.PWGW0$01.NJHFN.WWG2D(0),DISP=SHR,                MJ070741
//             LABEL=(,SUL)                                             00680019
//*                                                                     00690019
//INERREF  DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR                          00700019
//*        DD  DSN=P11.XXXXXXXX.WDIG,DISP=SHR                           05HS0534
//         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR                           00720019
//*                                                                     00730019
//OUTOVRD  DD  DSN=P10.PWGW0$03.WWG2.T,DISP=(,CATLG,DELETE),            00740031
//             LABEL=(,SUL),                                            00750019
//*             UNIT=(DISK,3),                                          RAINCODE
//             UNIT=(SYSDA,3),                                          RAINCODE
//             DCB=(LRECL=679,DSORG=PS,RECFM=FB),                       054LOK91
//             SPACE=(TRK,(4500,800),RLSE)                              96MF1002
//* GOES TO GA OVERRIDE + COLLECTION FEE - PNOWGW16                     00790019
//*                                                                     00800019
//SYSOUT   DD  SYSOUT=*                                                 00910019
//SYSUDUMP DD  SYSOUT=D                                                 00920019
//*                                                                     00930019
//PWGW0340 EXEC PGM=PNOWGW16,REGION=4096K,COND=(0,NE)                   099MCF91
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           099MCF91
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         099MCF91
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//*                                                                     00960019
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    JM981158
//*                                                                             
//*  MGROUP ENTITY FLAT FILE SORTED BY SORTED BY PRODUCER-ENTITY-ID     099MCF91
//*   PRODUCER-ENTITY-ID (VALUES: 1 = ENTITY, 2 = PRODUCER).            099MCF91
//*                                                                     099MCF91
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR                    99DL0090
//*                                                                     099MCF91
//**********************************************************************099MCF91
//*                                                                     00980019
//DD1      DD  DSN=P10.PWGW0$03.WWG2.T,DISP=SHR,LABEL=(,SUL)            00990031
//DD2      DD  DSN=P10.PWGW0$03.WWGGD.T,DISP=(OLD,DELETE,KEEP)          01000031
//DD3      DD  DSN=P11.PWGW0$02.WWGB(0),DISP=OLD                        01010019
//DD4      DD  DSN=P10.PWGW0$03.WWGFD.T,DISP=(OLD,DELETE,KEEP)          01020031
//*                                                                     01030019
//DD5      DD  DSN=P11.PWGW0$03.WWGI(+1),DISP=(,CATLG,DELETE),          187LOK90
//             SPACE=(TRK,(4500,250),RLSE),                             96MF1002
//*            DCB=(MODELDCB,LRECL=133,DSORG=PS,RECFM=FBSA)             CTS64939
//             DCB=(MODELDCB,LRECL=124,DSORG=PS,RECFM=FBSA)             CTS64939
//* OVERRIDE REPORT AND SUMMARY.                                        01070019
//*                                                                     01080019
//DD6      DD  DSN=P10.PWGW0$03.WWGH1(+1),DISP=(,CATLG,DELETE),         01090019
//             SPACE=(TRK,(200,50),RLSE),                               96MF1002
//*            DCB=(MODELDCB,LRECL=133,DSORG=PS,RECFM=FBSA)             CTS64939
//             DCB=(MODELDCB,LRECL=126,DSORG=PS,RECFM=FBSA)             CTS64939
//* OUT-OF-BALANCE REPORT.                                              01120019
//*                                                                     01130019
//VLIPTBAL DD  DSN=P10.PWGW0$03.VCOGD.T,DISP=(OLD,DELETE,KEEP)          01140031
//VLICMTOT DD  DSN=P10.PWGW0$03.VCOFD.T,DISP=(OLD,DELETE,KEEP)          01150031
//*                                                                     01160019
//SYSOUT   DD  SYSOUT=*                                                 01170019
//SYSUDUMP DD  SYSOUT=D                                                 01180019
//*                                                                     01190019
//*---------------------------------------------------------------------JM981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    JM981158
//*---------------------------------------------------------------------JM981158
//VERWDOB1 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWDOBT2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWDOBT2),DISP=SHR                    C090MIG8
//*---------------------------------------------------------------------JM981158
//*---------------------------------------------------------------------01191024
//*      PRINT OUT OF BALANCE LISTING                                   01192024
//*---------------------------------------------------------------------01194024
//*                                                                     01195024
//*JSCUP001 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P10.PWGW0$03.WWGH1(+1),DISP=SHR,DCB=RECFM=FBA       PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=002,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGH1),DISP=SHR                           PM250973
//*                                                                     PM250973
//*---------------------------------------------------------------------01262027
//*       SCUP WWG2 TO TAPE FOR OVERRIDE REPORT                         01270019
//*---------------------------------------------------------------------01271027
//*                                                                     01280019
//*PWGW0350 EXEC PGM=SCUP,REGION=1024K,PARM='SELECT'                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$03.WWG2.T,DISP=(OLD,DELETE,KEEP),         RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$03.WWG2B(+1),                             RAINCODE
//*             DISP=(,CATLG,DELETE),LABEL=(,SUL),                      RAINCODE
//*             SPACE=(TRK,(4500,800),RLSE),                            RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)              RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0350 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$03.WWG2.T,DISP=(OLD,DELETE,KEEP),          RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$03.WWG2B(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       RAINCODE
//             SPACE=(TRK,(4500,800),RLSE),                             RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     01380019
//*******************************************************************   99RB1039
//* DUE TO A PRODUCTION PROBLEM IN A MSC OVERRIDE REPORT                99RB1039
//* THE STEP PWGW0355 WAS INTRODUCED.                                   99RB1039
//* IN ORDER TO SOLVE THE PROBLEM, IT WAS DECIDED THAT THE SORT         99RB1039
//* PROGRAM PNOWGW15 HAS TO INCLUDE IN ITS SORT ORDER "THE PRODUCT      99RB1039
//* TYPE".THOUGH EACH PRODUCT IS IDENTIFIED BY ITS GPB, THE FIELD       99RB1039
//* CANNOT BE USED IN THE SORT CORRECTLY, AS TWO GPBS CAN               99RB1039
//* REPRESENT A SAME PRODUCT.                                           99RB1039
//* IN THE STEP PWGW0355, THE PROGRAM PNOWGW14 FINDS THE PRODUCT TYPE   99RB1039
//* AND ADDS A UNIQUE NO TO EACH RECORD OF THE INPUT COMMISSION FILE.   99RB1039
//* THE RESULTING TEMPORARY FILE IS PASSED TO THE STEP PWGW0360         99RB1039
//* WHERE THE FILE IS SORTED AND THE ADDED PRODUCT NO GETS TRUNCATED.   99RB1039
//* THE OTHER PROCESSING REMAINS THE SAME FROM THERE ON.                99RB1039
//*******************************************************************   99RB1039
//PWGW0355 EXEC PGM=PNOWGM14,REGION=4M,COND=(0,NE)                      99RB1039
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           99RB1039
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           99RB1039
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         99RB1039
//*                                                                     99RB1039
//INFILE   DD  DSN=P10.PWGW0$01.WWG2M.T,DISP=SHR,                       99RB1039
//             LABEL=(,SUL)                                             99RB1039
//*                                                                     99RB1039
//OUTFILE  DD  DSN=P10.PWGW0$03.WWG2MP.T,                               99RB1039
//             LABEL=(,SUL),DISP=(,CATLG,DELETE),                       99RB1039
//             DCB=(MODELDCB,DSORG=PS,LRECL=681,RECFM=FB),              99RB1039
//             SPACE=(TRK,(500,200),RLSE)                               99RB1039
//*                                                                     99RB1039
//SYSOUT   DD  SYSOUT=*                                                 99RB1039
//SYSUDUMP DD  SYSOUT=D                                                 99RB1039
//*                                                                     99RB1039
//*                                                                     99RB1039
//PWGW0360 EXEC PGM=PNOWGM15,REGION=4096K,COND=(0,NE),                  099MCF91
//             PARM=&SORT1                                              099MCF91
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           099MCF91
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           099MCF91
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         099MCF91
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                099MCF91
//*                                                                     099MCF91
//*SORTWK01 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK03 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK04 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK05 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK06 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK07 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK08 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*SORTWK09 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED UNIT=DISK WITH UNIT=SYSDA                                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//*                                                                     98DL0423
//* INPUT MGROUP OVERRIDE RECORDS                                       099MCF91
//INMOVR   DD  DSN=P10.PWGW0$03.WWG2MP.T,                               99RB1039
//             DISP=SHR,                                                099MCF91
//             LABEL=(,SUL)                                             099MCF91
//*                                                                     099MCF91
//OUTMOVR  DD  DSN=P10.PWGW0$03.WWGM2.T,                                099MCF91
//             DISP=(,CATLG,DELETE),                                    099MCF91
//             LABEL=(,SUL),                                            099MCF91
//             SPACE=(TRK,(4500,800),RLSE),                             96MF1002
//             DCB=(MODELDCB,LRECL=679,DSORG=PS,RECFM=FB)               099MCF91
//* GOES TO GA OVERRIDE  GOES TO PNOWGM16 TO PRODUCE M OVERRIDE REPORTS 099MCF91
//*                                                                     099MCF91
//SYSOUT   DD  SYSOUT=*                                                 099MCF91
//SYSUDUMP DD  SYSOUT=D                                                 099MCF91
//*                                                                     099MCF91
//* SORTS & SCUPS AGY 550 & FACMEL 1 RECORDS FROM THE WEEKLY COMM FILE. 04HS6248
//*                                                                     98TS1062
//SORT3  EXEC PGM=SORT,REGION=2048K,COND=(0,NE)                         04HS6248
//SYSOUT   DD  SYSOUT=*                                                 04HS6248
//SORTIN   DD  DSN=P11.PWGW0$01.WWGJ(0),DISP=SHR                        04HS6248
//SORTOUT  DD  DSN=P12.PWGW0$03.WWGJ.SORTED.T,                          04HS6248
//             DISP=(,CATLG,DELETE),                                    04HS6248
//             SPACE=(TRK,(200,50),RLSE),                               04HS6248
//             DCB=(MODELDCB,LRECL=679,DSORG=PS,RECFM=FB)               04HS6248
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0303),DISP=SHR                  04HS6248
//*                                                                     98TS1062
//SORT4  EXEC PGM=SORT,REGION=2048K,COND=(0,NE)                         MN017805
//SYSOUT   DD  SYSOUT=*                                                 MN017805
//SORTIN   DD  DSN=P10.PWGW0$01.WWG2M.T,DISP=SHR                        MN017805
//SORTOUT  DD  DSN=P12.PWGW0$03.WWG2M.SORTED.T,                         MN017805
//             DISP=(,CATLG,DELETE),                                    MN017805
//             SPACE=(TRK,(200,50),RLSE),                               MN017805
//             DCB=(MODELDCB,LRECL=679,DSORG=PS,RECFM=FB)               MN017805
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0304),DISP=SHR                  MN017805
//*                                                                     MN017805
//********************************************************************* MN017805
//*THE MODULE PNOWGM17 USES MGROUP OVER-RIDE AND AGENT COMMISSION     * MN017805
//*RECORD FILES TO CREATE TWO SEPERATE TEMP FILES WITH COUNT          * MN017805
//*AT THE END OF EACH RECORD SIGNIFYING THE NUMBER OF DISTINCT AGENCY * MN017805
//*AND AGENT COUNT RESPECTIVLY.THESE FILES ARE USED IN PNOWGM16 TO    * MN017805
//*CREATE THE MGROUP OVER-RIDE REPORT.                                * MN017805
//********************************************************************* MN017805
//PWGW0365 EXEC PGM=PNOWGM17,REGION=4M,COND=(0,NE)                      MN017805
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MN017805
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MN017805
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MN017805
//*                                                                     MN017805
//INPOVR   DD  DSN=P12.PWGW0$03.WWG2M.SORTED.T,DISP=SHR                 MN017805
//*                                                                     MN017805
//INPAGT   DD  DSN=P12.PWGW0$03.WWGJ.SORTED.T,DISP=SHR                  MN017805
//*                                                                     MN017805
//OUTOVR   DD  DSN=P12.PWGW0$03.WWG2M.AGYCNT.T,                         MN017805
//             DISP=(,CATLG,DELETE),                                    MN017805
//             SPACE=(TRK,(4500,800),RLSE),                             MN017805
//             DCB=(MODELDCB,LRECL=682,DSORG=PS,RECFM=FB)               MN017805
//*                                                                     MN017805
//OUTAGT   DD  DSN=P12.PWGW0$03.WWGJ.AGTCNT.T,                          MN017805
//             DISP=(,CATLG,DELETE),                                    MN017805
//             SPACE=(TRK,(4500,800),RLSE),                             MN017805
//             DCB=(MODELDCB,LRECL=682,DSORG=PS,RECFM=FB)               MN017805
//*                                                                     MN017805
//SYSOUT   DD  SYSOUT=*                                                 MN017805
//SYSUDUMP DD  SYSOUT=D                                                 MN017805
//*                                                                     MN017805
//PWGW0370 EXEC PGM=PNOWGM16,REGION=4096K,COND=(0,NE)                   099MCF91
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           099MCF91
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         099MCF91
//*                                                                     099MCF91
//SYSOUT   DD  SYSOUT=*                                                 099MCF91
//SYSUDUMP DD  SYSOUT=D                                                 099MCF91
//*                                                                     099MCF91
//*  MGROUP ENTITY FLAT FILE SORTED BY SORTED BY PRODUCER-ENTITY-ID     099MCF91
//*   PRODUCER-ENTITY-ID (VALUES: 1 = ENTITY, 2 = PRODUCER).            099MCF91
//*                                                                     099MCF91
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR                    99DL0090
//*                                                                     099MCF91
//* SORTED MGROUP OVERRIDE RECORDS                                      099MCF91
//INPUTOVR DD  DSN=P10.PWGW0$03.WWGM2.T,                                099MCF91
//             DISP=SHR,LABEL=(,SUL)                                    099MCF91
//*                                                                     099MCF91
//* SORTED WEEKLY COMM FILE OF AGY 550 & FACMEL =1 RECORDS.             04HS6248
//*                                                                     099MCF91
//INPCOMM  DD  DSN=P12.PWGW0$03.WWGJ.SORTED.T,                          04HS6248
//             DISP=SHR,                                                04HS6248
//             LABEL=(,SUL)                                             04HS6248
//*                                                                     099MCF91
//*MGROUP OVER-RIDE RECORDS WITH DISTINCT AGENY COUNT.                  MN017805
//INPOVR   DD  DSN=P12.PWGW0$03.WWG2M.AGYCNT.T,                         MN017805
//             DISP=SHR                                                 MN017805
//*                                                                     MN017805
//*AGENT COMMISSION RECORDS WITH DISTINCT AGENT COUNT.                  MN017805
//INPAGT   DD  DSN=P12.PWGW0$03.WWGJ.AGTCNT.T,                          MN017805
//             DISP=SHR                                                 MN017805
//*                                                                     MN017805
//* MGROUP OVERRIDE REPORT                                              099MCF91
//MREPORT  DD  DSN=P11.PWGW0$03.WWGMI(+1),                              099MCF91
//             DISP=(,CATLG,DELETE),                                    099MCF91
//             SPACE=(TRK,(4500,250),RLSE),                             96MF1002
//*             DCB=(MODELDCB,LRECL=150,DSORG=PS,RECFM=FB)              099MCF91
//             DCB=(MODELDCB,LRECL=151,DSORG=PS,RECFM=FB)               RAINCODE
//*                                                                     099MCF91
//* NEW MGROUP OVERRIDE REPORT FILE TO BE PASSED TO STEP WHICH WILL     98TS1062
//* PRODUCE REPORT.                                                     98TS1062
//MREPRTDC DD  DSN=P10.PWGW0$03.WWGMF.T,                                98TS1062
//             DISP=(,CATLG,DELETE),                                    98TS1062
//             SPACE=(TRK,(200,50),RLSE),                               98TS1062
//             DCB=(MODELDCB,LRECL=220,DSORG=PS,RECFM=FB)               04HS6248
//*                                                                     98TS1062
//*JSCUP002 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P11.PWGW0$03.WWGMI(+1),DISP=SHR,DCB=RECFM=FB        PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=004,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGMI),DISP=SHR                           PM250973
//*                                                                     099MCF91
//*                                                                     98TS1062
//SORT1  EXEC PGM=SORT,REGION=2048K,COND=(0,NE)                         98TS1062
//SYSOUT   DD  SYSOUT=*                                                 98TS1062
//SORTIN   DD  DSN=P10.PWGW0$03.WWGMF.T,DISP=SHR                        98TS1062
//SORTOUT  DD  DSN=P11.PWGW0$03.WWGMF(+1),                              98TS1062
//             DISP=(,CATLG,DELETE),                                    98TS1062
//             SPACE=(TRK,(200,50),RLSE),                               98TS1062
//             DCB=(MODELDCB,LRECL=220,DSORG=PS,RECFM=FB)               04HS6248
//** SORTING BY AGENCY NUMBER, POLICY NUMBER, TRANS DAILY RUNNING DATE, 98TS1062
//**            OVERRIDE REFLECT AS, DURATION                           98TS1062
//**           (CACMAGYO, CBPOLNO, CTDRD, CAOVRRFL, CADURYRS)           98TS1062
//*  SORT FIELDS=(92,2,BI,A,68,9,BI,A,94,8,BI,A,119,1,BI,A,77,2,BI,A)   98TS1062
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0302),DISP=SHR                  98TS1062
//*                                                                     98TS1062
//SORT1A EXEC PGM=SORT,REGION=2048K,COND=(0,NE)                         98TS1062
//SYSOUT   DD  SYSOUT=*                                                 98TS1062
//SORTIN   DD  DSN=P10.PWGW0$03.WWGMF.T,DISP=SHR                        98TS1062
//SORTOF1  DD  DSN=P12.PWGW0$03.WWGMF.NV,                               98TS1062
//             DISP=(,CATLG,DELETE),                                    98TS1062
//             SPACE=(TRK,(200,50),RLSE),                               98TS1062
//             DCB=(LRECL=220,DSORG=PS,RECFM=FB)                        04HS6248
//SORTOF2  DD  DSN=P12.PWGW0$03.WWGMF.V,                                98TS1062
//             DISP=(,CATLG,DELETE),                                    98TS1062
//             SPACE=(TRK,(200,50),RLSE),                               98TS1062
//             DCB=(LRECL=220,DSORG=PS,RECFM=FB)                        04HS6248
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0305),DISP=SHR                  98TS1062
//*                                                                     98TS1062
//**  THIS STEP PRODUCES A NEW MGROUP OVERRIDE REPORT (FORMERLY         98TS1062
//**  PRODUCED IN PARADOX SYSTEM). THIS REPORT IS ALSO PRODUCED YEAR    98TS1062
//**  TO DATE. A FILE IS USED AS A PARM TO TELL PROGRAM WHETHER THIS    98TS1062
//**  IS WEEKLY OR YEAR TO DATE. AN MGROUP OVERRIDE FILE IS ALSO        98TS1062
//**  PRODUCED HERE. IT IS A COMMA DELIMITED FILE WHICH IS TRANSMITTED  98TS1062
//**  TO MGROUP. THIS NEW REPORT AND FILE ARE A RESULT OF DEFERRED      98TS1062
//**  COMP REWRITE.                                                     98TS1062
//PWGW0380 EXEC PGM=PNOWGMDC,REGION=4096K,COND=(0,NE)                   98TS1062
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           98TS1062
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           98TS1062
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         98TS1062
//*                                                                     98TS1062
//SYSOUT   DD  SYSOUT=*                                                 98TS1062
//SYSUDUMP DD  SYSOUT=D                                                 98TS1062
//*                                                                     98TS1062
//INPUTOVR DD  DSN=P12.PWGW0$03.WWGMF.NV,DISP=SHR                       MJ031761
//*CONTROL CARD LISTING PRODUCT NAMES BASED ON GPB PLAN-CODE            MN017810
//*COMBINATION.                                                         MN017810
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//FREQNCY  DD  DSN=SYS2.COMM.CTCLIB(PNOMGFQW),DISP=SHR                  98TS1062
//MREPORT2 DD  DSN=P11.PWGW0$03.WWGMI2(+1),                             98TS1062
//             DISP=(,CATLG,DELETE),                                    98TS1062
//             SPACE=(TRK,(4500,250),RLSE),                             98TS1062
//*             DCB=(MODELDCB,LRECL=150,DSORG=PS,RECFM=FB)              98TS1062
//             DCB=(MODELDCB,LRECL=151,DSORG=PS,RECFM=FB)               RAINCODE
//*                                                                     98TS1062
//OUTOVER  DD  DSN=P11.PWGW0$03.WWGMO(+1),                              98TS1062
//             DISP=(,CATLG,DELETE),                                    98TS1062
//             SPACE=(TRK,(200,50),RLSE),                               98TS1062
//             DCB=(MODELDCB,LRECL=292,DSORG=PS,RECFM=FB)               MN017810
//*                                                                     98TS1062
//PWGW0385 EXEC PGM=PNOWGMDC,REGION=4096K,COND=(0,NE)                   98TS1062
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           98TS1062
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           98TS1062
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         98TS1062
//*                                                                     98TS1062
//SYSOUT   DD  SYSOUT=*                                                 98TS1062
//SYSUDUMP DD  SYSOUT=D                                                 98TS1062
//*                                                                     98TS1062
//INPUTOVR DD  DSN=P12.PWGW0$03.WWGMF.V,DISP=SHR                        98TS1062
//*CONTROL CARD LISTING PRODUCT NAMES BASED ON GPB PLAN-CODE            MN017810
//*COMBINATION.                                                         MN017810
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//FREQNCY  DD  DSN=SYS2.COMM.CTCLIB(PNOMGFQW),DISP=SHR                  98TS1062
//MREPORT2 DD  DSN=P12.PWGW0$03.WWGMIV(+1),                             98TS1062
//             DISP=(,CATLG,DELETE),                                    98TS1062
//             SPACE=(TRK,(4500,250),RLSE),                             98TS1062
//*             DCB=(MODELDCB,LRECL=150,DSORG=PS,RECFM=FB)              RAINCODE
//             DCB=(MODELDCB,LRECL=151,DSORG=PS,RECFM=FB)               RAINCODE
//*                                                                     98TS1062
//OUTOVER  DD  DSN=P12.PWGW0$03.WWGMOV(+1),                             98TS1062
//             DISP=(,CATLG,DELETE),                                    98TS1062
//             SPACE=(TRK,(200,50),RLSE),                               98TS1062
//             DCB=(MODELDCB,LRECL=292,DSORG=PS,RECFM=FB)               MN017810
//*                                                                     98TS1062
//*---------------------------------------------------------------------99TS0335
//*  BACKUP INPUT TO OVERRIDE REPORT                                    99TS0335
//*---------------------------------------------------------------------99TS0335
//*COPY1   EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//*             COND=(0,NE)                                             RAINCODE
//*SYSUT1    DD DSN=P11.PWGW0$03.WWGMF(+1),                             RAINCODE
//*             DISP=SHR                                                RAINCODE
//*SYSUT2    DD DSN=P11.PWGW0$03.WWGMF.BKUP.X(+1),                      RAINCODE
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    RAINCODE
//*             SPACE=(TRK,(200,50),RLSE)                               RAINCODE
//*SYSPRINT  DD SYSOUT=*                                                RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//COPY1   EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN    DD DSN=P11.PWGW0$03.WWGMF(+1),                              RAINCODE
//             DISP=SHR                                                 RAINCODE
//SORTOUT   DD DSN=P11.PWGW0$03.WWGMF.BKUP.X(+1),                       RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     RAINCODE
//             SPACE=(TRK,(200,50),RLSE)                                RAINCODE
//SYSPRINT  DD SYSOUT=*                                                 RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*JSCUP003 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P11.PWGW0$03.WWGMI2(+1),DISP=SHR,DCB=RECFM=FB       PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=004,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGMI2),DISP=SHR                          PM250973
//*                                                                     PM250973
//*JSCUP004 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P12.PWGW0$03.WWGMIV(+1),DISP=SHR,DCB=RECFM=FB       PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=004,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGMIV),DISP=SHR                          PM250973
//*                                                                     98TS1062
//*                                                                     00000400
//**---------------------------------------*                            00000410
//*         ANACOMP PRINT                  *                            00000430
//**---------------------------------------*                            00000460
//*DXUTIL1  EXEC PGM=JHDXUTIL,REGION=512K,COND=(0,NE)                   CQI52044
//*UTILIST  DD  SYSOUT=*                                                CQI52044
//*DXPARMS  DD  DSN=JH.DXUTIL.SETUPLIB(DXPARMS),                        CQI52044
//*             DISP=SHR                                                CQI52044
//*PARMSIN  DD  DSN=JH.DXUTIL.SETUPLIB(WWGMI),                          CQI52044
//*             DISP=SHR                                                CQI52044
//*PRTFILE  DD  DSN=P11.PWGW0$03.WWGMI(+1),                             CQI52044
//*             DISP=SHR,                                               CQI52044
//*             DCB=(MODELDCB,RECFM=FB)                                 CQI52044
//*COMOUT   DD  SYSOUT=G,                                               CQI52044
//*             DCB=(RECFM=FB,LRECL=150)                                CQI52044
//*GTPLIB   DD  DSN=JH.COM.GTPLIB(WWGMI),DISP=SHR                       CQI52044
//*                                                                     00000620
//*---------------------------------------------------------------------01501024
//*      CONCATENATE GA ERROR FILES                                     01502024
//*---------------------------------------------------------------------01504024
//*PWGW0390 EXEC PGM=SCUP,PARM=SELECT,REGION=512K                       RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR,LABEL=(,SUL)            RAINCODE
//**        DD  DSN=P11.XXXXXXXX.WDIG,DISP=SHR,LABEL=(,SUL)             RAINCODE
//*         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR,LABEL=(,SUL)             RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$03.WWG6D(+1),DISP=(,CATLG,DELETE),        RAINCODE
//*             LABEL=(,SUL),SPACE=(TRK,(200,100),RLSE),                RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0390 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR,LABEL=(,SUL)             RAINCODE
//*        DD  DSN=P11.XXXXXXXX.WDIG,DISP=SHR,LABEL=(,SUL)              RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR,LABEL=(,SUL)              RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$03.WWG6D(+1),DISP=(,CATLG,DELETE),         RAINCODE
//             LABEL=(,SUL),SPACE=(TRK,(200,100),RLSE),                 RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************* 00010002
//*                       INFOPAC STEPS                               * 00020002
//*                                                                   * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//********************************************************************* 00060002
//*                                                                     00070002
//*---------------------------------------------------------------------CQI54130
//*                                                                     CQI54130
//*-------------------------------------------------------------------* CQI54036
//*   INFOPAC STEP                                                    * CQI54036
//*-------------------------------------------------------------------* CQI54036
//*--------------------------------------------------------------------         
//*  CHANGES DUE TO CA VIEW MIGRATION                                           
//*********************************************************************         
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWIP03',      00010004
//          PFIX1='VDEB2.PWGW0$03',RUN='PWGWCD03',SYSOUT='*',           00020001
//          PFIX2='DE0.PWGW0$03'                                        00030000
//INFOPAC.INPAK11  DD  SYSOUT=(V,PWGW0$03),FREE=CLOSE                   00260003
//*                                                                     00480002
//******************************************************************** *00490002
//** RIS1L183(WWGI)    GA OVERRIDE REPORT                 **VDIRECT**   00500004
//** RIS1L185(WWGMI)   M FINANCIAL OVERRIDE REPORT        **VDIRECT**   00500004
//** RIS1L336(WWGMI2)  MGROUP WEEKLY OVERRIDE REPORT      **VDIRECT**   98TS1062
//** RIS1L969(WWGMIV)  MGROUP WEEKLY VAR OVERRIDE REPORT  **VDIRECT**   98TS1062
//******************************************************************** *00520002
//INFOPAC.RIS1L183 DD  DSN=P11.PWGW0$03.WWGI(+1),DISP=SHR               00530004
//INFOPAC.RIS1L185 DD  DSN=P11.PWGW0$03.WWGMI(+1),DISP=SHR              00530004
//INFOPAC.RIS1L336 DD  DSN=P11.PWGW0$03.WWGMI2(+1),DISP=SHR             98TS1062
//INFOPAC.RIS1L969 DD  DSN=P12.PWGW0$03.WWGMIV(+1),DISP=SHR             98TS1062
//*                                                                     00540002
//*                                                                     00550002
//*                                                                     00570002
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *           00580002
//* OPERATOR FOR RCGEN1:                                                00590002
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE         00600002
//* NOTIFY SWAT/OWNERS THAT PWGW0$03 ENCOUNTERED PROBLEMS               00610003
//* IN THE IDCAMS/INFOPAC STEPS.                                        00620002
//*                                                                     00630002
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'        00640003
//*=================================================================== =00650002
//CAVW01  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P11.PWGW0$03.WWGI(+1),                                           
//       INFRM=FRM1                                                             
//RCGENIP1  EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'               
//*                                                                             
//CAVW02  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P11.PWGW0$03.WWGMI(+1),                                          
//       INFRM=FRM2                                                             
//RCGENIP2  EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'               
//*                                                                             
//CAVW03  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P11.PWGW0$03.WWGMI2(+1),                                         
//       INFRM=FRM3                                                             
//RCGENIP3  EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U999'               
//*                                                                             
//CAVW04  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P12.PWGW0$03.WWGMIV(+1),                                         
//       INFRM=FRM4                                                             
//RCGENIP4  EXEC PGM=RCGEN,COND=(0,EQ,CAVW04.PSTEP01),PARM='U999'               
//**------------------------------------------------------------------- 01600024
