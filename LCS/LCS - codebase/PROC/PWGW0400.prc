//**********************************************************************00000111
//*                                                                     00000211
//*   EFF/REV    PR.      CHGD                                          00000311
//*    DATE      NO.      BY                  REASON                    00000411
//*  --------  --------  -----------    ------------------------        00000511
//*  09/19/05  CQ6839    M JHA          CHANGE COND CODE IN STEP        CQ006839
//*                                     PWGW0450                        CQ006839
//*  09/12/05  CQ6839    SRIKANTA       STOP PRINTING THE REPORT        CQ006839
//*                                     P10.PWGW0$04.WGQRP AND          CQ006839
//*                                     P10.PWGW0$04.WGRL TO C04.       CQ006839
//*  08/19/97   M0822    C. CONNOLLY    INCREASED SPACE FOR SORTOUT ON  97CCM822
//*                                     STEP PWGW0405                   97CCM822
//*  05/01/96   960251   T. SHIPLEY     WGRP TO INFOPAC - ADDED TO      96TAS251
//*                                     INFOPAC STEP ALREADY IN PWGW0$0796TAS251
//*  01/26/96  96-0036   D. LANE        CHANGE GAAP DETAIL FILE FROM    96DL0036
//*                                     TEMP TO PERMANENT.              96DL0036
//*  03/03/95   PR 049 L.MCRAE-LABERGE  INCREASE # OF COPIES PRINTED    049LMM95
//*                                     GAAP SUMRY REPT, (WGRP), TO 2   049LMM95
//*  05/26/93   PR 065   L. MCRAE       FIXED COND CODE ON RCGEN STEP.  065LMM93
//*  05/12/93   PR 065   L. MCRAE       REMOVED STEPS: 0400, 0450, 0460,065LMM93
//*                                     0470, 0480, 0490 JSCUP004 AND   065LMM93
//*                                     0497.  RENAMED RCGEN STEP TO    065LMM93
//*                                     0450 AND EDITED COND.           065LMM93
//*  10/01/90   PR 169   M. FELIZARDO   CHANGE PROC TO ACCOMODATE       169MCF90
//*                                     GLEMIS ACCOUNTING SYSTEM        169MCF90
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       00000811
//*                                                                     00000911
//**********************************************************************00001011
//***UPDATED BY SUE GRAY ON 8/89 - PR 177--REMOVE BERTOLINI             00001107
//***UPDATED BY SUE GRAY ON 3/89 FOR BERTOLINI LOTUS FILES              00001206
//***UPDATED BY SUE GRAY ON 9/88 FOR PRODUCTION PROBLEM                 00001305
//***   RE SPACE INCREASE IN STEP PWGW0493 - DATASET WGBTS              00002002
//*                                                                     00050000
//PWGW0405 EXEC PGM=SORT,REGION=2432K                                   00060011
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00070000
//SYSOUT   DD  SYSOUT=*                                                 00080000
//SYSPRINT DD  SYSOUT=*                                                 00090000
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0402),DISP=SHR                  00100000
//SORTIN   DD  DSN=P10.T.PWGW0$01.WGGP.T,DISP=OLD,                      00110013
//             LABEL=(,SUL)                                             00120000
//SORTOUT  DD  DSN=P11.PWGW0$04.WGGPO(+1),DISP=(,CATLG,DELETE),         96DL0036
//             LABEL=(,SUL),                                            00140000
//             UNIT=SYSDA,SPACE=(CYL,(15,3),RLSE),                      96DL0036
//             DCB=(RECFM=FB,LRECL=62,DSORG=PS)                         169MCF90
//*            DCB=(RECFM=FB,LRECL=60,BLKSIZE=3660)                     169MCF90
//*                                                                     00170000
//PWGW0410 EXEC PGM=PNOSUMGP,COND=(0,NE),REGION=4096K                   00180000
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00190000
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00190000
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00190000
//SYSOUT   DD  SYSOUT=*                                                 00200000
//SYSPRINT DD  SYSOUT=*                                                 00210000
//SYSUDUMP DD  SYSOUT=D                                                 00220000
//*                                                                     00230000
//*       WEEKLY GAAP DETAIL FILE                                       00240000
//INGAAP   DD  DSN=P11.PWGW0$04.WGGPO(+1),DISP=OLD,                     96DL0036
//             LABEL=(,SUL)                                             00260000
//*                                                                     00270000
//*       DETAIL GAAP FILE BEING SUMMARIED BY GAAP KEY                  00280000
//OUTSUMM  DD  DSN=P11.PWGW0$04.WGGP(+1),DISP=(,CATLG,DELETE),          00290000
//             UNIT=PROD1,SPACE=(TRK,(60,40),RLSE),                     00310000
//             DCB=(MODELDCB,LRECL=62,DSORG=PS,RECFM=FB)                169MCF90
//*            DCB=(MODELDCB,LRECL=60,BLKSIZE=3660,RECFM=FB)            169MCF90
//*                                                                     00330000
//* PARM = 'Y' IN PNOWGPUP INDICATES IT IS FOR YEAR TO DATE REPORT      00340000
//*                                                                     00350000
//PWGW0420 EXEC PGM=PNOWGPUP,COND=(0,NE),REGION=4096K,                  00360000
//           PARM='Y'                                                   00370000
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00380000
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00380000
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00380000
//SYSOUT   DD  SYSOUT=*                                                 00390000
//SYSPRINT DD  SYSOUT=*                                                 00400000
//SYSUDUMP DD  SYSOUT=D                                                 00410000
//*                                                                     00420000
//*       WEEKLY GAAP DETAIL FILE                                       00430000
//INGAAP   DD  DSN=P11.PWGW0$04.WGGP(+1),DISP=SHR                       00440000
//*                                                                     00450000
//*       GAAP SUMMARY INPUT FILE                                       00460000
//INSUMM   DD  DSN=P11.PWGW0$04.WGSM(0),DISP=SHR,                       00470000
//             LABEL=(,SUL)                                             00480000
//*                                                                     00490000
//*       GAAP SUMMARY UPDATED FILE (YEAR TO-DATE)                      00500000
//OUTSUMM  DD  DSN=P11.PWGW0$04.WGSM(+1),DISP=(,CATLG,DELETE),          00510000
//             LABEL=(,SUL),UNIT=TAPEA,SPACE=(TRK,(150,75),RLSE),       00520014
//             DCB=(MODELDCB,LRECL=62,RECFM=FB,DSORG=PS)                169MCF90
//*                                                                     00540000
//*       GAAP SUMMARY REPORT                                           00550000
//SUMMRPT  DD  DSN=P10.PWGW0$04.WGRP(+1),DISP=(,CATLG,DELETE),          00560000
//             UNIT=SYSDA,                                              00570000
//             SPACE=(TRK,(30,30),RLSE),                                00580000
//             DCB=(MODELDCB,LRECL=152,DSORG=PS,RECFM=FB)               00590000
//*            DCB=(MODELDCB,LRECL=151,BLKSIZE=23405,RECFM=FBA)         00590000
//*                                                                     00600000
//* PARM = 'Q' IN PNOWGPUP INDICATES IT IS FOR QUARTERLY SUMMARY REPORT 00610000
//*                                                                     00620000
//PWGW0430 EXEC PGM=PNOWGPUP,COND=(0,NE),REGION=4096K,                  00630000
//         PARM='Q'                                                     00640000
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00650000
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00650000
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00650000
//SYSOUT   DD  SYSOUT=*                                                 00660000
//SYSPRINT DD  SYSOUT=*                                                 00670000
//SYSUDUMP DD  SYSOUT=D                                                 00680000
//*                                                                     00690000
//*       WEEKLY GAAP DETAIL FILE                                       00700000
//INGAAP   DD  DSN=P11.PWGW0$04.WGGP(+1),DISP=SHR                       00710000
//*                                                                     00720000
//*       GAAP SUMMARY INPUT FILE                                       00730000
//INSUMM   DD  DSN=P11.PWGW0$04.WGQSM(0),DISP=SHR                       00740000
//*                                                                     00750000
//*       GAAP SUMMARY UPDATED FILE                                     00760000
//OUTSUMM  DD  DSN=P11.PWGW0$04.WGQSM(+1),DISP=(,CATLG,DELETE),         00770000
//             UNIT=SYSDA,                                              00780000
//             SPACE=(TRK,(150,75),RLSE),                               00790000
//             DCB=(MODELDCB,LRECL=62,DSORG=PS,RECFM=FB)                169MCF90
//*            DCB=(MODELDCB,LRECL=60,BLKSIZE=3660,RECFM=FB)            169MCF90
//*                                                                     00810000
//*       GAAP SUMMARY REPORT                                           00820000
//SUMMRPT  DD  DSN=P10.PWGW0$04.WGQRP(+1),DISP=(,CATLG,DELETE),         00830000
//             UNIT=PRINT,                                              00840000
//             SPACE=(TRK,(30,30),RLSE),                                00850000
//             DCB=(MODELDCB,LRECL=152,DSORG=PS,RECFM=FB)               00860000
//*            DCB=(MODELDCB,LRECL=151,BLKSIZE=23405,RECFM=FBA)         00860000
//*                                                                     00870000
//PWGW0440 EXEC PGM=PNOWGPED,COND=(0,NE),REGION=4M                      00880000
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00890000
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00890000
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00890000
//SYSPRINT DD  SYSOUT=*                                                 00900000
//SYSOUT   DD  SYSOUT=*                                                 00910000
//SYSUDUMP DD  SYSOUT=D                                                 00920000
//INFILE   DD  DSN=P10.PWGW0$01.WGPR.T,DISP=OLD,                        00930013
//             LABEL=(,SUL)                                             00940000
//OUTFILE  DD  DSN=P10.PWGW0$04.WGRL(+1),DISP=(,CATLG,DELETE),          00950000
//             LABEL=(,SUL),UNIT=PROD1,                                 00960000
//             SPACE=(TRK,(30,30),RLSE),                                00970000
//             DCB=(MODELDCB,RECFM=FB,LRECL=152,DSORG=PS)               00980000
//*            DCB=(MODELDCB,RECFM=FBA,LRECL=151,BLKSIZE=23405)         00980000
//*                                                                     00990000
//*JSCUP001 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    CQ006839
//*SYSPRINT DD  SYSOUT=*                                                CQ006839
//*INPUT    DD  DSN=P10.PWGW0$04.WGRL(+1),DISP=SHR,DCB=RECFM=FBA        CQ006839
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,                     CQ006839
//*             CHARS=(P15)                                             CQ006839
//*GTPLIB   DD  DSN=JH.GTPLIB(WGRL),DISP=SHR                            CQ006839
//*                                                                     01060000
//*                                                                     01070000
//* COMMENT OUT JESSCUP. ADD REPORT TO INFOPAC STEPS ALREADY            96TAS251
//* IN PWGW0$07 LATER IN JOB STREAM.                                    96TAS251
//****                                                                  96TAS251
//*JSCUP002 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    96TAS251
//*SYSPRINT DD  SYSOUT=*                                                96TAS251
//*INPUT    DD  DSN=P10.PWGW0$04.WGRP(+1),DISP=SHR,DCB=RECFM=FBA        96TAS251
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=2,FCB=RPX1,                     96TAS251
//*             CHARS=(P15)                                             96TAS251
//*GTPLIB   DD  DSN=JH.GTPLIB(WGRP),DISP=SHR                            96TAS251
//****                                                                  96TAS251
//*                                                                     01150000
//*JSCUP003 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    CQ006839
//*SYSPRINT DD  SYSOUT=*                                                CQ006839
//*INPUT    DD  DSN=P10.PWGW0$04.WGQRP(+1),DISP=SHR,DCB=RECFM=FBA       CQ006839
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,                     CQ006839
//*             CHARS=(P15)                                             CQ006839
//*GTPLIB   DD  DSN=JH.GTPLIB(WGQRP),DISP=SHR                           CQ006839
//*                                                                     01220000
//*                                                                     02750000
//PWGW0450 EXEC PGM=RCGEN,PARM='U999',                                  065LMM93
//             COND=(0,EQ,PWGW0440)                                     CQ006839
//*                                                                     02780000
