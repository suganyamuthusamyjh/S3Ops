//*---------------------------------------------------------------------00000100
//*  PWCQ0$01                                                           00000200
//*---------------------------------------------------------------------00000300
//******************************************************************************
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  02/09/12   PR80546  RAJIB          STOP PRINTNG P10.PWCQ0$01.WQRP  RA080546
//*                      AHMED          AND P10.PWCQ0$01.WQGR REPORTS   RA080546
//*  01/29/01   PR  456  A. MOSCATO     FIXED JCL ERROR                 01AM0129
//*  01/17/01   PR  456  S. MANUEL      REMOVE REFERENCES TO DA.        SM010456
//*  11/20/92   PR  170  L. MCRAE       INCREASE COPIES OF THE          170LMM92
//*                                     CONTROLLER'S SUMMARY REPORT     170LMM92
//*                                     FROM 4 TO 5.                    170LMM92
//*  08/21/92   PR  133  R. JEROME      INCREASE COPIES OF THE          129RPJ92
//*                                     CONTROLLER'S SUMMARY REPORT     129RPJ92
//*                                     FROM 3 TO 4.                    129RPJ92
//*  06/27/91   PR  051  L. KNAPP       REDUCE COPIES OF THE 2 MONTHLY  051LOK91
//*                                     REPORTS TO 3.   REMOVE BLKSIZE, 051LOK91
//*                                     INSERT DSORG DCB ATTRIBUTE.     051LOK91
//*                                     INCREASE REGION ON STEPS        051LOK91
//*                                     PWCQ0130 & PWCQ0140.            051LOK91
//*  12/06/90   PR 169   L. KNAPP       ADD UNCATLG STEP TO DELETE      169LOK90
//*                                     GLEMIS INTERFACE FILE           169LOK90
//*                                     RCGEN STEP ADDED                169LOK90
//*  10/05/90   PR 169   L. KNAPP       ADD SCUP STEP FOR GLEMIS        169LOK90
//*                                     INTERFACE FILE                  169LOK90
//*  10/01/90   PR 169   M. FELIZARDO   CHANGE PROC TO ACCOMODATE       169MCF90
//*                                     GLEMIS ACCOUNTING SYSTEM        169MCF90
//*  08/31/90   PR 177   L. KNAPP       INCREASE NO. OF COPIES OF       176LOK90
//*                                     PPARS CONTROLLERS REPORT        176LOK90
//*  06/04/90   PR 129   S. GRAY        CHG JHIC42 TO JHIC1 AND         129SMG90
//*                                     ASUGILL TO ASUCFAI              129SMG90
//*  03/26/90   PR 088   S. GRAY        CHG JHIC2  TO JHIC42            088SMG90
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       0253OR90
//*  08/09/23   RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*                                                                             
//******************************************************************************
//*     LAST UPDATED BY SUE GRAY ON 2/89 FOR PR022                      022SMG89
//*        ADDED STEP PWCQ0115 TO READ IN FILE AND                      00000300
//*        ADD A SORT CODE TO FILE SO THAT LOB2 AND 28                  00000300
//*        WILL SORT TOGETHER.                                          00000300
//*        ALSO CHANGED SORT PWCQSRT IN STEP SRTCON20.                  00000300
//*---------------------------------------------------------------------00000300
//*     LAST UPDATED BY SUE GRAY ON 7/88 FOR PR174                      174SG788
//*     JOB CHANGED TO RUN MONTHLY, NOT QUARTERLY                       174SG788
//*     STEPS PWCQ0100 AND PWCQ0105 ADDED                               174SG788
//*     REGION IN STEP PWCQ0130 DOUBLED PER 7/23/88 PCD PROBLEM         174SG788
//*     PARM CHANGED TO ASUGILL FROM ASUGAAP IN STEP BDTPN060           174SG788
//*---------------------------------------------------------------------00000607
//*            MONTHLY CONTROLLERS GAAP (COMMISSIONS)                   00000707
//*---------------------------------------------------------------------00000807
//*     THIS JOB SHOULD BE RUN AT THE END OF EACH MONTH AFTER           00000900
//*     BOTH THE DA (PWDW0$10) AND GA (PWGW0$04) MONTHLY                174SG788
//*     JOBS HAVE BEEN RUN BUT MUST FOLLOW THE QUARTERLY GAAP           174SG788
//*     COMMISSION SCHEDULE.                                            174SG788
//*---------------------------------------------------------------------00001500
//*     STEP UNCATLG DELETES THE PREVIOUS MONTH'S GLEMIS INTERFACE FILE 169LOK90
//*---------------------------------------------------------------------169LOK90
//UNCATLG  EXEC PGM=IDCAMS,REGION=256K                                  169LOK90
//SYSPRINT DD  SYSOUT=*                                                 169LOK90
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWCQ0101),DISP=SHR                  169LOK90
//*                                                                     169LOK90
//*---------------------------------------------------------------------169LOK90
//*     STEP PWCQ0110 ASSIGNS A 4 DIGIT SEGMENT IDENTIFIER TO EACH      00001600
//*     GAAP SUMMARY RECORD. PNOWCGP1 ALSO CHANGES ALL LINE OF BUSINESS 00001700
//*     3 TO LINE OF BUSINESS 2.                                        00001800
//*     INPUT = MONTHLY YEAR TO DATE GAAP SUMMARY RECORDS (GA)          SM010456
//*---------------------------------------------------------------------00002000
//*PWCQ0100 EXEC PGM=SCUP,PARM='SELECT',REGION=256K                     RAINCODE
//*SYSPRINT DD   SYSOUT=*                                               RAINCODE
//*SYSUT1   DD   DSN=P11.PWGW0$04.WGSM(0),DISP=OLD,                     RAINCODE
//*           LABEL=(,SUL)                                              RAINCODE
//*SYSUT2   DD   DSN=P11.PWCQ0$01.WGSM.Y2K(+1),DISP=(,CATLG,DELETE),    RAINCODE
//*           LABEL=(,SUL),                                             RAINCODE
//*           UNIT=TAPEA,                                               RAINCODE
//*           DCB=(MODELDCB,LRECL=62,BLKSIZE=3782,RECFM=FB)             RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWCQ0100 EXEC PGM=SORT,REGION=256K                                    RAINCODE
//SYSPRINT DD   SYSOUT=*                                                RAINCODE
//SORTIN   DD   DSN=P11.PWGW0$04.WGSM(0),DISP=OLD,                      RAINCODE
//           LABEL=(,SUL)                                               RAINCODE
//SORTOUT   DD   DSN=P11.PWCQ0$01.WGSM.Y2K(+1),DISP=(,CATLG,DELETE),    RAINCODE
//           LABEL=(,SUL),                                              RAINCODE
//           UNIT=SYSDA,                                                RAINCODE
//           DCB=(MODELDCB,LRECL=62,BLKSIZE=3782,RECFM=FB)              RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------00002000
//*  REMOVED STEP PWCQ0105 WDSM FILE NO LONGER USED.   -----------------SM010456
//*---------------------------------------------------------------------00002000
//PWCQ0110 EXEC PGM=PNOWCGP1,REGION=4096K                               00002100
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            00002200
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                    
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          00002200
//SYSOUT   DD SYSOUT=*                                                  00002300
//SYSPRINT DD SYSOUT=*                                                  00002400
//SYSUDUMP DD SYSOUT=*                                                  00002500
//INFILE   DD DSN=P11.PWGW0$04.WGSM(0),DISP=OLD,                        00002600
//            LABEL=(,SUL)                                              00002700
//******----REMOVED INFILE WDSM                                         SM010456
//OUTFILE  DD DSN=P10.PWCQ0$01.WQ01.T,DISP=(,CATLG,DELETE),             00003000
//*            UNIT=DISK,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),         RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),         RAINCODE
//            DCB=(RECFM=FB,LRECL=17,DSORG=PS)                          051LOK91
//*---------------------------------------------------------------------00002000
//PWCQ0115 EXEC PGM=PNOWCGP4,REGION=4096K                               022SMG89
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            00002200
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                    
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          00002200
//SYSOUT   DD SYSOUT=*                                                  00002300
//SYSPRINT DD SYSOUT=*                                                  00002400
//SYSUDUMP DD SYSOUT=*                                                  00002500
//INFILE   DD DSN=P10.PWCQ0$01.WQ01.T,DISP=(OLD,DELETE,KEEP),           00002600
//            LABEL=(,SUL)                                              00002700
//OUTFILE  DD DSN=P10.PWCQ0$01.WQ03.T,DISP=(,CATLG,DELETE),             00003000
//*            UNIT=DISK,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),         RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),         RAINCODE
//            DCB=(RECFM=FB,LRECL=19,DSORG=PS)                          051LOK91
//*---------------------------------------------------------------------00003600
//*     STEP SRTCON20 SORTS THE OUTPUT FROM STEP PWCQ0115 BY            022SMG89
//*     1) SORT CODE, 2), LEDGER ACCOUNT, 3) SEGMENT IDENTIFIER,        00003500
//*     4) LINE OF BUSINESS                                             00003500
//*---------------------------------------------------------------------00003600
//SRTCON20 EXEC PGM=SORT,REGION=2432K,COND=(0,NE)                       0199OR89
//SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR                                 00003800
//SYSOUT   DD SYSOUT=*                                                  00003900
//SYSPRINT DD SYSOUT=*                                                  00004000
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWCQCSRT),DISP=SHR                   00004100
//SORTIN   DD DSN=P10.PWCQ0$01.WQ03.T,DISP=(OLD,DELETE,KEEP),           00004200
//            LABEL=(,SUL)                                              00004300
//SORTOUT  DD DSN=P10.PWCQ0$01.WQ02.T,DISP=(,CATLG,DELETE),             00004400
//*        UNIT=DISK,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),             RAINCODE
//         UNIT=SYSDA,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),            RAINCODE
//         DCB=(RECFM=FB,LRECL=19,DSORG=PS)                             051LOK91
//*---------------------------------------------------------------------00004700
//*     STEP PWCQ0130 CALCULATES PRODUCT SEGMENT PERCENTAGES            00004800
//*     AND LEDGER ACCOUNT TOTALS.                                      00004900
//*     THERE ARE 5 CONTROLLERS SUMMARY FILES CREATED BASED ON LINE     00005000
//*     OF BUSINESS.                                                    00005100
//*---------------------------------------------------------------------00005200
//PWCQ0130 EXEC PGM=PNOWCGP2,REGION=4096K,COND=(0,NE)                   051LOK91
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            00005500
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                            00005500
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          00005500
//SYSOUT   DD SYSOUT=*                                                  00005600
//SYSUDUMP DD SYSOUT=*                                                  00005700
//SYSPRINT DD SYSOUT=*                                                  00005800
//INFILE   DD DSN=P10.PWCQ0$01.WQ02.T,DISP=(OLD,DELETE,KEEP)            00005900
//PNOFILE  DD DSN=P11.PWCQ0$01.WQPN(+1),DISP=(,CATLG,DELETE),           00006000
//*            UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            DCB=(MODELDCB,RECFM=FB,LRECL=55,DSORG=PS)                 051LOK91
//VLIFILE  DD DSN=P11.PWCQ0$01.WQVL(+1),DISP=(,CATLG,DELETE),           00006400
//*           UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            DCB=(MODELDCB,RECFM=FB,LRECL=55,DSORG=PS)                 051LOK91
//ANNFILE  DD DSN=P11.PWCQ0$01.WQAN(+1),DISP=(,CATLG,DELETE),           00006800
//*           UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            DCB=(MODELDCB,RECFM=FB,LRECL=55,DSORG=PS)                 051LOK91
//MDOFILE  DD DSN=P11.PWCQ0$01.WQMD(+1),DISP=(,CATLG,DELETE),           00007200
//*           UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            DCB=(MODELDCB,RECFM=FB,LRECL=55,DSORG=PS)                 051LOK91
//IDHFILE  DD DSN=P11.PWCQ0$01.WQID(+1),DISP=(,CATLG,DELETE),           00007600
//*           UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            DCB=(MODELDCB,RECFM=FB,LRECL=55,DSORG=PS)                 051LOK91
//*---------------------------------------------------------------------00008000
//*     STEP PWCQ0140 CREATES AN EDITED SUMMARY REPORT FROM THE 5       00008100
//*     CONTROLLERS SUMMARY FILES.                                      00008200
//*---------------------------------------------------------------------00008300
//PWCQ0140 EXEC PGM=PNOWCGP3,REGION=4096K,COND=(0,NE)                   051LOK91
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            00008700
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                            00008700
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          00008700
//SYSOUT   DD SYSOUT=*                                                  00008800
//SYSUDUMP DD SYSOUT=*                                                  00008900
//SYSPRINT DD SYSOUT=*                                                  00009000
//PNOFILE  DD DSN=P11.PWCQ0$01.WQPN(+1),DISP=SHR                        00009100
//VLIFILE  DD DSN=P11.PWCQ0$01.WQVL(+1),DISP=SHR                        00009200
//ANNFILE  DD DSN=P11.PWCQ0$01.WQAN(+1),DISP=SHR                        00009300
//MDOFILE  DD DSN=P11.PWCQ0$01.WQMD(+1),DISP=SHR                        00009400
//IDHFILE  DD DSN=P11.PWCQ0$01.WQID(+1),DISP=SHR                        00009500
//SUMMRPT  DD DSN=P10.PWCQ0$01.WQRP(+1),DISP=(,CATLG,DELETE),           00009600
//*           UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            DCB=(MODELDCB,RECFM=FB,LRECL=111,DSORG=PS)                051LOK91
//*---------------------------------------------------------------------00009900
//*     STEP JESSCP50 PRINTS THE CONTROLLERS SUMMARY REPORT             00010000
//*---------------------------------------------------------------------00010100
//*JESSCP50 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                      RA080546
//*SYSPRINT DD SYSOUT=*                                                 RA080546
//*INPUT    DD DSN=P10.PWCQ0$01.WQRP(+1),DISP=SHR                       RA080546
//*SYSUT2   DD SYSOUT=(7,,1185),FCB=RPX1,CHARS=(P15),COPIES=005         RA080546
//*GTPLIB   DD DSN=JH.GTPLIB(WQRP),DISP=SHR                             RA080546
//*                                                                     00014900
//*---------------------------------------------------------------------169MCF90
//*     STEP PWCQ0150 ASSIGNS A 4 DIGIT GLEMIS SEGMENT IDENTIFIER TO    169MCF90
//*     EACH GAAP SUMMARY RECORD. PNOWGLP1 ALSO CHANGES ALL LINE OF     169MCF90
//*     BUSINESS 3 TO LINE OF BUSINESS 2.                               169MCF90
//*     INPUT = MONTHLY YEAR TO DATE GAAP SUMMARY RECORDS (GA)          SM010456
//*---------------------------------------------------------------------169MCF90
//PWCQ0150 EXEC PGM=PNOWGLP1,REGION=4096K                               169MCF90
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            169MCF90
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                            00005500
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          169MCF90
//SYSOUT   DD SYSOUT=*                                                  169MCF90
//SYSPRINT DD SYSOUT=*                                                  169MCF90
//SYSUDUMP DD SYSOUT=*                                                  169MCF90
//INFILE   DD DSN=P11.PWGW0$04.WGSM(0),DISP=OLD,                        169MCF90
//            LABEL=(,SUL)                                              169MCF90
//*** REMOVED FILE WDSM                                                 SM010456
//***         LABEL=(,SUL)                                              01AM0129
//OUTFILE  DD DSN=P10.PWCQ0$01.WQ04.T,DISP=(,CATLG,DELETE),             169MCF90
//*            UNIT=DISK,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),         RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),         RAINCODE
//            DCB=(RECFM=FB,LRECL=17,DSORG=PS)                          051LOK91
//*---------------------------------------------------------------------169MCF90
//PWCQ0160 EXEC PGM=PNOWCGP4,REGION=4096K                               169MCF90
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            169MCF90
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                            00005500
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          169MCF90
//SYSOUT   DD SYSOUT=*                                                  169MCF90
//SYSPRINT DD SYSOUT=*                                                  169MCF90
//SYSUDUMP DD SYSOUT=*                                                  169MCF90
//INFILE   DD DSN=P10.PWCQ0$01.WQ04.T,DISP=(OLD,DELETE,KEEP),           169MCF90
//            LABEL=(,SUL)                                              169MCF90
//OUTFILE  DD DSN=P10.PWCQ0$01.WQ05.T,DISP=(,CATLG,DELETE),             169MCF90
//*           UNIT=DISK,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),          RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),         RAINCODE
//            DCB=(RECFM=FB,LRECL=19,DSORG=PS)                          051LOK91
//*                                                                     169MCF90
//*---------------------------------------------------------------------169MCF90
//*     STEP SRTCON21 SORTS THE OUTPUT FROM STEP PWCQ0160 BY            169MCF90
//*     1) SORT CODE, 2) SEGMENT IDENTIFIER, AND 3) LINE OF BUSINESS    169MCF90
//*---------------------------------------------------------------------169MCF90
//SRTCON21 EXEC PGM=SORT,REGION=2432K,COND=(0,NE)                       169MCF90
//SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR                                 169MCF90
//SYSOUT   DD SYSOUT=*                                                  169MCF90
//SYSPRINT DD SYSOUT=*                                                  169MCF90
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWCQGSRT),DISP=SHR                   169MCF90
//SORTIN   DD DSN=P10.PWCQ0$01.WQ05.T,DISP=(OLD,DELETE,KEEP),           169MCF90
//            LABEL=(,SUL)                                              169MCF90
//SORTOUT  DD DSN=P10.PWCQ0$01.WQ06.T,DISP=(,CATLG,DELETE),             169MCF90
//*         UNIT=DISK,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),            RAINCODE
//         UNIT=SYSDA,SPACE=(TRK,(90,10),RLSE),LABEL=(,SUL),            RAINCODE
//         DCB=(RECFM=FB,LRECL=19,DSORG=PS)                             051LOK91
//*                                                                     169MCF90
//*---------------------------------------------------------------------169MCF90
//*     STEP PWCQ0170 CALCULATES PRODUCT GLEMIS PERCENTAGES             169MCF90
//*     AND LEDGER ACCOUNT TOTALS.                                      169MCF90
//*---------------------------------------------------------------------169MCF90
//PWCQ0170 EXEC PGM=PNOWGLP2,REGION=4096K,COND=(0,NE)                   169MCF90
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            169MCF90
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                            169MCF90
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          169MCF90
//SYSOUT   DD SYSOUT=*                                                  169MCF90
//SYSUDUMP DD SYSOUT=*                                                  169MCF90
//SYSPRINT DD SYSOUT=*                                                  169MCF90
//INFILE   DD DSN=P10.PWCQ0$01.WQ06.T,DISP=(OLD,DELETE,KEEP)            169MCF90
//LOB12679 DD DSN=P11.PWCQ0$01.WQAL(+1),DISP=(,CATLG,DELETE),           169MCF90
//*           UNIT=PROD1,SPACE=(TRK,(150,30),RLSE),                     RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(150,30),RLSE),                     RAINCODE
//            DCB=(MODELDCB,RECFM=FB,LRECL=380,DSORG=PS)                051LOK91
//*                                                                     169MCF90
//*---------------------------------------------------------------------169MCF90
//*     STEP PWCQ0180 CREATES AN EDITED SUMMARY REPORT FROM THE GLEMIS  169MCF90
//*     CONTROLLERS SUMMARY FILE.                                       169MCF90
//*---------------------------------------------------------------------169MCF90
//PWCQ0180 EXEC PGM=PNOWREPT,REGION=4096K,COND=(0,NE)                   169MCF90
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            169MCF90
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                            169MCF90
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          169MCF90
//SYSOUT   DD SYSOUT=*                                                  169MCF90
//SYSUDUMP DD SYSOUT=*                                                  169MCF90
//SYSPRINT DD SYSOUT=*                                                  169MCF90
//LOB12679 DD DSN=P11.PWCQ0$01.WQAL(+1),DISP=SHR                        169MCF90
//SUMMRPT  DD DSN=P10.PWCQ0$01.WQGR(+1),DISP=(,CATLG,DELETE),           169MCF90
//*           UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//            DCB=(MODELDCB,RECFM=FB,LRECL=152,DSORG=PS)                051LOK91
//*---------------------------------------------------------------------169MCF90
//*     STEP JESSCP51 PRINTS THE GLEMIS CONTROLLERS SUMMARY REPORT      169MCF90
//*---------------------------------------------------------------------169MCF90
//*JESSCP51 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                      RA080546
//*SYSPRINT DD SYSOUT=*                                                 RA080546
//*INPUT    DD DSN=P10.PWCQ0$01.WQGR(+1),DISP=SHR                       RA080546
//*SYSUT2   DD SYSOUT=(7,,1185),FCB=RPX1,CHARS=(P15),COPIES=003         RA080546
//*GTPLIB   DD DSN=JH.GTPLIB(WQGR),DISP=SHR                             RA080546
//*                                                                     169MCF90
//*---------------------------------------------------------------------169MCF90
//*      STEP PWCQ0190 SCUPS THE GLEMIS CONTROLLERS SUMMARY FILE TO     169LOK90
//*      AN INTERFACE FILE USED IN GLEMIS                               169LOK90
//*---------------------------------------------------------------------169LOK90
//*PWCQ0190 EXEC PGM=SCUP,PARM='SELECT',REGION=512K,COND=(0,NE)         RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD DSN=P11.PWCQ0$01.WQAL(+1),DISP=SHR,                      RAINCODE
//*            LABEL=(,SUL)                                             RAINCODE
//*SYSUT2   DD DSN=P11.PWCQ0$01.COMM,DISP=(,CATLG,DELETE),              RAINCODE
//*            UNIT=PROD1,SPACE=(TRK,(150,30),RLSE),                    RAINCODE
//*            DCB=(RECFM=FB,LRECL=380,BLKSIZE=27740)                   RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWCQ0190 EXEC PGM=SORT,REGION=512K,COND=(0,NE)                        RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SORTIN   DD DSN=P11.PWCQ0$01.WQAL(+1),DISP=SHR,                       RAINCODE
//            LABEL=(,SUL)                                              RAINCODE
//SORTOUT   DD DSN=P11.PWCQ0$01.COMM,DISP=(,CATLG,DELETE),              RAINCODE
//            UNIT=SYSDA,SPACE=(TRK,(150,30),RLSE),                     RAINCODE
//            DCB=(RECFM=FB,LRECL=380,BLKSIZE=27740)                    RAINCODE
//SYSIN  DD *                                                           RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------169LOK90
//*      STEP TO UNEXPAND THE P11.PWCQ0$01.WDSM.Y2K FILE                169LOK90
//*      REMOVED UNXPWDSM STEP, FILE NO LONGER USED.                    SM010456
//*---------------------------------------------------------------------169LOK90
//*---------------------------------------------------------------------169LOK90
//*      JOB ABENDS IF GLEMIS CONTROLLERS SUMMARY FILE IS NOT CREATED   169LOK90
//*---------------------------------------------------------------------169LOK90
//RCGEN    EXEC PGM=RCGEN,PARM='U999',COND=(0,EQ,PWCQ0170)              169LOK90
//*                                                                     169MCF90
//*                                                                     169MCF90
