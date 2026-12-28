//*                                                                    *00000247
//*  PROC:  PWGW0100, ON SYS2.COMM.PROCLIB                             *00000347
//*                                                                    *00000447
//*  PRODUCTION JOB: PWGW0$01                                          *00000547
//*                                                                    *00000647
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *00000747
//*                                                                    *00000847
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *00000947
//*                                                                    *00001047
//*  PROJECT LEADER:  ROSS VROOM                                       *00001147
//*                                                                    *00001247
//*  FUNCTION:  DISPERSES GA WEEKLY OUTPUT, CREATES GA JOURNAL         *00001362
//*                                                                    *00001462
//*---------------------------------------------------------------------00002274
//*   EFF/REV    PR.      CHGD                                          00002374
//*    DATE      NO.      BY                  REASON                    00002474
//*  --------  --------  -------------  -----------------------------   00002574
//*  01/20/25  012025    COGNIZANT-     CONVERSION CHANGES FOR LCS      SA012025
//*                      SAI HYNDAVI                                    SA012025
//*                      (LUMBUSA)                                      SA012025
//*  08/11/23   RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*  06/08/23  CO-1124    COGNIZANT -   PROJECT: REMOVE EMAIL STEP      AS458803
//*                       SUMON DAS     EMAIL2                          AS458803
//*                       (DASSUMD)                                     AS458803
//*  02/21/22  PM458803   COGNIZANT -   PROJECT: @LAST CONVERSION       AS458803
//*                       ANKANA SAHA   INTEGRATION(#458803)            AS458803
//*                       (SAHAANK)     - PNO/MDO CONVERSION            AS458803
//*                                     - COMMENT OUT PNO FILES         AS458803
//*  02/14/19  US-78207   COGNIZANT     VISION FILE BACKUP AND EMPTY    PM245585
//*                       MAITICH       FILE CREATION MOVED TO PWGB0$V0 PM245585
//*                                                                             
//*  08/07/15  15-245585  SNEHA         TURNING OFF PRINT FOR RR DONNELLPM245585
//*                                     REPORTS.                        PM245585
//*  04/14/15  15-219357  SOMASHIS      MOVE VISION FILE                PM219357
//*                       CHATTERJEE    PROCESSING FROM PWGW0$01 TO     PM219357
//*                                     PWGD0$01                        PM219357
//*  11/10/14  14-203669  SNEHA         CA-EASYTRIEVE UPGRADE ON THE    PM203669
//*                                     JH/CGI MAINFARME                PM203669
//*  06/11/14  14-189366  PRIYANKA      DISCONTINUE THE EMAIL OF THE    PM189366
//*                                     WEEKLY STEP FILE TO JHFN.       PM189366
//*  09/23/13  13-156413  SAGAR SAXENA  PROD FIX TO INCREASE THE SIZE   PM156413
//*                                     OF VISION EMPTY FILE            PM156413
//*  04/09/13  12-122708  SAGAR SAXENA  CHANGES DUE TO DECOMMISSION OF  PM122708
//*                                     GARB FILE                       PM122708
//*  04/04/13  13-136966  RAJIB         STOP PRINTING P11.PWGW0$01.WWRC RA136966
//*                       AHMED         AND P11.PWGW0$01.WW511F         RA136966
//*  02/27/12  12-80546   RAJIB         PROD FIX IN INFOPAC RCGEN1 STEP RA080546
//*                       AHMED         TO ALLOW EMPTY WSERR ERROR FILE RA080546
//*  02/09/12  12-80546   RAJIB         STOP PRINTNG P10.PWGW0$01.WSERR RA080546
//*                       AHMED         REPORT AND LOAD IT TO INFOPAC   RA080546
//*  12/03/12   11-55875  RAJIB         PROD FIX TO INCLUDE LABEL INFO  RA055875
//*                       AHMED         ON .BCS AND .Y2K.X FILES        RA055875
//*  03/01/11   11-55875  PRIYANKA      CHANGES DONE FOR GA LEVELIZED   PP055875
//*                                     JOURNAL CHANGES                 PP055875
//*  11/02/11   78281     CTS           CHANGED THE SORT STEPS TO       CTS78281
//*                                     EXECUTE PROGRAM RATHER THAN THE CTS78281
//*                                     SCUP EXIT BECAUSE THE SORT WAS  CTS78281
//*                                     NOT RECOGNIZING THE LABELS IN   CTS78281
//*                                     THE OUTPUT FILE                 CTS78281
//*  10/17/11    64939    CTS           COMPILER UPGRADE -              CTS64939
//*                                     A) ADDED NEW STEPLIB            CTS64939
//*                                     SYSC090.COBRPTWR.PROD.TCXRRUN   CTS64939
//*                                     B) CHANGED SCUP TO SORT         CTS64939
//*  01/26/11   11-66781  RAJIB AHMED   COMMENT OUT STEPS FOR EIDER     RA066781
//*                                     TO LNXFTPP01 SERVER CHANGE      RA066781
//*  12/15/10   10-68754  PRIYANKA      NEW STEP PWGW0255 ADDED TO      PP068754
//*                                     EXECUTE PNOWLV01 WHICH POPULATESPP068754
//*                                     CONTRACT CODE TO LV COMMISSION  PP068754
//*                                     FILE.                           PP068754
//*  08/31/10   10-59816  PRIYANKA      CHANGES TO INCLUDE GAL VSAM FILEPP059816
//*  09/09/10   10-65543  RAJIB AHMED   COMMENT OUT THE SEND STEP THAT  RA065543
//*                                     SENDS COMMISSION EXTRACTS TO    RA065543
//*                                     CHASE INSURANCE. THESE FIVE     RA065543
//*                                     REPORTS ARE NO LONGER REQUIRED  RA065543
//*  05/29/10   10-61962  MUDIT         COMMENT OUT SCUP AND FTP STEPS  MN062254
//*                                     RELATED TO CAS TRANSMISSION AS  MN062254
//*                                     THE CAS APPLICATION HAS BEEN    MN062254
//*                                     DECOMMISSIONED.                 MN062254
//*  01/22/10   10-57964  ASHAY         REMOVE UNWANTED DD STATEMENT    AA057964
//*                                     FROM PWGW0203 STEP.             AA057964
//*  01/05/10   10-57964  MUDIT N       CHANGES TO CREATE OVERRIDE      MN057964
//*                                     COMMA DELIMITED FILE FOR JHFN.  MN057964
//*  12/17/09   09-57636  MUDIT N       INCREASE SPACE FOR WGCOM FILE.  MN057636
//*  11/26/09   09-56601  SHRISHANT     ADD IDCAMS STEP TO DELETE TEMP. SD056601
//*                                     FILES AT THE BOTTOM OF PROC.    SD056601
//*  05/19/09   09-49142  ANANT T       ADDED STEP TO CREATE DETAIL     AT049142
//*                                     ACCOUNTING REPORT OF COMMISSION AT049142
//*                                     RECORD FOR AGENCY 26 AND 175.   AT049142
//*  04/29/09   09-49143  ANANT T       ADDED STEP TO CREATE DETAIL     AT049143
//*                                     ACCOUNTING REPORT OF COMMISSION AT049143
//*                                     RECORD.                         AT049143
//*  06/11/09   CQ-52044  SUJATHA       DISCONTINUE ALL MICRO FICHE    *CQI52044
//*  12/29/08   07-07741  M JHA         JHFN COMP REDESIGN CHANGES     *MJ070741
//*  11/06/08   08-41361  ASHAY A       CHANGES IN RESPONSE TO          AA041361
//*                                     LTC MAY PROJECT                 AA041361
//*  06/04/07   07-18830  AMITESH K     JHFN WHOLESALE PROJECT         *AK018830
//*  11/21/06   06-19749  AWB           PROC CHANGES FOR REPLACEMENT   *AW019749
//*                                     PROJECT.                       *AW019749
//*  10/23/06  CQ23034   M JHA          UPDATED EDI/EXPEDITE LIBRARIES  MJ023034
//*  09/07/06            M JHA          B4 MOVE CHANGES FOR DBOSSQL56   MJ021255
//*  08/07/06            M JHA          CHANGE FTP SERVER NAME          MJ020702
//*                                     AS PART OF B4 MOVE              MJ020702
//*  10/12/05            HARSH          VANTAGE TO NSCC                 05HS0534
//*  09/12/05  CQ6839    SRIKANTA       STOP PRINTING THE REPORT        CQ006839
//*                                     P11.PWGW0$01.WWG9CE AND         CQ006839
//*                                     P11.PWGW0$01.WWLVUR TO C03      CQ006839
//*  07/21/05  056513    KP.SIVA        ADD PVUL ANNUALIZATION REPORT   05SK6513
//*  07/12/05  05-6513   M. JHA         ADD THE PVUL FILES FOR THE      05MJ6513
//*                                     FIRST THROUGH                   05MJ6513
//*  07/01/05 COMM1230   H C CHAWLA     REMOVE DATASET WWCOP PRINT STEP CQIM2773
//*                                     AND ADD TO INFOPAC.             CQIM2773
//*  11/05/04  04-6220   R. LUNDIN      ADD NEW WWGA.COMMADEL JOURNAL   04RL6220
//*                                     FILE FOR FTP INPUT              04RL6220
//*  08/10/04  04-6289   L. APRUZZESE   ADD FTP STEPS                   04LA6289
//*  04/20/04  04-0193   M. JHA         ADD NEW FILES FOR MFC PROJECT   MJ040193
//*  04/23/04  04-5800   M. KILROY      BACKUP WWG8 FILE FOR 7 YEARS    04MK5800
//*  11/28/03  03-5191   R. JEROME      ADD TRAILER REC FOR ARLTC       03RJ5191
//*  08/12/03  STS4060   K. MCCLOSKEY   UPDATE CAS FTP TARGET SERVER    03KM4060
//*                                     FOR INFORMATICA V6.2 UPGRADE    03KM4060
//** 04/28/03  03-4650   R. JEROME      ADD COB74 STEPLIB BECAUSE       03RJ4650
//**                                    REMOVED FROM JH LINKLIST        03RJ4650
//** 02/07/03  03-4247   K HOCKER       CONNECT MAILBOX UPGRADE         03KH4247
//*  11/22/02  02-2852   G VOGLER       ADDED NEW STEP TO COPY THE      02GV2852
//*                                     WEEKLY FILE PWGW0$01.WWG8 TO    02GV2852
//*                                     A PWGW0$01.WWG8MQ TO BE USED    02GV2852
//*                                     IN JOB PWMM0$01 FOR GENERATION  02GV2852
//*                                     OF THE CONTRACT REINSURANCE RPT 02GV2852
//*  04/03/02  STS2504   K MCCLOSKEY    CHANGED CTC CARD PWGW0118 TO   STS250420
//*                                     INCLUDE BCS PAYMENTS (NOPAY    STS2504  
//*                                     CD = 64) IN CAS FILE.          STS2504  
//*  02/04/02            E.KELLEY       CHANGED SYS1.EXPEMVS.MESSAGES   01OF0720
//*                                     TO IBMPROD.EXP.SEXXMSGS AND     01OF0720
//*                                     ADDED IBMPROD.EXP.SEXXLOAD.     01OF0720
//*  01/28/02  010720    R.BABU          ERA REDESIGN                   01OF0720
//*  11/05/01  010777    MOORTHY         CHANGE 1ST YEAR COMM & ALLOW   01OF0777
//*                      (IMR OFFSITE)   ERA ON EXCESS ON MVL-EDGE &    01OF0777
//*                                      VEP-EDGE FOR BD/BANKS.         01OF0777
//*                                      INCLUDE CHANNEL FILE           01OF0777
//*  10/31/01  PDS23444   J LABBE       REMOVED JESSCUP OF WW511R AND   01JL1031
//*                                     WW511P.                         01JL1031
//*  06/28/01   010640    ANURADHA      ADD CHASE AGY 245               01OF0640
//*                       (IMR OFFSITE)                                 01OF0640
//*  010440   01/08/01    S. MANUEL     PRODUCE FILE FOR SQLSERVER      SM010440
//*  12/23/00 RPRC1501    R. LUNDIN     INCREASE SPACE FOR SCUPCAS      DS000402
//*  000402   12/08/00    B. SMITH      ADD MAGNASTAR COMM REC FILE     DS000402
//*  000293   10/24/00    B. SMITH      CORRECT ISSGROUK VERIFY CARD    DS000293
//*  000293   10/20/00    B. SMITH      REVERT TO EXPANDED ISSGROUK FILEDS000293
//*  000281   09/11/00    B. SMITH      ADD STEPS TO CREATE FORTIS FILE DS000281
//*  000310   09/01/00    S. MANUEL     EDWARD JONES COMM TRANS FILE    SM000310
//*  000219   08/10/00    S. MANUEL     CHANGE CTC CARD PWGW0118        SM000219
//*                                     INCLUDE CADISP-6 = 1 IN SELECT. SM000219
//*  000245   07/18/00    R. BABU       ADD ISSUE DATE AND APP DATE TO  00RB0245
//*                                     LV TRAN 511 REPORT.             00RB0245
//*  06/19/00  SM000206  S. MANUEL      ADD CHASE AGY 466.              SM000206
//*  05/19/00  SM000134  S. MANUEL      ADD CHASE AGY 553.              SM000134
//*  05/01/00  DS000078  B.SMITH        ADDED VSAM FILE USED BY COMM    DS000078
//*                                     ONLY (VDUS2.COMM.MGROUP) TO     DS000078
//*                                     STEP PWGW0150.                  DS000078
//*  04/21/00  MG990176  IMR            MA ELIMINATION PROJECT -        MG990176
//*                                     NEW GA PROFILE FILE BEING USED  MG990176
//*                                     (WD00D) AND MODIFIED THE VERIFY MG990176
//*                                     STEP FOR THIS FILE.             MG990176
//*  02/28/00  99-0483   S. MANUEL      UPDATE CHASE STEP.  SPLIT       SM990483
//*                                     OUTPUT TO 2 FILE AGY 526 & 179. SM990483
//*                                     AND MADE CHANGES TO FILE FORMAT SM990483
//*  11/10/99  98-0460   J. SUPPLE      ADDED LABEL PARAMATER TO        JS980460
//*                                     SYSUT1 & SYSUT2 IN SCUPCAS      JS980460
//*                                     AND COMMIN IN CASFILE           JS980460
//*  10/26/99  98-0460   J. SUPPLE      REVISED SORTCAS STEP            JS980460
//*  10/18/99            SMITH/BABU     ADD SCUP STEP FOR FUT REPORT    DS990748
//*  09/20/99            S. MANUEL      ADD STEPS 368 TO CORRECT DATE   SM990591
//*                                     ON LEVELIZED JOURNAL.           SM990591
//*  09/14/99  99-0745   BRYANT SMITH   CORRECT ERRORS IN PREV VERSION  DS990745
//*  09/13/99  98-0460   J. SUPPLE      ADDED STEPS SCUPCAS, SORTCAS,   JS980460
//*                                     CASFILE & FTPCAS TO CREATE AND  JS980460
//*                                     FTP FILES TO UNIX SERVER FOR    JS980460
//*                                     COMMISSION ACCESS SYSTEM        JS980460
//*  08/05/99            R. BABU        ADDED STEP PWGW0285 TO CREATE   99RB0642
//*                                     WEEKLY RECONCILIATION REPORT    99RB0642
//*  07/12/99            S. MANUEL      ADD STEPS 370,373,375 TO CREATE SM990591
//*                                     LV RECS JOURNALS                SM990591
//*  05/20/99            S. MANUEL      ADD FTP STEP TO ARLTC FILE TO   SM990473
//*                                     FELIX SERVER                    SM990473
//*  03/29/99            J. MACDONALD   CHANGES TO TEST FOR VSAM FILES  JM981158
//*  03/30/99  99-0254   BRYANT-SMITH   ADD AMERICAN REPUBLIC FILE      BD990254
//*  05/17/99  98-1158   J. MACDONALD   CHANGES FOR THE BDAM TO VSAM    97RJ1485
//*                                     PROJECT CHANGE (PART OF Y2K)    97RJ1485
//*  07/31/98  97-1485   R. JEROME      ADD CHASE TRANSMISSION AND      97RJ1485
//*                                     LEVELIZED COMM REPORT           97RJ1485
//*  07/23/98  98-0685   D. LANE        CHG'D EXITDD FROM SHAR TO COMM. 98DL0685
//*  02/13/98  98-0159   G. PENSZYNSKI  ADD TWO STEPS(BKCOMM,BKERR) TO  98GP0159
//*                                     BACKUP ALL THE DAILY GA COMM    98GP0159
//*                                     RECS FOR RECOVERY/RERUN ONLY.   98GP0159
//*  10/20/97  97-M845   M. FELIZARDO   INCREASE SPACE.                 97DL0353
//*  04/04/97  95-0353   G. PENSZYNSKI  ADD MFERR FILE TO PNOWVSNC PGM. 97DL0353
//*                                     AN IMAGE OF BAD INPUT RECORD.   97DL0353
//*  03/12/97  95-0953   G. PENSZYNSKI  ADD SYSUDUMP FOR PNOWVSNC PGM.  95DL0953
//*  02/28/97  95-0953   G. PENSZYNSKI  MODIFY DSN WSO1 TO WSO1(+1).    95DL0953
//*  02/21/97  95-0953   D. LANE        INSTALL NEW ULI GROUP PRODUCT,  95DL0953
//*                                     WORKSITE-MARKETING.             95DL0953
//*  10/24/96            C. POLILTO     NEW 5.2 VERSION OF INFOPAC      00000247
//*  09/27/96   961095   G. PENSZYNSKI  PRODUCE 511 FORMS FOR LV RATES  GP961095
//*  08/16/96   960924   T. SHIPLEY     ADD STEPS TO INSTALL LV RATES   BED96924
//*  05/01/96   960251   T. SHIPLEY     ADD WTRPG TO INFOPAC            96TAS251
//*  03/15/96   960259   T. SHIPLEY     ADD FLAT FILE FOR               96TAS259
//*                                     EDWARD D. JONES (AGENCY 349)    96TAS259
//*  05/22/95    M-313   R. MACDONALD   INCREASED REGION ON STEP        282RJL95
//*                                     PWGW0191 BY 1024K               282RJL95
//*  04/28/95    M-282   R. LUNDIN      CHG WWG8 TO WWG8.X AND          282RJL95
//*                                     REMOVE SCUP STEP                282RJL95
//*  03/24/95    M-242   R. LUNDIN      ADD SCUP STEP FOR WWG8.X                
//*  05/20/94    M-938   J. GILBLAIR    REMOVE VDIRECT STEPS                    
//*                                     CHMAN # PNO2000817                      
//*  06/25/93    M-600   D. DING        ADD WWGA TO VIEW DIRECT                 
//*  05/25/93    M 568   A. CAMPBELL    ADD WWGA TO INFOPAC                     
//*  05/12/93   PR 065   L. MCRAE       ADDED COMMENT ABOVE IVADD       065LMM93
//*                                     IN STEP PWGW0150.               065LMM93
//*                                     REPLACED (WWG1D) WITH (WWGJ) AS 065LMM93
//*                                     DATE DD IN PWGW0197.            065LMM93
//*  05/15/92   PR 045   M. FELIZARDO   CHANGED STEP PWGW0155 TO ALLOW  045MCF92
//*                                     THE SCUP STEP TO USE AN EXITDD  045MCF92
//*                                     STATEMENT.                      045MCF92
//*  03/20/92   PR 050   L. KNAPP       CASH FLOW ANALYSIS REPORT       050LOK92
//*                                     IS NOT TO BE PRINTED.           050LOK92
//*                                     COMMENTED OUT STEP PWGW0160.    050LOK92
//*  03/16/92   PR 099   M. FELIZARDO   MGROUP CHANGES                  099MCF91
//*  11/06/91   PR 078   L. KNAPP       ADD STEPS TO CREATE             078LOK91
//*                                     TRANSACTION TOTALS REPORTS.     078LOK91
//*  11/05/91   PR 080   M. FELIZARDO   LABEL=(,SUL) TO STEP PWGW0155   080MCF91
//*  08/02/91   PR 056   M. FELIZARDO   CREATE LTC MERRILL LYNCH FILE   056MCF91
//*  07/12/91   PR 054   L. KNAPP       REMOVED DCB PARAMETERS ON       054LOK91
//*                                     INPUT FILES TO PNOWF018.        054LOK91
//*  05/10/91   PR 035   M. FELIZARDO   CHANGED THE COMMISSION          035MCF91
//*                                     EXCEPTION REPORT                035MCF91
//*  05/07/91   PR 025   M. FELIZARDO   1. CHANGE DCB'S TO REFLECT NEW  025MCF91
//*                                        STANDARDS (REMOVE BLKSIZE    025MCF91
//*                                                 AND INSERT DSORG=PS)025MCF91
//*                                     2. MAKE NECESSARY REGION SIZE AS025MCF91
//*                                        A RESULT OF THE SAME.        025MCF91
//*  03/05/91   PR 018   L. KNAPP       CHANGED DOCUMENTATION ON        018LOK91
//*                                     STEP PWGW0155                   018LOK91
//*  10/23/90   PR 182   D. LEBLANC-    ADD DEDICATE FILE TO CAP-       182DLF90
//*                      FLAHERTY       TURE ALL DEDICATED AGENCIES     182DLF90
//*                                     WITH A NO PAY CODE OF 52.       182DLF90
//*  10/01/90   PR 169   M. FELIZARDO   CHANGE PROC TO ACCOMODATE       169MCF90
//*                                     GLEMIS ACCOUNTING SYSTEM        169MCF90
//*    9/90     PR 187   L. KNAPP       ADAPT DATA SET AND PRINT ON     187LOK90
//*                                     ANACOMP MICROFICHE EQUIPMENT:   187LOK90
//*                                     P11.PWGW0$01.WWGA(+1)           187LOK90
//*                                                                     187LOK90
//*                                     STEP REMOVED: PWGW0180          187LOK90
//*                                                                     187LOK90
//*  08/28/90   PR 184   R. OPHIR       STEP PWGW0155: CHANGE UNIT =    00002992
//*                                                   TAPE8 TO TAPEA    00003092
//*   05/90     PR 211   R. OPHIR       CREATE GA JOURNAL FILE FOR RIDS 00003192
//*                                                                     00003285
//*  03/30/90   PR 086   R. LUNDIN      ADD COMMISSION EXCEPTION REPORT 00003385
//*                                                                     00003474
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       00003576
//*                                                                     00003676
//*  10/12/89   PR 087   R. OPHIR       HANCORE PROCESSING ADDED        00003768
//*                                                                     00003868
//*    8/89     PR 177   SUE GRAY       REMOVE BERTOLINI                00003968
//*                                                                    *00004062
//*---------------------------------------------------------------------00004161
//*  LAST UPDATED:  APRIL 5, 1988         BY:  S BRASSARD              *00070361
//*                                                                    *00070461
//**********************************************************************00070961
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
//*                                                                    *00071068
//         PROC SORT1=3000200000                                        00071161
//*                                                                    *00071268
//**********************************************************************00071362
//*---------------------------------------------------------------------98GP0159
//*   BACKUP THE GA COMMISSION RECS PRODUCED DAILY DURING THE PAST WEEK.98GP0159
//*   THIS STEP IS ADDED FOR RECOVERY/RERUN PURPOSE ONLY AND THE BACKUP 98GP0159
//*   FILE IS NOT PASSED TO OTHER PROCS AND/OR SYSTEMS.                 98GP0159
//*---------------------------------------------------------------------98GP0159
//*BKCOMM   EXEC PGM=SCUP,REGION=1024K,PARM=SELECT                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,         *PNO FILES      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=VL1.XXXXXXXX.VCO1,DISP=SHR,         *VLI/ULI FILES  RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//**        DD  DSN=P11.PWGW0$01.WSO1,DISP=SHR,         *WORKSITE FILES RAINCODE
//*         DD  DSN=P11.PWGB0$V0.WSO1,DISP=SHR,         *WORKSITE FILES RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=VL1.VCOMDR$1.MGNAVAL,DISP=SHR,      *MAGNASTAR FILESRAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P12.PWMD0$01.MFCCOMM,DISP=SHR,     *MFC FILES       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.GAWEEKLY.COMMREC.BAKUP(+1),            RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),             RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(8000,400),RLSE)                  RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//BKCOMM   EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,         *PNO FILES       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCO1,DISP=SHR,         *VLI/ULI FILES   RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*        DD  DSN=P11.PWGW0$01.WSO1,DISP=SHR,         *WORKSITE FILES  RAINCODE
//         DD  DSN=P11.PWGB0$V0.WSO1,DISP=SHR,         *WORKSITE FILES  RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=VL1.VCOMDR$1.MGNAVAL,DISP=SHR,      *MAGNASTAR FILES RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P12.PWMD0$01.MFCCOMM,DISP=SHR,     *MFC FILES        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.GAWEEKLY.COMMREC.BAKUP(+1),             RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),              RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(8000,400),RLSE)                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(8000,400),RLSE)                   RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------05MJ6513
//* BACKUP THE 5 DAYS OF COMMISSION FILE FOR THE FIRST PASS THROUGH.    05MJ6513
//*---------------------------------------------------------------------05MJ6513
//*BKPVUL   EXEC PGM=SCUP,REGION=1024K,PARM=SELECT                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.COMMREC,DISP=SHR,                 RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$01.PVULWKLY.COMMREC.BAKUP(+1),            RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),             RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(8000,400),RLSE)                  RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*BKPVUL   EXEC PGM=SORT,REGION=1024K                                  SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMMREC,DISP=SHR,                 SA012025
//*             LABEL=(,SUL)                                            SA012025
//*SORTOUT  DD  DSN=P12.PWGW0$01.PVULWKLY.COMMREC.BAKUP(+1),            SA012025
//*             LABEL=(,SUL),                                           SA012025
//*             DISP=(NEW,CATLG,DELETE),                                SA012025
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),             SA012025
//*             UNIT=SYSDA,SPACE=(TRK,(8000,400),RLSE)                  SA012025
//*                                                                     SA012025
//*SYSIN   DD *                                                         SA012025
//*SORT FIELDS=COPY                                                     SA012025
//*                                                                     SA012025
//*---------------------------------------------------------------------98GP0159
//*   BACKUP THE GA COMMISSION ERRORE32REATED DAILY DURING THE PAST WEEK98GP0159
//*   THIS STEP IS ADDED FOR RECOVERY/RERUN PURPOSE ONLY AND THE BACKUP 98GP0159
//*   FILE IS NOT PASSED TO OTHER PROCS AND/OR SYSTEMS.                 98GP0159
//*---------------------------------------------------------------------98GP0159
//*BKERR    EXEC PGM=SCUP,REGION=1024K,PARM=SELECT,COND=(0,NE,BKCOMM)   RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR,        *PNO FILES      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR,         *VLI FILES      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.GAWEEKLY.COMMERR.BAKUP(+1),            RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=175),             RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(3000,300),RLSE)                  RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//BKERR    EXEC PGM=SORT,REGION=1024K,COND=(0,NE,BKCOMM)                RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR,        *PNO FILES       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR,         *VLI FILES       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT   DD  DSN=P11.PWGW0$01.GAWEEKLY.COMMERR.BAKUP(+1),            RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=175),              RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(3000,300),RLSE)                   RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------00071462
//*        UNCATALOG TEMPORARY DATASETS                                 00071562
//*---------------------------------------------------------------------00071662
//*                                                                     00071762
//PWGW0100 EXEC PGM=IDCAMS,REGION=256K                                  00071869
//SYSPRINT DD  SYSOUT=*                                                 00071961
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0101),DISP=SHR                  00072061
//*                                                                     00072161
//*---------------------------------------------------------------------00072262
//*        SCUP GA PNO TOTALS                                           00072362
//*---------------------------------------------------------------------00072462
//*                                                                     RAINCODE
//*PWGW0110 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.XXXXXXXX.WD08G(0),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WD08G.T,DISP=(,CATLG,DELETE),          RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(1,1),RLSE),                       RAINCODE
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=240)                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0110 EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.XXXXXXXX.WD08G(0),DISP=SHR                       RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WD08G.T,DISP=(,CATLG,DELETE),           RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1,1),RLSE),                       RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=240)                        RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------00074462
//*        SCUP GA VLI/ULI TOTALS                                       00074562
//*---------------------------------------------------------------------00074662
//*                                                                     00074761
//*PWGW0120 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=VL1.XXXXXXXX.VCO8G(0),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=VL0.PWGW0$01.VCO8G.T,DISP=(,CATLG,DELETE),          RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(1,1),RLSE),                       RAINCODE
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=240)                       RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0120 EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=VL1.XXXXXXXX.VCO8G(0),DISP=SHR                       RAINCODE
//SORTOUT  DD  DSN=VL0.PWGW0$01.VCO8G.T,DISP=(,CATLG,DELETE),           RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1,1),RLSE),                       RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=240)                        RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------00076763
//*     READ THE PNO GA WEEKLY TOTAL FILE TO CONFIRM                    00076863
//*     THAT ALL THE WEEKS COMMISSION FILES HAVE BEEN READ AND          00076963
//*     PROCESSED.  IT WILL 1099 ABEND IF OUT OF BALANCE.               00077063
//*---------------------------------------------------------------      00077163
//*                                                                     00077263
//PWGW0125 EXEC PGM=PNOWF018,REGION=4M                                  025MCF91
//STEPLIB   DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          00077461
//          DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          00077461
//          DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        00077461
//GATOTFIL DD  DSN=P10.PWGW0$01.WD08G.T,DISP=SHR                        054LOK91
//COMMFILE DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,LABEL=(,SUL)              054LOK91
//SYSOUT   DD  SYSOUT=*                                                 00078061
//SYSUDUMP DD  SYSOUT=*                                                 00079061
//*---------------------------------------------------------------------00120763
//*     READ THE VLI/ULI GA WEEKLY TOTAL FILE TO CONFIRM                00120863
//*     THAT ALL THE WEEKS COMMISSION FILES HAVE BEEN READ AND          00120963
//*     PROCESSED.  IT WILL 1099 ABEND IF OUT OF BALANCE.               00121063
//*---------------------------------------------------------------      00121163
//*                                                                     00121261
//PWGW0140 EXEC PGM=PNOWF018,REGION=4M                                  025MCF91
//STEPLIB   DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          95DL0953
//          DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          95DL0953
//          DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        00121461
//GATOTFIL DD  DSN=VL0.PWGW0$01.VCO8G.T,DISP=SHR                        054LOK91
//COMMFILE DD  DSN=VL1.XXXXXXXX.VCO1,DISP=SHR,LABEL=(,SUL)              054LOK91
//SYSOUT   DD  SYSOUT=*                                                 00122061
//SYSUDUMP DD  SYSOUT=*                                                 00122161
//*                                                                     00122261
//********************************************************************* 95DL0953
//* WORKSITE MARKETING (ULI-GROUP) - COMMISSION FILE SECTION            95DL0953
//* VALIDATE AND CREATE COMMISSION RECORDS OR ERROR RECORDS FROM THE    95DL0953
//* VISION FINANCIAL INPUT FILE.                                        95DL0953
//*---------------------------------------------------------------------95DL0953
//*  P11.PWGB0$V0.WSMF -  VISION FINANCIAL INPUT FLAT FILE              95DL0953
//*  P11.PWGW0$01.WSO1 -  COMMISSION RECORD OUTPUT FILE                 95DL0953
//*  P10.PWGW0$01.WSERR - COMMISSION ERROR REPORT                       95DL0953
//*---------------------------------------------------------------------95DL0953
//*                                                                     95DL0953
//*PWGW0143 EXEC PGM=PNOWVSNC,REGION=4M                                 PM219357
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          PM219357
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          PM219357
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        PM219357
//*                                                                     PM219357
//*INFLAT   DD  DSN=P11.PWGB0$V0.WSMF,DISP=SHR                          PM219357
//*                                                                     PM219357
//*OUTCOMM  DD  DSN=P11.PWGW0$01.WSO1(+1),DISP=(,CATLG,DELETE),         PM219357
//*             LABEL=(,SUL),                                           PM219357
//*             UNIT=PROD1,SPACE=(TRK,(1000,450),RLSE),                 PM219357
//*             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)              PM219357
//*ERRVALD  DD  DSN=P10.PWGW0$01.WSERR(+1),                             PM219357
//*             DISP=(,CATLG,DELETE),                                   PM219357
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    PM219357
//*             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FBA)             PM219357
//*ERRMF    DD  DSN=P10.PWGW0$01.WSMFERR(+1),                           PM219357
//*             DISP=(,CATLG,DELETE),                                   PM219357
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    PM219357
//*            DCB=(MODELDCB,LRECL=165,RECFM=FB)                        PM219357
//*                                                                     97DL0353
//*  PROFILE EXTRACT                                                    95DL0953
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,DISP=SHR                   PM219357
//*RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR           PM219357
//*                                                                     95DL0953
//*  MGROUP VSAM FILE                                                   95DL0953
//*VSAMGRUP  DD  DSN=VISS2.ISSGROUK,DISP=SHR                            PM219357
//*                                                                     95DL0953
//*  GAIF  PROFILE                                                      95DL0953
//*GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                   PM219357
//**                                                                    PM219357
//*SYSOUT   DD  SYSOUT=*                                                PM219357
//*SYSUDUMP  DD SYSOUT=D                                                PM219357
//*                                                                     95DL0953
//*---------------------------------------------------------------------JM981158
//*VERIFY  STEP FOR THE VSAM CLUSTERS (PROFILE AND GAIF)                JM981158
//*---------------------------------------------------------------------JM981158
//VERWR001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG8
//*                                                                     JM981158
//VERWD002 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 MG990176
//*                                                                     JM981158
//*---------------------------------------------------------------------        
//*  CREATE FORMATTED WORKSITE MARKETING ERROR FILE.                    97DL0353
//*         ALL INPUT FIELDS ARE LISTED ON THE ERROR REPORT             97DL0353
//*---------------------------------------------------------------------97DL0353
//*                                                                     PM219357
//*EASYEDIT EXEC PGM=EASYEDIT,REGION=4M,COND=(0,NE),                    PM219357
//*            PARM='NA99999'                                           PM219357
//*STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PM219357
//*         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PM219357
//*         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PM219357
//*INHEAD   DD DSN=SYS2.COMM.CTCLIB(HEADING),DISP=SHR                   PM219357
//*INREC    DD DSN=SYS2.COMM.CTCLIB(PNOWSCPY),DISP=SHR                  PM219357
//*SUBSET   DD DUMMY                                                    PM219357
//*VCSINP01 DD DSN=P10.PWGW0$01.WSMFERR(+1),DISP=SHR                    PM219357
//*OUTREC   DD DSN=P10.PWGW0$01.WSMFERR1(+1),DISP=(,CATLG,DELETE),      PM219357
//*         UNIT=PRINT,SPACE=(TRK,(150,75),RLSE),                       PM219357
//*         DCB=(MODELDCB,RECFM=FBA,LRECL=151)                          PM219357
//*OUTERR   DD DSN=P10.PWGW0$01.WSMFERR2(+1),DISP=(,CATLG,DELETE),      PM219357
//*         UNIT=PRINT,SPACE=(TRK,(150,75),RLSE),                       PM219357
//*         DCB=(MODELDCB,RECFM=FBA,LRECL=151)                          PM219357
//*SYSOUT   DD SYSOUT=*                                                 PM219357
//*SYSUDUMP DD SYSOUT=D                                                 PM219357
//*                                                                     PM219357
//*---------------------------------------------------------------------97DL0353
//*     COMBINE THE FORMATTED WORKSITE ERROR FILES TO PASS TO JESSCUP   97DL0353
//*---------------------------------------------------------------------97DL0353
//*SCUPEASY EXEC PGM=SCUP,REGION=384K,PARM=SELECT,COND=(0,NE)           PM219357
//*SYSPRINT DD SYSOUT=*                                                 PM219357
//*SYSUT1   DD DSN=P10.PWGW0$01.WSMFERR1(+1),DISP=SHR                   PM219357
//*         DD DSN=P10.PWGW0$01.WSMFERR2(+1),DISP=SHR                   PM219357
//*SYSUT2   DD DSN=P10.PWGW0$01.WSINPUT(+1),                            PM219357
//*            DISP=(,CATLG,DELETE),                                    PM219357
//*            LABEL=(,SUL),                                            PM219357
//*            DCB=(MODELDCB,RECFM=FBA,LRECL=151,BLKSIZE=0),            PM219357
//*            UNIT=PRINT,                                              PM219357
//*            SPACE=(TRK,(30,15),RLSE)                                 PM219357
//*                                                                     97DL0353
//*---------------------------------------------------------------------97DL0353
//*  PRINT WORKSITE MARKETING FULL ERROR REPORT                         97DL0353
//*---------------------------------------------------------------------97DL0353
//*                                                                     97DL0353
//*JSCUP002 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE,SCUPEASY)             PM219357
//*SYSPRINT DD  SYSOUT=*                                                PM219357
//*INPUT    DD  DSN=P10.PWGW0$01.WSINPUT(+1),DISP=OLD                   PM219357
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=002,FCB=RPX1,CHARS=(P15)        PM219357
//*GTPLIB   DD  DSN=JH.GTPLIB(WSINPUT),DISP=SHR                         PM219357
//*                                                                     97DL0353
//*---------------------------------------------------------------------95DL0953
//*  BACKUP VISION FINANCIAL INPUT FLAT FILE                            95DL0953
//*---------------------------------------------------------------------95DL0953
//*COPY1   EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     95DL0953
//*             COND=(0,NE)                                             95DL0953
//*SYSUT1    DD DSN=P11.PWGB0$V0.WSMF,                                  95DL0953
//*             DISP=SHR                                                95DL0953
//*SYSUT2    DD DSN=P11.PWGW0$01.WSBKUP(+1),                            95DL0953
//*             UNIT=PROD1,                                             95DL0953
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    95DL0953
//*             SPACE=(TRK,(60,10),RLSE)                                95DL0953
//*SYSPRINT  DD SYSOUT=*                                                95DL0953
//*                                                                     95DL0953
//*---------------------------------------------------------------------95DL0953
//*        UNCATALOG VISION FINANCIAL INPUT (BASE)                      95DL0953
//*---------------------------------------------------------------------95DL0953
//*                                                                     95DL0953
//*PWGW0144 EXEC PGM=IDCAMS,REGION=256K                                 95DL0953
//*SYSPRINT DD  SYSOUT=*                                                95DL0953
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0112),DISP=SHR                 95DL0953
//*                                                                     95DL0953
//*---------------------------------------------------------------------95DL0953
//*  CREATE EMPTY GENERATION 1 OF THE VISION FINANCIAL INPUT FILE       95DL0953
//*  MTCOMM1 - VISION FINANCIAL INPUT FLAT FILE                         95DL0953
//*---------------------------------------------------------------------95DL0953
//*MTCOMM1  EXEC  PGM=SCUP,REGION=512K,                                 95DL0953
//*         PARM='SELECT',COND=(0,NE)                                   95DL0953
//*                                                                     95DL0953
//*SYSUT1   DD  DUMMY                                                   95DL0953
//*                                                                     95DL0953
//*SYSUT2   DD  DSN=P11.PWGB0$V0.WSMF.G0001V00,                         95DL0953
//*             DISP=(,CATLG,DELETE),                                   95DL0953
//*            SPACE=(TRK,1),                                           PM156413
//*             SPACE=(TRK,(60,10),RLSE),                               PM156413
//*             DCB=(MODELDCB,RECFM=FB,LRECL=165,DSORG=PS)              95DL0953
//*SYSPRINT DD  SYSOUT=*                                                95DL0953
//*                                                                     95DL0953
//*---------------------------------------------------------------------00123863
//*   THIS IS ALL GENERATIONS OF THE IVA/FPA/VLI/ULI                    00123963
//*   COMMISSION RECORD PUT TO TAPE FOR CONCATENATION                   00124063
//*---------------------------------------------------------------------00124163
//*                                                                     00124263
//*PWGW0145 EXEC PGM=SCUP,REGION=1024K,PARM=SELECT                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=VL1.XXXXXXXX.VCO1,DISP=SHR,                         RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//**        DD  DSN=P11.PWGW0$01.WSO1,DISP=SHR,                         RAINCODE
//*         DD  DSN=P11.PWGB0$V0.WSO1,DISP=SHR,                         RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=VL1.VCOMDR$1.MGNAVAL,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.WWG1(+1),DISP=(,CATLG,DELETE),         RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),             RAINCODE
//*             UNIT=TAPEA,LABEL=(,SUL),SPACE=(TRK,(1000,450),RLSE)     RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGWSCS1 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=VL1.XXXXXXXX.VCO1(0),DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WWG1(+1),DISP=(,CATLG,DELETE),          RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),              RAINCODE
//             UNIT=TAPEA,LABEL=(,SUL),SPACE=(TRK,(1000,450),RLSE)      RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//**********************************************************************RAINCODE
//PWGW0145 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=VL1.XXXXXXXX.VCO1,DISP=SHR,                          RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*        DD  DSN=P11.PWGW0$01.WSO1,DISP=SHR,                          RAINCODE
//         DD  DSN=P11.PWGB0$V0.WSO1,DISP=SHR,                          RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=VL1.VCOMDR$1.MGNAVAL,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WWG1(+1),DISP=OLD,                      RAINCODE
//             UNIT=TAPEA,LABEL=(,SUL)                                  RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//**********************************************************************00125661
//*                  SPECIAL INSTRUCTIONS                              *00125761
//*                  SPECIAL INSTRUCTIONS                              *00125861
//*                  SPECIAL INSTRUCTIONS                              *00125961
//*                                                                    *00126061
//*    FOLLOW THE INSTRUCTIONS LISTED BELOW TO REMAKE A                *00126161
//*    BAD WD01 TAPE FILE.                                             *00126261
//*                                                                    *00126361
//*    A. TO REMAKE A PRIOR DAYS WD01, ITEMS NUMBERED 1, 2,            *00126461
//*       3, 4, AND 6 MUST BE DONE.                                    *00126561
//*                                                                    *00126661
//*    B. TO REMAKE A CURRENT DAYS WD01 CREATED BY TONIGHT'S           *00126761
//*        PWMD0$01, ITEMS NUMBERED 2, 3, 5, AND 6 MUST BE DONE.       *00126861
//*                                                                    *00126961
//*    1. YOU MUST DETERMINE WHICH GENERATION OF THE P11.PWMD0$02.WDMI *00127061
//*       AND P11.PPXD0$00.WD00 IS NEEDED FOR THE REMAKE BY DOING      *00127161
//*       A LISTC OR CAT FOR P11.PWMD0$01.WD01, P11.PPXD0$00.WD00,     *00127261
//*       AND P11.PWMD0$01.WDMI. IF THE BAD WD01 IS A -1 THEN THE      *00127361
//*       -1 WD00 AND WDMI MUST BE USED. IF THE BAD WD01 IS A -2       *00127461
//*       THEN THE -2 WD00 AND WDMI MUST BE USED.                      *00127561
//*                                                                    *00127661
//*       EXAMPLE OF WHAT IS MEANT BY -1, -2, ETC.                     *00127761
//*                                                                    *00127861
//*       WD01.G0001V00  WD00.G0020V00  WDMI.G0090V00 (THIS IS -4)     *00127961
//*       WD01.G0002V00  WD00.G0021V00  WDMI.G0091V00 (THIS IS -3)     *00128061
//*       WD01.G0003V00  WD00.G0022V00  WDMI.G0092V00 (THIS IS -2)     *00128161
//*       WD01.G0004V00  WD00.G0023V00  WDMI.G0093V00 (THIS IS -1)     *00128261
//*       WD01.G0005V00  WD00.G0024V00  WDMI.G0094V00 (THIS IS CURRENT)*00128361
//*                                                                    *00128461
//*       MAKE SURE THAT TONIGHT'S PWMD0$02 HAS COMPLETED              *00128561
//*       BEFORE DOING THE LISTC OR CAT FOR THE 3 FILES TO ASSURE      *00128661
//*       THAT THE CORRECT GENERATION OF THE WDMI IS USED.             *00128761
//*                                                                    *00128861
//*    2. UNCATALOG THE BAD WD01 FILE.                                 *00128961
//*                                                                    *00129061
//*    3. ADD A PWMD0$01 TO THE SCHEDULER.                             *00129161
//*                                                                    *00129261
//*    4. DELETE THE EXEC CARD FOR THE ADDED PWMD0$01 AND              *00129361
//*       ADD THE FOLLOWING EXEC ALONG WITH THE 4 OVERRIDES.           *00129461
//*       FILL IN THE APPROPRIATE GENERATION NUMBER.                   *00129561
//*       //PWMD0100   EXEC PWMD0101,FILE=1                            *00129661
//*       //PWMD0111.SYSUT1 DD DSN=P11.PPXD0$00.WD00.G????V00          *00129761
//*       //PWMD0120.MASTDD DD DSN=P11.PWMD0$02.WDMI.G????V00          *00129861
//*       //PWMD0120.COMMDD DD DSN=P11.PWMD0$01.WD01.G000?V00          *00129961
//*       //PWMD0120.RECIOG DD DSN=ORD.WD00D                           *00130061
//*                                                                    *00130161
//*       DO NOT REMAKE A WD01 WITH A VERSION OF 1............         *00130261
//*                                                                    *00130361
//*    5. DELETE THE EXEC CARD FOR THE ADDED PWMD0$01 AND              *00130461
//*       ADD THE FOLLOWING EXEC ALONG WITH THE 2 OVERRIDES.           *00130561
//*       FILL IN THE APPROPRIATE GENERATION NUMBER.                   *00130661
//*       //PWMD0100   EXEC PWMD0101                                   *00130761
//*       //PWMD0120.MASTDD DD DSN=P11.XXXXXXXX.PDPW                   *00130861
//*       //PWMD0120.COMMDD DD DSN=P11.PWMD0$01.WD01.G000?V00          *00130961
//*                                                                    *00131061
//*       DO NOT REMAKE A WD01 WITH A VERSION OF 1............         *00131161
//*                                                                    *00131261
//*    6. AFTER COMPLETION OF THE REMAKE, CHECK VIA TMS THE            *00131361
//*       BLOCK COUNT OF THE REMADE WD01 WITH THE BAD WD01. THEY       *00131461
//*       MUST MATCH.                                                  *00131561
//**********************************************************************00131661
//*                                                                     PM219357
//*---------------------------------------------------------------------PM219357
//*        UNCATALOG VISION COMMISSION INPUT (BASE)                     PM219357
//*---------------------------------------------------------------------PM219357
//*                                                                     PM219357
//VCOMMDEL EXEC PGM=IDCAMS,REGION=256K                                  PM219357
//SYSPRINT DD  SYSOUT=*                                                 PM219357
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0122),DISP=SHR                  PM219357
//*                                                                     PM219357
//*---------------------------------------------------------------------PM219357
//*  CREATE EMPTY GENERATION 1 OF THE VISION COMMISSION INPUT FILE      PM219357
//*  MTCOMM1 - VISION FINANCIAL INPUT FLAT FILE                         PM219357
//*---------------------------------------------------------------------PM219357
//*MTCOMMV  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.PWGB0$V0.WSO1.G0001V00,                         RAINCODE
//*             DISP=(,CATLG,DELETE),          95DL0953                 RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(1000,450),RLSE),                 RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//MTCOMMV  EXEC  PGM=IEFBR14,REGION=512K,                               RAINCODE
//         COND=(0,NE)                                                  RAINCODE
//*                                                                     RAINCODE
//*SORTIN   DD  DUMMY                                                   RAINCODE
//*                                                                     RAINCODE
//SYSUT1   DD  DSN=P11.PWGB0$V0.WSO1.G0001V00,                          RAINCODE
//             DISP=(,CATLG,DELETE),          95DL0953                  RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*                                                                     95DL0953
//********************************************************************  BED96924
//** THE FOLLOWING SCUP SELECTS LV RECORDS OFF THE WD01 AND WWG1     *  BED96924
//** FILES. THESE RECORDS CAN BE IDENTIFIED BY CTBATCH = 1234. THESE *  BED96924
//** RECORDS (ALONG WITH OTHERS TO BE SELECTED IN LATER STEPS) WILL  *  BED96924
//** BE USED TO CREATE VARIOUS REPORTS AND FILES.                    *  BED96924
//********************************************************************  BED96924
//*PWGW0146 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,                         RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P12.PWMD0$01.MFCCOMM,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P11.PWGW0$01.WWG1(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WWLV.T,DISP=(,CATLG,DELETE),           RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//*             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*  SELECT VALUE=(E,1234,402,3)                                        RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0106),DISP=SHR                 RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0146 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,                          RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P12.PWMD0$01.MFCCOMM,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P11.PWGW0$01.WWG1(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WWLV.T,DISP=(,CATLG,DELETE),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(E,1234,437,3)                                        RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0106),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*******************************************************************   DS990748
//* FROM COMMISSION RECORDS, SELECT ONLY NOPAY 60 FOR FUT REPORT ****   DS990748
//* FUTGA DATASET WILL BE PASSED TO PWGW0200 TO CREATE FUT       ****   DS990748
//* COMMISSIONS WEEKLY REPORT.                                   ****   DS990748
//*******************************************************************   DS990748
//*PWGW146A EXEC PGM=SCUP,REGION=4096K                                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD01,                                  RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.FUTGA.T,                               RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=DISK,SPACE=(CYL,(50,10),RLSE)                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0140),                         RAINCODE
//*             DISP=SHR                                                RAINCODE
//*                                                                             
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW146A EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD01,                                   RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.FUTGA.T,                                RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(50,10),RLSE)                      RAINCODE
//*        SELECT VALUE=(E,:060C:,17,2)                                 RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0140),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE                                                                            
//********************************************************************  BED96924
//** THE FOLLOWING SCUPS SELECT ALL OTHER RECORDS OFF THE WD01 AND   *  BED96924
//** WWG1 FILES. THEY WILL CONTINUE ON WITH USUAL COMMISSION         *  BED96924
//** PROCESSING.                                                     *  BED96924
//********************************************************************  BED96924
//*PWGW0147 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,                         RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WD01.T,DISP=(,CATLG,DELETE),           RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(2500,800),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,1234,402,3)                                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0147 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,                          RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WD01.T,DISP=(,CATLG,DELETE),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(2500,800),RLSE),                  RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(NE,1234,437,3)                                       RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//*****                                                                 BED96924
//*PWGW0148 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$01.WWG1(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WWG1.T,DISP=(,CATLG,DELETE),           RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,1234,402,3)                                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*****                                                                 RAINCODE
//PWGW0148 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.WWG1(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WWG1.T,DISP=(,CATLG,DELETE),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(NE,1234,437,3)                                       RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                  RAINCODE
//*                                                                     RANICODE
//*****                                                                 BED96924
//*PWGWM149 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P12.PWMD0$01.MFCCOMM,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$01.MFCCOMM.T,DISP=(,CATLG,DELETE),        RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,1234,437,3)                                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 RAINCODE
//*****                                                                 MJ040193
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGWM149 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWMD0$01.MFCCOMM,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$01.MFCCOMM.T,DISP=(,CATLG,DELETE),         RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(NE,1234,437,3)                                       RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                  RAINCODE
//*                                                                     RANICODE
//*****                                                                 RAINCODE
//*****                                                                 BED96924
//*PWGWM150 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.COMMREC,DISP=SHR,                 RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$01.PVULCOMM.T,DISP=(,CATLG,DELETE),       RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,1234,402,3)                                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 RAINCODE
//*****                                                                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*PWGWM150 EXEC PGM=SORT,REGION=512K                                   SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMMREC,DISP=SHR,                 SA012025
//*             LABEL=(,SUL)                                            SA012025
//*SORTOUT  DD  DSN=P12.PWGW0$01.PVULCOMM.T,DISP=(,CATLG,DELETE),       SA012025
//*             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                 SA012025
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             SA012025
//*             LABEL=(,SUL)                                            SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//**  SELECT VALUE=(NE,1234,437,3)                                      SA012025
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 SA012025
//*                                                                     SA012025
//*****                                                                 SA012025
//*---------------------------------------------------------------------00131771
//*      PNOWGW01 INPUTS A MERGED COMMISSION FILE (FIVE DAYS) AND       00131870
//*      DISPERSES COMMISSION RECORDS IN EIGHT DIRECTIONS.              00131970
//*                                                                     00131970
//* NOTE: STEPS HAVE BEEN ADDED BEFORE PWGW0150 TO STRIP OFF LV         BED96924
//*       RECORDS FROM THE COMMISSION FILES. THIS IS SO THESE           BED96924
//*       RECORDS WILL NOT CONTINUE THROUGH THE REST OF COMMISSION      BED96924
//*       PROCESSING. PWGW0150 NOW TAKES IN .T VERSIONS OF WD01 AND     BED96924
//*       WWG1 CREATED IN THE PREVIOUS STEPS.                           BED96924
//*                                                                     BED96924
//* NOTE: GARB FILE VISS2.COMMXXXX.GARB HAS BEEN ADDED TO THE STEP BELOWMJ070741
//*       TO FIND OUT IF THE TRANSACTION IS A JHFN AGENCY OR NOT.       MJ070741
//*---------------------------------------------------------------------        
//*---------------------------------------------------------------------00132371
//*                                                                     00132463
//PWGW0150 EXEC PGM=PNOWGW01,REGION=4M,COND=(0,NE)                      00132561
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00077461
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00077461
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00132661
//*                                                                     00132761
//DATEFILE DD  DSN=P11.XXXXXXXX.WA00D.Y2K,DISP=SHR                      00132861
//*                                                                     00132961
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                    JM981158
//*                                                                     00133261
//*GALFILE ADDED                                                        PP059816
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   PP059816
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             RAINCODE
//*                                                                     PP059816
//*GRPFILE DD  DSN=VDUS2.COMM.MGROUP,DISP=SHR                           DS000078
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000293
//*                                                                     00020065
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM122708
//*                                                                             
//*COMMIS   DD  DSN=P10.PWGW0$01.WD01.T,DISP=SHR,                       BED96924
//*             LABEL=(,SUL)                                            00133461
//*         DD  DSN=P10.PWGW0$01.WWG1.T,DISP=SHR,                       BED96924
//*             LABEL=(,SUL)                                            00133661
//COMMIS   DD  DSN=P10.PWGW0$01.WWG1.T,DISP=SHR,                        AS458803
//             LABEL=(,SUL)                                             AS458803
//         DD  DSN=P10.PWGW0$01.WD01.T,DISP=SHR                         AS458803
//*            LABEL=(,SUL)                                             AS458803
//         DD  DSN=P12.PWGW0$01.MFCCOMM.T,DISP=SHR                      MJ040193
//*            LABEL=(,SUL)                                             AS458803
//*        DD  DSN=P12.PWGW0$01.PVULCOMM.T,DISP=SHR                     SA012025
//*            LABEL=(,SUL)                                             SA012025
//         DD  DSN=DUMMY                                                SA012025
//*                                                                     05MJ6513
//*-------- GOES TO S.T.E.P. (DSTEP$02) --------------------------------00133863
//STEPDD   DD  DSN=P11.PWGW0$01.WWG0(+1),DISP=(,CATLG,DELETE),          00133961
//             LABEL=(,SUL),                                            00134061
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              025MCF91
//             UNIT=SYSDA,SPACE=(TRK,(500,200),RLSE)                    RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(500,200),RLSE)                   RAINCODE
//*                                                                     00134361
//OVRDDD   DD  DSN=P10.PWGW0$01.WWG2D.T,DISP=(,CATLG,DELETE),           00134490
//             LABEL=(,SUL),                                            00134561
//*            UNIT=(DISK,4),                                           00134690
//             UNIT=(SYSDA,4),                                          00134690
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       025MCF91
//             SPACE=(TRK,(1000,450),RLSE)                              00134869
//*                                                                     00134961
//* THIS FILE CARIES THE MGROUP OVERRIDE RECORDS WHICH WILL BE TAKEN    099MCF91
//* INTO PNOWGM15                                                       099MCF91
//MGRPOVR  DD  DSN=P10.PWGW0$01.WWG2M.T,                                099MCF91
//             DISP=(,CATLG,DELETE),                                    099MCF91
//             LABEL=(,SUL),                                            099MCF91
//             SPACE=(TRK,(1000,450),RLSE),                             099MCF91
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)               099MCF91
//*                                                                     099MCF91
//AGNTDD   DD  DSN=P10.PWGW0$01.WWG3D.T,DISP=(,CATLG,DELETE),           00135090
//             LABEL=(,SUL),                                            099MCF91
//*            UNIT=(DISK,4),                                           00135161
//             UNIT=(SYSDA,4),                                          00134690
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       00135290
//             SPACE=(TRK,(1000,450),RLSE)                              025MCF91
//*                                                                     00135561
//IPADD    DD  DSN=P10.PWGW0$01.WWG7D.T,DISP=(,CATLG,DELETE),           00135690
//             LABEL=(,SUL),                                            099MCF91
//*            UNIT=(DISK,4),                                           00135761
//             UNIT=(SYSDA,4),                                          00134690
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       00135890
//             SPACE=(TRK,(600,300),RLSE)                               00134690
//*                                                                     00136161
//SALVDD   DD  DSN=P10.PWGW0$01.WWG6D.T,DISP=(,CATLG,DELETE),           00136290
//             LABEL=(,SUL),                                            099MCF91
//*            UNIT=(DISK,4),                                           00136361
//             UNIT=(SYSDA,4),                                          00134690
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       00136490
//             SPACE=(TRK,(600,300),RLSE)                               00134690
//*                                                                     00136761
//POSTDD   DD  DSN=P10.PWGW0$01.WWG5D.T,DISP=(,CATLG,DELETE),           00136890
//             LABEL=(,SUL),                                            099MCF91
//*            UNIT=(DISK,4),                                           00136961
//             UNIT=(SYSDA,4),                                          00134690
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       00137090
//             SPACE=(TRK,(600,300),RLSE)                               00134690
//*                                                                     00137361
//* ------- WEEKLY GA COMMISSION JOURNAL -  PWGW0$07 -------------------00137463
//JRNLDD   DD  DSN=P12.PWGW0$01.WWGJP(+1),DISP=(,CATLG,DELETE),         05MJ6513
//             UNIT=TAPEA,SPACE=(TRK,(2400,800),RLSE),                  099MCF91
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              00137691
//             LABEL=(,SUL)                                             00137691
//*------- DATA SET NAME CHANGED FOR TUCKER ANTHONY --------------------00137963
//*                                                                     00138061
//*--------GOES TO IVA MONTHLY PROCESSING - PWGW0$04 -------------------00138163
//*                                                                     065LMM93
//*  WWG1D NO LONGER WRITTEN.  WRITE STATEMENT IN PROGRAM COMMENTED OUT 065LMM93
//*---------------------------------------------------------------------065LMM93
//IVADD    DD  DSN=P11.PWGW0$01.WWG1D(+1),DISP=(,CATLG,DELETE),                 
//             LABEL=(,SUL),                                                    
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),                      
//*             UNIT=PROD1,SPACE=(TRK,(60,40),RLSE)                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(60,40),RLSE)                      RAINCODE
//*                                                                     00138661
//SYSOUT   DD  SYSOUT=*                                                 00138761
//SYSUDUMP DD  SYSOUT=D                                                 00138861
//*                                                                     00138961
//COMLIST  DD  DSN=P10.PWGW0$01.WWGT(+1),DISP=(,CATLG,DELETE),          00139061
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=152,RECFM=FB)               00139161
//*                                                                     00139361
//********************************************************************* MJ070741
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP PWGW0150 IS GREATER   MJ070741
//* THAN 8. IF THE GARB FILE IS NOT PROPER, IT WILL PUT A RETURN CODE   MJ070741
//* OF 12.                                                              MJ070741
//********************************************************************* MJ070741
//*                                                                     MJ070741
//RCGENC1 EXEC PGM=RCGEN,COND=(8,GE,PWGW0150),PARM='U999'               MJ070741
//*                                                                     MJ070741
//********************************************************************* MJ070741
//*VERIFY  STEP FOR THE VSAM CLUSTER                                            
//*---------------------------------------------------------------------        
//VERIFY01 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG8
//*                                                                     JM981158
//*---------------------------------------------------------------------DS000078
//VERIFY02 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS000078
//SYSPRINT DD SYSOUT=*                                                  DS000078
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(ISSGROUV),DISP=SHR                  C090MIG3
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(ISSGROUV),DISP=SHR                    C090MIG3
//*                                                                     DS000078
//*---------------------------------------------------------------------MJ070741
//*VERIFY  STEP FOR THE VSAM CLUSTERS - GARB                            MJ070741
//*---------------------------------------------------------------------MJ070741
//VERIFY03 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        MJ070741
//SYSPRINT DD SYSOUT=*                                                  MJ070741
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(GARBVRFY),DISP=SHR                   MJ070741
//*                                                                     MJ070741
//*---------------------------------------------------------------------MJ070741
//********************************************************************* MJ070741
//* THE STEP NONJHFA WILL SELECT ONLY THE NON JHFN TRANSACTION          MJ070741
//* IDENTIFIED BY THE FIELD CTEXCEP1 = 0.                               MJ070741
//********************************************************************* MJ070741
//*NONJHFA EXEC PGM=SCUP,REGION=2048K                                   RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WWG3D.T,                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$01.NJHFN.WWG3D(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),LABEL=(,SUL),                      RAINCODE
//*             SPACE=(TRK,(1000,450),RLSE)                             RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0153),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//NONJHFA EXEC PGM=SORT,REGION=2048K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WWG3D.T,                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$01.NJHFN.WWG3D(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       RAINCODE
//             SPACE=(TRK,(1000,450),RLSE)                              RAINCODE
//*    SELECT VALUE=(E,'0',613,1)                                       RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0153),DISP=SHR                  RAINCODE
//*                                                                             
//********************************************************************* RAINCODE
//* THE STEP NONJHFO WILL SELECT ONLY THE NON JHFN TRANSACTION          RAINCODE
//* IDENTIFIED BY THE FIELD CTEXCEP1 = 0.                               RAINCODE
//********************************************************************* RAINCODE
//*NONJHFO EXEC PGM=SCUP,REGION=2048K                                   RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WWG2D.T,                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$01.NJHFN.WWG2D(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),LABEL=(,SUL),                      RAINCODE
//*             SPACE=(TRK,(1000,450),RLSE)                             RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0153),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//NONJHFO EXEC PGM=SORT,REGION=2048K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WWG2D.T,                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$01.NJHFN.WWG2D(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       RAINCODE
//             SPACE=(TRK,(1000,450),RLSE)                              RAINCODE
//*    SELECT VALUE=(E,'0',613,1)                                       RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0153),DISP=SHR                  RAINCODE
//*                                                                             
//********************************************************************* RAINCODE
//*  COPY THE EARLIEST GENERATION OF THE WWG8 FILE TO THE NEW BACKUP    RAINCODE
//*  WWG8 FILE FOR REGULATED FINANCIAL RECORD REQUIREMENT OF 7 YEARS    RAINCODE
//*                                                                     RAINCODE
//*PWGW0154 EXEC PGM=SCUP,REGION=64K,PARM=SELECT,COND=(0,NE)            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(-254),DISP=SHR,             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.WWG8.Y2KBKUP.X(+1),                    RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             UNIT=TAPEA,                                             RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE),                            RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)              RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0154 EXEC PGM=SORT,REGION=64K,COND=(0,NE)                         RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(0),DISP=SHR,                 RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WWG8.Y2KBKUP.X(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),                             RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*THIS SCUP STEP DELETES THE WHOLESALE RECORDS FOR THE FILE WHICH IS   RAINCODE
//*NEEDED BY BCS ONLY.                                                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*SCUPWSL1 EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$01.WWGJP(+1),                             RAINCODE
//*             LABEL=(,SUL),DISP=SHR                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$01.WWGJP1(+1),                            RAINCODE
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE),LABEL=(,SUL)                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0106),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPWSL1 EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$01.WWGJP(+1),                              RAINCODE
//             LABEL=(,SUL),DISP=SHR                                    RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$01.WWGJP1(+1),                             RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),LABEL=(,SUL)                 RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0106),DISP=SHR                  RAINCODE
//*PURGE VALUE=(E,:F8:,115,1),                                          RAINCODE
//*            (E,:F9:,115,1)                                           RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* THIS STEP DELETES THE NOPAY 72 AND 73 RECORDS FROM THE FILE         RAINCODE
//* TO BE SENT TO BCS.                                                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*SCUPWSL2 EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$01.WWGJP(+1),                             RAINCODE
//*             LABEL=(,SUL),DISP=SHR                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$01.WWGJP2(+1),                            RAINCODE
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE),LABEL=(,SUL)                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0105),DISP=SHR                 RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPWSL2 EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$01.WWGJP(+1),                              RAINCODE
//             LABEL=(,SUL),DISP=SHR                                    RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$01.WWGJP2(+1),                             RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),LABEL=(,SUL)                 RAINCODE
//*  PURGE VALUE=(E,72,17,2),                                           RAINCODE
//*              (E,73,17,2),                                           RAINCODE
//*              (E,74,17,2)                                            RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0105),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//****************************************************************      RAINCODE
//*PWGW0151 EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$01.WWGJP1(+1),                            RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.WWGJ(+1),                              RAINCODE
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE),LABEL=(,SUL)                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0105),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0151 EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$01.WWGJP1(+1),                             RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WWGJ(+1),                               RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),LABEL=(,SUL)                 RAINCODE
//*  PURGE VALUE=(E,72,17,2),                                           RAINCODE
//*              (E,73,17,2),                                           RAINCODE
//*              (E,74,17,2)                                            RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0105),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//****************************************************************      01OF0762
//*---------------------------------------------------------------------DS000078
//*---------------------------------------------------------------------00139463
//*------ PURGE TUCKER ANTHONY 'FREEDOM RECORDS' FROM FILE WWGJ --------00139563
//*------ REMAINING GA COMMISSION JOURNAL RECORDS GO TO DGAPW$A0  ------018LOK91
//*                                                                     045MCF92
//* STEP PWDWG155 USES AN EXITDD WHICH EXECUTES A COBOL PROGRAM.        045MCF92
//* THE PGM NAME IS PNOWWWG8, THE SOURCE IS IN SYS2.COMM.SOURCLIB AND   045MCF92
//*                           THE LINK   IS IN SYS2.COMM.LINKLIB        045MCF92
//*---------------------------------------------------------------------045MCF92
//PWGW0155 EXEC PGM=PNOWWWG8,REGION=1024K,COND=(0,NE)                   CTS78281
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           CTS78281
//SYSPRINT DD  SYSOUT=*                                                 CTS78281
//COMMINF  DD  DSN=P11.PWGW0$01.WWGJ(+1),                               CTS78281
//             DISP=SHR,                                                CTS78281
//             LABEL=(,SUL)                                             CTS78281
//COMMOUTF DD  DSN=P10.PWGW0$01.WWG8.T,                                 PP055875
//             DISP=(,CATLG,DELETE),                                    CTS78281
//             LABEL=(,SUL),                                            CTS78281
//             SPACE=(TRK,(2400,800),RLSE),                             CTS78281
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               CTS78281
//SYSOUT   DD  SYSOUT=*                                                 CTS78281
//SYSUDUMP DD  SYSOUT=D                                                 CTS78281
//*-------------------------------------------------------------------- CTS78281
//*                                                                     RAINCODE
//*PWGW0185 EXEC PGM=SCUP,PARM=SELECT,REGION=320K,COND=(0,NE)           RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$01.WWG0(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WWG0D(+1),DISP=(,CATLG,DELETE),        RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(150,20),RLSE),                   RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)              RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0185 EXEC PGM=SORT,REGION=320K,COND=(0,NE)                        RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.WWG0(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WWG0D(+1),DISP=(,CATLG,DELETE),         RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(150,20),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(150,20),RLSE),                    RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------AT049143
//*       CREATE COMMA DELIMITED FILE FROM FEED SENT TO S.T.E.P         AT049143
//*       *****************************************************         AT049143
//*---------------------------------------------------------------------AT049143
//PWGW0201 EXEC PGM=PNOWSTEP,REGION=4096K                               AT049143
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AT049143
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AT049143
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AT049143
//SYSPRINT DD  SYSOUT=*                                                 AT049143
//COMMFILE DD  DSN=P11.PWGW0$01.WWG0(+1),DISP=SHR,                      AT049143
//             LABEL=(,SUL)                                             AT049143
//REPOFIL  DD  DSN=P11.PWGW0$01.WWGR(+1),                               AT049143
//             DISP=(,CATLG,DELETE),                                    AT049143
//             UNIT=SYSDA,                                              AT049143
//             SPACE=(CYL,(20,10),RLSE),                                AT049143
//             DCB=(MODELDCB,DSORG=PS,LRECL=111,RECFM=FB)               AT049143
//SYSOUT   DD  SYSOUT=*                                                 AT049143
//*-------------------------------------------------------------------- CTS78281
//PWGW0190 EXEC PGM=PNOWXCPT,REGION=384K,COND=(0,NE)                    CTS78281
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           CTS78281
//SYSPRINT DD  SYSOUT=*                                                 CTS78281
//INFILE   DD  DSN=P11.PWGW0$01.WWGJ(+1),                               CTS78281
//             DISP=SHR,                                                CTS78281
//             LABEL=(,SUL)                                             CTS78281
//OUTFILE  DD  DSN=P11.PWGW0$01.WWGJCE(+1),                             CTS78281
//             LABEL=(,SUL),                                            CTS78281
//             DISP=(,CATLG,DELETE),                                    CTS78281
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(80,40),RLSE),                                CTS78281
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               CTS78281
//SYSOUT   DD  SYSOUT=*                                                 CTS78281
//SYSUDUMP DD  SYSOUT=D                                                 CTS78281
//*-------------------------------------------------------------------- CTS78281
//*                                                                     CTS64939
//*---------------------------------------------------------------------00440075
//*---------------------------------------------------------------------00440075
//*       CREATE GA COMMISSIONS EXCEPTION REPORT                        00450075
//*---------------------------------------------------------------------00460075
//*                                                                     00470075
//PWGW0191 EXEC PGM=PNOWGW02,REGION=4096K,COND=(0,NE),                  025MCF91
//         PARM=&SORT1                                                  00490075
//*                                                                     00500075
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00510075
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00510075
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00520075
//*                                                                     00530075
//*                                                                     01OF0777
//SYSOUT   DD  SYSOUT=*                                                 00540075
//SYSUDUMP DD  SYSOUT=D                                                 00550075
//*                                                                     00560075
//*SORTWK01 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
//*SORTWK02 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
//*SORTWK03 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
//*SORTWK04 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
//*SORTWK05 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
//*SORTWK06 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
//*SORTWK07 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
//*SORTWK08 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
//*SORTWK09 DD  UNIT=DISK,SPACE=(TRK,(100,50),RLSE)                             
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
//*                                                                     01040048
//*------ WEEKLY COMMISSION JOURNAL (REFLECTS TUCKER ANTHONY CHANGE) ---00570075
//COMMRECD DD  DSN=P11.PWGW0$01.WWGJCE(+1),DISP=OLD,                    00580075
//             LABEL=(,SUL)                                             00590075
//*                                                                     00600075
//ERRCOMRD DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR,                         00610075
//             LABEL=(,SUL)                                             00620075
//         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR,                          00650075
//             LABEL=(,SUL)                                             00660075
//*                                                                     00690075
//*-------WILL BE GTP'D FOR JOURNAL LIST -------------------------------00700075
//JOURNAL  DD  DSN=P11.PWGW0$01.WWG9CE(+1),DISP=(,CATLG,DELETE),        00720075
//*             UNIT=PROD1,LABEL=(,SUL),SPACE=(TRK,(50,20),RLSE),       RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),SPACE=(TRK,(50,20),RLSE),        RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               025MCF91
//*                                                                     00730186
//RIDSJNL  DD  DUMMY,                                                   00731087
//             DCB=(MODELDCB,LRECL=156,BLKSIZE=27924,RECFM=FB)          00733086
//*                                                                     00734086
//DEDICATE DD  DUMMY,                                                   182DLF90
//             DCB=(MODELDCB,LRECL=150,BLKSIZE=27901,RECFM=FB)          182DLF90
//*                                                                     00740075
//*------ WILL BE GTP'D FOR VLI ERR LIST.                               00750075
//ERRVLI   DD  DUMMY,                                                   00760075
//             DCB=(MODELDCB,LRECL=150,BLKSIZE=27901,RECFM=FB)          00780075
//*                                                                     00790075
//*----- TEMPORARY GAAP FILE TO BE SORTED IN SORTSTEP ------------------00800075
//GAPFILE  DD  DUMMY,                                                   00810075
//             DCB=(RECFM=FB,LRECL=62,BLKSIZE=27962)                    169MCF90
//*                                                                     00850075
//*----- GAAP ERROR LISTING TO BE GTP'D --------------------------------00860075
//ERRGAP   DD  DUMMY,                                                   00870075
//             DCB=(RECFM=FB,LRECL=62,BLKSIZE=27962)                    169MCF90
//*                                                                     00910075
//*----- GAAP COMMISSION RECORDS IN ERROR ------------------------------00920075
//ERRCOMM  DD  DUMMY,                                                   00930075
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,BLKSIZE=27839)          00960075
//*                                                                     00970075
//JRNLCMD  DD  DUMMY,                                                   187LOK90
//             DCB=(MODELDCB,DSORG=PS,LRECL=176,RECFM=FB)               025MCF91
//*                                                                     00146161
//********************************************************************  BED96924
//* THE FOLLOWING STEPS PRODUCE A WEEKLY LEVELIZED COMMISSION FILE.  *  BED96924
//********************************************************************  BED96924
//********************************************************************  BED96924
//** PWGW0200 READS WD01 AND WWG1, SELECTS LV RECORDS THAT DO NOT    *  BED96924
//** REQUIRE LV RATES, AND WRITES THEM TO A TEMPORARY FILE. THESE    *  BED96924
//** RECORDS WILL NOT BE PICKED UP IN THE EARLIER CTBATCH = 1234     *  BED96924
//** SELECTION, BUT WE STILL WANT TO REPORT ON THEM SO WE SELECT     *  BED96924
//** THEM HERE.                                                      *  BED96924
//********************************************************************  BED96924
//*PWGW0200 EXEC PGM=EZTPA00,REGION=640K                                PM203669
//*PWGW0200 EXEC PGM=EZTPA00                                            RAINCODE
//PWGW0200 EXEC PGM=SORT                                                RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                      RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//*                                                                     BED96924
//*INFILE   DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,                         RAINCODE
//*STEPLIB  DD  DSN=SYS1.LINKLIB,DISP=SHR                               00210015
//*          DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                         00077461
//*          DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                       00077461
//SORTIN   DD  DSN=P11.PWMD0$01.WD01,DISP=SHR,                          RAINCODE
//             LABEL=(,SUL)                                             BED96924
//         DD  DSN=P12.PWMD0$01.MFCCOMM,DISP=SHR,                       MJ040193
//             LABEL=(,SUL)                                             MJ040193
//         DD  DSN=P11.PWGW0$01.WWG1(+1),DISP=SHR,                      BED96924
//             LABEL=(,SUL)                                             BED96924
//*                                                                     BED96924
//*OUTFILE  DD  DSN=P10.PWGW0$01.WWLH.T,                                RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WWLH.T,                                 RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              97MFM845
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       BED96924
//             LABEL=(,SUL)                                             BED96924
//*                                                                     BED96924
//SYSPRINT DD  SYSOUT=*                                                 BED96924
//*SYSSNAP  DD  SYSOUT=D                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 BED96924
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*                                                                     BED96924
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PNOWLVH),DISP=SHR                    BED96924
//*SYSIN DD *
//*SORT FIELDS=COPY                                                             
//* OMIT COND=(121,2,CH,NE,C'LV',AND,                                           
//*((209,1,PD,EQ,9,AND,279,2,PD,LT,025),OR,                                     
//*(209,1,PD,EQ,2,AND,326,6,CH,EQ,C' ',AND,227,8,CH,LT,C'19970929'),OR,        
//*((209,1,PD,EQ,4,OR,209,1,PD,EQ,5),AND,                                      
//*(326,6,CH,NE,C' ',AND,227,8,CH,LT,C'19970929',AND,279,2,PD,NE,05)),         
//*   OR,(408,3,PD,EQ,511),OR,                                                  
//*(408,3,PD,EQ,099)))                                                          
//*                                                                     BED96924
//********************************************************************  BED96924
//** PWGW0210 SCUPS ALL LV RECORDS INTO ONE FILE                     *  BED96924
//********************************************************************  BED96924
//*PWGW0210 EXEC PGM=SCUP,REGION=512K,PARM=SELECT                       RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WWLV.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P10.PWGW0$01.WWLH.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.WWLV(+1),DISP=(,CATLG,DELETE),         RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(600,300),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0210 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WWLV.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P10.PWGW0$01.WWLH.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WWLV(+1),DISP=(,CATLG,DELETE),          RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(600,300),RLSE),                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(600,300),RLSE),                   RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************  BED96924
//** SELECT 511 TRANSACTIONS                                         *  BED96924
//********************************************************************  BED96924
//*PWGW0220 EXEC PGM=SYNCSORT,REGION=2048K                              BED96924
//PWGW0220 EXEC PGM=SORT,REGION=2048K                                   RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.WWLV(+1),DISP=SHR,                      BED96924
//             LABEL=(,SUL)                                             BED96924
//SORTOUT  DD  DSN=P10.PWGW0$01.WW511.T,                                BED96924
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              97MFM845
//             DCB=(RECFM=FB,LRECL=679),                                BED96924
//             LABEL=(,SUL)                                             BED96924
//SYSOUT   DD  SYSOUT=*                                                 BED96924
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0108),DISP=SHR                  BED96924
//* SORT FIELDS=COPY                                                    BED96924
//* INCLUDE  COND=(377,3,PD,EQ,511)                                     BED96924
//*                                                                     BED96924
//********************************************************************  BED96924
//** CREATE REPORT FOR 511 TRANSACTIONS                              *  BED96924
//********************************************************************  BED96924
//*PWGW0230 EXEC PGM=EZTPA00,REGION=640K                                PM203669
//*PWGW0230 EXEC PGM=EZTPA00                                            RAINCODE
//PWGW0230 EXEC PGM=PNOWLV51                                            RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                      RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//*                                                                     BED96924
//INFILE   DD  DSN=P10.PWGW0$01.WW511.T,DISP=SHR,                       BED96924
//             LABEL=(,SUL)                                             BED96924
//*                                                                     BED96924
//OUT511   DD  DSN=P11.PWGW0$01.WW511R(+1),DISP=(,CATLG,DELETE),        BED96924
//*             UNIT=PRINT,SPACE=(TRK,(060,030),RLSE),                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(060,030),RLSE),                   RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=150)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=151)               RAINCODE
//BADDATA  DD  DSN=P11.PWGW0$01.WW511E(+1),DISP=(,CATLG,DELETE),        BED96924
//*             UNIT=PRINT,SPACE=(TRK,(020,020),RLSE),                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(020,020),RLSE),                   RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=132)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=151)               RAINCODE
//*                                                                     BED96924
//SYSPRINT DD  SYSOUT=*                                                 BED96924
//*SYSSNAP  DD  SYSOUT=D                                                BED96924
//SYSOUT   DD  SYSOUT=*                                                 BED96924
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*                                                                     BED96924
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PNOWLV51),DISP=SHR                  BED96924
//*                                                                     BED96924
//********************************************************************  GP961095
//** CREATE TRANSACTION 511 FORM                                     *  GP961095
//** ONE TRANSACTION PER PAGE IS PRINTED FOR THE DATA ENTRY GROUP    *  GP961095
//********************************************************************  GP961095
//*PWGW0235 EXEC PGM=EZTPA00,REGION=640K                                PM203669
//*PWGW0235 EXEC PGM=EZTPA00                                            RAINCODE
//PWGW0235 EXEC PGM=PNOWLV5F                                            RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                      RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//*                                                                     GP961095
//INFILE   DD  DSN=P10.PWGW0$01.WW511.T,DISP=SHR,                       GP961095
//             LABEL=(,SUL)                                             GP961095
//*                                                                     GP961095
//OUT511F  DD  DSN=P11.PWGW0$01.WW511F(+1),DISP=(,CATLG,DELETE),        GP961095
//*             UNIT=PRINT,SPACE=(TRK,(060,030),RLSE),                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(060,030),RLSE),                   RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=132)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=151)               RAINCODE
//*                                                                     GP961095
//SYSPRINT DD  SYSOUT=*                                                 GP961095
//*SYSSNAP  DD  SYSOUT=D                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 GP961095
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*                                                                     GP961095
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PNOWLV5F),DISP=SHR                  RAINCODE
//*                                                                     GP961095
//********************************************************************  BED96924
//** SELECT RECORDS WHICH WILL BE EXCLUDED FROM FINAL FILE (WWCO).   *  BED96924
//** THEY ARE SELECTED HERE FOR REPORTING PURPOSES.                  *  BED96924
//********************************************************************  BED96924
//*PWGW0240 EXEC PGM=SYNCSORT,REGION=2048K                              BED96924
//PWGW0240 EXEC PGM=SORT,REGION=2048K                                   RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.WWLV(+1),DISP=SHR,                      BED96924
//             LABEL=(,SUL)                                             BED96924
//SORTOUT  DD  DSN=P11.PWGW0$01.WWLVU(+1),                              BED96924
//*             DISP=(,CATLG,DELETE),UNIT=PROD1,                        RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                              97MFM845
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),              BED96924
//             LABEL=(,SUL)                                             BED96924
//SYSOUT   DD  SYSOUT=*                                                 BED96924
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0109),DISP=SHR                  BED96924
//* SORT FIELDS=COPY                                                    BED96924
//* INCLUDE COND=((010,1,ZD,EQ,6),OR,                                   BED96924
//*         (117,2,CH,NE,C'LV'),OR,                                     BED96924
//*         (459,4,PD,EQ,999999,AND,400,2,PD,EQ,99),OR,                 BED96924
//*         (377,3,PD,EQ,511),OR,                                       BED96924
//*         (017,2,PD,GT,00),OR,                                        BED96924
//*         (361,2,PD,GT,00))                                           BED96924
//*                                                                     BED96924
//********************************************************************  BED96924
//** PWGW0250 CREATES REPORT FOR COMMISSION RECS SELECTED IN PREVIOUS * BED96924
//** STEP. THESE RECORDS WILL BE EXCLUDED FROM WWCO FILE CREATED IN  *  BED96924
//** THE NEXT STEP.                                                  *  BED96924
//********************************************************************  BED96924
//*PWGW0250 EXEC PGM=EZTPA00,REGION=640K                                PM203669
//*PWGW0250 EXEC PGM=EZTPA00                                            RAINCODE
//PWGW0250 EXEC PGM=PNOWLVU                                             RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                      RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//*                                                                     BED96924
//INFILE   DD  DSN=P11.PWGW0$01.WWLVU(+1),DISP=SHR,                     BED96924
//             LABEL=(,SUL)                                             BED96924
//OUTPURG  DD  DSN=P11.PWGW0$01.WWLVUR(+1),DISP=(,CATLG,DELETE),        BED96924
//*             UNIT=PRINT,SPACE=(TRK,(060,030),RLSE),                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(060,030),RLSE),                   RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=132)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=151)               RAINCODE
//BADDATA  DD  DSN=P11.PWGW0$01.WWLVE(+1),DISP=(,CATLG,DELETE),         BED96924
//*             UNIT=PRINT,SPACE=(TRK,(020,020),RLSE),                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(020,020),RLSE),                   RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=132)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=151)               RAINCODE
//*                                                                     BED96924
//SYSPRINT DD  SYSOUT=*                                                 BED96924
//*SYSSNAP  DD  SYSOUT=D                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 BED96924
//*SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                     RAINCODE
//*SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                     RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*                                                                     BED96924
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PNOWLVU),DISP=SHR                   RAINCODE
//*                                                                     BED96924
//*******************************************************************   PP068754
//* THIS STEP POPULATES CAMUTREG FIELD IN THE LV JOURNAL                PP068754
//*******************************************************************   PP068754
//PWGW0255 EXEC PGM=PNOWLV01,REGION=4M                                  PP068754
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PP068754
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP068754
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PP068754
//*                                                                     PP068754
//*GAL FILE                                                             PP068754
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   PP068754
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             RAINCODE
//*                                                                     PP068754
//*GARB FILE                                                            PP068754
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM122708
//*                                                                     PP068754
//COMMIN   DD  DSN=P11.PWGW0$01.WWLV(+1),DISP=SHR,                      PP068754
//             LABEL=(,SUL)                                             PP068754
//COMMOUT  DD  DSN=P10.PWGW0$01.WWGJP.T,                                PP068754
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              PP068754
//             DCB=(MODELDCB,RECFM=FB,LRECL=679),                       PP068754
//             LABEL=(,SUL)                                             PP068754
//SYSPRINT DD SYSOUT=*                                                  PP068754
//****************************************************************      BED96924
//* CREATE A FILE OF ALL LV COMMISSION RECORDS TO PASS TO        *      BED96924
//* CAROL ORDWAY.                                                *      BED96924
//****************************************************************      BED96924
//*                                                                     BED96924
//*PWGW0260 EXEC PGM=SYNCSORT,REGION=2048K                              BED96924
//PWGW0260 EXEC PGM=SORT,REGION=2048K                                   RAINCODE
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                BED96924
//SORTIN   DD  DSN=P10.PWGW0$01.WWGJP.T,DISP=SHR,                       PP068754
//             LABEL=(,SUL)                                             BED96924
//SORTOUT  DD  DSN=P11.PWGW0$01.WWCO.Y2K(+1),                           BED96924
//*             DISP=(,CATLG,DELETE),UNIT=PROD1,                        RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              97MFM845
//             DCB=(MODELDCB,RECFM=FB,LRECL=679),                       BED96924
//             LABEL=(,SUL)                                             BED96924
//SYSOUT   DD  SYSOUT=*                                                 BED96924
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0110),DISP=SHR                  BED96924
//* SORT FIELDS=COPY                                                    BED96924
//* OMIT COND=((010,1,ZD,EQ,6),OR,                                      BED96924
//*            (117,2,CH,NE,C'LV'),OR,                                  BED96924
//*            (459,4,PD,EQ,999999,AND,400,2,PD,EQ,99),OR,              BED96924
//*            (377,3,PD,EQ,511),OR,                                    BED96924
//*            (017,2,PD,GT,00),OR,                                     BED96924
//*            (361,2,PD,GT,00))                                        BED96924
//*                                                                     BED96924
//****************************************************************      BED96924
//* PRINT COMMISSION RECORDS THAT WILL GO TO CAROL ORDWAY        *      BED96924
//****************************************************************      BED96924
//PWGW0270 EXEC PGM=PNOWCPRT,REGION=4M                                  BED96924
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           BED96924
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           BED96924
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         BED96924
//SYSOUT   DD  SYSOUT=*                                                 BED96924
//SYSPRINT DD  SYSOUT=*                                                 BED96924
//SYSUDUMP DD  SYSOUT=*                                                 BED96924
//COMMFILE DD  DSN=P11.PWGW0$01.WWCO.Y2K(+1),DISP=SHR,                  BED96924
//             LABEL=(,SUL)                                             BED96924
//COMMDISP DD  DSN=P11.PWGW0$01.WWCOP(+1),DISP=(,CATLG,DELETE),         BED96924
//*             SPACE=(TRK,(500,100),RLSE),UNIT=PRINT,                  RAINCODE
//             SPACE=(TRK,(500,100),RLSE),UNIT=SYSDA,                   RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=201,DSORG=PS)               BED96924
//*                                                                     BED96924
//****************************************************************      99RB0642
//* CREATE WEEKLY RECONCILIATION REPORT                          *      99RB0642
//****************************************************************      99RB0642
//*PWGW0285 EXEC PGM=EZTPA00,REGION=640K                                PM203669
//*PWGW0285 EXEC PGM=EZTPA00                                            PM203669
//PWGW0285 EXEC PGM=PNOWLVRC                                            RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                      RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//*                                                                     99RB0642
//COMREC   DD  DSN=P11.PWGW0$01.WWCO.Y2K(+1),DISP=SHR,                  99RB0642
//             LABEL=(,SUL)                                             99RB0642
//SORTFL   DD  DSN=&&SORTFL,DISP=(NEW,PASS,DELETE),                     RAINCODE
//             SPACE=(TRK,(200,030),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//WORKIN   DD  DSN=&&WORKIN,DISP=(NEW,PASS,DELETE),                     RAINCODE
//             SPACE=(TRK,(200,030),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//*                                                                     99RB0642
//COMRPT   DD  DSN=P11.PWGW0$01.WWRC(+1),                               99RB0642
//             DISP=(,CATLG,DELETE),                                    99RB0642
//*             UNIT=PRINT,SPACE=(TRK,(200,030),RLSE),                  RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(200,030),RLSE),                   RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=132)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=151)               RAINCODE
//*                                                                     99RB0642
//SYSPRINT DD  SYSOUT=*                                                 99RB0642
//*SYSSNAP  DD  SYSOUT=D                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 99RB0642
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*                                                                     99RB0642
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PNOWLVRC),DISP=SHR                  RAINCODE
//*                                                                     99RB0642
//****************************************************************      BED96924
//* PRINT TRANSACTION 511 COMMISSION RECORDS                     *      BED96924
//****************************************************************      BED96924
//PWGW0290 EXEC PGM=PNOWCPRT,REGION=4M                                  BED96924
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           BED96924
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           BED96924
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         BED96924
//SYSOUT   DD  SYSOUT=*                                                 BED96924
//SYSPRINT DD  SYSOUT=*                                                 BED96924
//SYSUDUMP DD  SYSOUT=*                                                 BED96924
//COMMFILE DD  DSN=P10.PWGW0$01.WW511.T,DISP=SHR,                       BED96924
//             LABEL=(,SUL)                                             BED96924
//COMMDISP DD  DSN=P11.PWGW0$01.WW511P(+1),DISP=(,CATLG,DELETE),        BED96924
//*             SPACE=(TRK,(50,50),RLSE),UNIT=PRINT,                    RAINCODE
//             SPACE=(TRK,(50,50),RLSE),UNIT=SYSDA,                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=201,DSORG=PS)               BED96924
//*                                                                     BED96924
//****************************************************************      BED96924
//* PRINT THE 511 TRANSACTION REPORT AND ERROR LIST              *      BED96924
//****************************************************************      BED96924
//*                                                                     BED96924
//*PWGW0320 EXEC PGM=JESSCUP,REGION=512K                                PM245585
//*SYSPRINT DD  SYSOUT=*                                                PM245585
//*INPUT    DD  DSN=P11.PWGW0$01.WW511E(+1),DISP=SHR                    PM245585
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=001,FCB=RPX1,CHARS=(P15)        PM245585
//*GTPLIB   DD  DSN=JH.GTPLIB(WW511E),DISP=SHR                          PM245585
//*                                                                     PM245585
//*PWGW0340 EXEC PGM=JESSCUP,REGION=512K                                PM245585
//*SYSPRINT DD  SYSOUT=*                                                PM245585
//*INPUT    DD  DSN=P11.PWGW0$01.WWLVE(+1),DISP=SHR                     PM245585
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=001,FCB=RPX1,CHARS=(P15)        PM245585
//*GTPLIB   DD  DSN=JH.GTPLIB(WWLVE),DISP=SHR                           PM245585
//*                                                                     PM245585
//**************************************************************                
//* THE FOLLOWING IS THE UNEXPANSION BRIDGE STEP FOR           *                
//* P11.PWGW0$01.WWCO.Y2K(+1) WHICH IS CREATED IN THIS PROC.   *                
//* P11.PWGW0$01.WWCO(+1) IS THE ORIGINAL UNEXPANDED VERSION.  *                
//**************************************************************                
//BRDGWWCO EXEC PGM=UXPDWWCO,REGION=4M                                          
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//INFILE   DD  DSN=P11.PWGW0$01.WWCO.Y2K(+1),                                   
//             DISP=SHR                                                         
//OUTFILE  DD  DSN=P11.PWGW0$01.WWCO(+1),                                       
//*             DISP=(,CATLG,DELETE),UNIT=PROD1,                        RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(30,15),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,LRECL=634),                               
//             LABEL=(,SUL)                                                     
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                     BED96924
//****************************************************************      SM990591
//* CREATE EMPTY TEMP FILE WITH THE SAME LABLE AS WEEKLY COMM.   *      SM990591
//* JOURNAL FOR THE FOLLOWING STEP.                              *      SM990591
//****************************************************************      SM990591
//*PWGW0368  EXEC PGM=SCUP,REGION=512K                                  RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$01.WWGJ(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WWGJD.T,       *** EMPTY TEMP FILE     RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//*             SPACE=(TRK,(1,1),RLSE),                                 RAINCODE
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                        
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0130),DISP=SHR                 SM990591
//*                                                                     SM990591
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0368  EXEC PGM=SORT,REGION=512K                                   RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.WWGJ(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WWGJD.T,       *** EMPTY TEMP FILE      RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(1,1),RLSE),                                  RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*   SELECT VALUE=(E,'DUMMY ',320,6)                                   RAINCDOE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0130),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//****************************************************************      SM990591
//* SELECT RECORDS TO REPORT ON LEVELIZED JOUNAL REPORT          *      SM990591
//* SPLIT UP SELECT, BECAUSE SCUP SELECT ONLY PERMIT 3 FIELD TO  *      SM990591
//* BE SELECTED AT ONE TIME.                                     *      SM990591
//****************************************************************      SM990591
//*PWGW0370 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WWGJD.T,DISP=SHR,  *** EMPTY TEMP FILE RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P11.PWGW0$01.WWLV(+1),DISP=SHR, *** LEVELIZED RECS  RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WWLVD.T,                               RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(600,300),RLSE),                   RAINCODE
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0116),DISP=SHR                 SM990591
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0370 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WWGJD.T,DISP=SHR,  *** EMPTY TEMP FILE  RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P11.PWGW0$01.WWLV(+1),DISP=SHR, *** LEVELIZED RECS   RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WWLVD.T,                                RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(600,300),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(600,300),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(NE,:F6:,10,1,E,'LV',121,2,NE,:005C:,17,2)            RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0116),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE 
//****************************************************************      SM990591
//* SELECT RECORDS TO REPORT ON LEVELIZED JOUNAL REPORT.         *      SM990591
//* SPLIT UP SELECT, BECAUSE SCUP SELECT ONLY PERMIT 3 FIELD TO  *      SM990591
//* BE SELECTED AT ONE TIME.                                     *      SM990591
//****************************************************************      SM990591
//*PWGW0371 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WWLVD.T,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WWDLC.T,                               RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//*             SPACE=(TRK,(600,300),RLSE),                             RAINCODE
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0117),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0371 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WWLVD.T,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT   DD  DSN=P10.PWGW0$01.WWDLC.T,                               RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0117),DISP=SHR                  RAINCODE
//*  SELECT VALUE=(NE,:0999999C:,498,4,NE,:099C:,435,2)                 RAINCODE
//*                                                                     RAINCODE
//****************************************************************      RAINCODE
//* SELECT ONLY CBATCH = 1234 RECORDS FROM ERROR FILES          **      RAINCODE
//****************************************************************      RAINCODE
//*PWGW0373 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR,        *PNO FILES      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR,         *VLI FILES      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.WWDLE.T,                               RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//*             DCB=(DSORG=PS,LRECL=175,RECFM=FB),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0115),DISP=SHR                 RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0373 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR,        *PNO FILES       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR,         *VLI FILES       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WWDLE.T,                                RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,LRECL=175,RECFM=FB),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(E,1234,56,3)                                         RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0115),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//****************************************************************      SM990591
//* CRETATE LEVELIZED JOURNAL REPORT.                            *      SM990591
//****************************************************************      SM990591
//PWGW0375 EXEC PGM=PNOWGW02,REGION=4096K,COND=(0,NE),                  SM990591
//         PARM=&SORT1                                                  SM990591
//*                                                                     SM990591
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SM990591
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SM990591
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SM990591
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                SM990591
//*                                                                     SM990591
//*                                                                     01OF0777
//SYSOUT   DD  SYSOUT=*                                                 SM990591
//SYSUDUMP DD  SYSOUT=D                                                 SM990591
//*                                                                     SM990591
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
//*                                                                     SM990591
//*------ WEEKLY COMMISSION JOURNAL (LV RECORDS)------------------------SM990591
//COMMRECD DD  DSN=P10.PWGW0$01.WWDLC.T,DISP=SHR,                       SM990591
//             LABEL=(,SUL)                                             SM990591
//*                                                                     SM990591
//ERRCOMRD DD  DSN=P10.PWGW0$01.WWDLE.T,DISP=SHR,                       SM990591
//             LABEL=(,SUL)                                             SM990591
//*-------DEDICATED AGENCY FILE-----------------------------------------SM990591
//DEDICATE DD  DUMMY                                                    SM990591
//*-------WILL BE GTP'D FOR JOURNAL LIST -------------------------------SM990591
//JOURNAL  DD  DSN=P11.PWGW0$01.WWDLJ(+1),DISP=(,CATLG,DELETE),         SM990591
//*             UNIT=PROD1,LABEL=(,SUL),                                RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),                                 RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                              SM990591
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               SM990591
//*-------GA JOURNAL FILE FOR RIDS -------------------------------------SM990591
//RIDSJNL  DD  DUMMY                                                    SM990591
//*------ WILL BE GTP'D FOR VLI ERR LIST.                               SM990591
//ERRVLI   DD  DUMMY                                                    SM990591
//*----- TEMPORARY GAAP FILE TO BE SORTED IN SORTSTEP ------------------SM990591
//GAPFILE  DD  DUMMY                                                    SM990591
//*----- GAAP ERROR LISTING TO BE GTP'D --------------------------------SM990591
//ERRGAP   DD  DUMMY                                                    SM990591
//*----- GAAP COMMISSION RECORDS IN ERROR ------------------------------SM990591
//ERRCOMM  DD  DUMMY                                                    SM990591
//JRNLCMD  DD  DUMMY,                                                   187LOK90
//             DCB=(MODELDCB,DSORG=PS,LRECL=176,RECFM=FB)               025MCF91
//**********************************************************************PP055875
//* NEW STEP PWGW0300 REMOVES THE LV RECORDS THAT DO NOT REQUIRE LV    *PP055875
//* RATES. THESE RECORDS ARE ALREADY IN THE FILE P12.PWGW0$01.WWGJP1   *PP055875
//**********************************************************************PP055875
//*PWGW0300 EXEC PGM=EZTPA00,REGION=640K                                PM203669
//*PWGW0300 EXEC PGM=EZTPA00                                            RAINCODE
//PWGW0300 EXEC PGM=SORT                                                RAINCODE
//*STEPLIB  DD  DSN=SYS1.LINKLIB,DISP=SHR                               RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                      RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//*                                                                     PP055875
//*INFILE   DD  DSN=P10.PWGW0$01.WWDLC.T,DISP=SHR,                      RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WWDLC.T,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             PP055875
//*                                                                     PP055875
//*OUTFILE  DD  DSN=P10.PWGW0$01.WWDLD.T,                               RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.WWDLD.T,                                RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              PP055875
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       PP055875
//             LABEL=(,SUL)                                             PP055875
//*                                                                     PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//*SYSSNAP  DD  SYSOUT=D                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*                                                                     PP055875
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PNOWLVH1),DISP=SHR                   PP055875
//*SYSIN DD *                                                                   
//* SORT FIELDS=COPY                                                            
//*OMIT COND=(121,2,CH,NE,C'LV',AND,                                            
//*((209,1,PD,EQ,9,AND,279,2,PD,LT,025),OR,                                     
//* (209,1,PD,EQ,2,AND,326,6,CH,EQ,C' ',AND,227,8,CH,LT,C'19970929'),OR,        
//* ((209,1,PD,EQ,4,OR,209,1,PD,EQ,5),AND,                                      
//* (326,6,CH,NE,C' ',AND,227,8,CH,LT,C'19970929',AND,279,2,PD,NE,05)),         
//*  OR,(408,3,PD,EQ,511),OR,                                                   
//* (408,3,PD,EQ,099)))                                                         
//*                                                                             
//**********************************************************************PP055875
//* NEW STEP PWGW0310 POPULATE CAMUTREG FIELD IN LV COMM REC FILE      *PP055875
//**********************************************************************PP055875
//PWGW0310 EXEC PGM=PNOWLV01,REGION=4M                                  PP055875
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PP055875
//*                                                                     PP055875
//*GAL FILE                                                             PP055875
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   PP055875
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             RAINCODE
//*                                                                     PP055875
//*GARB FILE                                                            PP055875
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM122708
//*                                                                     PP055875
//COMMIN   DD  DSN=P10.PWGW0$01.WWDLD.T,DISP=SHR,                       PP055875
//             LABEL=(,SUL)                                             PP055875
//COMMOUT  DD  DSN=P10.PWGW0$01.WWDLF.T,                                PP055875
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              PP055875
//             DCB=(MODELDCB,RECFM=FB,LRECL=679),                       PP055875
//             LABEL=(,SUL)                                             PP055875
//SYSPRINT DD SYSOUT=*                                                  PP055875
//*                                                                     050LOK92
//*---------------------------------------------------------------------00141964
//*------ COMBINE GA WEEKLY JOURNAL AND ERRORS AND CREATE ERROR REPORTS-00142064
//*---------------------------------------------------------------------00142164
//*******************************************************************   00142364
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD          00142464
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM              00142564
//*   IN THE FORMAT                                                     00142664
//*          SORT1=XXYYYYYYYY                                           00142764
//*   XX         NUMBER OF SORTWORKS                                    00142864
//*   YYYYYYYY   ESTIMATED FILE SIZE                                    00142964
//*   DEFAULTS  SORTWORKS 30 FILE-SIZE 00200000                         00143164
//*******************************************************************   00143264
//*                                                                     00143364
//*REG JOURNAL CREATION STEP PWGW0165 AND SUBSEQUENT STEPS MOVED HERE   PP055875
//*TO TAKE IN THE LV COMM RECS                                          PP055875
//*                                                                     PP055875
//PWGW0165 EXEC PGM=PNOWGW02,REGION=4096K,COND=(0,NE),                  PP055875
//         PARM=&SORT1                                                  PP055875
//*                                                                     PP055875
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PP055875
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                PP055875
//*                                                                     PP055875
//*                                                                     PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SYSUDUMP DD  SYSOUT=D                                                 PP055875
//*                                                                     PP055875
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
//*                                                                     PP055875
//*------ WEEKLY COMMISSION JOURNAL (REFLECTS TUCKER ANTHONY CHANGE) ---PP055875
//COMMRECD DD  DSN=P12.PWGW0$01.WWGJP1(+1),DISP=OLD,                    PP055875
//             LABEL=(,SUL)                                             PP055875
//         DD  DSN=P10.PWGW0$01.WWDLF.T,DISP=SHR,          LV COMM RECS PP055875
//             LABEL=(,SUL)                                             PP055875
//*                                                                     PP055875
//ERRCOMRD DD  DSN=P11.PWMD0$01.WD06D,DISP=SHR,                         PP055875
//             LABEL=(,SUL)                                             PP055875
//         DD  DSN=P12.PWMD0$01.ER06D,DISP=SHR,                         PP055875
//             LABEL=(,SUL)                                             PP055875
//         DD  DSN=VL1.XXXXXXXX.VCO6,DISP=SHR,                          PP055875
//             LABEL=(,SUL)                                             PP055875
//*-------DEDICATED AGENCY FILE-----------------------------------------PP055875
//DEDICATE DD  DSN=P11.PWGW0$01.WDED(+1),DISP=(,CATLG,DELETE),          PP055875
//*             UNIT=PROD1,LABEL=(,SUL),                                RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),                                 RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                              PP055875
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               PP055875
//*                                                                     PP055875
//*                                                                     PP055875
//*-------WILL BE GTP'D FOR JOURNAL LIST -------------------------------PP055875
//JOURNAL  DD  DSN=P11.PWGW0$01.WWGA(+1),DISP=(,CATLG,DELETE),          PP055875
//*             UNIT=PROD1,LABEL=(,SUL),                                RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),                                 RAINCODE
//             SPACE=(TRK,(700,100),RLSE),                              PP055875
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               PP055875
//*                                                                     PP055875
//*-------GA JOURNAL FILE FOR RIDS -------------------------------------PP055875
//RIDSJNL  DD  DSN=P11.PWGW0$01.RIDS(+1),DISP=(,CATLG,DELETE),          PP055875
//             UNIT=TAPEA,LABEL=(,SUL),SPACE=(TRK,(600,300),RLSE),      PP055875
//             DCB=(MODELDCB,DSORG=PS,LRECL=156,RECFM=FB)               PP055875
//*                                                                     PP055875
//*------ WILL BE GTP'D FOR VLI ERR LIST.                               PP055875
//ERRVLI   DD  DSN=P10.PWGW0$01.WWGP9(+1),DISP=(,CATLG,DELETE),         PP055875
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               PP055875
//*                                                                     PP055875
//*----- TEMPORARY GAAP FILE TO BE SORTED IN SORTSTEP ------------------PP055875
//GAPFILE  DD  DSN=P10.T.PWGW0$01.WGGP.T,DISP=(,CATLG,DELETE),          PP055875
//             LABEL=(,SUL),                                            PP055875
//*             UNIT=DISK,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=62)                         PP055875
//*                                                                     PP055875
//*----- GAAP ERROR LISTING TO BE GTP'D --------------------------------PP055875
//ERRGAP   DD  DSN=P10.PWGW0$01.WGPR.T,DISP=(,CATLG,DELETE),            PP055875
//             LABEL=(,SUL),                                            PP055875
//*             UNIT=DISK,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=62)                         PP055875
//*                                                                     PP055875
//*----- GAAP COMMISSION RECORDS IN ERROR ------------------------------PP055875
//ERRCOMM  DD  DSN=P11.PWGW0$01.WGCOM(+1),DISP=(,CATLG,DELETE),         PP055875
//*             LABEL=(,SUL),UNIT=PROD1,                                RAINCODE
//             LABEL=(,SUL),UNIT=SYSDA,                                 RAINCODE
//             SPACE=(TRK,(800,40),RLSE),                               PP055875
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               PP055875
//*                                                                     PP055875
//*-------INPUT FOR FTP TO WHMM2489  -----------------------------------PP055875
//JRNLCMD  DD  DSN=P12.PWGW0$01.WWGA.COMMADEL(+1),DISP=(,CATLG,DELETE), PP055875
//*             UNIT=PROD1,LABEL=(,SUL),                                RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),                                 RAINCODE
//             SPACE=(TRK,(700,100),RLSE),                              PP055875
//             DCB=(MODELDCB,DSORG=PS,LRECL=176,RECFM=FB)               PP055875
//*                                                                     PP055875
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE P11.PWGW0$01.WWGA 
//*---------------------------------------------------------------------  
//EMTCHK01 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=P11.PWGW0$01.WWGA(+1),DISP=SHR                       RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK01),EVEN),PARM='U999'                 
//* 
//*---------------------------------------------------------------------PP055875
//* CREATE LTC MERRILL LYNCH FILE                                       PP055875
//*---------------------------------------------------------------------PP055875
//PWGW0170 EXEC PGM=SORT,REGION=640K,COND=(0,NE)                        PP055875
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SORTIN   DD  DSN=P11.PWGW0$01.WWGA(+1),                               PP055875
//             DISP=SHR                                                 PP055875
//SORTOUT  DD  DSN=P11.PWGW0$01.WMLTC,                                  PP055875
//             DISP=(,CATLG),                                           PP055875
//             SPACE=(TRK,(15,15),RLSE),                                PP055875
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             DCB=(MODELDCB,RECFM=FBA,LRECL=65,DSORG=PS)               PP055875
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0103),                          PP055875
//             DISP=SHR                                                 PP055875
//*                                                                     PP055875
//*---------------------------------------------------------------------PP055875
//* CREATE EDWARD D. JONES FILE                                         PP055875
//*---------------------------------------------------------------------PP055875
//PWGW0171 EXEC PGM=SORT,REGION=640K,COND=(0,NE)                        PP055875
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SORTIN   DD  DSN=P11.PWGW0$01.WWGA(+1),                               PP055875
//             DISP=SHR                                                 PP055875
//SORTOUT  DD  DSN=P11.PWGW0$01.WELTC,                                  PP055875
//             DISP=(,CATLG),                                           PP055875
//             SPACE=(TRK,(15,15),RLSE),                                PP055875
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             DCB=(MODELDCB,RECFM=FBA,LRECL=65,DSORG=PS)               PP055875
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0105),                          PP055875
//             DISP=SHR                                                 PP055875
//*---------------------------------------------------------------------PP055875
//* CREATE AMERICAN REPUBLIC FILE                                       PP055875
//*---------------------------------------------------------------------PP055875
//PWGW0172 EXEC PGM=SORT,REGION=640K,COND=(0,NE)                        PP055875
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SORTIN   DD  DSN=P11.PWGW0$01.WWGA(+1),                               PP055875
//             DISP=SHR                                                 PP055875
//SORTOUT  DD  DSN=P12.PWGW0$01.ARLTC.T,                                PP055875
//             DISP=(,CATLG),                                           PP055875
//             SPACE=(TRK,(15,15),RLSE),                                PP055875
//             DCB=(MODELDCB,RECFM=FBA,LRECL=65,DSORG=PS)               PP055875
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0113),                          PP055875
//             DISP=SHR                                                 PP055875
//*                                                                     PP055875
//*---------------------------------------------------------------------PP055875
//*  ADD TRAILER RECORD TO DATA EXTRACT CREATED FOR AMERICAN REPUBLIC   PP055875
//*---------------------------------------------------------------------PP055875
//STEPARIC EXEC PGM=PNOWARIC,REGION=4096K,COND=(0,NE),                  PP055875
//             PARM='&RMMDDYY'                                          PP055875
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP055875
//COMMIN   DD  DSN=P12.PWGW0$01.ARLTC.T,DISP=SHR                        PP055875
//COMMOUT  DD  DSN=P12.PWGW0$01.ARLTC(+1),                              PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             SPACE=(TRK,(9,1),RLSE),                                  PP055875
//             DCB=RECFM=FB                                             PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//SYSABOUT DD  SYSOUT=*                                                 PP055875
//SYSDBOUT DD  SYSOUT=*                                                 PP055875
//*                                                                     PP055875
//*---------------------------------------------------------------------PP055875
//*        PRINT GA VLI/HANCORE WEEKLY COMMISSION ERROR REPORT          PP055875
//*---------------------------------------------------------------------PP055875
//*                                                                     PP055875
//*PWGW0175 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                      PM245585
//*SYSPRINT DD  SYSOUT=*                                                PM245585
//*INPUT    DD  DSN=P10.PWGW0$01.WWGP9(+1),DISP=OLD,DCB=RECFM=FBA       PM245585
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=002,FCB=RPX1,CHARS=(P15)        PM245585
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGP9),DISP=SHR                           PM245585
//*                                                                     PP055875
//*RIDS JOURNAL CREATION STEP PWGW0165 AND SUBSEQUENT STEPS MOVED HERE  PP055875
//*TO TAKE IN THE LV COMM RECS                                          PP055875
//*                                                                     PP055875
//*---------------------------------------------------------------------PP055875
//*---------------------------------------------------------------------PP055875
//*  TAKE RIDS JOURNAL FILE AND CREATE A FILE TO BE USED FOR            PP055875
//*  TRANSACTION TOTALS REPORTS.                                        PP055875
//*---------------------------------------------------------------------PP055875
//*                                                                     PP055875
//PWGW0195 EXEC PGM=PNOWTFIL,REGION=4M,PARM='GA',COND=(0,NE)            PP055875
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PP055875
//SYSUDUMP DD  SYSOUT=*                                                 PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//RIDSJNL  DD  DSN=P11.PWGW0$01.RIDS(+1),                               PP055875
//             DISP=SHR                                                 PP055875
//TRANFILE DD  DSN=P10.PWGW0$01.WTFIL.T,                                PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             SPACE=(TRK,(79,10),RLSE),                                PP055875
//             DCB=(RECFM=FB,LRECL=9,DSORG=PS),                         PP055875
//*             UNIT=DISK                                               RAINCODE
//             UNIT=SYSDA                                               RAINCODE
//*                                                                     PP055875
//*---------------------------------------------------------------------PP055875
//*  SORT FILE FOR TRANSACTION TOTALS REPORTS (SORT BY LOB,             PP055875
//*  TRANSACTION NUMBER, NOPAY CODE, ERROR CODE).                       PP055875
//*---------------------------------------------------------------------PP055875
//*                                                                     PP055875
//PWGW0196 EXEC PGM=SORT,REGION=2432K,COND=(0,NE)                       PP055875
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                PP055875
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0104),DISP=SHR                  PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SORTIN   DD  DSN=P10.PWGW0$01.WTFIL.T,                                PP055875
//             DISP=(SHR,DELETE,DELETE)                                 PP055875
//SORTOUT  DD  DSN=P10.PWGW0$01.WTSOR.T,                                PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             SPACE=(TRK,(79,10),RLSE),                                PP055875
//             DCB=(RECFM=FB,LRECL=9,DSORG=PS),                         PP055875
//*             UNIT=DISK                                               RAINCODE
//             UNIT=SYSDA                                               RAINCODE
//*                                                                     PP055875
//*---------------------------------------------------------------------PP055875
//*  CREATE TWO TRANSACTION TOTALS REPORTS.  (JRNLDD FILE USED HERE     PP055875
//*  FOR ITS DATE LABEL ONLY).                                          PP055875
//*---------------------------------------------------------------------PP055875
//*                                                                     PP055875
//PWGW0197 EXEC PGM=PNOWTRT1,REGION=4M,PARM='GA',COND=(0,NE)            PP055875
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PP055875
//SYSUDUMP DD  SYSOUT=*                                                 PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//TRANFILE DD  DSN=P10.PWGW0$01.WTSOR.T,                                PP055875
//             DISP=(SHR,DELETE,DELETE)                                 PP055875
//DATE     DD  DSN=P11.PWGW0$01.WWGJ(+1),DISP=SHR,                      PP055875
//             LABEL=(,SUL)                                             PP055875
//REPORT   DD  DSN=P10.PWGW0$01.WTR1.T,                                 PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             SPACE=(TRK,(790,90),RLSE),                               PP055875
//             DCB=(RECFM=FB,LRECL=151,DSORG=PS),                       PP055875
//*             UNIT=SYSDA                                              RAINCODE
//             UNIT=SYSDA                                               RAINCODE
//SUMRPT   DD  DSN=P10.PWGW0$01.WTR2.T,                                 PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             SPACE=(TRK,(20,10),RLSE),                                PP055875
//             DCB=(RECFM=FB,LRECL=151,DSORG=PS),                       PP055875
//*             UNIT=SYSDA                                              RAINCODE
//             UNIT=SYSDA                                               RAINCODE
//*                                                                     PP055875
//*---------------------------------------------------------------------PP055875
//*  SCUP THE TRANSACTION TOTAL DETAIL REPORT AND THE TRANSACTION       PP055875
//*  TOTAL SUMMARY REPORT TOGETHER FOR PRINTING.                        PP055875
//*---------------------------------------------------------------------PP055875
//*                                                                     PP055875
//*PWGW0198 EXEC PGM=SCUP,REGION=512K,PARM='SELECT',COND=(0,NE)         RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WTR1.T,                                RAINCODE
//*             DISP=(SHR,DELETE,DELETE)                                RAINCODE
//*         DD  DSN=P10.PWGW0$01.WTR2.T,                                RAINCODE
//*             DISP=(SHR,DELETE,DELETE)                                RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.WTRPG(+1),                             RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(790,90),RLSE),                              RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=151,DSORG=PS),             RAINCODE
//*             UNIT=PRINT                                              RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0198 EXEC PGM=SORT,REGION=512K,COND=(0,NE)                        RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WTR1.T,                                 RAINCODE
//             DISP=(SHR,DELETE,DELETE)                                 RAINCODE
//         DD  DSN=P10.PWGW0$01.WTR2.T,                                 RAINCODE
//             DISP=(SHR,DELETE,DELETE)                                 RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WTRPG(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(790,90),RLSE),                               RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=151,DSORG=PS),              RAINCODE
//*            UNIT=PRINT                                               RAINCODE
//             UNIT=SYSDA                                               RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------AK018830
//* THIS STEP IS REQUIRE TO REMOVE THE TUCKER ANTHONY POLICIES          AK018830
//* (REPEATED THE SAME WHICH WAS DONE FOR WWG8.Y2K FILE WHICH WAS       AK018830
//*   SENT TO BCS BEFORE)                                               AK018830
//*---------------------------------------------------------------------AK018830
//*                                                                     PP055875
//*.BCS FILE CREATION STEP SCUPWSL3 AND SUBSEQUENT STEPS MOVED HERE     PP055875
//*TO TAKE IN THE LV COMM RECS                                          PP055875
//*                                                                     PP055875
//SCUPWSL3 EXEC PGM=PNOWWWG8,REGION=1024K,COND=(0,NE)                   PP055875
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//COMMINF   DD DSN=P10.PWGW0$01.WWGJD.T,            *** EMPTY TEMP FILE RA055875
//             DISP=SHR,                                                RA055875
//             LABEL=(,SUL)                                             RA055875
//          DD DSN=P10.PWGW0$01.WWDLF.T,                   LV COMM RECS RA055875
//             DISP=SHR,                                                PP055875
//             LABEL=(,SUL)                                             PP055875
//          DD DSN=P12.PWGW0$01.WWGJP2(+1),                             PP055875
//             DISP=SHR,                                                PP055875
//             LABEL=(,SUL)                                             PP055875
//COMMOUTF DD  DSN=P12.PWGW0$01.WWG8.BCS(+1),                           PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             LABEL=(,SUL),                                            PP055875
//             SPACE=(TRK,(2400,800),RLSE),                             PP055875
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SYSUDUMP DD  SYSOUT=D                                                 PP055875
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE P12.PWGW0$01.WWG8.BCS 
//*---------------------------------------------------------------------  
//EMTCHK02 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=P12.PWGW0$01.WWG8.BCS(+1),DISP=SHR                       RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN2 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN2  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK02),EVEN),PARM='U999'                 
//*                                                                     
//*---------------------------------------------------------------------PP055875
//* CREATES SORTED COMMISSION FILE FOR AGENFIES REQUESTED BY JHFN       PP055875
//* ***********************************************************         PP055875
//*---------------------------------------------------------------------PP055875
//PWGW0202 EXEC PGM=SORT,REGION=512K                                    PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SORTIN   DD  DSN=P12.PWGW0$01.WWG8.BCS(+1),DISP=SHR,                  PP055875
//             LABEL=(,SUL)                                             PP055875
//SORTOUT  DD  DSN=P12.PWGW0$01.WWG8.BCSCMMA.T,                         PP055875
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       PP055875
//             SPACE=(TRK,(7000,900),RLSE),                             PP055875
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               PP055875
//SORTWK01 DD  SPACE=(TRK,50)                                           PP055875
//SORTWK02 DD  SPACE=(TRK,50)                                           PP055875
//SORTWK03 DD  SPACE=(TRK,50)                                           PP055875
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0154),DISP=SHR                  PP055875
//*                                                                     PP055875
//*---------------------------------------------------------------------PP055875
//* CREATE DEFERRAL COMMA DELIMITED REPORTS FOR AGENCY 026 AND 175      PP055875
//**********************************************************************PP055875
//*---------------------------------------------------------------------PP055875
//PWGW0203 EXEC PGM=PNOWDEFR,REGION=4096K                               PP055875
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//COMMREC  DD  DSN=P12.PWGW0$01.WWG8.BCSCMMA.T,DISP=SHR,                PP055875
//             LABEL=(,SUL)                                             PP055875
//REPFILE  DD  DSN=P11.PWGW0$01.WWGL(+1),                               PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             UNIT=SYSDA,                                              PP055875
//             SPACE=(CYL,(20,10),RLSE),                                PP055875
//             DCB=(MODELDCB,DSORG=PS,LRECL=111,RECFM=FB)               PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//*---------------------------------------------------------------------PP055875
//*           EMAIL STEP FOR DEFERRAL COMMA DELIMITED FILE              PP055875
//*                   FOR AGENCY 26 AND AGENCY 175                      PP055875
//*---------------------------------------------------------------------PP055875
//*EMAIL2  EXEC PGM=IKJEFT1B,REGION=4096K                               PP055875
//*EMAIL2  EXEC PGM=XMITIP,REGION=4096K                                 RAINCODE
//*SYSIN    DD DUMMY                                                    RAINCODE
//**YSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                             RAINCODE
//*SYSEXEC  DD DSN=SYS2.ESD.CTCLIB,DISP=SHR                             RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSTSPRT DD SYSOUT=*                                                 RAINCODE
//*SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(PWGW0157),DISP=SHR                  RAINCODE
//*TXT      DD DSN=P11.PWGW0$01.WWGL(+1),DISP=SHR                       RAINCODE
//*CONTENT  DD DSN=SYS2.COMM.CTCLIB(PWGW0158),DISP=SHR                  RAINCODE
//*                                                                     PP055875
//*******************************************************************   DS000281
//* FROM COMMISSION RECORDS, SELECT NOPAY 63 AND 33, AGENCY 588  ****   DS000281
//* TO CREATE FILE FOR FORTIS CROSS-SELL POLICIES.  FILE IS      ****   DS000281
//* PICKED UP BY ADMIN AND ADDITIONAL PROCESSING IS DONE.        ****   DS000281
//*******************************************************************   DS000281
//*FORTIS1  EXEC PGM=SCUP,REGION=4096K                                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WD01.T,                                RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$01.FORTIS.T,                              RAINCODE
//*             UNIT=DISK,DISP=(,CATLG,DELETE),                         RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DCB=(MODELDCB),                                         RAINCODE
//*             SPACE=(TRK,(50,10),RLSE)                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0150),                         RAINCODE
//*             DISP=SHR                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//FORTIS1  EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WD01.T,                                 RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$01.FORTIS.T,                               RAINCODE
//*             UNIT=DISK,DISP=(,CATLG,DELETE),                         RAINCODE
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DCB=(MODELDCB),                                          RAINCODE
//             SPACE=(TRK,(50,10),RLSE)                                 RAINCODE
//*                                                                     RAINCODE
//*  SELECT  VALUE=(E,:588C:,77,2,E,:063C:,17,2),                       RAINCODE
//*                (E,:588C:,77,2,E,:033C:,17,2)                        RAINCODE
//*                                                                     RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0150),DISP=SHR                  RAINCODE
//*                                                                     DS000281
//FORTIS2  EXEC PGM=PNOWFORT,REGION=4096K                               DS000281
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS000281
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS000281
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS000281
//COMM588  DD  DSN=P10.PWGW0$01.FORTIS.T,                               DS000281
//             DISP=SHR,LABEL=(,SUL)                                    DS000281
//FORTIS   DD  DSN=P11.PWGW0$01.FORTIS,                                 DS000281
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    DS000281
//*             UNIT=PROD1,SPACE=(TRK,(50,10),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,10),RLSE),                     RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=97)                         DS000281
//SYSOUT   DD  SYSOUT=*                                                 DS000281
//SYSUDUMP DD  SYSOUT=*                                                 DS000281
//ABNLDUMP DD  DUMMY                                                    DS000281
//*****************************************************************     97RJ1485
//********************************************************************* DS000402
//*  DELETE MAGNASTAR INPUT FILE. IT IS BACKED UP IN VCOMDRS0           DS000402
//*  AND HERE WITH OTHER COMM REC FILES.                                DS000402
//********************************************************************* DS000402
//SCRTCH1  EXEC PGM=IDCAMS,REGION=256K                                  DS000402
//SYSPRINT DD  SYSOUT=*                                                 DS000402
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0121),DISP=SHR                  DS000402
//*                                                                     DS000402
//*                                                                     99RB0971
//*CHASENE  EXEC PGM=SCUP,REGION=4096K,COND=(0,NE)                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WWG8.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.WWG8.Y2KNE(+1),                        RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=TAPEA,SPACE=(TRK,(2400,800),RLSE),                 RAINCODE
//*             DCB=(MODELDCB,LRECL=679,RECFM=FB,DSORG=PS)              RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0152),DISP=SHR                 RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//CHASENE  EXEC PGM=SORT,REGION=4096K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WWG8.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WWG8.Y2KNE(+1),                         RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(2400,800),RLSE),                  RAINCODE
//             DCB=(MODELDCB,LRECL=679,RECFM=FB,DSORG=PS)               RAINCODE
//*  SELECT VALUE=(NE,'4',208,1)                                        RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0152),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//*****************************************************************     97RJ1485
//* CREATE COMM EXTRACT FOR CHASE INSURANCE COMPANY               *     97RJ1485
//*****************************************************************     97RJ1485
//CHASE    EXEC PGM=PNOWCHAS,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*    VSAM CHANNEL-INFO FILE                                           01OF0777
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         01OF0777
//*                                                                     01OF0777
//COMMIN   DD  DSN=P11.PWGW0$01.WWG8.Y2KNE(+1),DISP=SHR,LABEL=(,SUL)    01OF0720
//CHASE179 DD  DSN=P11.PWGW0$01.CHAS179(+1),                            SM990483
//             DISP=(,CATLG,DELETE),                                    SM990483
//             SPACE=(TRK,(15,10),RLSE)                                 SM990483
//CHASE526 DD  DSN=P11.PWGW0$01.CHAS526(+1),                            SM990483
//             DISP=(,CATLG,DELETE),                                    SM990483
//             SPACE=(TRK,(15,10),RLSE)                                 SM990483
//CHASE553 DD  DSN=P11.PWGW0$01.CHAS553(+1),                            SM000134
//             DISP=(,CATLG,DELETE),                                    SM000134
//             SPACE=(TRK,(15,10),RLSE)                                 SM000134
//CHASE466 DD  DSN=P11.PWGW0$01.CHAS466(+1),                            SM000206
//             DISP=(,CATLG,DELETE),                                    SM000206
//             SPACE=(TRK,(15,10),RLSE)                                 SM000206
//CHASE245 DD  DSN=P11.PWGW0$01.CHAS245(+1),                            01OF0640
//             DISP=(,CATLG,DELETE),                                    01OF0640
//             SPACE=(TRK,(15,10),RLSE)                                 01OF0640
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSABOUT DD  SYSOUT=D                                                         
//SYSDBOUT DD  SYSOUT=D                                                         
//*                                                                     97RJ1485
//*=====================================================================SM990473
//* THIS STEP FTPS THE ARLTC FILE TO THE LAN SERVER "FELIX"         ====SM990473
//*=====================================================================SM990473
//*FTP01   EXEC PGM=FTP,REGION=2048K,PARM='FELIX (EXIT'                 SM990473
//*                                                                     SM990473
//*     INCLUDE MEMBER=PNOFTPTX                    <== BASIC FTP JCL    SM990473
//*                                                                     SM990473
//*NETRC    DD  DSN=P11.PWGW0$01.NETRC,DISP=SHR                         SM990473
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0114),DISP=SHR                 SM990473
//*=====================================================================SM990473
//**************************************************************        JS980460
//*                                                                     JS980460
//*RCGEN2  EXEC PGM=RCGEN,COND=(0,EQ,FTP01),PARM='U012'                 JS980460
//*                                                                     JS980460
//**********************************************************************PP055875
//* NEW STEP MERGY2KX ADDED TO CONACTENATE THE LV COMM REC FILE WITH   *PP055875
//* REGULAR COMM REC P10.PWGW0$01.WWG8.T TO CREATE THE WWG8.Y2K.X FILE *PP055875
//*         THE FILE WILL USED TO LOAD TO DB IN PWGW0200 PROC          *PP055875
//**********************************************************************PP055875
//*MERGY2KX EXEC PGM=SCUP,REGION=64K,PARM=SELECT,COND=(0,NE)            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$01.WWGJD.T,DISP=SHR,  *** EMPTY TEMP FILESRAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P10.PWGW0$01.WWDLF.T,DISP=SHR,               LV RECSRAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P10.PWGW0$01.WWG8.T,DISP=SHR,           REGULAR RECSRAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(+1),                        RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE),                            RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)              RAINCODE
//*                                                                     RAINCODE
//*THE STEPS USING P11.PWGW0$01.WWG8.Y2K.X FILE HAVE BEEN MOVED HERE    RAINCODE
//*                                                                     RAINCODE
//*        PVUL ANNUALIZATION REPORT                                    RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//MERGY2KX EXEC PGM=SORT,REGION=64K,COND=(0,NE)                         RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$01.WWGJD.T,DISP=SHR,  *** EMPTY TEMP FILES RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P10.PWGW0$01.WWDLF.T,DISP=SHR,               LV RECS RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P10.PWGW0$01.WWG8.T,DISP=SHR,           REGULAR RECS RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(+1),                         RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),                             RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                     PP055875
//*
//*---------------------------------------------------------------------LDS 26
//* CREATE READABLE WWG8 FILE FOR LDS / INFORMATICA
//*---------------------------------------------------------------------
//WWG8RDF EXEC PGM=PNOWWG8R,REGION=4M,COND=(0,NE,MERGY2KX) 
//STEPLIB  DD DSN=SYS2.COMM.LINKLIB,DISP=SHR
//INFILE   DD DSN=P11.PWGW0$01.WWG8.Y2K.X(+1),DISP=SHR
//OUTFILE  DD DSN=P11.PWGW0$01.WWG8.Y2K.RDFMT(+1),
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(CYL,(10,5),RLSE),
//            DCB=(RECFM=FB,LRECL=909,DSORG=PS)
//*                                                                     
//*---------------------------------------------------------------------LDS 26
//* FTP READABLE WWG8 FILE TO LDS
//*---------------------------------------------------------------------
//FTP01   EXEC FTPSMFTP,REGION=2048K,                                   P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PLDS2026)                             P#340710
//*                                                                     P#340710
//*THE STEPS USING P11.PWGW0$01.WWG8.Y2K.X FILE HAVE BEEN MOVED HERE    PP055875
//*                                                                     PP055875
//*        PVUL ANNUALIZATION REPORT                                    PP055875
//*                                                                     PP055875
//PWGW0156 EXEC PGM=PWMFRPTA,REGION=1024K,COND=(0,NE)                   PP055875
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PP055875
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PP055875
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//COMMINF  DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(+1),                         PP055875
//             DISP=SHR,                                                PP055875
//             LABEL=(,SUL)                                             PP055875
//ANNURPT  DD  DSN=P12.PWGW0$01.PVUL.REPT(+1),                          PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             LABEL=(,SUL),                                            PP055875
//*             UNIT=PRINT,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),                             PP055875
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               PP055875
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//SYSUDUMP DD  SYSOUT=D                                                 PP055875
//*                                                                     PP055875
//****************************************************************      PP055875
//* CREATE HEAPED COMM FOR LEVELIZED AGENT REPORT                *      PP055875
//****************************************************************      PP055875
//*PWGW0350 EXEC PGM=EZTPA00,REGION=640K                                PM203669
//*PWGW0350 EXEC PGM=EZTPA00                                            RAINCODE
//PWGW0350 EXEC PGM=PNOWRMRP                                            RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                      RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//*                                                                     PP055875
//COMREC   DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(+1),LABEL=(,SUL),DISP=SHR    PP055875
//*                                                                     PP055875
//TEMPIN   DD  DSN=&&TEMPIN,DISP=(NEW,PASS,DELETE),                     RAINCODE
//             SPACE=(TRK,(200,030),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//SORTFL   DD  DSN=&&SORTFL2,DISP=(NEW,PASS,DELETE),                    RAINCODE
//             SPACE=(TRK,(200,030),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//WORKIN   DD  DSN=&&WORKIN2,DISP=(NEW,PASS,DELETE),                    RAINCODE
//             SPACE=(TRK,(200,030),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//REPOUT   DD  DSN=P11.PWGW0$01.RMRP(+1),                               PP055875
//             DISP=(,CATLG,DELETE),                                    PP055875
//             SPACE=(TRK,(60,10),RLSE),                                PP055875
//*            DCB=(DSORG=PS,RECFM=FBA)                                 RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=151)                        RAINCODE
//*                                                                     PP055875
//SYSPRINT DD  SYSOUT=*                                                 PP055875
//*SYSSNAP  DD  SYSOUT=D                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 PP055875
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*                                                                     PP055875
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PNOWRMRP),DISP=SHR                  RAINCODE
//*                                                                     PP055875
//*                                                                     PP055875
//****************************************************************      PP055875
//* PRINT HEAPED COMM FOR LEVELIZED AGENT REPORT                 *      PP055875
//****************************************************************      PP055875
//*PWGW0360 EXEC PGM=JESSCUP,REGION=512K                                PM245585
//*SYSPRINT DD  SYSOUT=*                                                PM245585
//*INPUT    DD  DSN=P11.PWGW0$01.RMRP(+1),DISP=SHR                      PM245585
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=001,FCB=RPX1,CHARS=(P15)        PM245585
//*GTPLIB   DD  DSN=JH.GTPLIB(RMRP),DISP=SHR                            PM245585
//*                                                                     PP055875
//*EDJ001   EXEC PGM=EZTPA00,REGION=6500K                               PM203669
//*EDJ001   EXEC PGM=EZTPA00                                            RAINCODE
//EDJ001   EXEC PGM=PWGW0141                                            RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//*EXTVFM   DD  UNIT=DISK,SPACE=(4096,(100,100))                        RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 SM000310
//*SYSSNAP  DD  SYSOUT=*                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 SM000310
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,1)                                 RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,1)                                 RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(4096,(100,100))                        RAINCODE
//COMREC DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(+1),                           SM000310
//           DISP=SHR,LABEL=(,SUL)                                      SM000310
//SYSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0141),DISP=SHR                    SM000310
//OUTPUT  DD DSN=P11.PWGW0$01.EDJONES(+1),                              SM000310
//          DISP=(NEW,CATLG,KEEP),                                      SM000310
//          SPACE=(TRK,(10,5),RLSE),                                    SM000310
//          DCB=(LRECL=200,RECFM=FB)                                    SM000310
//*********************************************************             04LA6289
//*   SCUP TO FLAT FILE FOR FTP                                         04LA6289
//*********************************************************             04LA6289
//*SCUPWWG1 EXEC  PGM=SCUP,REGION=512K,PARM='SELECT'                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$01.EDJONES(+1),                           RAINCODE
//*             DISP=SHR,                                               RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.EDJONES.T,                             RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE),                            RAINCODE
//*             DCB=(MODELDCB)                                          RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPWWG1 EXEC  PGM=SORT,REGION=512K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.EDJONES(+1),                            RAINCODE
//             DISP=SHR,                                                RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.EDJONES.T,                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),                             RAINCODE
//             DCB=(MODELDCB)                                           RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                     04LA6289
//***************************************************************       SM010440
//*  CREATE SEMI COLON DELIMITED FILE FOR SQL SERVER.          **       SM010440
//***************************************************************       SM010440
//*STEP2    EXEC PGM=EZTPA00,REGION=6500K,                              PM203669
//*STEP2    EXEC PGM=EZTPA00,                                           RAINCODE
//STEP2    EXEC PGM=PWGW0151,                                           RAINCODE
//         PARM='&CYCLEDT'                                              03RJ5191
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//*EXTVFM   DD  UNIT=DISK,SPACE=(4096,(100,100))                        RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 SM010440
//*SYSSNAP  DD  SYSOUT=*                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 SM010440
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,1)                                 RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,1)                                 RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(4096,(100,100))                        RAINCODE
//COMREC DD  DSN=P12.PWGW0$01.WWGA.COMMADEL(+1),                        SM010440
//           DISP=SHR                                                   SM010440
//*SYSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0151),DISP=SHR                   RAINCODE
//COMMOUT DD DSN=P11.PWGW0$01.SQLSERVR(+1),                             SM010440
//          DISP=(NEW,CATLG,KEEP),                                      SM010440
//          SPACE=(TRK,(700,500),RLSE)                                  03RJ5191
//SYSPRT2 DD DSN=P12.PWGW0$01.SQLTRAIL(+1),                             03RJ5191
//          DISP=(,CATLG,KEEP),                                         03RJ5191
//          SPACE=(TRK,(1,1),RLSE)                                      03RJ5191
//*                                                                             
//* THE WEEKLY COMMISSION FILE WWG8 IS COPIED TO A WWG8MQ FILE          02GV2852
//* THAT IS USED IN THE MONTHLY JOB PWMM0$01 AND THE QUARTERLY          02GV2852
//* JOB PWGQ0$01 FOR CREATING THE CONTRACT REINSURANCE REPORT.          02GV2852
//*                                                                     02GV2852
//*SCUPWWG8 EXEC  PGM=SCUP,REGION=512K,PARM='SELECT'                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(+1),                        RAINCODE
//*             DISP=SHR,                                               RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$01.WWG8MQ(+1),                            RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE),                            RAINCODE
//*             DCB=(MODELDCB)                                          RAINCODE
//*                                                                             
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPWWG8 EXEC  PGM=SORT,REGION=512K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(+1),                         RAINCODE
//             DISP=SHR,                                                RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$01.WWG8MQ(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),                             RAINCODE
//             DCB=(MODELDCB)                                           RAINCODE
//SYSIN   DD *                                                          RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*******************************************************************   MJ040193
//* SORT THE MFC COMMISSION FILE IN AGENCY, AGENT, LOB, AND POLICY  *   MJ040193
//* ORDER.                                                          *   MJ040193
//*******************************************************************   MJ040193
//SORTCP EXEC PGM=SORT,REGION=4096K                                     MJ040193
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                MJ040193
//SORTIN   DD  DSN=P12.PWMD0$01.MFCCOMM,DISP=SHR                        MJ040193
//SORTOUT  DD  DSN=P12.PWGW0$01.MFCCOMR.T,                              MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(TRK,(4000,1000),RLSE),                            MJ040193
//             DCB=(RECFM=FB,LRECL=679,BLKSIZE=27839)                   MJ040193
//*SORTWK01 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*SORTWK03 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*SORTWK04 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*SORTWK05 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*SORTWK06 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*SORTWK07 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*SORTWK08 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*SORTWK09 DD  UNIT=DISK,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED UNIT=DISK WITH UNIT=SYSDA                                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,120,,CONTIG)                       RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0008),DISP=SHR                  MJ040193
//*                                                                     MJ040193
//*******************************************************************   MJ040193
//* EZTRIEVE PROGRAM TO CREATE THE MANULIFE COMMISSIONS RECORD FILE *   MJ040193
//* THAT ARE PAID. NO PAY 23 AND 07 ARE EXCLUDED ALONG WITH         *   MJ040193
//* CAOVBKDN = 3 OR 4 OR 6 OR 7.                                    *   MJ040193
//*******************************************************************   MJ040193
//*EZ0100   EXEC PGM=EZTPA00,REGION=0K                                  PM203669
//*EZ0100   EXEC PGM=EZTPA00                                            RAINCODE
//*STEPLIB  DD  DSN=SYS2.ESD.LINKLIB,DISP=SHR                           RAINCODE
//EZ0100   EXEC PGM=SORT                                                RAINCODE
//*EXTVFM   DD  UNIT=DISK,SPACE=(4096,(100,100))                        RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 MJ040193
//*SYSSNAP  DD  SYSOUT=*                                                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,1)                                 RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,1)                                 RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(4096,(900,900))                        RAINCODE
//*COMMREC  DD  DSN=P12.PWGW0$01.MFCCOMR.T,DISP=(SHR,DELETE,KEEP)       RAINCODE
//SORTIN  DD  DSN=P12.PWGW0$01.MFCCOMR.T,DISP=(SHR,DELETE,KEEP)         RAINCODE
//DUMMY    DD  DUMMY                                                    MJ040193
//*COMM1REC DD  DSN=P12.PWGW0$01.MFCCOMR(+1),                           RAINCODE
//SORTOUT DD  DSN=P12.PWGW0$01.MFCCOMR(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(TRK,(4000,1000),RLSE),                            MJ040193
//             DCB=(RECFM=FB,LRECL=679,BLKSIZE=27839)                   MJ040193
//SYSIN  DD  DSN=SYS2.COMM.CTCLIB(EZTPA001),DISP=SHR                    MJ040193
//*SYSIN DD *                                                                   
//* SORT FIELDS=COPY                                                            
//*INCLUDE COND=((17,2,PD,EQ,0,OR,17,2,PD,EQ,64),AND,                           
//*(128,1,ZD,NE,3,AND,128,1,ZD,NE,4,AND,128,1,ZD,NE,6,AND,                      
//* 128,1,ZD,NE,7))                                                             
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
//INDD     DD  DSN=P12.PWGW0$01.MFCCOMR(+1),                            MJ040193
//             DISP=SHR,                                                MJ040193
//             DCB=(RECFM=FB,LRECL=679,BLKSIZE=27839)                   MJ040193
//OUTFILE  DD  DSN=P12.PWGW0$01.MFCCOMR.REPT(+1),                       MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(CYL,(5,15),RLSE),                                 MJ040193
//             DCB=(MODELDCB,DSORG=PS,RECFM=FBA,LRECL=133)              MJ040193
//EXCELDD  DD  DSN=P12.PWGW0$01.MFCCOMR.EXCLREPT(+1),                   MJ040193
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
//RCGEN4  EXEC PGM=RCGEN,COND=(0,EQ,SCUPWWG8),PARM='U999'               JS980460
//*                                                                             
//*---------------------------------------------------------------------SD056601
//*        UNCATALOG TEMPORARY DATASETS                                 SD056601
//*---------------------------------------------------------------------SD056601
//CLEAN1   EXEC PGM=IDCAMS,REGION=256K                                  SD056601
//SYSPRINT DD  SYSOUT=*                                                 SD056601
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0159),DISP=SHR                  SD056601
//*                                                                     SD056601
//********************************************************************* 00010002
//*                       INFOPAC STEPS                               * 00020002
//*                                                                   * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//********************************************************************* 00060002
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWIP01',             
//         PFIX1='VDEB2.PWGW0$01',RUN='PWGWCD01',SYSOUT='*',                   
//         PFIX2='P12.PWGW0$01'                                                
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGW0$01),FREE=CLOSE                          
//*                                                                             
//**********************************************************************        
//* RIS1L089(WWGA) GA WEEKLY COMMISSION JOURNAL                        *        
//*                                                                    *        
//* RIS1L278(WTRPG) TRANSACTION TOTAL DETAIL REPORT AND                *        
//*                 TRANSACTION TOTAL SUMMARY REPORT                   *        
//* RIS1L361(WWDLJ) LEVELIZED COMMISSION REPORT                        *        
//* RIS1L807     MFC WEEKLY COMMISSION REPORT                         *         
//* RIS1O280     COMMISSION ERROR REPORT - MOVED TO JOB PWGB0$V0 JOB  *         
//**********************************************************************        
//INFOPAC.RIS1L089 DD  DSN=P11.PWGW0$01.WWGA(+1),DISP=SHR                      
//INFOPAC.RIS1L278 DD  DSN=P11.PWGW0$01.WTRPG(+1),DISP=SHR                     
//INFOPAC.RIS1L333 DD  DSN=P10.PWGW0$01.WWGP9(+1),DISP=SHR                     
//INFOPAC.RIS1L361 DD  DSN=P11.PWGW0$01.WWDLJ(+1),DISP=SHR                     
//INFOPAC.RIS1L807 DD  DSN=P12.PWGW0$01.MFCCOMR.REPT(+1),DISP=SHR              
//INFOPAC.RIS1L876 DD  DSN=P11.PWGW0$01.WWCOP(+1),DISP=SHR                     
//*INFOPAC.RIS1O280 DD  DSN=P10.PWGW0$01.WSERR(+1),DISP=SHR                     
//*                                                                             
//*                                                                             
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *                   
//* OPERATOR FOR RCGEN1:                                                        
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE                 
//* NOTIFY SWAT/OWNERS THAT PWGW0$01 ENCOUNTERED PROBLEMS                       
//* IN THE IDCAMS/INFOPAC STEPS.                                                
//*                                                                             
//**************************************************************                
//*                                                                             
//*RCGEN1  EXEC PGM=RCGEN,COND=(0,EQ,IPAC01.INFOPAC),PARM='U999'                
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'               
//*                                                                             
//********************************************************************* MJ040193
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//      INDSN=P11.PWGW0$01.WWGA(+1),                                    P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//********************************************************************* P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGW0$01.WTRPG(+1),                                  P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENIP2 EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//********************************************************************* P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGW0$01.WWGP9(+1),                                  P#454138
//       INFRM=FRM3                                                     P#454138
//*                                                                     P#454138
//RCGENIP3 EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//********************************************************************* P#454138
//CAVW04  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGW0$01.WWDLJ(+1),                                  P#454138
//       INFRM=FRM4                                                     P#454138
//*                                                                     P#454138
//RCGENIP4 EXEC PGM=RCGEN,COND=(0,EQ,CAVW04.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//********************************************************************* P#454138
//CAVW05  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGW0$01.MFCCOMR.REPT(+1),                           P#454138
//       INFRM=FRM5                                                     P#454138
//*                                                                     P#454138
//RCGENIP5 EXEC PGM=RCGEN,COND=(0,EQ,CAVW05.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//********************************************************************* P#454138
//CAVW06  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGW0$01.WWCOP(+1),                                  P#454138
//       INFRM=FRM6                                                     P#454138
//*                                                                     P#454138
//RCGENIP6 EXEC PGM=RCGEN,COND=(0,EQ,CAVW06.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
