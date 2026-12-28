//**********************************************************************        
//*                                                                    *        
//*  PROC:  VCOMDRS2, ON SYS2.SHAR.PROCLIB                             *        
//*                                                                    *        
//*  PRODUCTION JOB: VCOMDR$2                                          *        
//*                                                                    *        
//*  APPLICATION: VLI DAILY COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN:  DAILY                                                  *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *DS981158
//*                                                                    *        
//******************************************************************************
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------------          
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************          
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *          
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *          
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *          
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *          
//********************************************************************  
//*  01/20/25  012025    COGNIZANT-     CONVERSION CHANGES FOR LCS      SA012025
//*                      SAI HYNDAVI                                    SA012025
//*                      (LUMBUSA)                                      SA012025
//*  11/12/18  340710    RABINDRA  -   MFT CHANGES                      P#340710
//*                                                                     P#340710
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
//*  09/28/2015 252962   SOMASHIS       SEPARATE LTC POLICIES FROM THE  PM252962
//*                      CHATTERJEE     PNO POLICIES AND CREATE A NEW   PM252962
//*                                     LTCDATA FILE.                   PM252962
//*  10/15/15  PM250973  SNEHA          CHANGE PRINT OPTION IN          PM250973
//*                                     INFOPAC SO SOME OF THE REPORTS  PM250973
//*                                     NO LONGER AUTOMATICALLY PRINT   PM250973
//*  12/02/13  152834    KANAI DUTTA    DOCDIRECT/INFOPAC REPORT        PM152834
//*                                     RIS1L25 PNO GA/DAILY ERROR      PM152834
//*                                     LISTING.                        PM152834
//*  10/27/11  64939     CTS            CHANGED LRECL OF FEW FILES      CTS64939
//*                                     FOR COMPILER OPTION CHANGE.     CTS64939
//*  10/19/11  64939     CTS            ADDED NEW STEPLIB FOR           CTS64939
//*                                     COMPILER OPTION CHANGE.         CTS64939
//*  03/03/08  CQ20019   R LUNDIN       CREATE COMMA DELIMITED FILES    RL020019
//*                                     FROM THE VAR GENEDIT ERROR      RL020019
//*                                     RECORDS AND FTP FILES TO        RL020019
//*                                     WHMM2489 SERVER                 RL020019
//*  09/28/07  CQ34478   M JHA          PUT COND CODES TO SKIP THE      MJ034478
//*                                     STEP VCOM0270.                  MJ034478
//*  08/24/07  CQ32415   SHRISHANT      PROC CHANGES TO ADD SEQUENCE    SD032415
//*                                     DELETE REPORT FOR PNO\LTC.      SD032415
//*  08/21/07  CQ31634   R LUNDIN       ADD DISTRIBUTION CHANNEL FILE   CQ031634
//*                                     FOR VAR ERROR REPORTING         CQ031634
//*  04/02/07  CQ28495   R LUNDIN       REMOVE P11.PWGD0$02.DATEPARM(0) CQ028495
//*                                     INPUT FILE FROM STEP VCOM0210   CQ028495
//*                                     TO FIX INCORRECT DATE ON OUTPUT CQ028495
//*  03/19/04  CQ5593    VAL RICHARD    ADD STEP TO CREATE GA ERROR LIST04VR5593
//*                                     DATA & TRLR FILES.              04VR5593
//*                                     ADD TWO STEPS TO COPY DATA AND  04VR5593
//*                                     TRLR FILES TO GDG FOR FTP       04VR5593
//*                                     PROCESS.                        04VR5593
//*  03/08/04   045687   I.ANEDATH      ADD  PXUL MASTER TO BACKUP STEP 04IA5687
//*  07/23/02   022939   J.FILLION      ADDED STEPS SCUPNON AND SCUPNY  02JF2939
//*                                     TO BACKUP FILES.                02JF2939
//*  04/08/02   021798   J.FILLION      ADDED PERF-ULI FILES TO         02JF1798
//*                                     STEPS WHERE REQUIRED.           02JF1798
//*  11/05/01   010738   R.BABU         INSTALL ULI-BOLI.               01OF0738
//*  05/31/01   010632   N.V.MOORTHY    PROD PROBLEM - CHANGED THE      01OF0632
//*                      (IMR OFFSITE)  INMAST FILE                     01OF0632
//*  01/17/01   010446   R. BABU        AGY-OUT-OF-BAL, FIX FOR VAR     01RB0446
//*                                     PLATFORM PRODS                  01RB0446
//*  10/20/00   000000   J. GILBLAIR    DEL JESSCUP  ADD INFOPAC VCOLUP 00JG1020
//*  08/23/00   000299   R. BABU        ADD MVL2 ERROR LIST TO INFOPAC  00RB0299
//*  06/30/00   000173   BRYANT SMITH   JCL ERROR FIX : COMMENTED OUT   DS000173
//*                                     VL1.XXXXXXXX.VCO8.              DS000173
//*  04/25/00   MG990176 DEEPU          JCL ERROR FIX : COMMENTED OUT   MG990176
//*                                     VL1.XXXXXXXX.VCO2.              MG990176
//*  04/21/00   MG990176 IMR            MA ELIMINATION PROJECT -        MG990176
//*                                  -- REMOVED STEP VCOM0205(DA ERROR  MG990176
//*                                     STEP) AND THE DA ERROR REPORTS  MG990176
//*                                     (VCOA,VCOY) FROM INFOPAC.       MG990176
//*                                  -- REMOVED DA SPECIFIC STEPS -     MG990176
//*                                     VCOM0218, VCOM0219, VCOM0220,   MG990176
//*                                     VCOM0225, VCOM0226, VCOM0227,   MG990176
//*                                     VCOM0228                        MG990176
//*                                  -- DUMMIED DAMAST IN STEP          MG990176
//*                                     VCOM0217.                       MG990176
//*  03/31/00  00-0046  R BABU         MVL2 AND MEVL3 MASTERS BACKUP    00RB0046
//*  03/23/00  00-0030  R BABU         ADD PLATFORM - ERROR LIST        00RB0030
//*                                    TO  INFOPAC                      00RB0030
//*  03/29/99  98-1158  BRYANT SMITH   CHANGES FOR THE BDAM TO VSAM     DS981158
//*  09/14/98  98-0838   D. LANE        BACKUP MASTERS, ADDING VUL2.    98DL0838
//*  08/05/98 C. POLITO COMMENT OUT JESSCUP FOR VCOX AND ADD TO INFOPAC*        
//*  M933  NEW REPORT ID RIS1L328                                      *        
//*  11/17/97  97-1277   D. LANE        BACKUP MASTERS, ADDING MUL TO   97DL1277
//*                                     CHARTER, U-COLI & UEP.          97DL1277
//*  05/19/97  96-0318   D. WILSON      BACKUP MASTERS, ADDING VUL      96DL0318
//*  04/14/97  96-0315   N. D'ORTONA    BACKUP MASTERS, ADDING CAREER   96ND0315
//*                                     UEP TO U-COLI AND CHARTER.      96ND0315
//*  10/31/96  95-1152    D. LANE       BACKUP MASTERS, ADDING MEVL TO  95DL1152
//*                                     VEP AND V-COLI.                 95DL1152
//*  10/24/96 C. POLITO UPDATE NEW 5.2 VERSION OF INFOPAC.             *        
//*  M647                                                              *        
//*  07/01/96  96-0316    D. LANE       BACKUP MASTERS, ADD U-MCOLI TO  95DL1152
//*                                     CHARTER. CHANGED DATASET NAME   96DL0316
//*                                     FROM 'VCOMM' TO 'UCOMM'.        96DL0316
//*  10/20/95     M421    K.CRONIN      CHANGE RCGEN STEP IN INFOPAC    102RPJ94
//*                                         TO ALLOW AN RC=12           102RPJ94
//*  09/06/95   PR950816  P.HARVEY      ADDED 4 REPORTS TO INFOPAC STEP 102RPJ94
//*                                     COMMENTED OUT JESSCUPS:         102RPJ94
//*                                     JSCUP001, JSCUP002, JSCUP004    102RPJ94
//*                                     & JSCUP005.  CHGED MGR FROM     102RPJ94
//*                                     ROSS VROOM TO LINDA TOOMEY.     102RPJ94
//*  12/14/94    PR 102  R. JEROME      ADD VARIABLE COLI TO BACKUP     102RPJ94
//*   11/9/94    PR 169 L.MCRAE-LABERGE DUE TO CHANGES TO THE GENEDIT   166LMM94
//*                                     MODULE VLIU3600,(DONE FOR FLEX94166LMM94
//*                                     PROJ) BROKE OUT ULI FROM VLI &  166LMM94
//*                                     FLEX FOR THE GENEDIT OF MASTERS 166LMM94
//*                                     FOR THE WKLY ERRORS.(COMMISSION 166LMM94
//*                                     PR FOR NEW FLEX PROJ- 038LMM94) 166LMM94
//*   3/28/94    PR 059  A. ROISMAN     ADD 1 COPY FOR VCOA & VCOB      059AMR94
//*   3/02/94    112     A. ROISMAN     ADD VEP PROCESSING              112AMR94
//*  01/05/94    PR 135  M. FELIZARDO   SCUP CHARTER FILE CREATED IN    135MCF93
//*                                     VCOMDR$1 - VL1.VCOMDR$1.VCOM.T  135MCF93
//*                                     TO - VL1.VCOMDR$2.VCOMM         135MCF93
//*  10/11/93    PR 138  M. FELIZARDO   CHANGE SECOND LEVEL QUALIFIER   138MCF93
//*                                     FOR VL0.VCOMDR$2.CVPB           138MCF93
//*                                     AND CORRECTED THE (0) TO (+1).          
//*  10/07/93    PR 138  M. FELIZARDO   MERGE VL1.VBALDP$1.VDBO  AND    138MCF93
//*                                     VL1.VMALDP$1.VDBONY  INTO       138MCF93
//*                                     VL0.VCOMDR$2.CVPB               138MCF93
//*  05/14/93    M 535   A. CAMPBELL    ADD INFOPAC STEP/COMMENTED      080MCF91
//*                                     OUT JSCUP003                    080MCF91
//*  09/18/91   PR 080   M. FELIZARDO   INCREASED SPACE ALLOCATION FOR  080MCF91
//*                                     STEPS VCOM0250 AND VCOM0255.    080MCF91
//*  06/24/91   PR 038   L. KNAPP       REMOVED REGION FILE TABLE FROM  038LOK91
//*                                     STEPS VCOM0205 AND VCOM0210.    038LOK91
//*                                     REMOVED BLKSIZE AND INSERTED    038LOK91
//*                                     DSORG DCB ATTRIBUTES, WHERE     038LOK91
//*                                     APPROPRIATE.                    038LOK91
//*                                     INCREASED REGION SIZE ON JESSCUP038LOK91
//*                                     STEPS.                          038LOK91
//*                                                                             
//*  10/10/90   PR 188   L. KNAPP       ALTER REGION ON 2 SORT STEPS    188LOK90
//*                                                                             
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       0253OR90
//*  08/17/23  RAINCODE  INFOSYS  AS PART OF RAINCODE MIGRATION REPLACE RAINCODE
//*                               SCUP TO SORT, IKJEFT1B TO XMITIP TO   RAINCODE
//*                               SUPPORT IN RAINCODE.                  RAINCODE
//*  05/15/23  458803    COGNIZANT-    PPM-458803 @LAST RELEASE FOR     UV458803
//*                      ANKANA SAHA   U/V/F CHANGES.                   UV458803
//*                      (SAHAANK)                                      UV458803
//*                                                                             
//*  UPDATED:  JAN  25, 1989   BY:  R. OPHIR:                          *        
//*        1. STEP VCOM0200 MODIFIED, STEP CLEANUP ADDED               *        
//*        2. TWO CONCATENETED DATASETS: VL1.VDSPDX$0.VDXE(0) AND      *        
//*                                      VL1.VULDP$D1.UDXE(0)          *        
//*            REPLACED BY VL1.VCOMDR$1.VDXEUDXE IN STEPS:             *        
//*              VCOM0217, VCOM0220, VCOM0230 AND VCOM0250.            *        
//*                                                                    *        
//*  UPDATED:  JUNE 20, 1988   BY:  S. MATZ                            *        
//*                                                                    *        
//*  FUNCTION:  VLI DAILY BALANCING                                    *        
//*                                                                    *        
//**********************************************************************        
//          PROC SORT1=D0300000100,SORT2=0500000500                     00000100
//VCOM0200 EXEC PGM=IDCAMS,REGION=256K                                  00000200
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDR02),DISP=SHR                  00000400
//SYSPRINT DD  SYSOUT=*                                                 00000300
//*                                                                     00000500
//*    DA ERROR LIST                                                    MG990176
//*VCOM0205 EXEC PGM=PNOWDG01,REGION=4096K,PARM=&SORT1                  MG990176
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=ES1.LE.SCEERUN,DISP=SHR                             MG990176
//*INERROR  DD  DSN=VL1.XXXXXXXX.VCO5(0),DISP=SHR,LABEL=(,SUL)          MG990176
//*ERRLIST  DD  DSN=VL0.VCOMDR$2.VCOA(+1),DISP=(,CATLG,DELETE),         MG990176
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    MG990176
//*             DCB=(MODELDCB,LRECL=133,RECFM=FB,DSORG=PS)              MG990176
//******************************************************************    MG990176
//*     THIS PROGRAM USES THE DYNAMIC SORTWK0 ALLOCATION METHOD    *    MG990176
//*     SHOULD MORE OR LESS SPACE BE REQUIRED, INCLUDE A PARM      *    MG990176
//*     IN THE FORMAT                                              *    MG990176
//*           SORT1=AXXYYYYYYYY                                    *    MG990176
//*     A          A CONSTANT 'D' INDICATING DAILY PROCESSING      *    MG990176
//*     XX         NUMBER OF SORTWK0'S                             *    MG990176
//*     YYYYYYYY   ESTIMATED FILE SIZE                             *    MG990176
//******************************************************************    MG990176
//*     DEFAULTS: SORTWK0'S = 03, FILE-SIZE = 00000100             *    MG990176
//******************************************************************    MG990176
//*SYSUDUMP DD  SYSOUT=D                                                MG990176
//*SYSOUT   DD  SYSOUT=*                                                MG990176
//*SORTMSG  DD  SYSOUT=*                                                MG990176
//*                                                                     00003600
//*COMMENTED OUT DUE TO INFOPAC:  9/95 POH PR#950816                    00003600
//*TOOK OUT GTPLIB STEP  5/7/99  PR#981158                              DS981158
//*    GA ERROR LIST                                                    00004600
//VCOM0210 EXEC PGM=PNOWDG01,REGION=4096K,PARM=&SORT1,                  0253OR90
//             COND=(0,NE)                                              0253OR90
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00005000
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//INERROR  DD  DSN=VL1.XXXXXXXX.VCO6(0),DISP=SHR,LABEL=(,SUL)           00005500
//*ERRLIST  DD  DSN=VL0.VCOMDR$2.VCOB(+1),                              PM152834
//ERRLIFE  DD  DSN=VL0.VCOMDR$2.VCOB(+1),                               PM152834
//             DISP=(,CATLG,DELETE),                                    00005800
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,LRECL=134,RECFM=FB,DSORG=PS)               038LOK91
//ERRLTC   DD  DUMMY                                                    PM152834
//******************************************************************    00006100
//*     THIS PROGRAM USES THE DYNAMIC SORTWK0 ALLOCATION METHOD    *    00006200
//*     SHOULD MORE OR LESS SPACE BE REQUIRED, INCLUDE A PARM      *    00006300
//*     IN THE FORMAT                                              *    00006400
//*           SORT2=AXXYYYYYYYY                                    *    00006500
//*     A          A CONSTANT 'D' INDICATING DAILY PROCESSING      *    00006600
//*     XX         NUMBER OF SORTWK0'S                             *    00006700
//*     YYYYYYYY   ESTIMATED FILE SIZE                             *    00006800
//******************************************************************    00006900
//*     DEFAULTS: SORTWK0'S = 03, FILE-SIZE = 00000100             *    00007000
//******************************************************************    00007100
//SYSUDUMP DD  SYSOUT=D                                                 00007200
//SYSOUT   DD  SYSOUT=*                                                 00007300
//SORTMSG  DD  SYSOUT=*                                                 00007400
//*                                                                     00007500
//******************************************************************    04VR5593
//* THIS STEP WILL CREATE A GA ERROR LIST FILE WITH A TOTALS TRLR. *    04VR5593
//******************************************************************    04VR5593
//VCOM0210 EXEC PGM=PNOWCOMH,REGION=4096K,PARM=V,                       04VR5593
//          COND=(0,NE)                                                 04VR5593
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           04VR5593
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           04VR5593
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         04VR5593
//ERRMSGS  DD  DSN=P12.COMMXXXX.ERRMSGS,DISP=SHR                        04VR5593
//DATAIN   DD  DSN=VL1.XXXXXXXX.VCO6(0),                                04VR5593
//             DISP=SHR,LABEL=(,SUL)                                    04VR5593
//*     VSAM CHANNEL-INFO FILE                                          CQ031634
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         CQ031634
//DATAOUT  DD  DSN=VL2.VCOMDR$2.VARDATA(+1),                            04VR5593
//             DISP=(,CATLG),                                           04VR5593
//             SPACE=(CYL,(300,300),RLSE),                              04VR5593
//             DCB=(MODELDCB,LRECL=175,RECFM=FB,DSORG=PS)               04VR5593
//DATAOUT1 DD  DUMMY                                                    PM252962
//TRLROUT  DD  DSN=VL2.VCOMDR$2.VARTRLR(+1),                            04VR5593
//             DISP=(,CATLG),                                           04VR5593
//             SPACE=(TRK,(10,15),RLSE),                                04VR5593
//             DCB=(MODELDCB,LRECL=175,RECFM=FB,DSORG=PS)               04VR5593
//SYSUDUMP DD  SYSOUT=D                                                 04VR5593
//SYSOUT   DD  SYSOUT=*                                                 04VR5593
//SORTMSG  DD  SYSOUT=*                                                 04VR5593
//*                                                                     04VR5593
//*                                                                     00007500
//*COMMENTED OUT DUE TO INFOPAC;  9/95 POH PR# 950816                   00007500
//*TOOK OUT GTPLIB STEP:          5/99 DBS PR# 991158                   DS981158
//*                                                                     00008200
//*    HIGHLIGHTS LISTING                                               00008500
//VCOM0215 EXEC PGM=PNOW0204,REGION=4096K,PARM=&SORT2,                  0253OR90
//             COND=(0,NE)                                              0253OR90
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00008900
//CLERKFIL DD  DSN=VL1.XXXXXXXX.VCO9(0),DISP=SHR,LABEL=(,SUL)           00009200
//HILIGHTS DD  DSN=VL0.VCOMDR$2.VCOC(+1),DISP=(,CATLG,DELETE),          00009500
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)               038LOK91
//******************************************************************    00009800
//*     THIS PROGRAM USES THE DYNAMIC SORTWK0 ALLOCATION METHOD    *    00009900
//*     SHOULD MORE OR LESS SPACE BE REQUIRED, INCLUDE A PARM      *    00010000
//*     IN THE FORMAT                                              *    00010100
//*           SORT2=XXYYYYYYYY                                     *    00010200
//*     XX         NUMBER OF SORTWK0'S                             *    00010300
//*     YYYYYYYY   ESTIMATED FILE SIZE                             *    00010400
//******************************************************************    00010500
//*     DEFAULTS: SORTWK0'S = 05, FILE-SIZE = 00000500             *    00010600
//******************************************************************    00010700
//SYSUDUMP DD  SYSOUT=D                                                 00010800
//SORTMSG  DD  SYSOUT=*                                                 00010900
//SYSOUT   DD  SYSOUT=*                                                 00011000
//*                                                                     00011100
//*COMMENTED OUT DUE TO INFOPAC                                         00011100
//*GTPLIB STEP TAKEN OUT 5/99  DBS  PR#981158                           DS981158
//*                                                                     00011800
//*    MASTER SELECTION FOR CLIENT CARD                                 0604EF87
//*VCOM0217 EXEC PGM=PNOWVCSM,REGION=4096K,COND=(0,NE)                  0604EF87
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          00210015
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          0604EF87
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        0604EF87
//*INMAST  DD  DSN=VL1.VDSPDX$0.VDXE.Y2K(0),DISP=SHR,LABEL=(,SUL),      01OF0632
//*            DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01OF0632
//*        DD  DSN=VL1.VULDP$D1.UDXE1.Y2K(0),DISP=SHR,LABEL=(,SUL),     01OF0632
//*            DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01OF0632
//*     OBMT FILE                                                       00015927
//*OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                   DS981158
//*DAMAST   DD  DUMMY,DSN=VL1.VCOMDR$2.VDCM(+1),DISP=(,CATLG,DELETE),   MG990176
//*             UNIT=PROD1,SPACE=(TRK,(500,50),RLSE),                   RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(500,50),RLSE),                   RAINCODE
//*             DCB=(MODELDCB,RECFM=VB,LRECL=4249,DSORG=PS)             038LOK91
//*GAMAST   DD  DSN=VL1.VCOMDR$2.VGCM(+1),DISP=(,CATLG,DELETE),         0604EF87
//*             UNIT=PROD1,SPACE=(TRK,(500,50),RLSE),                   RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(500,50),RLSE),                   RAINCODE
//*             DCB=(MODELDCB,RECFM=VB,LRECL=4249,DSORG=PS)             038LOK91
//*SYSUDUMP DD  SYSOUT=D                                                0604EF87
//*SYSPRINT DD  SYSOUT=*                                                0604EF87
//*SYSOUT   DD  SYSOUT=*                                                0604EF87
//*                                                                     00014507
//*---------------------------------------------------------------------MG990176
//*  VCOM0218 - SCUPS LOB 4 DA ERRORS TO VCO54.T                        MG990176
//*             FOR USE IN CREATING GENEDITS FOR ERROR RECORDS          MG990176
//*---------------------------------------------------------------------MG990176
//*VCOM0218 EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      MG990176
//*SYSPRINT DD  SYSOUT=*                                                MG990176
//*SYSUT1   DD  DSN=VL1.XXXXXXXX.VCO5(0),                               MG990176
//*             DISP=SHR                                                MG990176
//*SYSUT2   DD  DSN=VL0.VCOMDR$2.VCO54.T,                               MG990176
//*             SPACE=(TRK,(50,50),RLSE),                               MG990176
//*             DCB=(MODELDCB),DISP=(,CATLG,DELETE)                     MG990176
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDR04),DISP=SHR                 MG990176
//*                                                                     MG990176
//*---------------------------------------------------------------------MG990176
//*  VCOM0219 - SCUPS LOB 5 DA ERRORS TO VCO55.T                        MG990176
//*             FOR USE IN CREATING GENEDITS FOR ERROR RECORDS          MG990176
//*---------------------------------------------------------------------MG990176
//*VCOM0219 EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      MG990176
//*SYSPRINT DD  SYSOUT=*                                                MG990176
//*SYSUT1   DD  DSN=VL1.XXXXXXXX.VCO5(0),                               MG990176
//*             DISP=SHR                                                MG990176
//*SYSUT2   DD  DSN=VL0.VCOMDR$2.VCO55.T,                               MG990176
//*             SPACE=(TRK,(50,50),RLSE),                               MG990176
//*             DCB=(MODELDCB),DISP=(,CATLG,DELETE)                     MG990176
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDR05),DISP=SHR                 MG990176
//*                                                                     MG990176
//*---------------------------------------------------------------------MG990176
//* CHANGED INERROR TO VCO54.T                                          MG990176
//*         WRITES OUT MASTER FOR EACH LOB4 DA ERROR TO BE GENEDITED.   MG990176
//*---------------------------------------------------------------------MG990176
//*                                                                     MG990176
//*VCOM0220 EXEC PGM=PNOWVLI0,REGION=4096K,COND=(0,NE)                  MG990176
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=ES1.LE.SCEERUN,DISP=SHR                             MG990176
//*INERROR  DD  DSN=VL0.VCOMDR$2.VCO54.T,DISP=SHR                       MG990176
//*MASTIN   DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,DISP=SHR,LABEL=(,SUL),      MG990176
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  MG990176
//*LABLMAST DD  DSN=VL0.VCOMDR$2.VCODS.T,DISP=(,CATLG,DELETE),          MG990176
//*             LABEL=(,SUL),UNIT=DISK,SPACE=(TRK,(1,1),RLSE),          MG990176
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  MG990176
//*MASTOUT  DD  DSN=VL0.VCOMDR$2.VCOD.T,DISP=(,CATLG,DELETE),           MG990176
//*             UNIT=DISK,SPACE=(TRK,(41,41),RLSE),                     MG990176
//*             DCB=(RECFM=U,BLKSIZE=4253)                              MG990176
//*SYSOUT   DD  SYSOUT=*                                                MG990176
//*SYSUDUMP DD  SYSOUT=D                                                MG990176
//*                                                                     MG990176
//*---------------------------------------------------------------------MG990176
//*  PNOW210V CALLS PNOW215V WHICH GENEDITS THE VLI & FLEX MASTERS      MG990176
//*  USING GENEDIT MODULE VFIU3600                                      MG990176
//*---------------------------------------------------------------------MG990176
//*                                                                     MG990176
//*VCOM0225 EXEC PGM=PNOW210V,PARM='DA',COND=(0,NE),REGION=4096K        MG990176
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=VL1.NONTRAD.LINKLIB,DISP=SHR                        MG990176
//*         DD  DSN=SYS2.ORD.LINKLIB,DISP=SHR                           MG990176
//*         DD  DSN=ES1.LE.SCEERUN,DISP=SHR                             MG990176
//*MSTINPUT DD  DSN=VL0.VCOMDR$2.VCODS.T,DISP=(OLD,DELETE,KEEP),        MG990176
//*             LABEL=(,SUL),                                           MG990176
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  MG990176
//*         DD  DSN=VL0.VCOMDR$2.VCOD.T,DISP=(OLD,DELETE,KEEP),         MG990176
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  MG990176
//*RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                 MG990176
//*SYSOUT00 DD  DSN=NULLFILE,DCB=(RECFM=FB,LRECL=134,BLKSIZE=3990)      MG990176
//*SYSOUT01 DD  DSN=VL0.VCOMDR$2.VCOY4.T,DISP=(,CATLG,DELETE),          MG990176
//*             UNIT=DISK,SPACE=(TRK,(30,30),RLSE),                     MG990176
//*             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)              MG990176
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SYSUDUMP DD  SYSOUT=D                                                MG990176
//*SYSOUT   DD  SYSOUT=*                                                MG990176
//*                                                                     MG990176
//*---------------------------------------------------------------------MG990176
//*         WRITES OUT MASTER FOR EACH LOB5 DA ERROR TO BE GENEDITED.   MG990176
//*---------------------------------------------------------------------MG990176
//*                                                                     MG990176
//*VCOM0226 EXEC PGM=PNOWVLI0,REGION=4096K,COND=(0,NE)                  MG990176
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=ES1.LE.SCEERUN,DISP=SHR                             MG990176
//*INERROR  DD  DSN=VL0.VCOMDR$2.VCO55.T,DISP=SHR                       MG990176
//*MASTIN   DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,DISP=SHR,LABEL=(,SUL),      MG990176
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  MG990176
//*LABLMAST DD  DSN=VL0.VCOMDR$2.VCODS5.T,DISP=(,CATLG,DELETE),         MG990176
//*             LABEL=(,SUL),UNIT=DISK,SPACE=(TRK,(1,1),RLSE),          MG990176
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  MG990176
//*MASTOUT  DD  DSN=VL0.VCOMDR$2.VCOD5.T,DISP=(,CATLG,DELETE),          MG990176
//*             UNIT=DISK,SPACE=(TRK,(41,41),RLSE),                     MG990176
//*             DCB=(RECFM=U,BLKSIZE=4253)                              MG990176
//*SYSOUT   DD  SYSOUT=*                                                MG990176
//*SYSUDUMP DD  SYSOUT=D                                                MG990176
//*                                                                     MG990176
//*---------------------------------------------------------------------MG990176
//*  PNOW210U CALLS PNOW215U WHICH GENEDITS THE ULI MASTERS USING       MG990176
//*  GENEDIT MODULE ULIU3600.                                           MG990176
//*---------------------------------------------------------------------MG990176
//*                                                                     MG990176
//*VCOM0227 EXEC PGM=PNOW210U,PARM='DA',COND=(0,NE),REGION=4096K        MG990176
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          MG990176
//*         DD  DSN=VL1.NONTRAD.LINKLIB,DISP=SHR                        MG990176
//*         DD  DSN=ES1.LE.SCEERUN,DISP=SHR                             MG990176
//*MSTINPUT DD  DSN=VL0.VCOMDR$2.VCODS5.T,DISP=(OLD,DELETE,KEEP),       MG990176
//*             LABEL=(,SUL),                                           MG990176
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  MG990176
//*         DD  DSN=VL0.VCOMDR$2.VCOD5.T,DISP=(OLD,DELETE,KEEP),        MG990176
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  MG990176
//*RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                 MG990176
//*SYSOUT00 DD  DSN=NULLFILE,DCB=(RECFM=FB,LRECL=134,BLKSIZE=3990)      MG990176
//*SYSOUT01 DD  DSN=VL0.VCOMDR$2.VCOY5.T,DISP=(,CATLG,DELETE),          MG990176
//*             UNIT=DISK,SPACE=(TRK,(30,30),RLSE),                     MG990176
//*             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)              MG990176
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       MG990176
//*SYSUDUMP DD  SYSOUT=D                                                MG990176
//*SYSOUT   DD  SYSOUT=*                                                MG990176
//**                                                                    MG990176
//*---------------------------------------------------------------------MG990176
//*  VCOM0228 - SCUPS THE GENEDITS OF BOTH LOB4 DA AND LOB5 DA          MG990176
//*             FOR USE IN THE FOLLOWING JESSCUP STEP.                  MG990176
//*---------------------------------------------------------------------MG990176
//*VCOM0228 EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        MG990176
//*SYSPRINT DD  SYSOUT=*                                                MG990176
//*SYSUT1   DD  DSN=VL0.VCOMDR$2.VCOY4.T,                               MG990176
//*             DISP=SHR                                                MG990176
//*         DD  DSN=VL0.VCOMDR$2.VCOY5.T,                               MG990176
//*             DISP=SHR                                                MG990176
//*SYSUT2   DD  DSN=VL0.VCOMDR$2.VCOY(+1),                              MG990176
//*             DISP=(,CATLG,DELETE),                                   MG990176
//*             UNIT=PRINT,                                             MG990176
//*             SPACE=(TRK,(30,30),RLSE),                               MG990176
//*             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)              MG990176
//*                                                                     MG990176
//*COMMENTED OUT DUE TO INFOPAC;  9/95  POH  PR# 950816                 166LMM94
//*GTPLIB STEP REMOVED 5/99  DBS  PR#981158                             DS981158
//*---------------------------------------------------------------------166LMM94
//*  VCOM229A - SCUPS LOB 4 GA ERRORS TO VCO64.T                        166LMM94
//*             FOR USE IN CREATING GENEDITS FOR ERROR RECORDS          166LMM94
//*---------------------------------------------------------------------166LMM94
//*VCOM229A EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      RAINCODE
//*SELECT  VALUE=(E,4,1,1)                                              RAINCODE
//VCOM229A EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 166LMM94
//*SYSUT1   DD  DSN=VL1.XXXXXXXX.VCO6(0),                               RAINCODE
//SORTIN   DD  DSN=VL1.XXXXXXXX.VCO6(0),                                RAINCODE
//             DISP=SHR                                                 166LMM94
//*SYSUT2   DD  DSN=VL0.VCOMDR$2.VCO64.T,                               RAINCODE
//SORTOUT   DD  DSN=VL0.VCOMDR$2.VCO64.T,                               RAINCODE
//             SPACE=(TRK,(50,50),RLSE),                                166LMM94
//             DCB=(MODELDCB),DISP=(,CATLG,DELETE)                      166LMM94
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDR04),DISP=SHR                  166LMM94
//*                                                                     166LMM94
//*---------------------------------------------------------------------166LMM94
//*  VCOM229B - SCUPS LOB 5 GA ERRORS TO VCO65.T                        166LMM94
//*             FOR USE IN CREATING GENEDITS FOR ERROR RECORDS          166LMM94
//*---------------------------------------------------------------------166LMM94
//*VCOM229B EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      RAINCODE
//*SELECT  VALUE=(E,5,1,1)                                              RAINCODE
//VCOM229B EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 166LMM94
//*SYSUT1   DD  DSN=VL1.XXXXXXXX.VCO6(0),                               RAINCODE
//SORTIN   DD  DSN=VL1.XXXXXXXX.VCO6(0),                                RAINCODE
//             DISP=SHR                                                 166LMM94
//*SYSUT2   DD  DSN=VL0.VCOMDR$2.VCO65.T,                               RAINCODE
//SORTOUT   DD  DSN=VL0.VCOMDR$2.VCO65.T,                               RAINCODE
//             SPACE=(TRK,(50,50),RLSE),                                166LMM94
//             DCB=(MODELDCB),DISP=(,CATLG,DELETE)                      166LMM94
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDR05),DISP=SHR                  166LMM94
//*                                                                             
//*---------------------------------------------------------------------166LMM94
//* CHANGED INERROR TO VCO64.T                                          166LMM94
//*         WRITES OUT MASTER FOR EACH LOB4 GA ERROR TO BE GENEDITED.   166LMM94
//*---------------------------------------------------------------------166LMM94
//VCOM0230 EXEC PGM=PNOWVLI0,REGION=4096K,COND=(0,NE)                   00020303
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00020500
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00020500
//INERROR  DD  DSN=VL0.VCOMDR$2.VCO64.T,DISP=SHR                        166LMM94
//MASTIN   DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,DISP=SHR,LABEL=(,SUL),       00021005
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//LABLMAST DD  DSN=VL0.VCOMDR$2.VCOGS.T,DISP=(,CATLG,DELETE),           00021400
//*             LABEL=(,SUL),UNIT=DISK,SPACE=(TRK,(01,01),RLSE),        RAINCODE
//             LABEL=(,SUL),UNIT=SYSDA,SPACE=(TRK,(01,01),RLSE),        RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   00021700
//MASTOUT  DD  DSN=VL0.VCOMDR$2.VCOG.T,DISP=(,CATLG,DELETE),            00021800
//*             UNIT=DISK,SPACE=(TRK,(041,041),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(041,041),RLSE),                   RAINCODE
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253),                    RAINCODE
//             DCB=(MODELDCB,RECFM=VB,BLKSIZE=0,LRECL=4249)             RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 00020600
//SYSUDUMP DD  SYSOUT=D                                                 00020700
//*                                                                     00020800
//*---------------------------------------------------------------------166LMM94
//*  PNOW210V CALLS PNOW215V WHICH GENEDITS THE VLI & FLEX MASTERS      166LMM94
//*  USING GENEDIT MODULE VFIU3600                                      166LMM94
//*---------------------------------------------------------------------166LMM94
//*                                                                     00022100
//VCOM0240 EXEC PGM=PNOW210V,PARM='GA',COND=(0,NE),REGION=4096K         188LOK90
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00022400
//         DD  DSN=VL1.NONTRAD.LINKLIB,DISP=SHR                         00022400
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00022400
//MSTINPUT DD  DSN=VL0.VCOMDR$2.VCOGS.T,DISP=(OLD,DELETE,KEEP),         00025100
//             LABEL=(,SUL),                                            00025200
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   00025400
//         DD  DSN=VL0.VCOMDR$2.VCOG.T,DISP=(OLD,DELETE,KEEP),          00025500
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   00025800
//RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                  00026300
//SYSOUT00 DD  DSN=NULLFILE,DCB=(RECFM=FB,LRECL=134,BLKSIZE=3990)               
//SYSOUT01 DD  DSN=VL0.VCOMDR$2.VCOZ4.T,DISP=(,CATLG,DELETE),           00026702
//*             UNIT=DISK,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)               00026906
//OUTBASIC DD  DSN=VL2.VCOMDR$2.OUTBASEV(+1),DISP=(,CATLG,DELETE),      RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR004 DD  DSN=VL2.VCOMDR$2.OUT004V(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR005 DD  DSN=VL2.VCOMDR$2.OUT005V(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR082 DD  DSN=VL2.VCOMDR$2.OUT082V(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR083 DD  DSN=VL2.VCOMDR$2.OUT083V(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR110 DD  DSN=VL2.VCOMDR$2.OUT110V(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR111 DD  DSN=VL2.VCOMDR$2.OUT111V(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR131 DD  DSN=VL2.VCOMDR$2.OUT131V(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR132 DD  DSN=VL2.VCOMDR$2.OUT132V(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//*SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 00023000
//SYSOUT   DD  SYSOUT=*                                                 00024000
//*                                                                     00027000
//*---------------------------------------------------------------------166LMM94
//*         WRITES OUT MASTER FOR EACH LOB5 GA ERROR TO BE GENEDITED.   166LMM94
//*---------------------------------------------------------------------166LMM94
//VCOM0242 EXEC PGM=PNOWVLI0,REGION=4096K,COND=(0,NE)                   166LMM94
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           166LMM94
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         166LMM94
//INERROR  DD  DSN=VL0.VCOMDR$2.VCO65.T,DISP=SHR                        166LMM94
//MASTIN   DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,DISP=SHR,LABEL=(,SUL),       166LMM94
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//LABLMAST DD  DSN=VL0.VCOMDR$2.VCOGS5.T,DISP=(,CATLG,DELETE),          166LMM94
//*             LABEL=(,SUL),UNIT=DISK,SPACE=(TRK,(01,01),RLSE),        RAINCODE
//             LABEL=(,SUL),UNIT=SYSDA,SPACE=(TRK,(01,01),RLSE),        RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   166LMM94
//MASTOUT  DD  DSN=VL0.VCOMDR$2.VCOG5.T,DISP=(,CATLG,DELETE),           166LMM94
//*             UNIT=DISK,SPACE=(TRK,(041,041),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(041,041),RLSE),                   RAINCODE
//             DCB=(RECFM=U,BLKSIZE=4253)                               166LMM94
//SYSOUT   DD  SYSOUT=*                                                 166LMM94
//SYSUDUMP DD  SYSOUT=D                                                 166LMM94
//*                                                                     166LMM94
//*---------------------------------------------------------------------166LMM94
//*  PNOW210U CALLS PNOW215U WHICH GENEDITS THE ULI MASTERS USING       166LMM94
//*  GENEDIT MODULE ULIU3600.                                           166LMM94
//*---------------------------------------------------------------------166LMM94
//*                                                                     166LMM94
//VCOM0244 EXEC PGM=PNOW210U,PARM='GA',COND=(0,NE),REGION=4096K         166LMM94
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           166LMM94
//         DD  DSN=VL1.NONTRAD.LINKLIB,DISP=SHR                         166LMM94
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         166LMM94
//MSTINPUT DD  DSN=VL0.VCOMDR$2.VCOGS5.T,DISP=(OLD,DELETE,KEEP),        166LMM94
//             LABEL=(,SUL),                                            166LMM94
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   166LMM94
//         DD  DSN=VL0.VCOMDR$2.VCOG5.T,DISP=(OLD,DELETE,KEEP),         166LMM94
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   166LMM94
//RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                  166LMM94
//SYSOUT00 DD  DSN=NULLFILE,DCB=(RECFM=FB,LRECL=134,BLKSIZE=3990)       166LMM94
//SYSOUT01 DD  DSN=VL0.VCOMDR$2.VCOZ5.T,DISP=(,CATLG,DELETE),           166LMM94
//*             UNIT=DISK,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)               166LMM94
//OUTBASIC DD  DSN=VL2.VCOMDR$2.OUTBASEU(+1),DISP=(,CATLG,DELETE),      RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR004 DD  DSN=VL2.VCOMDR$2.OUT004U(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR005 DD  DSN=VL2.VCOMDR$2.OUT005U(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR082 DD  DSN=VL2.VCOMDR$2.OUT082U(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR083 DD  DSN=VL2.VCOMDR$2.OUT083U(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR110 DD  DSN=VL2.VCOMDR$2.OUT110U(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR111 DD  DSN=VL2.VCOMDR$2.OUT111U(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR131 DD  DSN=VL2.VCOMDR$2.OUT131U(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//OUTTR132 DD  DSN=VL2.VCOMDR$2.OUT132U(+1),DISP=(,CATLG,DELETE),       RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=117,DSORG=PS)               RL020019
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//*SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 166LMM94
//SYSOUT   DD  SYSOUT=*                                                 166LMM94
//*                                                                     166LMM94
//*---------------------------------------------------------------------166LMM94
//*  VCOM0246 - SCUPS THE GENEDITS OF BOTH LOB4 GA AND LOB5 GA          166LMM94
//*             FOR USE IN THE FOLLOWING JESSCUP STEP.                  166LMM94
//*---------------------------------------------------------------------166LMM94
//*VCOM0246 EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM0246 EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 166LMM94
//*SYSUT1   DD  DSN=VL0.VCOMDR$2.VCOZ4.T,                               RAINCODE
//SORTIN   DD  DSN=VL0.VCOMDR$2.VCOZ4.T,                                RAINCODE
//             DISP=SHR                                                 166LMM94
//         DD  DSN=VL0.VCOMDR$2.VCOZ5.T,                                166LMM94
//             DISP=SHR                                                 166LMM94
//*SYSUT2   DD  DSN=VL0.VCOMDR$2.VCOZ(+1),                              RAINCODE
//SORTOUT   DD  DSN=VL0.VCOMDR$2.VCOZ(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    166LMM94
//*             UNIT=PRINT,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(30,30),RLSE),                                166LMM94
//             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)               166LMM94
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     166LMM94
//*---------------------------------------------------------------------RL020019
//*  VCOM247A - VCOM247I - SCUP THE COMMA DELIMITED RECORDS OF THE      RL020019
//*                        GENEDITS OF BOTH LOB4 AND LOB5 WHICH ARE     RL020019
//*                        THEN FTP-ED TO WHMM2489.                     RL020019
//*---------------------------------------------------------------------RL020019
//*VCOM247A EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247A EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUTBASEV(+1),DISP=SHR                  RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUTBASEV(+1),DISP=SHR                   RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUTBASEU(+1),DISP=SHR                   RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTBASIC(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTBASIC(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//*VCOM247B EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247B EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUT004V(+1),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUT004V(+1),DISP=SHR                    RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUT004U(+1),DISP=SHR                    RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTTR004(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTTR004(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//*VCOM247C EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247C EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUT005V(+1),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUT005V(+1),DISP=SHR                    RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUT005U(+1),DISP=SHR                    RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTTR005(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTTR005(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//*VCOM247D EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247D EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUT082V(+1),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUT082V(+1),DISP=SHR                    RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUT082U(+1),DISP=SHR                    RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTTR082(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTTR082(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//*VCOM247E EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247E EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUT083V(+1),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUT083V(+1),DISP=SHR                    RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUT083U(+1),DISP=SHR                    RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTTR083(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTTR083(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//*VCOM247F EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247F EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUT110V(+1),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUT110V(+1),DISP=SHR                    RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUT110U(+1),DISP=SHR                    RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTTR110(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTTR110(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//*VCOM247G EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247G EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUT111V(+1),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUT111V(+1),DISP=SHR                    RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUT111U(+1),DISP=SHR                    RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTTR111(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTTR111(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//*VCOM247H EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247H EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUT131V(+1),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUT131V(+1),DISP=SHR                    RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUT131U(+1),DISP=SHR                    RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTTR131(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTTR131(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//*VCOM247I EXEC PGM=SCUP,REGION=1024K,PARM='SELECT',COND=(0,NE)        RAINCODE
//VCOM247I EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RL020019
//*SYSUT1   DD  DSN=VL2.VCOMDR$2.OUT132V(+1),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$2.OUT132V(+1),DISP=SHR                    RAINCODE
//         DD  DSN=VL2.VCOMDR$2.OUT132U(+1),DISP=SHR                    RL020019
//*SYSUT2   DD  DSN=VL2.VCOMDR$2.OUTTR132(+1),                          RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$2.OUTTR132(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RL020019
//*             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL020019
//************************************************************          RL020019
//* SEND DAILY VAR GENEDIT ERROR FILES TO WHMM2489 SERVER    *          RL020019
//************************************************************          RL020019
//*VCOMFTP1 EXEC  PGM=FTP,REGION=2048K,PARM='WHMM2489  (EXIT'           P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(VCOMDR06),DISP=SHR                 P#340710
//*                                                                     RL020019
//* CD COMMHIST                                                         RL020019
//* DIR                                                                 RL020019
//* PUT 'VL2.VCOMDR$2.OUTBASIC(0)' VAR_BASIC.TXT                        RL020019
//* PUT 'VL2.VCOMDR$2.OUTTR004(0)' VAR_TRLR_4.TXT                       RL020019
//* PUT 'VL2.VCOMDR$2.OUTTR005(0)' VAR_TRLR_5.TXT                       RL020019
//* PUT 'VL2.VCOMDR$2.OUTTR082(0)' VAR_TRLR_82.TXT                      RL020019
//* PUT 'VL2.VCOMDR$2.OUTTR083(0)' VAR_TRLR_83.TXT                      RL020019
//* PUT 'VL2.VCOMDR$2.OUTTR110(0)' VAR_TRLR_110.TXT                     RL020019
//* PUT 'VL2.VCOMDR$2.OUTTR111(0)' VAR_TRLR_111.TXT                     RL020019
//* PUT 'VL2.VCOMDR$2.OUTTR131(0)' VAR_TRLR_131.TXT                     RL020019
//* PUT 'VL2.VCOMDR$2.OUTTR132(0)' VAR_TRLR_132.TXT                     RL020019
//* QUIT                                                                RL020019
//VCOMFTP1 EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(VCOMDR06)                             P#340710
//*                                                                     RL020019
//*RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,VCOMFTP1)           P#340710
//RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,VCOMFTP1.MFTPROD)    P#340710
//*                                                                     RL020019
//*                                                                     166LMM94
//*JSCUP005 REPLACED BY INFOPAC;  9/95  POH  PR# 950816                 166LMM94
//*                                                                     00027700
//**********************************************************************138MCF93
//*STEP VCOM0249 IS BEING ADDED TO COMBINE THE NON NEW YORK VARIABLE    138MCF93
//*              POST BALANCE WITH THE NEW YORK VARIABLE POST BALANCE   138MCF93
//*              IN ORDER TO DO THIS THE FILES MUST BE RUN THROUGH THIS 138MCF93
//*              PROGRAM WHICH IN EFFECT MERGES TWO RECORDS INTO ONE.   138MCF93
//*THE DD NAMES HAVE NOT BEEN CHANGED SINCE THE PROGRAM WAS ORIGINALLY  138MCF93
//*WRITEN TO COMBINE ULI AND VLI RECORDS.                               138MCF93
//*                                                                     138MCF93
//*THIS STEP IS BEING PLACED HERE BECAUSE BOTH JOBS ARE PREDECESSORS TO 138MCF93
//*TO THIS JOB BUT NOT TO EACH OTHER.                                   138MCF93
//*                                                                     138MCF93
//**********************************************************************138MCF93
//*                                                                     138MCF93
//*VCOM0249 EXEC PGM=ULILP060,REGION=4096K,COND=(0,NE)                  RAINCODE
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          RAINCODE
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          RAINCODE
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*VLINPUT  DD  DSN=VL1.VBALDP$1.VDBO(0),DISP=SHR                       RAINCODE
//*ULINPUT  DD  DSN=VL1.VMALDP$1.VDBONY(0),DISP=SHR                     RAINCODE
//*PREMOUT  DD  DSN=VL0.VCOMDR$2.CVPB(+1),                              RAINCODE
//*             UNIT=PROD1,                                             RAINCODE
//*             UNIT=SYSDA,                                             RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=4800,DSORG=PS,BUFNO=1),    RAINCODE
//*             SPACE=(TRK,(1,1),RLSE)                                  RAINCODE
//*                                                                     RAINCODE
//*     DAILY AGENCY PREMIUM BALANCE                                    RAINCODE
//*VCOM0250 EXEC PGM=PNOWVLI1,REGION=4096K,COND=(0,NE)                  RAINCODE
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          RAINCODE
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          RAINCODE
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        RAINCODE
//*     POST BALANCE                                                    RAINCODE
//*DD1      DD  DSN=VL0.VCOMDR$2.CVPB(+1),DISP=SHR                      RAINCODE
//*     DAILY COMMISSION                                                RAINCODE
//*DD2      DD  DSN=VL1.XXXXXXXX.VCO4(0),DISP=SHR                       RAINCODE
//*     DAILY MASTER FROM PLATEAU II                                    RAINCODE
//*DD3      DD  DUMMY,DISP=SHR,LABEL=(,SUL),                            RAINCODE
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  RAINCODE
//*DD3      DD  DSN=VL1.VDSPDX$0.VDXE.Y2K(0),DISP=SHR,LABEL=(,SUL),     RAINCODE
//*            DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   RAINCODE
//*        DD  DSN=VL1.VULDP$D1.UDXE1.Y2K(0),DISP=SHR,LABEL=(,SUL),     RAINCODE
//*            DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   RAINCODE
//*     OUT OF BALANCE FILE                                             RAINCODE
//*DD4      DD  DSN=VL0.VCOMDR$2.VCOF.T(+1),DISP=(,CATLG,DELETE),       RAINCODE
//*             LABEL=(,SUL),UNIT=DISK,SPACE=(TRK,(5,5),RLSE),          RAINCODE
//*             LABEL=(,SUL),UNIT=SYSDA,SPACE=(TRK,(5,5),RLSE),         RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=21,DSORG=PS)               RAINCODE
//*SYSOUT   DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*   THIS STEP MAY BE BYPASSED IF ALL AGENCIES ARE IN BALANCE          RAINCODE
//*VCOM0255 EXEC PGM=PNOW0202,REGION=4096K,COND=(0,NE)                  RAINCODE
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          RAINCODE
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          RAINCODE
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        RAINCODE
//*INBALDD  DD  DSN=VL0.VCOMDR$2.VCOF.T(+1),                            RAINCODE
//*             DISP=(OLD,DELETE,KEEP),                                 RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SRTBALDD DD  DSN=VL0.VCOMDR$2.VCOF.T(+2),                            RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//**             LABEL=(,SUL),UNIT=DISK,SPACE=(TRK,(5,5),RLSE),         RAINCODE
//*             LABEL=(,SUL),UNIT=SYSDA,SPACE=(TRK,(5,5),RLSE),         RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=21,DSORG=PS)               RAINCODE
//**SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(1))                              RAINCODE
//**SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(1))                              RAINCODE
//**SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(1))                              RAINCODE
//*SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(1))                              RAINCODE
//*SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(1))                              RAINCODE
//*SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(1))                              RAINCODE
//*SYSOUT   DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//**                                                                    RAINCODE
//*VCOM0260 EXEC PGM=PNOW0203,COND=(5,LT),REGION=4096K                  RAINCODE
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          RAINCODE
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          RAINCODE
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        RAINCODE
//*         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR              RAINCODE
//*INDD     DD  DSN=VL0.VCOMDR$2.VCOF.T,DISP=(OLD,DELETE,KEEP),         RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*OUTDD    DD  DSN=VL0.VCOMDR$2.VCOX(+1),DISP=(,CATLG,DELETE),         RAINCODE
//**             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                   RAINCODE
//*             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//**            DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)              RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=121,DSORG=PS)              RAINCODE
//*SYSOUT   DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//**                                                                    RAINCODE
//*JSCUP006 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE,VCOM0255)           038LOK91
//*INPUT    DD  DSN=VL0.VCOMDR$2.VCOX(+1),DISP=SHR,DCB=RECFM=FBA        00033800
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=2,FCB=RPX1,CHARS=(P15)          00033900
//*GTPLIB   DD  DSN=JH.GTPLIB(VCOX),DISP=SHR                            00034100
//*SYSPRINT DD  SYSOUT=*                                                00033700
//*                                                                     00034000
//*   PRINT DATALIFE VEP UPDATES REPORT                                 95DL1152
//*JSCUP007 EXEC PGM=JESSCUP,REGION=512K                                PM250973
//*INPUT    DD  DSN=VL0.VCOMDR$1.VCOUP(0),DISP=SHR,DCB=RECFM=FBA        PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,CHARS=(P15)          PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(VCOUP),DISP=SHR                           PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*                                                                     112AMR94
//*   PRINT TRIMARK MEVL UPDATES REPORT                                 PM250973
//*JSCUP007 EXEC PGM=JESSCUP,REGION=512K                                PM250973
//*INPUT    DD  DSN=VL0.VCOMDR$1.VCOTUP(0),DISP=SHR,DCB=RECFM=FBA       PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,CHARS=(P15)          PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(VCOTUP),DISP=SHR                          PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*                                                                     00RB0046
//*                                                                     95DL1152
//*    SCUP VEP, VCOLI, MEVL AND VUL MASTERS TO GDG                     98DL0838
//*SCUPVEP  EXEC PGM=SCUP,REGION=512K,PARM=SELECT,COND=(0,NE,JSCUP007)  RAINCODE
//SCUPVEP  EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 112AMR94
//*SYSUT1   DD  DSN=VL0.VCOMDR$1.VDLC.T,DISP=SHR,                       RAINCODE
//SORTIN   DD  DSN=VL0.VCOMDR$1.VDLC.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             112AMR94
//*         DD  DSN=VL1.VCOMDR$1.VTVALIDO.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VCOMDR$1.MVLMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VCOMDR$1.VULMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VCOMDR$1.VUL2MSTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//         DD  DSN=VL1.VCOMDR$1.MVL2MSTR.T,DISP=SHR,                    00RB0046
//             LABEL=(,SUL)                                             00RB0046
//*         DD  DSN=VL1.VCOMDR$1.MVL3MSTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*SYSUT2   DD  DSN=VL1.VCOMDR$2.VDLM(+1),                              RAINCODE
//SORTOUT   DD  DSN=VL1.VCOMDR$2.VDLM(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    112AMR94
//             LABEL=(,SUL),                                            112AMR94
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253),                     166LMM94
//             SPACE=(TRK,(60,30),RLSE)                                 112AMR94
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     112AMR94
//*                                                                     112AMR94
//*---------------------------------------------------------------------135MCF93
//* SCUP CHARTER, UCOLI, UEP & MUL MASTERS FROM A TEMPORARY DATASET TO  97DL1277
//* A PERMANENT DATASET                                                 97DL1277
//* ADDED ULI-BOLI.                                                     01OF0738
//*---------------------------------------------------------------------135MCF93
//*SCUPCHT  EXEC PGM=SCUP,REGION=512K,PARM=SELECT,COND=(0,NE,SCUPVEP)   RAINCODE
//SCUPCHT  EXEC PGM=SORT,REGION=512K,COND=(0,NE,SCUPVEP)                RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 135MCF93
//*SYSUT1   DD  DSN=VL1.VCOMDR$1.VCOM.T,DISP=SHR,                       RAINCODE
//*SORTIN   DD  DSN=VL1.VCOMDR$1.VCOM.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            135MCF93
//*SORTIN   DD  DSN=VL1.VCOMDR$1.ULIMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//SORTIN   DD  DSN=VL1.VCOMDR$1.UEPMASTR.T,DISP=SHR,                    96ND0315
//             LABEL=(,SUL)                                             96ND0315
//*         DD  DSN=VL1.VCOMDR$1.MULMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*         DD  DSN=VL1.VCOMDR$1.UBLMASTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//         DD  DSN=VL1.VCOMDR$1.UPFMSTR.T,DISP=SHR,                     02JF1798
//             LABEL=(,SUL)                                             02JF1798
//*         DD  DSN=VL2.VCOMDR$1.PXULMSTR.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//*SYSUT2   DD  DSN=VL1.VCOMDR$2.UCOMM(+1),                             RAINCODE
//SORTOUT   DD  DSN=VL1.VCOMDR$2.UCOMM(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    135MCF93
//             LABEL=(,SUL),                                            135MCF93
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253),                    RAINCODE
//             DCB=(MODELDCB,RECFM=VB,BLKSIZE=0,LRECL=4249),            RAINCODE
//             SPACE=(TRK,(60,30),RLSE)                                 135MCF93
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     135MCF93
//*                                                                     00034200
//**********************************************************************00034300
//* EMPTY DATA SET VL1.VCOMDR$2.VCOI IS BEING CREATED FOR THE PURPOSE  *00034400
//* OF MATCHING THE TAPE LABEL AND DSNAME FOR THE STACKGTP TAPE.       *00034500
//**********************************************************************00034700
//*VCOM0265 EXEC PGM=SCUP,PARM=SELECT,REGION=512K,COND=(0,NE,SCUPCHT)   RAINCODE
//*COM0265 EXEC PGM=SORT,REGION=512K,COND=(0,NE,SCUPCHT)                RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=VL1.VCOMDR$2.VCOI,DISP=(,PASS),LABEL=(,SUL),        RAINCODE
//*         UNIT=PROD1,SPACE=(TRK,1),DCB=(RECFM=FB,LRECL=80,DSORG=PS)   RAINCODE
//*ORTIN   DD  DUMMY                                                    RAINCODE
//*ORTOUT   DD  DSN=VL1.VCOMDR$2.VCOI,DISP=(,PASS),LABEL=(,SUL),        RAINCODE
//*        UNIT=SYSDA,SPACE=(TRK,1),DCB=(RECFM=FB,LRECL=80,DSORG=PS)    RAINCODE
//*YSPRINT DD  SYSOUT=*                                                 RAINCODE
//*YSIN     DD *                                                        RAINCODE
//*SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                     00035400
//* THE CONDITION CODE COND=(0,LE) WAS ADDED TO THIS STEP, SO THAT THIS MJ034478
//* WILL NOT RUN IN PRODUCTION. THIS IS DONE TO VERIFY THAT THE GDG     MJ034478
//* BACKUPS FOR THE COMM APPLICATION ARE NOT GETTING BACKED UP DUE TO   MJ034478
//* THIS STEP.                                                          MJ034478
//*                                                                     MJ034478
//*VCOM0270 EXEC PGM=STACKGTP,REGION=512K,COND=(0,LE)                   MJ034478
//*SYSPRINT DD  SYSOUT=*                                                00035600
//*STACKOUT DD  DSN=VL1.VCOMDR$2.VCOI,DISP=(,KEEP),UNIT=TAPEA,          00035700
//*             LABEL=(,SUL)                                            00035800
//*BACKUP1  DD  DSN=VL1.VCOMDR$2.VCOI,DISP=SHR,LABEL=(,SUL)             00035900
//**BACKUP2  DD  DSN=VL1.VDSPDX$0.VDXE.Y2K(0),DISP=SHR,LABEL=(,SUL)     00036105
//*BACKUP3  DD  DSN=VL1.VCOMDR$1.VCO3(0),DISP=SHR,LABEL=(,SUL)          00036300
//*BACKUP4  DD  DSN=VL1.XXXXXXXX.VCO4(0),DISP=SHR,LABEL=(,SUL)          00036500
//**BACKUP5  DD  DSN=VL1.XXXXXXXX.VCO5(0),DISP=SHR,LABEL=(,SUL)         MG990176
//*BACKUP6  DD  DSN=VL1.XXXXXXXX.VCO6(0),DISP=SHR,LABEL=(,SUL)          00036900
//*BACKUP7  DD  DSN=VL1.XXXXXXXX.VCOE.Y2K(0),DISP=SHR,LABEL=(,SUL)      00037100
//*BACKUP8  DD  DSN=VL1.XXXXXXXX.VCO1(0),DISP=SHR,LABEL=(,SUL)          00037300
//**BACKUP9  DD  DSN=VL1.XXXXXXXX.VCO2(0),DISP=SHR,LABEL=(,SUL)         MG990176
//*BACKUP10 DD  DSN=VL0.VCOMDR$2.CVPB(+1),DISP=SHR,LABEL=(,SUL)         138MCF93
//**BACKUP11 DD  DSN=VL1.XXXXXXXX.VCO8(0),DISP=SHR,LABEL=(,SUL)         DS000173
//*BACKUP12 DD  DSN=VL1.XXXXXXXX.VCO8G(0),DISP=SHR,LABEL=(,SUL)         00037700
//**BACKUP13 DD  DSN=VL1.VULDP$D1.UDXE.Y2K(0),DISP=SHR,LABEL=(,SUL)             
//*BACKUP14 DD  DSN=VL0.VCOMDR$1.VDLC.T,DISP=SHR,LABEL=(,SUL)           112AMR94
//*BACKUP15 DD  DSN=VL1.VCOMDR$1.VTVALIDO.T,DISP=SHR,LABEL=(,SUL)       102RPJ94
//*BACKUP16 DD  DSN=VL1.VCOMDR$1.ULIMASTR.T,DISP=SHR,LABEL=(,SUL)       96DL0316
//*BACKUP17 DD  DSN=VL1.VCOMDR$1.MVLMASTR.T,DISP=SHR,LABEL=(,SUL)       95DL1152
//*BACKUP18 DD  DSN=VL1.VCOMDR$1.UEPMASTR.T,DISP=SHR,LABEL=(,SUL)       96ND0315
//*BACKUP19 DD  DSN=VL1.VCOMDR$1.VULMASTR.T,DISP=SHR,LABEL=(,SUL)       96DL0318
//*BACKUP20 DD  DSN=VL1.VCOMDR$1.MULMASTR.T,DISP=SHR,LABEL=(,SUL)       97DL1277
//*BACKUP21 DD  DSN=VL1.VCOMDR$1.VUL2MSTR.T,DISP=SHR,LABEL=(,SUL)       98DL0838
//*                                                                     00038000
//******************************************************************************
//*REPLACED STACKGTP WITH IEBGENER        AS A PART OF C090 RAINCODE MIGRATION**
//******************************************************************************
//VCOM0270 EXEC PGM=IEBGENER,REGION=512K,COND=(0,LE)                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUT2  DD DSN=VL1.VCOMDR$2.VCOI(+1),DISP=(,CATLG,DELETE),UNIT=TAPEA, RAINCODE
//             SPACE=(TRK,1),DCB=(RECFM=FB,LRECL=400,DSORG=PS),         RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSUT1   DD  DSN=VL1.VCOMDR$1.VCO3(0),DISP=SHR,LABEL=(,SUL)           RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCO4(0),DISP=SHR,LABEL=(,SUL)           RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCO6(0),DISP=SHR,LABEL=(,SUL)           RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCOE.Y2K(0),DISP=SHR,LABEL=(,SUL)       RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCO1(0),DISP=SHR,LABEL=(,SUL)           RAINCODE
//         DD  DSN=VL0.VCOMDR$2.CVPB(0),DISP=SHR,LABEL=(,SUL)           RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCO8G(0),DISP=SHR,LABEL=(,SUL)          RAINCODE
//         DD  DSN=VL0.VCOMDR$1.VDLC.T,DISP=SHR,LABEL=(,SUL)            RAINCODE
//*         DD  DSN=VL1.VCOMDR$1.VTVALIDO.T,DISP=SHR,LABEL=(,SUL)       SA012025
//*         DD  DSN=VL1.VCOMDR$1.ULIMASTR.T,DISP=SHR,LABEL=(,SUL)       SA012025
//*         DD  DSN=VL1.VCOMDR$1.MVLMASTR.T,DISP=SHR,LABEL=(,SUL)       SA012025
//         DD  DSN=VL1.VCOMDR$1.UEPMASTR.T,DISP=SHR,LABEL=(,SUL)        RAINCODE
//*         DD  DSN=VL1.VCOMDR$1.VULMASTR.T,DISP=SHR,LABEL=(,SUL)       SA012025
//*         DD  DSN=VL1.VCOMDR$1.MULMASTR.T,DISP=SHR,LABEL=(,SUL)       SA012025
//*         DD  DSN=VL1.VCOMDR$1.VUL2MSTR.T,DISP=SHR,LABEL=(,SUL)       SA012025
//*---------------------------------------------------------------------00060001
//*     DELETE TEMPORARY DATASET CREATED BY PROC VCOMDRS1               00070001
//*---------------------------------------------------------------------00080001
//******************************************************************************
//*REPLACED DISKMGMT WITH IEFBR14         AS A PART OF C090 RAINCODE MIGRATION**
//******************************************************************************
//*CLEANUP   EXEC PGM=DISKMGMT,REGION=128K,COND=(0,NE,VCOM0270),        RAINCODE
//CLEANUP   EXEC PGM=IEFBR14,REGION=128K,COND=(0,NE,VCOM0270),          RAINCODE
//             PARM='SCRA,UNCAT'                                        RAINCODE
//SYSPRINT  DD SYSOUT=*                                                 RAINCODE
//DD1      DD  DSN=VL1.VCOMDR$1.VDXEUDXE.T,DISP=(MOD,DELETE,DELETE)     RAINCODE
//DD2      DD  DSN=VL0.VCOMDR$1.VDLC.T,DISP=(MOD,DELETE,DELETE)         RAINCODE
//*                                                                     00130001
//*SCUPNON EXEC PGM=SCUP,REGION=512K,PARM=SELECT                        RAINCODE
//SCUPNON EXEC PGM=SORT,REGION=512K                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 02JF2939
//*SYSUT1   DD  DSN=VL1.COMMXXXX.RATES.NONNY(0),DISP=SHR                RAINCODE
//SORTIN   DD  DSN=VL1.COMMXXXX.RATES.NONNY(0),DISP=SHR                 RAINCODE
//*SYSUT2   DD  DSN=VL1.COMMXXXX.RATES.NONNY.BKUP(+1),                  RAINCODE
//SORTOUT   DD  DSN=VL1.COMMXXXX.RATES.NONNY.BKUP(+1),                  RAINCODE
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 02JF2939
//             SPACE=(CYL,(1,1),RLSE)                                   02JF2939
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     02JF2939
//*SCUPNY  EXEC PGM=SCUP,REGION=512K,PARM=SELECT                        RAINCODE
//SCUPNY  EXEC PGM=SORT,REGION=512K                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 02JF2939
//*SYSUT1   DD  DSN=VL1.COMMXXXX.RATES.NY(0),DISP=SHR                   RAINCODE
//SORTIN   DD  DSN=VL1.COMMXXXX.RATES.NY(0),DISP=SHR                    RAINCODE
//*SYSUT2   DD  DSN=VL1.COMMXXXX.RATES.NY.BKUP(+1),                     RAINCODE
//SORTOUT   DD  DSN=VL1.COMMXXXX.RATES.NY.BKUP(+1),                     RAINCODE
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 02JF2939
//             SPACE=(CYL,(1,1),RLSE)                                   02JF2939
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     02JF2939
//********************************************************************* 00010002
//*                       INFOPAC STEPS                               * 00020002
//*                                                                   * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//********************************************************************* 00060002
//*                                                                     00070002
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='VCOMDRIP',      00010004
//         PFIX1='VDEB2.VCOMDR$2',RUN='VCOMDRCD',SYSOUT='*',            00020001
//         PFIX2='DE0.VCOMDR$2'                                         00030000
//INFOPAC.INPAK11  DD  SYSOUT=(P,VCOMDR$2),FREE=CLOSE                   00260002
//*                                                                     00480002
//**********************************************************************00490002
//* RIS1L083(VCOC) VLI COMMISSION HI-LIGHT        *  NO PACKETS        *00500002
//* RIS1L262(VCOA) VLI DA ERROR LISTING           *  PACKETS           *00500002
//* RIS1L263(VCOB) VLI GA ERROR LISTING           *  PACKETS           *00500002
//* RIS1L264(VCOY) VLI DA ERROR LISTING GENEDITS  *  PACKETS           *00500002
//* RIS1L265(VCOZ) VLI GA ERROR LISTING GENEDITS  *  PACKETS           *00500002
//* RIS1L328(VCOX) VLI AGENCY OUT OF BALANCE LIST *  PACKETS           *00500002
//* RIS1L394(ERRLIST) PLATFORMS-DAILY VALIDITY ERROR LISTINGS          *00RB0030
//* RIS1L602(ERRLIST) PERFORMANCE ULI ERROR LISTING                    *02JF1798
//**********************************************************************00520002
//INFOPAC.RIS1L083 DD  DSN=VL0.VCOMDR$2.VCOC(+1),DISP=SHR               00530002
//*INFOPAC.RIS1L262 DD  DSN=VL0.VCOMDR$2.VCOA(+1),DISP=SHR              MG990176
//INFOPAC.RIS1L263 DD  DSN=VL0.VCOMDR$2.VCOB(+1),DISP=SHR               00530002
//*INFOPAC.RIS1L264 DD  DSN=VL0.VCOMDR$2.VCOY(+1),DISP=SHR              MG990176
//INFOPAC.RIS1L265 DD  DSN=VL0.VCOMDR$2.VCOZ(+1),DISP=SHR               00530002
//*INFOPAC.RIS1L328 DD  DSN=VL0.VCOMDR$2.VCOX(+1),DISP=SHR              RAINCODE
//INFOPAC.RIS1L394 DD  DSN=VL1.VCOMDR$1.ERRLIST(0),DISP=SHR             00RB0030
//INFOPAC.RIS1L498 DD  DSN=VL1.PWVD0$01.MVL2.INVALID(0),DISP=SHR        PM400627
//INFOPAC.RIS1L507 DD  DSN=VL0.VCOMDR$1.VCOLUP(0),DISP=SHR              00RB0299
//INFOPAC.RIS1L602 DD  DSN=VL1.PWVD0$01.UPF.INVALID(0),DISP=SHR         PM400627
//INFOPAC.RIS1L982 DD  DSN=VL2.VCOMDR$1.SEQDEL.REPORT(0),DISP=SHR       SD032415
//*                                                                     00540002
//*                                                                     00550002
//*                                                                     00560002
//*                                                                     00570002
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *           00580002
//* OPERATOR FOR RCGEN1:                                                00590002
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE         00600002
//* NOTIFY SWAT/OWNERS THAT VCOMDR$2 ENCOUNTERED PROBLEMS               00610002
//* IN THE IDCAMS/INFOPAC STEPS.                                        00620002
//*                                                                     00630002
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'        00640002
//*=====================================================================00650002
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL0.VCOMDR$2.VCOC(+1),                                   P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENI1  EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL0.VCOMDR$2.VCOB(+1),                                   P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENI2  EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL0.VCOMDR$2.VCOZ(+1),                                   P#454138
//       INFRM=FRM3                                                     P#454138
//*                                                                     P#454138
//RCGENI3  EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//*CAVW04  EXEC CADELIV,IGEN=SHR,                                       RAINCODE
//*       INDSN=VL0.VCOMDR$2.VCOX(+1),                                  RAINCODE
//*       INFRM=FRM4                                                    RAINCODE
//*                                                                     P#454138
//*RCGENI4  EXEC PGM=RCGEN,COND=(0,EQ,CAVW04.PSTEP01),PARM='U888'       RAINCODE
//*                                                                     P#454138
//CAVW05  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL1.PWVD0$01.MVL2.INVALID(0),                            P#454138
//       INFRM=FRM5                                                     P#454138
//*                                                                     P#454138
//RCGENI5  EXEC PGM=RCGEN,COND=(0,EQ,CAVW05.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW06  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL1.PWVD0$01.UPF.INVALID(0),                             P#454138
//       INFRM=FRM6                                                     P#454138
//*                                                                     P#454138
//RCGENI6  EXEC PGM=RCGEN,COND=(0,EQ,CAVW06.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW07  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL1.VCOMDR$1.ERRLIST(0),                                 P#454138
//       INFRM=FRM7                                                     P#454138
//*                                                                     P#454138
//RCGENI7  EXEC PGM=RCGEN,COND=(0,EQ,CAVW07.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW08  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL0.VCOMDR$1.VCOLUP(0),                                  P#454138
//       INFRM=FRM8                                                     P#454138
//*                                                                     P#454138
//RCGENI8  EXEC PGM=RCGEN,COND=(0,EQ,CAVW08.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW09  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$1.SEQDEL.REPORT(0),                           P#454138
//       INFRM=FRM9                                                     P#454138
//*                                                                     P#454138
//RCGENI9  EXEC PGM=RCGEN,COND=(0,EQ,CAVW09.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
