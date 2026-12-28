//********************************************************************  P#454138
//*11/02/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  PRATEEK    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (SRIVPRA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//*                                                                             
//*   EFF/REV       PR.        CHGD                                             
//*    DATE         NO.         BY              REASON                          
//*-----------    --------  -----------  -----------------------                
//*  08/11/23   RAINCODE INFOSYS        C090 RAINCODE MIGRATION         RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*                                     INCREASED 1 BYTE IN LRECL OF    RAINCODE
//*                                     FBA FILES FOR CC                RAINCODE
//*  01/04/21     PM458803  COGNIZANT -  COMBINE PMAC AND LCS TURNAROUNDAS458803
//*                         ANKANA SAHA  FILES FOR UPDATED NEW          AS458803
//*                         (SAHAANK)    TURNAROUND PROCESSING.         AS458803
//*  11/12/18     P#340710  SARKSAB      MFT CHANGES                    P#340710
//*  01/10/18     PM425242  COGNIZANT -  COMMENT OUT JESSCUP STEPS -    SM425242
//*                         SOURAV MODAK JSCUP001, JSCUP002, JSCUP003   SM425242
//*                         (MODASOU)    TO STOP PREPARING PAPER COPIES SM425242
//*                                      FOR COMMISSION TEAM.           SM425242
//*  10/09/17     PM340710  DASDEBA      MFT CHANGES FOR EXTERNAL CAESARP#340710
//*                                      FILE.                          P#340710
//*  03/23/17     PM359266  COGNIZANT -  REPLACING CTL-CARD PWGD0103    SM359266
//*                         SOURAV MODAK with PWGD0110 FOR PROCESSING   SM359266
//*                          (MODASOU)   RECORDS WITH NOPAY CODE 0      SM359266
//*                                      ALONG WITH 64 IN BCS.T FILE    SM359266
//*  10/15/15     PM250973  SNEHA PATHAK CHANGE PRINT OPTION IN INFOPAC PM250973
//*                                      SO SOME OF THE REPORTS NO      PM250973
//*                                      LONGER AUTOMATICALLY PRINT     PM250973
//*  08/07/15     PM245585  SNEHA PATHAK TURNING OFF PRINT FOR RR       PM245585
//*                                      DONNELLEY REPORTS              PM245585
//*  07/13/15     PM218443/ ANKANA SAHA  MCCAMISH AIUL15 AND PIUL15     AS218443
//*               PM218449               WITH HER RIDER.                AS218443
//*                                      -MODIFIED LRECL OF FILE        AS218443
//*                                      P12.PWGW0$02.WWG8.T            AS218443
//*                                      FOR ADDING CT1FND FIELD.       AS218443
//*  04/01/15     PM216796  VINIT        LFS MOVING TO OSPREY SERVERS.  VK216796
//*  10/28/14     PM204481  PRIYANKA     MODIFIED LRECL OF MGROUP       PS204481
//*                                      AGENT STATEMENT REPORT.        PS204481
//*  05/14/14     PM185199  PRIYANKA     ADDED FTPCSR1 STEP TO FTP      PS185199
//*                                      COMMA DELIMITED CAESAR FILE.   PS185199
//*  10/08/13     PM102129  MOHANA ROY   MGROUP AUTOMATION PROD FIX     MR102129
//*  05/24/13     PM102131  MOHANA ROY   NEW MGROUP REPORT IS PRODUCED  MR102131
//*                                      IN A SEMI-COLON DELIMITED FILE MR102131
//*  06/01/12     CQ-80705  RAJIB AHMED  MGROUP FEED AUTOMATION PROJECT RA080705
//*  07/16/12     PM111456  RAJIB AHMED  REMOVE ES1.COB74.R2V4.COBLIB   RA111456
//*  06/11/12     PM108333  RAJIB AHMED  ADD BELOW M-REPORTS TO INFOPAC RA108333
//*                                      P11.PWGW0$02.WWMET And         RA108333
//*                                      P11.PWGW0$02.WWMEV.            RA079057
//*  01/23/12     CQ-79057  RAJIB AHMED  MGROUP FEED AUTOMATION PROJECT RA079057
//*  02/10/10     CQ-58927  MUDIT N      MODIFY PROCESSING FOR LTCR     MN058927
//*                                      FILES USED FOR CREATING LTC    MN058927
//*                                      REINSURANCE REPORT.            MN058927
//*  01/06/10     CQ-57964  MUDIT N      MODIFY INFOPAC REPORT IDS.     MN057964
//*  12/17/09     CQ-57636  MUDIT N      CHANGE DB2 LIBRARIES IN STEP   MN057636
//*                                      PWGW0282 FROM DB2T TO DB21.    MN057636
//*  12/14/09     CQ-50545  ANANT T      SUSBSID-CHANGES FOR LFS12-     AT050545
//*                                      COMPENSATION.                  AT050545
//*  11/26/09     09-56601  SHRISHANT    ADDED RCGEN STEP FOR THE       SD056601
//*                                      FTP STEP.                      SD056601
//*  06/11/09     CQ-52044  SUJATHA      DISCONTINUE ALL MICRO FICHE    CQI52044
//*  02/25/09     09-32178  SHRISHANT    MODIFY RECORD LENGTH OF WWG8.  SD032178
//*  02/03/09     09-48334  MUDIT N      CHANGES TO INCLUDE JHFN        MN048334
//*                                      TRANSACTIONS ON THE LTCR FILE  MN048334
//*                                      TO BE USED TO FOR REINSURANCE  MN048334
//*                                      REPORT.                        MN048334
//*  12/29/08     07-07741  M JHA        JHFN COMP REDESIGN CHANGES     MJ070741
//*  09/21/07     07-33357  SHRISHANT    ADD NEW FIELD M-CADURNR        SD033357
//*                                      TO MGROUP AGENT STATEMENT      SD033357
//*                                      FILE.                          SD033357
//*  04/27/07     MJ023881  M  JHA       LTC REINSURANCE REQUEST        MJ023881
//*  07/31/06     MN017810  MUDIT N      ADD CONTROL CARD FOR REVISED   MN017810
//*                                      PRODUCT NAME IN STEP PWGW0230  MN017810
//*                                      AND CHANGED THE RECORD LENGTH  MN017810
//*                                      OF MGRP AGENT STATEMENT REPORT MN017810
//*  05/15/06     MJ014020  M  JHA       MGROUP FEED PROJECT            MJ014020
//*  10/26/04     04JC5723  E. BALL      ADD STEPS TO CONVERT AND LOAD  04JC5723
//*                         J. COLON     COMMISSIONS HISTORY TO NEW     04JC5723
//*  04/28/03     03RJ4650  R. JEROME    ADD COB74 STEPLIB BECAUSE      03RJ4650
//*                                      REMOVED FROM JH LINKLIST       03RJ4650
//*  04/04/03     03DP0305  DEEPU PYLEE  NEW STEPS FOR AGENT STATEMENT  03DP0305
//*                                      DISB-REGISTER BALANCING PROJECT03DP0305
//*  03/13/02     02MK2141  M KILROY     NEW STEPS FOR CAESAR FILE      02MK2141
//*                                      ENHANCEMENT.                   02MK2141
//*  02/25/02     02GV2145  G VOGLER     NEW STEP FOR COMMA DELIMITED   02GV2145
//*                                      CAESAR FILE FOR MGROUP.        02GV2145
//*                                      STEP NAME PWGW0227.            02GV2145
//*  01/28/01     01OF0720  R BABU       ERA REDESIGN                   01OF0720
//*  11/05/01     01OF0777  MOORTHY      CHANGE 1ST YEAR COMM & ALLOW   01OF0777
//*                        (IMR OFFSITE) ERA ON EXCESS ON MVL-EDGE &    01OF0777
//*                                      VEP-EDGE FOR BD/BANKS.         01OF0777
//*                                      INCLUDE CHANNEL FILE           01OF0777
//*  06/15/01     01OF0613  HARSH.S     CHANGE THE RECORD LENGTH        01OF0613
//*                                     OF CAESAR FILE IN STEP PWGW0226 01OF0613
//*  02/21/01     01RB0504  R. BABU     PROD FIX IN THE CONTROL CARDS   01RB0504
//*                                     OF STEPS PWGW0225 AND SORT1     01RB0504
//*  02/15/00     DS000401  B. SMITH    ADD STEPS FOR CAESAR FILE       DS000401
//*  01/24/01     WRM4769   D.CATERINO  ADJUST PARMS FOR NEW STEPS.     4769DC01
//*  01/22/01     DP000410  DEEPU       DEMU 10100 SPLIT. ADDED NEW FILEDP000410
//*                                     TURNTOTS FOR ACCOUNTING PURPOSE.DP000410
//*  01/16/01     DP010441  DEEPU       ADD DB2 STEPS FOR TURNAROUND    DP010441
//*                                     PROCESSING                      DP010441
//*  10/24/00     DS000293  B. SMITH    CORRECT ISSGROUK VERIFY CARD    DS000293
//*  10/20/00     DS000293  B. SMITH    REVERT TO EXPANDED ISSGROUK     DS000293
//*  08/04/00     DS000242  B. SMITH    ADD PARM TO EXECUTION OF GM03   DS000242
//*  06/28/00     SM000217  S. MANUEL   CHANGE FORMAT OF 699 FILE FROM  SM000217
//*                                     STEP PWGW0246.                  SM000217
//**********************************************************************DP000038
//*  05/22/00     DP000038  DEEPU       DEMU : ULI ACCOUNTING CHANGES   DP000038
//**********************************************************************DP000038
//*  05/09/00     DS000078  B.SMITH     JCL FIXES FOR MGROUP SPLIT      DS000078
//*  05/01/00     DS000078  B.SMITH     ADDED TWO STEPS TO SPLIT MGROUP DS000078
//*                                     STATEMENTS (WWSM) INTO TRAD     DS000078
//*                                     (WWSMT) AND VARIABLE (WWSMV)    DS000078
//*                                     GROUPS AND PRINT SEPARATELY.    DS000078
//**********************************************************************MG990176
//*  04/21/00     MG990176    IMR       MA ELIMINATION PROJECT -        MG990176
//*                                   - INCLUDED STEPS PWGW0245 AND     MG990176
//*                                     PWGW0246 TO CREATE AGENCY 499 & MG990176
//*                                     699 FEEDS TO CORPORATE PAYROLL. MG990176
//*                                   - ADDED THE VERIFY STEP VERWD006. MG990176
//*                                   - INCLUDED STEP PWGW0256          MG990176
//*                                   - CHANGED LRECL FROM 3039 TO 3049 MG990176
//*                                     IN STEPS PWGW0250, PWGW0275 &   MG990176
//*                                     PWGW0280.                       MG990176
//*                                   - NEW GA PROFILE FILE BEING USED. MG990176
//**********************************************************************DP990958
//*  01/26/00     PR990958    DEEPU        DEMUT : OPEN-CLOSE BLOCKS  **DP990958
//**********************************************************************DP990958
//*  12/03/99     PR990821    DEEPU        DEMUT : PERM/TERM SPLIT    **DP990821
//**********************************************************************DP990821
//*  10/12/99     PR990748    SMITH/BABU   ADD FUT REPORT             **DS990748
//**********************************************************************DS990748
//*  08/31/99 R. PRADHAN UPDATED MGRP-STMNT FILE                       *PR990586
//*  PR 990586  I.M.R.   ( P10.PWGW0$02.WMSTT.Y2K )                    *PR990586
//*                      TO INCLUDE ONLY GA-DEFERRED                   *PR990586
//*                      AND PERTINENT FIELDS.                         *PR990586
//*                      LRECL CHANGED FROM 377 TO 49.                 *PR990586
//*                      STEP BRGWMSTT NO LONGER NEEDED                *PR990586
//*                      DUE TO FILE CHANGE                            *PR990586
//**********************************************************************        
//*  08/26/99 R. PRADHAN ADDED A NEW FILE FOR MGROUP P11.PWGW0$02.MGRP *PR990574
//*  PR 990574  I.M.R.   IN PWGW0230 STEP TO BE LOADED INTO FTP SERVER *PR990574
//*                      IN PWGW0$09 JOB ( LRECL = 270 )               *PR990574
//**********************************************************************        
//*  06/03/99 R. BABU  INCREASED THE SIZE OF TURN AROUND FILE          *99RB0494
//*  PR 990494         P11.PWGW0$02.WWGKD TO 30 BYTES FROM 29          *99RB0494
//*                    THE AMOUNT FIELD BEING INCREASED BY 1 DIGIT.    *99RB0494
//**********************************************************************        
//*  07/18/97 C. POLITO CHG JESSCUP FOR DUPLEX PRINTING AND SOME TO    *        
//*   INFOPAC                                                          *        
//**********************************************************************        
//*  10/24/96 C. POLITO UPDATE NEW 5.2 VERSION OF INFOPAC.             *        
//*   M647                                                             *        
//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGW0200, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGW0$02                                          *        
//*                                                                    *        
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *        
//*                                                                    *        
//*  PROJECT LEADER:  LINDA TOOMEY                                     *        
//*                                                                    *        
//*  FUNCTION:  CREATE GA AGENT STATEMENT AND DISPERSEMENT REGISTER    *        
//*                                                                    *        
//*--------------------------------------------------------------------*********
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  05/17/99  98-1158  J. MACDONALD    CHANGES FOR THE BDAM TO VSAM    JM981158
//*                                     PROJECT CHANGE (PART OF Y2K)    JM981158
//*  03/31/99  990160    T. SHIPLEY     ADD NEW PC FILE FEED (DEFERRED  99TS0160
//*                                     COMP REWRITE)                   99TS0160
//*  03/30/99  980970    IMR            BDAM TO VSAM CONVERSION                 
//*  03/30/99  990254    B. DOTT        AMERICAN REPUBLIC AGY 387       BD990254
//*  01/22/99  990090    D. LANE        REMOVED BRIDGE FOR MGROUP VSAM  99DL0090
//*                                     FILE.                           99DL0090
//*  07/23/98  980685    D. LANE        CHG'D EXITDD FROM SHAR TO COMM. 98DL0685
//*  10/16/97  970535    D. WILSON      BREAKOUT GA COMM STTMNT BY      97DW0535
//*                                     CERTAIN AGY'2 TO EASE DISTRBUTN 97DW0535
//*                                     ADDED 2 STEPS FOR PCRP INFOPAC  97DW0535
//*   07/21/97  M808    M. FELIZARDO    INCREASE SPACE PARAMETERS       97MFM808
//*    09/96   M629     J. GILBLAIR     CHANGE SYSOUT=(5 TO SYSOUT=(7           
//*    07/96   930069   M. FELIZARDO    INCREASE REGION AS RESULT OF    93MF0069
//*                                     MGROUP CHECK/EFT.               93MF0069
//*    07/96   930069   M. FELIZARDO    MGROUP CHECK/EFT (PHASE 1).     93MF0069
//*    04/96   960373   G PENSZYNSKI    ADD LV VAR/SUSPENSE ACCT.       GP960373
//*    02/96   960141   G PENSZYNSKI    GA DEFERRED COMM                GP960141
//*    01/96   960007   G PENSZYNSKI    LEVELIZED COMMISSION PART2      GP960007
//*    12/95   950724   L.MCRAE-LABERGE LEVELIZED COMMISSION PILOT      LM950724
//*    01/95    PR045    B. DOTT        MGROUP DEFERRED - ADD MGROUP    045BED94
//*                                     VSAM FILE TO PWGW0250.          045BED94
//*    12/94    PR102    D. LANE        NEW MGROUP PRODUCT,             102DML94
//*                                                 VARIABLE COLI.      102DML94
//*    09/94    PR111  L.MCRAE-LABERGE  IPVA NEW PRODUCT.               111LMM94
//*                                     LRECL CHANGE IN THREE STEPS.    111LMM94
//*                                     CHANGE TO COPY AREA PNOWWG40.   111LMM94
//*   06/22/94  M-959    A. CAMPBELL    ADD REPORT TO INFOPAC STEP      959ARC94
//*   05/10/94  PR065    A. ROISMAN     CREATE COMM DISBURSEMENT RPT    065AMR94
//*   05/20/94  M-938   J. GILBLAIR     REMOVE VDIRECT STEPS                    
//*                                     CHMAN # PNO2000817                      
//*   01/12/94  PR012    L. MCRAE       EXPAND FUND ACCUM FIELDS.       012LMM94
//*                                     LRECL CHANGE IN THREE STEPS.    012LMM94
//*                                     CHANGE TO COPY AREA PNOWWG40.   012LMM94
//*   11/22/93  PR 112   L. MCRAE       DATALIFE VARIABLE ESTATE        112AMR93
//*                                     PROTECTION. LRECL CHANGE        112AMR93
//*                                     IN THREE STEPS.                 112AMR93
//*   10/01/93  PR 082   L. MCRAE       JHMLICO/JHVLICO PROJECT.        082LMM93
//*                                     CHANGED LRECL IN THREE STEPS    082LMM93
//*                                     TO ACCOMMODATE CHANGES MADE     082LMM93
//*                                     TO COPY AREA PNOWWG40.          082LMM93
//*   07/27/93  PR 086   M. FELIZARDO   ADD MGROUP STATEMENTS,          086MCF93
//*                                     PROC STEPS AFTER JSCUP001       086MCF93
//*                                     WERE RENUMBERED.                086MCF93
//*   06/15/93   M-602   D. DING        WWGE VIA VIEW DIRECT            166RPJ92
//*   05/28/93   M 566   A. CAMPBELL    WWGE VIA INFOPAC                166RPJ92
//*   01/15/93  PR 166   R. JEROME      CHANGES FOR PARADOX DOWNLOAD    166RPJ92
//*   03/20/92  PR 099   M. FELIZARDO   CHANGES FOR MGROUP PROCESSING   099MCF91
//*   05/15/91  PR 036   L. KNAPP       FOR STEP PWGW0260, INCREASE     036LOK91
//*                                     THE LRECL OF THE CHECKS FILE    036LOK91
//*                                     TO ACCOMMODATE NEW BRID FILE    036LOK91
//*                                     FORMAT.                         036LOK91
//*                                                                             
//*   04/14/91  PR 120   M. FELIZARDO   CHANGE PROC TP ACCOMODATE       120MCF90
//*                                     NEW AGENT STATEMENT FORM        120MCF90
//*                                     FLASH. (THIS IS A 1990 PR)      120MCF90
//*   04/04/91  PR 025   M. FELIZARDO   INCREASE # COPIES (WWGL & PCRP) 025MCF91
//*                                     AT THE SAME TIME DO BLKSIZE     025MCF91
//*                                     CHANGES AND ANY NECESSARY       025MCF91
//*                                     REGION SIZE CHANGE.             025MCF91
//*                                                                             
//*   10/1/90   PR 169   R. OPHIR       GLEMIS: THE LRECL WAS CHANGED   169MCF90
//*                                     FROM 23 TO 26 FOR NEWTURN DD    169MCF90
//*                                     ON STEP PWGW0260.               169MCF90
//*                                                                             
//*    9/90     PR 187   L. KNAPP       ADAPT DATA SET AND PRINT ON     187LOK90
//*                                     ANACOMP MICROFICHE EQUIPMENT:   187LOK90
//*                                     P11.PWGW0$02.WWGE(+1)           187LOK90
//*                                                                     187LOK90
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       0253OR90
//*                                                                     187LOK90
//*---------------------------------------------------------------------0077OR88
//*  LAST UPDATED:  FEB 18,1988            BY:  S BRASSARD             *        
//*                                                                    *        
//**********************************************************************        
//*                                                                             
//     PROC SORT1=2400150000,SORT2=2400150000                                   
//*                                                                             
//PWGW0205 EXEC PGM=IDCAMS,REGION=256K                                  086MCF93
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0201),DISP=SHR                          
//*                                                                             
//* MAKE NECESSARY CHANGES TO COMM RECORDS FOR PAYEE INFORMATION        93MF0069
//*                                                                     93MF0069
//*ALTERMGR EXEC PGM=SCUP,REGION=640K,COND=(0,NE)                       RAINCODE
//**STEPLIB  DD  DSN=ES1.COB74.R2V4.COBLIB,DISP=SHR                     RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWX203),DISP=SHR                 RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$01.NJHFN.WWG3D(0),                        RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$02.WWG3D1.T,                              RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             UNIT=(DISK,4),                                          RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(1000,500),RLSE),                            RAINCODE
//*             DCB=(DSORG=PS,LRECL=679,RECFM=FB)                       RAINCODE
//*EXITDD   DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          RAINCODE
//*                                                                     93MF0069
//*                                                                     93MF0069
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH COBOL                                      RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGWSCS2 EXEC PGM=SORT,COND=(0,NE)                                    RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$01.NJHFN.WWG3D(0),                         RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT   DD  DSN=P10.PWGW0$02.WWG3D1.T,                              RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(1000,500),RLSE),                             RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB)                        RAINCODE
//SYSIN DD *                                                            RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//ALTERMGR EXEC PGM=PNOWXM01,REGION=640K,COND=(0,NE)                    RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUT1   DD  DSN=P12.PWGW0$01.NJHFN.WWG3D(0),                         RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SYSUT2   DD  DSN=P10.PWGW0$02.WWG3D1.T,                               RAINCODE
//             DISP=OLD,                                                RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*
//PWGW0240 EXEC PGM=PNOWGS03,REGION=4096K,PARM=&SORT2                   086MCF93
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//*                                                                             
//* SORTS DISPERSION OUTPUT AND PRODUCES INPUT TO AGENTS STATEMENT              
//*                                                                             
//INAGNTS  DD  DSN=P10.PWGW0$02.WWG3D1.T,DISP=SHR,                      93MF0069
//             LABEL=(,SUL)                                                     
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//*******************************************************************           
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD                  
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM                      
//*   IN THE FORMAT                                                             
//*          SORT=XXYYYYYYYY                                                    
//*   XX         NUMBER OF SORTWORKS                                            
//*   YYYYYYYY   ESTIMATED FILE SIZE                                            
//*******************************************************************           
//*   DEFAULTS  SORTWORKS 24 FILE-SIZE 00150000                                 
//*******************************************************************           
//*                                                                             
//SRTAGNTS DD  DSN=P10.PWGW0$02.WWG3.T,DISP=(,CATLG,DELETE),                    
//             LABEL=(,SUL),                                                    
//*             UNIT=(DISK,4),                                          RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS),                       025MCF91
//             SPACE=(CYL,(150,20),RLSE)                                        
//*                                                                             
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
//*                                                                     01040048
//SYSUDUMP DD  SYSOUT=D                                                         
//*---------------------------------------------------------------------MJ023881
//*PWGW0241 EXEC PGM=SCUP,REGION=4096K                                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(0),DISP=SHR,                RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$02.BCS.T,                                 RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(450,450),RLSE),                             RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0110),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0241 EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(0),DISP=SHR,                 RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$02.BCS.T,                                  RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(450,450),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)               RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0110),DISP=SHR                 RAINCODE
//SYSIN     DD  *                                                       RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
  INCLUDE COND=((17,2,PD,EQ,64),OR,(17,2,PD,EQ,0,AND,21,1,ZD,EQ,0))     RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------MN058927
//PWGWLCST EXEC PGM=SORT,REGION=6784K                                   MN058927
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                MN058927
//SYSOUT   DD  SYSOUT=*                                                 MN058927
//SORTIN   DD  DSN=P10.PWGW0$02.WWG3.T,DISP=SHR,LABEL=(,SUL)            MN058927
//SORTOUT  DD  DSN=P12.PWGW0$02.LTCLIFE.T,                              MN058927
//             LABEL=(,SUL),                                            MN058927
//             DISP=(,CATLG,DELETE),                                    MN058927
//             SPACE=(TRK,(700,700),RLSE),                              MN058927
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)               MN058927
//*                                                                     MN058927
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0230),DISP=SHR                  RAINCODE
//*---------------------------------------------------------------------MJ023881
//PWGWJHFN EXEC PGM=SORT,REGION=6784K                                   MN048334
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                MN048334
//SYSOUT   DD  SYSOUT=*                                                 MN048334
//SORTIN   DD  DSN=P12.PWGW0$01.WWGJP(0),DISP=SHR                       MN048334
//SORTOUT  DD  DSN=P12.PWGW0$02.LTCJHFN.T,                              MN048334
//             LABEL=(,SUL),                                            MN048334
//             DISP=(,CATLG,DELETE),                                    MN048334
//             SPACE=(TRK,(700,700),RLSE),                              MN048334
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)               MN048334
//*                                                                     MN048334
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0228),DISP=SHR                  MN048334
//*---------------------------------------------------------------------MN048334
//*                                                                     93MF0069
//PWGW0242 EXEC PGM=PNOWGS03,REGION=4096K,PARM=&SORT2                   MJ023881
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MJ023881
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MJ023881
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MJ023881
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                MJ023881
//*                                                                     MJ023881
//* SORTS DISPERSION OUTPUT AND PRODUCES INPUT TO AGENTS STATEMENT      MJ023881
//*                                                                     MJ023881
//INAGNTS  DD  DSN=P12.PWGW0$02.LTCLIFE.T,DISP=SHR,                     MN058927
//             LABEL=(,SUL)                                             MJ023881
//         DD  DSN=P12.PWGW0$02.BCS.T,DISP=SHR,                         MJ023881
//             LABEL=(,SUL)                                             MJ023881
//         DD  DSN=P12.PWGW0$02.LTCJHFN.T,DISP=SHR,                     MN048334
//             LABEL=(,SUL)                                             MN048334
//*                                                                     MJ023881
//SYSOUT   DD  SYSOUT=*                                                 MJ023881
//*******************************************************************   MJ023881
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD          MJ023881
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM              MJ023881
//*   IN THE FORMAT                                                     MJ023881
//*          SORT=XXYYYYYYYY                                            MJ023881
//*   XX         NUMBER OF SORTWORKS                                    MJ023881
//*   YYYYYYYY   ESTIMATED FILE SIZE                                    MJ023881
//*******************************************************************   MJ023881
//*   DEFAULTS  SORTWORKS 24 FILE-SIZE 00150000                         MJ023881
//*******************************************************************   MJ023881
//*                                                                     MJ023881
//SRTAGNTS DD  DSN=P12.PWGW0$02.LTCR.T,DISP=(,CATLG,DELETE),            MJ023881
//             LABEL=(,SUL),                                            MJ023881
//*             UNIT=(DISK,4),                                          RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS),                       MJ023881
//             SPACE=(CYL,(150,20),RLSE)                                MJ023881
//*                                                                     MJ023881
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
//*                                                                     MJ023881
//SYSUDUMP DD  SYSOUT=D                                                 MJ023881
//*---------------------------------------------------------------------MJ023881
//*PWGW0243 EXEC PGM=SCUP,REGION=4096K                                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$02.LTCR.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$02.COMM.LTCR(+1),                         RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(450,450),RLSE),                             RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0227),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0243 EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$02.LTCR.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$02.COMM.LTCR(+1),                          RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(450,450),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)               RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0227),DISP=SHR                 RAINCODE
//SYSIN     DD  *                                                       RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
  INCLUDE COND=(209,1,PD,EQ,9)                                          RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------MJ023881
//**********************************************************************AT050545
//* STEP TO EXCLUDE MSC AND OVERRIDE SALVAGE POLICIES FROM COMMISSION   AT050545
//* INPUT TO LFS COMPENSATION.                                          AT050545
//**********************************************************************AT050545
//PWGW0281 EXEC PGM=SORT,REGION=4096K                                   AT050545
//SYSPRINT DD  SYSOUT=*                                                 AT050545
//SYSOUT   DD  SYSOUT=*                                                 AT050545
//SORTIN   DD  DSN=P10.PWGW0$02.WWG3.T,DISP=SHR,                        AT050545
//             LABEL=(,SUL)                                             MN057636
//SORTOUT  DD  DSN=P10.PWGW0$02.WWG3.SORT.T,                            AT050545
//             DISP=(,CATLG,DELETE),                                    AT050545
//             LABEL=(,SUL),                                            MN057636
//             SPACE=(TRK,(2500,900),RLSE),                             MN057636
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               AT050545
//SORTWK01 DD  SPACE=(TRK,50)                                           AT050545
//SORTWK02 DD  SPACE=(TRK,50)                                           AT050545
//SORTWK03 DD  SPACE=(TRK,50)                                           AT050545
//SORTWK04 DD  SPACE=(TRK,50)                                           AT050545
//SORTWK05 DD  SPACE=(TRK,50)                                           AT050545
//SORTWK06 DD  SPACE=(TRK,50)                                           AT050545
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0230),DISP=SHR                  AT050545
//********************************************************************  AT050545
//** SCUPS WWG3.T FILE TO FILE WHICH IS USED AS INPUT FILE TO LCS-LFS*  AT050545
//** COMPENSATION TO HAVE POSTING DATE IN LFS DETAIL FILE.           *  AT050545
//********************************************************************  AT050545
//*SCUPLFS  EXEC PGM=SCUP,REGION=4096K,PARM=SELECT                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WWG3.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$02.COMP.DTLAB.T,                          RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(2500,900),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPLFS  EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WWG3.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$02.COMP.DTLAB.T,                           RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(2500,900),RLSE),                  RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------MG990176
//*  SCUP AGENCY 699 AND 499 AND CREATE THE CORPORATE PAYROLL FEEDS IN  MG990176
//*  THE REQUIRED FORMAT.                                               MG990176
//*---------------------------------------------------------------------MG990176
//*PWGW0245 EXEC PGM=SCUP,REGION=4096K,COND=(0,NE)                      RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WWG3.T,DISP=SHR                        RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.CPAYROLL.AGY(+1),                      RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=PROD1,SPACE=(CYL,(100,20),RLSE),                   RAINCODE
//*             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                       RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0204),DISP=SHR                 RAINCODE
//**     SELECT VALUE=(E,:499C:,77,2),                                  RAINCODE
//**                  (E,:699C:,77,2)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0245 EXEC PGM=SORT,REGION=4096K,COND=(0,NE)                       RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WWG3.T,DISP=SHR                         RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.CPAYROLL.AGY(+1),                       RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(100,20),RLSE),                    RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0204),DISP=SHR                 RAINCODE
//*     SELECT VALUE=(E,:499C:,77,2),                                   RAINCODE
//*                  (E,:699C:,77,2)                                    RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
  INCLUDE COND=(77,2,CH,EQ,X'499C',OR,                                  RAINCODE
                77,2,CH,EQ,X'699C')                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                     MG990176
//PWGW0246 EXEC PGM=PNOWGWCP,REGION=4096K                               MG990176
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MG990176
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MG990176
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MG990176
//** INPUT FILE                                                         MG990176
//AGTDD    DD  DSN=P11.PWGW0$02.CPAYROLL.AGY(+1),                       MG990176
//             DISP=SHR                                                 MG990176
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    MG990176
//             DISP=SHR                                                 MG990176
//OUTFILE1  DD DSN=P11.PWGW0$02.CPAYROLL.AGY499(+1),                    MG990176
//             DISP=(,CATLG,DELETE),                                    MG990176
//*            UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=100,DSORG=PS)               MG990176
//OUTFILE2  DD DSN=P11.PWGW0$02.CPAYROLL.AGY699(+1),                    MG990176
//             DISP=(,CATLG,DELETE),                                    MG990176
//*            UNIT=PROD1,SPACE=(TRK,(270,270),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(270,270),RLSE),                   RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=100,DSORG=PS)               SM000217
//SYSOUT   DD  SYSOUT=*                                                 MG990176
//SYSUDUMP DD  SYSOUT=*                                                 MG990176
//*                                                                     MG990176
//*-------------------------------------------------------------------- MG990176
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    MG990176
//*---------------------------------------------------------------------MG990176
//VERWD006 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        MG990176
//SYSPRINT DD SYSOUT=*                                                  MG990176
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 MG990176
//*                                                                     MG990176
//**********************************************************************DP000410
//*                                                                     DP000410
//* LOAD COMM_ACCOUNT TABLE FROM WWG3.T FILE                            DP000410
//* THIS TABLE WILL BE ACCESSED IN THE PWGW0600 PROC (PROGRAM : CASHBK) DP000410
//* TO PRODUCE THE CASHBOOK (WITH 10100 REPORTING-ELEMENTS SPLITTED)    DP000410
//**********************************************************************DP000410
//*                                                                     DP000410
//LOAD0 EXEC DB2JPLOA,SIZE=4096K,SYSTEM='DB21',                         DP000410
//          UID='ACCTLOAD',                                             DP000410
//          SYSREC='P10.PWGW0$02.WWG3.T',                               DP000410
//          SYSERR='P10.PWGW0$02.ACCT.SYSERR.T',                        DP000410
//          SYSMAP='P10.PWGW0$02.ACCT.SYSMAP.T',                        DP000410
//          SYSDISC='P10.PWGW0$02.ACCT.SYSDISC.T',                      DP000410
//          SYSUT1='P10.PWGW0$02.ACCT.SYSUT1.T',                        DP000410
//          SORTOUT='P10.PWGW0$02.ACCT.SORTOUT.T'                       DP000410
//DSNUPROC.SYSIN DD  DSN=SYS2.COMM.CTCLIB(ACCTPNCH),DISP=SHR            DP000410
//*                                                                     DP000410
//*-------------------------------------------------------------------- DP000410
//*                                                                     DP000410
//*---------------------------------------------------------------------DP000410
//*---- IMAGECOPY OF THE COMM_ACCOUNT DATABASE   -----------------------DP000410
//*---------------------------------------------------------------------DP000410
//*ACCTIMG1 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI103)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M3)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP101.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP101.FIC.CPY(+1),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT'                      RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------MG990176
//*====================================================================*04JC5723
//* CREATES EXTRACT FILE FROM COMMISSIONS HISTORY BACKUP FILE           04JC5723
//*====================================================================*04JC5723
//COMMCVT1 EXEC PGM=PNOWGW30,REGION=4096K                               04JC5723
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           04JC5723
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           04JC5723
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         04JC5723
//*                                                                     04JC5723
//COMMFILE DD  DSN=P11.PWGW0$01.WWG8.Y2K.X(0),                          04JC5723
//             DISP=SHR,LABEL=(,SUL)                                    04JC5723
//*                                                                     04JC5723
//LOADFILE DD  DSN=P12.PWGW0$02.WWG8.T,                                 04JC5723
//             DISP=(NEW,CATLG,DELETE),                                 04JC5723
//             SPACE=(CYL,(60,30),RLSE),                                04JC5723
//*            DCB=(RECFM=FB,LRECL=121)                                 AS218443
//             DCB=(RECFM=FB,LRECL=122)                                 AS218443
//*                                                                     04JC5723
//SYSPRINT DD  SYSOUT=*                                                 04JC5723
//SYSOUT   DD  SYSOUT=*                                                 04JC5723
//SYSUDUMP DD  SYSOUT=*                                                 04JC5723
//*                                                                     04JC5723
//*====================================================================*04JC5723
//* LOAD TCOMM_TRANS_FILE  FROM WWG8.T FILE                             04JC5723
//* THIS TABLE IS USED FOR USER QUERIES ONLY                            04JC5723
//*====================================================================*04JC5723
//LOAD1 EXEC DB2JPLOA,SIZE=4096K,SYSTEM='DB21',                         04JC5723
//          UID='TRANLOAD',                                             04JC5723
//          SYSREC='P12.PWGW0$02.WWG8.T',                               04JC5723
//          SYSERR='P10.PWGW0$02.TRAN.SYSERR.T',                        04JC5723
//          SYSMAP='P10.PWGW0$02.TRAN.SYSMAP.T',                        04JC5723
//          SYSDISC='P10.PWGW0$02.TRAN.SYSDISC.T',                      04JC5723
//          SYSUT1='P10.PWGW0$02.TRAN.SYSUT1.T',                        04JC5723
//          SORTOUT='P10.PWGW0$02.TRAN.SORTOUT.T'                       04JC5723
//*                                                                     04JC5723
//DSNUPROC.SYSIN DD  DSN=SYS2.COMM.CTCLIB(TRANPNCH),DISP=SHR            04JC5723
//*                                                                     04JC5723
//*====================================================================*04JC5723
//* IMAGECOPY OF THE TCOMM_TRANS_FILE TABLE                             04JC5723
//*====================================================================*04JC5723
//*TRANIMG1 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=TRANIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(DCOMI111)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(DCOMI1MB)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP111.FIC(+1),              RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP111.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.TCOMM_TRANS_FILE'                  RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------MG990176
//AGTSTMT  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           03DP0305
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           03DP0305
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           03DP0305
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         03DP0305
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03DP0305
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03DP0305
//SYS002   DD  DSN=P10.PWGW0$02.WWWW(+1),                               03DP0305
//             DISP=(,CATLG,DELETE),                                    03DP0305
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),           RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FBSA,DSORG=PS),            RAINCODE
//*            UNIT=PROD1,SPACE=(TRK,(1500,250),RLSE)                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1500,250),RLSE)                   RAINCODE
//SYS003   DD  DSN=P12.PWGW0$02.OUT1099(+1),                            03DP0305
//             DISP=(,CATLG,DELETE),                                    03DP0305
//             DCB=(MODELDCB,LRECL=50,RECFM=FB,DSORG=PS),               03DP0305
//*            UNIT=PROD1,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     RAINCODE
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    03DP0305
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            03DP0305
//SYSOUT   DD  SYSOUT=*                                                 03DP0305
//SYSTSPRT DD  SYSOUT=*                                                 03DP0305
//SYSUDUMP DD  SYSOUT=D                                                 03DP0305
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0609),DISP=SHR                  03DP0305
//*                                                                     03DP0305
//*---------------------------------------------------------------------03DP0305
//**********************************************************************03DP0305
//*     DELETE/DEFINE THE VISS2.PWGW0$02.OUT1099                       *03DP0305
//**********************************************************************03DP0305
//DEF1099  EXEC PGM=IDCAMS,REGION=128K                                  03DP0305
//SYSPRINT DD  SYSOUT=*                                                 03DP0305
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(PWGW001C),DISP=SHR                 C090MIG5
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(PWGW001C),DISP=SHR                   C090MIG5
//*                                                                     03DP0305
//RCGEN2   EXEC PGM=RCGEN,PARM='U0222',COND=(0,EQ,DEF1099)              03DP0305
//**********************************************************************03DP0305
//*  REPRO THE FLAT FILE INTO VISS2.PWGW0$02.OUT1099                   *03DP0305
//**********************************************************************03DP0305
//RPRO1099  EXEC PGM=IDCAMS,REGION=1024K                                03DP0305
//SYSPRINT  DD  SYSOUT=*                                                03DP0305
//*                                                                     03DP0305
//INDD    DD  DSN=P12.PWGW0$02.OUT1099(+1),DISP=SHR                     03DP0305
//OUTDD   DD  DSN=VISS2.PWGW0$02.OUT1099,DISP=OLD                       03DP0305
//*                                                                     03DP0305
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWD00T2),DISP=SHR                 C090MIG5
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWD00T2),DISP=SHR                   C090MIG5
//*                                                                     03DP0305
//RCGEN3    EXEC PGM=RCGEN,PARM='U0333',COND=(0,EQ,RPRO1099)            03DP0305
//*-------------------------------------------------------------------- 03DP0305
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    03DP0305
//*---------------------------------------------------------------------03DP0305
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        03DP0305
//SYSPRINT DD SYSOUT=*                                                  03DP0305
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGW001V),DISP=SHR                  C090MIG5
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWGW001V),DISP=SHR                    C090MIG5
//*                                                                     03DP0305
//*---------------------------------------------------------------------03DP0305
//*---------------------------------------------------------------------03DP0305
//DISBREP  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           03DP0305
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           03DP0305
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           03DP0305
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         03DP0305
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03DP0305
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03DP0305
//SYS002   DD  DSN=P11.PWGW0$02.CDRT(+1),                               03DP0305
//             DISP=(,CATLG,DELETE),                                    03DP0305
//             DCB=(MODELDCB),                                          03DP0305
//*            UNIT=PROD1,SPACE=(TRK,(100,25),RLSE)                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE)                     RAINCODE
//IN1099   DD  DSN=VISS2.PWGW0$02.OUT1099,DISP=SHR                      03DP0305
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    03DP0305
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            03DP0305
//SYSOUT   DD  SYSOUT=*                                                 03DP0305
//SYSTSPRT DD  SYSOUT=*                                                 03DP0305
//SYSUDUMP DD  SYSOUT=D                                                 03DP0305
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0610),DISP=SHR                  03DP0305
//*---------------------------------------------------------------------03DP0305
//**********************************************************************03DP0305
//**********************************************************************01OF0720
//* THIS STEP CREATES THE DATEPARM FILE, USED IN THE AGENTS STATEMENT  *01OF0720
//**********************************************************************01OF0720
//*                                                                     01OF0720
//PWGW0247 EXEC PGM=PNOWGW24,REGION=4096K,PARM='&DATE'                  01OF0720
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0720
//OUTFILE  DD  DSN=P11.PWGW0$02.DATEPARM(+1),                           01OF0720
//             DISP=(,CATLG,CATLG),                                     01OF0720
//*            UNIT=PROD1,SPACE=(TRK,(20,10),RLSE)                      RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(20,10),RLSE)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 01OF0720
//SYSUDUMP DD  SYSOUT=*                                                 01OF0720
//*                                                                     01OF0720
//*                                                                     01OF0720
//PWGW0250 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           01OF0720
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           01OF0720
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//*                                                                             
//*                GA AGENTS STATEMENT                                  01OF0720
//*                                                                             
//*                                                                     01OF0777
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,                           JM981158
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    MG990176
//             DISP=SHR                                                 JM981158
//*                                                                             
//DATEPARM DD  DSN=P11.PWGW0$02.DATEPARM(+1),DISP=SHR                   01OF0720
//*                                                                     01OF0720
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    JM981158
//*                                                                             
//**********************************************************************099MCF91
//*  MGROUP ENTITY FLAT FILE SORTED BY SORTED BY PRODUCER-ENTITY-ID     099MCF91
//*   PRODUCER-ENTITY-ID (VALUES: 1 = ENTITY, 2 = PRODUCER).            099MCF91
//*                                                                     099MCF91
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR                    99DL0090
//*                                                                     099MCF91
//**********************************************************************099MCF91
//*                                                                     045BED94
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              045BED94
//*                                                                     045BED94
//* SYS001 IS THE INPUT COMMISSION RECORDS FOR THE AGENTS STATEMENT     099MCF91
//SYS001   DD  DSN=P10.PWGW0$02.WWG3.T,                                         
//             DISP=(SHR,DELETE,KEEP),                                          
//             LABEL=(,SUL)                                                     
//*                                                                             
//* SYS002 IS THE OUTPUT AGENTS STATEMENT                               099MCF91
//*SYS002   DD  DSN=P10.PWGW0$02.WWWW(+1),DISP=(,CATLG,DELETE),         03DP0305
//SYS002   DD  DSN=P12.PWGW0$02.WWWW.OLD(+1),DISP=(,CATLG,DELETE),      03DP0305
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),           RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FBSA,DSORG=PS),            RAINCODE
//*            UNIT=PRINT,SPACE=(TRK,(1500,250),RLSE)                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1500,250),RLSE)                   RAINCODE
//*                                                                             
//* MSTATMNT IS A COMMA DELIMETED FILE TO BE DOWN LOADED TO A PC        099MCF91
//*          THIS FILE IS NON GENERATIONAL FOR USER DOWNLOADING EASE.   099MCF91
//MSTATMNT DD  DSN=P10.PWGW0$02.WMSTT.Y2K,                              099MCF91
//             DISP=(,CATLG,DELETE),                                    099MCF91
//*            UNIT=PROD1,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(500,200),RLSE),                              97MFM808
//             DCB=(MODELDCB,LRECL=50,RECFM=FB,DSORG=PS)                SD033357
//*                                                                             
//* M2STATMT IS A NEW FILE CREATED FOR DOWNLOAD TO A PC                 99TS0160
//* THIS WAS CREATED FOR THE DEFERRED COMP REWRITE PROJECT              99TS0160
//M2STATMT DD  DSN=P11.PWGW0$02.WMSTT2(+1),                             99TS0160
//             DISP=(,CATLG,DELETE),                                    99TS0160
//*            UNIT=PROD1,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(500,200),RLSE),                              99TS0160
//             DCB=(MODELDCB,LRECL=155,RECFM=FB,DSORG=PS)               99TS0160
//*                                                                     99TS0160
//SYS003   DD  DSN=P11.PWGW0$02.WWGB(+1),DISP=(,CATLG,DELETE),                  
//             LABEL=(,SUL),                                                    
//*            UNIT=PROD1,SPACE=(TRK,(500,100),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(500,100),RLSE),                   RAINCODE
//             DCB=(MODELDCB,LRECL=4800,RECFM=F,DSORG=PS)               025MCF91
//*       WEEKLY GA TOTALS GOES TO PWGW0$03 FOR PGM PNOWGW16.                   
//*                                                                             
//DD5      DD  DSN=P11.PWGW0$02.WWGCD(+1),DISP=(,CATLG,DELETE),                 
//             LABEL=(,SUL),                                                    
//*            UNIT=PROD1,SPACE=(TRK,(500,100),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(500,100),RLSE),                   RAINCODE
//*            DCB=(MODELDCB,LRECL=2019,RECFM=FB,DSORG=PS)              DP990821
//*            DCB=(MODELDCB,LRECL=2739,RECFM=FB,DSORG=PS)              DP990821
//*            DCB=(MODELDCB,LRECL=3039,RECFM=FB,DSORG=PS)              DP990958
//*            DCB=(MODELDCB,LRECL=3049,RECFM=FB,DSORG=PS)              MG990176
//             DCB=(MODELDCB,LRECL=3449,RECFM=FB,DSORG=PS)              DP000038
//*                                                                             
//*       AGENCY TOTALS FILE WILL MERGED WITH P&C FILE BEFORE GOES TO           
//*       TURN AROUND PROCESS - PNOWGW12                                        
//*                                                                             
//*---------------------------------------------------------------------166RPJ92
//*  AGENT STATEMENTS TO BE DOWNLOADED TO PARADOX DATABASE              166RPJ92
//*---------------------------------------------------------------------166RPJ92
//PCSTMNT  DD  DSN=P11.PWGW0$02.PRDX.Y2K(+1),                           166RPJ92
//             DISP=(,CATLG,DELETE),                                    166RPJ92
//*            UNIT=PROD1,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                              97MFM808
//             DCB=(MODELDCB,LRECL=265,RECFM=FB,DSORG=PS)               166RPJ92
//*                                                                     166RPJ92
//MGCOMM   DD  DSN=P10.PWGW0$02.WMGS.T,                                 93MF0069
//             DISP=(,CATLG,DELETE),                                    93MF0069
//             LABEL=(,SUL),                                            93MF0069
//             SPACE=(TRK,(1500,450),RLSE),                             97MFM808
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        93MF0069
//*                                                                     00098000
//*                                                                     166RPJ92
//SYSTSPRT DD  SYSOUT=*                                                 01OF0720
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//ABNLDUMP DD  DUMMY                                                    01OF0720
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0221),DISP=SHR                  01OF0720
//*                                                                             
//*-------------------------------------------------------------------- JM981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    JM981158
//*---------------------------------------------------------------------JM981158
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 JM981158
//*                                                                     JM981158
//*---------------------------------------------------------------------JM981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    JM981158
//*---------------------------------------------------------------------JM981158
//VERWDOB1 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWDOBT2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWDOBT2),DISP=SHR                    C090MIG8
//*                                                                     JM981158
//*---------------------------------------------------------------------187LOK90
//*    SCUP AGENT STATEMENTS TO DATA SET P11.PWGW0$02.WWGE(+1) TO       187LOK90
//*      PRINT ON MICROFICHE                                            187LOK90
//*---------------------------------------------------------------------187LOK90
//*PWGW0255 EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WWWW(+1),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WWGE(+1),                              RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),           RAINCODE
//*             UNIT=PRINT,SPACE=(TRK,(1000,250),RLSE)                  RAINCODE
//**       AGENTS STATEMENT - TO MICROFICHE                             RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0255 EXEC PGM=SORT,REGION=320K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WWWW(+1),DISP=SHR                       RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.WWGE(+1),                               RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                   RAINCODE
//*       AGENTS STATEMENT - TO MICROFICHE                              RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------187LOK90
//*   PRINT AGENT STATEMENTS ON MICROFICHE - P11.PWGW0$02.WWGE(+1)      187LOK90
//*---------------------------------------------------------------------187LOK90
//*DXUTIL   EXEC PGM=JHDXUTIL,REGION=512K,COND=(4,LT)          4769DC01 CQI52044
//*UTILIST  DD  SYSOUT=*                                       187LOK90 CQI52044
//*DXPARMS  DD  DSN=JH.DXUTIL.SETUPLIB(DXPARMS),               187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*PARMSIN  DD  DSN=JH.DXUTIL.SETUPLIB(WWGE),                  187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*PRTFILE  DD  DSN=P11.PWGW0$02.WWGE(+1),                     187LOK90 CQI52044
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA),           187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*COMOUT   DD  SYSOUT=G,                                      187LOK90 CQI52044
//*             DCB=(DSORG=PS,LRECL=150,RECFM=FBSA)            025MCF91 CQI52044
//*GTPLIB   DD  DSN=JH.COM.GTPLIB(WWGE),                       187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*                                                                     187LOK90
//*---------------------------------------------------------------------MG990176
//PWGW0256 EXEC PGM=PNOWG699,REGION=4096K,COND=(4,LT)                   4769DC01
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MG990176
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MG990176
//INFILE   DD  DSN=P12.PWGW0$02.WWWW.OLD(+1),DISP=SHR                   03DP0305
//OUTFILE  DD  DSN=P10.PWGW0$02.WWWW.AGY699(+1),                        MG990176
//             DISP=(,CATLG,DELETE),                                    MG990176
//             UNIT=PROD1,SPACE=(TRK,(300,50),RLSE),                    MG990176
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS)            RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FBSA,DSORG=PS)             RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 MG990176
//*                                                                     MG990176
//*---------------------------------------------------------------------099MCF91
//*    BACKUP MGROUP PC STATEMENT FILE                                  099MCF91
//*                                                                     099MCF91
//*PWGW0260 EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WMSTT.Y2K,DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WMSTBU(+1),                            RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=PROD1,                                             RAINCODE
//*             SPACE=(TRK,(1000,450),RLSE),                            RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=377,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0260 EXEC PGM=SORT,REGION=320K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WMSTT.Y2K,DISP=SHR                      RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.WMSTBU(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(1000,450),RLSE),                             RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=377,RECFM=FB)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------086MCF93
//*------ SCUP OFF ALL COMMISSION RECORDS WHERE THE COMMISSION AGENCY   086MCF93
//*       IS GREATER THAN 700 (MGROUP).                                 086MCF93
//*                                                                     086MCF93
//* STEP PWDWG2XX USES AN EXITDD WHICH EXECUTES A COBOL PROGRAM.        086MCF93
//* THE PGM NAME IS PNOWXMGR, THE SOURCE IS IN SYS2.PNO2.SOURCLIB AND   086MCF93
//*                           THE LINK   IS IN SYS2.PNO2.LINKLIB        086MCF93
//*---------------------------------------------------------------------086MCF93
//*                                                                     086MCF93
//*PWGW0210 EXEC PGM=SCUP,REGION=1024K,COND=(4,LT)                      RAINCODE
//**STEPLIB  DD  DSN=ES1.COB74.R2V4.COBLIB,DISP=SHR                     RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0203),                         RAINCODE
//*             DISP=SHR                                                RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WMGS.T,                                RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WWMR(+1),                              RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             UNIT=PROD1,                                             RAINCODE
//*             SPACE=(TRK,(700,350),RLSE),                             RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)              RAINCODE
//**                                                                    RAINCODE
//*EXITDD   DD  DSN=SYS2.COMM.LINKLIB,                                  RAINCODE
//*             DISP=SHR                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH COBOL                                      RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGWSCSR EXEC PGM=SORT,COND=(4,LT)                                    RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WMGS.T,                                 RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT   DD  DSN=P11.PWGW0$02.WWMR(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(700,350),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               RAINCODE
//SYSIN DD *                                                            RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//PWGW0210 EXEC PGM=PNOWXMGR,REGION=1024K,COND=(4,LT)                   RAINCODE
//*STEPLIB  DD  DSN=ES1.COB74.R2V4.COBLIB,DISP=SHR                      RAINCODE
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//SYSUT1   DD  DSN=P10.PWGW0$02.WMGS.T,                                 RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//*                                                                     RAINCODE
//SYSUT2   DD  DSN=P11.PWGW0$02.WWMR(+1),                               RAINCODE
//             DISP=OLD,                                                RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*                                                                     RAINCODE
//*PWGW0212 EXEC PGM=SCUP,REGION=4096K,COND=(4,LT)                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$02.WWMR(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WWMR.ELEM1(+1),                        RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(800,20),RLSE),                   RAINCODE
//*             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                       RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0222),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=*                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0212 EXEC PGM=SORT,REGION=4096K,COND=(4,LT)                       RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$02.WWMR(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.WWMR.ELEM1(+1),                         RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(800,20),RLSE),                    RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        RAINCODE
//*   SELECT VALUE=(E,'1',10,1)                                         RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0222),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//*PWGW0214 EXEC PGM=SCUP,REGION=4096K,COND=(4,LT)                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$02.WWMR(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WWMR.ELEM6(+1),                        RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(800,20),RLSE),                   RAINCODE
//*             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                       RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0223),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=*                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0214 EXEC PGM=SORT,REGION=4096K,COND=(4,LT)                       RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$02.WWMR(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT   DD  DSN=P11.PWGW0$02.WWMR.ELEM6(+1),                        RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(800,20),RLSE),                    RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0223),DISP=SHR                 RAINCODE
//SYSIN     DD  *                                                       RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
  INCLUDE COND=(10,1,ZD,EQ,6)                                           RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//*******************************************************************   01OF0720
//**THIS STEPS ADDS THE ERA AMOUNT INTO THE CORRESPONDING COMMISSION*   01OF0720
//**AMOUNT AND THE ERA RECORDS ARE OMITTED FROM THE COMM OUTPUT.    *   01OF0720
//*******************************************************************   01OF0720
//PWGW0216 EXEC PGM=PNOWERA2,REGION=4096K                               01OF0720
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0720
//MCOMMIN  DD  DSN=P11.PWGW0$02.WWMR.ELEM1(+1),DISP=SHR,                01OF0720
//             LABEL=(,SUL)                                             01OF0720
//MCOMMOUT DD  DSN=P11.PWGW0$02.WWMR.ELEM1.COMMERA(+1),                 01OF0720
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    01OF0720
//*            UNIT=PROD1,SPACE=(TRK,(800,20),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(800,20),RLSE),                    RAINCODE
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        01OF0720
//*                                                                     01OF0720
//SYSUDUMP DD  SYSOUT=*                                                 01OF0720
//*                                                                     01OF0720
//*******************************************************************   086MCF93
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD          086MCF93
//*   SHOULD MORE OR LESS SPACE BE REQF UXD INCLUDE A PARM              086MCF93
//*   IN THE FORMAT                                                     086MCF93
//*          SORT=XXYYYYYYYY                                            086MCF93
//*   XX         NUMBER OF SORTWORKS                                    086MCF93
//*   YYYYYYYY   ESTIMATED FILE SIZE                                    086MCF93
//*******************************************************************   086MCF93
//*   DEFAULTS  SORTWORKS 24 FILE-SIZE 00150000                         086MCF93
//*******************************************************************   086MCF93
//*                                                                     086MCF93
//PWGW0220 EXEC PGM=PNOWGMS3,REGION=4096K,COND=(4,LT),PARM=&SORT1       4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           086MCF93
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         086MCF93
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                086MCF93
//*                                                                     086MCF93
//* SORTS MGROUP COMMISSION RECORDS FOR INPUT TO MGROUP                 086MCF93
//* AGENTS STATEMENTS                                                   086MCF93
//*                                                                     086MCF93
//INMGROUP DD  DSN=P11.PWGW0$02.WWMR.ELEM1.COMMERA(+1),                 01OF0720
//             DISP=SHR,                                                01OF0720
//             LABEL=(,SUL)                                             01OF0720
//         DD  DSN=P11.PWGW0$02.WWMR.ELEM6(+1),                         01OF0720
//             DISP=SHR,                                                01OF0720
//             LABEL=(,SUL)                                             01OF0720
//*                                                                     086MCF93
//SYSOUT   DD  SYSOUT=*                                                 086MCF93
//*                                                                     086MCF93
//SRTGROUP DD  DSN=P10.PWGW0$02.WWMSR.T,                                086MCF93
//             DISP=(,CATLG,DELETE),                                    086MCF93
//             LABEL=(,SUL),                                            086MCF93
//*            UNIT=(DISK,4),                                           RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             SPACE=(CYL,(150,10),RLSE),                               086MCF93
//             DCB=(LRECL=679,RECFM=FB,DSORG=PS)                        086MCF93
//*                                                                     086MCF93
//SYSUDUMP DD  SYSOUT=D                                                 086MCF93
//*                                                                     086MCF93
//*            MGROUP AGENTS STATEMENT                                  086MCF93
//PWGW0230 EXEC PGM=PNOWGM03,REGION=4M,PARM='B ',COND=(4,LT)            4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           086MCF93
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         086MCF93
//*INPUT                                                                086MCF93
//MGRPCOMM DD  DSN=P10.PWGW0$02.WWMSR.T,                                086MCF93
//             DISP=SHR,                                                DS000078
//             LABEL=(,SUL)                                             086MCF93
//*                                                                     086MCF93
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,                           MG990176
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    MG990176
//             DISP=SHR                                                 JM981158
//*                                                                     086MCF93
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,                            99DL0090
//             DISP=SHR                                                 086MCF93
//*                                                                     086MCF93
//*GRPFILE DD  DSN=VDUS2.COMM.MGROUP,DISP=SHR                                   
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000293
//*                                                                     086MCF93
//*VARIABLE AND NON VARIABLE PAYEE TABLES.                              93MF0069
//NVPAYT   DD  DSN=P18.PWGW0$02.CKET(0),DISP=SHR                        93MF0069
//VPAYT    DD  DSN=P18.PWGW0$02.VARI(0),DISP=SHR                        93MF0069
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//*                                                                     086MCF93
//*OUTPUT                                                               086MCF93
//MGRPSTMT DD  DSN=P10.PWGW0$02.WWMS(+1),                               086MCF93
//             DISP=(,CATLG,DELETE),                                    086MCF93
//             SPACE=(TRK,(1000,250),RLSE),                             086MCF93
//*            DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS)             RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FBSA,DSORG=PS)             RAINCODE
//*                                                                     086MCF93
//*                                                                     086MCF93
//MPAYOUT  DD  DSN=P11.PWGW0$02.MPAY(+1),                               93MF0069
//             DISP=(,CATLG,DELETE),                                    93MF0069
//*            UNIT=PRINT,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(100,25),RLSE),                               93MF0069
//             DCB=(MODELDCB,LRECL=150,RECFM=FBA,DSORG=PS)              93MF0069
//*                                                                     93MF0069
//DMPAYOUT DD  DSN=P12.PWGW0$02.MPAY.COMMDEL(+1),                       RA080705
//             DISP=(,CATLG,DELETE),                                    RA080705
//             SPACE=(TRK,(100,25),RLSE),                               RA080705
//             DCB=(MODELDCB,LRECL=173,RECFM=FB,DSORG=PS)               RA080705
//MGRPREC  DD  DSN=P11.PWGW0$02.MGRP(+1),                               PR990574
//             DISP=(,CATLG,DELETE),                                    PR990574
//*            UNIT=PROD1,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(100,25),RLSE),                               PR990574
//*            DCB=(MODELDCB,LRECL=270,RECFM=FB,DSORG=PS)               MJ014020
//*            DCB=(MODELDCB,LRECL=271,RECFM=FB,DSORG=PS)               MJ014020
//             DCB=(MODELDCB,LRECL=275,RECFM=FB,DSORG=PS)               MN017810
//*                                                                     93MF0069
//MGRPSDR  DD  DSN=P12.PWGW0$02.WWMS.COMMADEL(+1),                      RA079057
//             DISP=(,CATLG,DELETE),                                    RA079057
//*            UNIT=PROD1,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(100,25),RLSE),                               RA079057
//*            DCB=(MODELDCB,LRECL=644,RECFM=FB,DSORG=PS)               PS204481
//             DCB=(MODELDCB,LRECL=648,RECFM=FB,DSORG=PS)               PS204481
//*                                                                     RA079057
//SYSOUT   DD  SYSOUT=*                                                 086MCF93
//SYSUDUMP DD  SYSOUT=D                                                 086MCF93
//ABNLDUMP DD  DUMMY                                                    086MCF93
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE P12.PWGW0$02.WWMS.COMMADEL 
//*---------------------------------------------------------------------  
//EMTCHK01 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=P12.PWGW0$02.WWMS.COMMADEL(+1),DISP=SHR         RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK01),EVEN),PARM='U999'                 
//* 
//*---------------------------------------------------------------------DS000401
//*-  NEW STEPS TO CREATE INTERFACE FILE TO M HOLDINGS SECURITIES       DS000401
//*-  CAESAR SYSTEM.                                                    DS000401
//*-  IF STEP PWGW0225 OR PWGW0226 ABENDS AND NO SOLUTION CAN BE        DS000401
//*-  FOUND DO NOT ALLOW PWGW0#09, PWGW0#10, OR PWGW0#11 TO RUN         DS000401
//*-  THEY WILL FAIL.                                                   DS000401
//*---------------------------------------------------------------------DS000401
//*PWGW0225 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WWMSR.T,DISP=SHR                       RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$02.CAESAR.T,                              RAINCODE
//*             UNIT=DEBUG,DISP=(,CATLG,DELETE),                        RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DCB=(MODELDCB),                                         RAINCODE
//*             SPACE=(TRK,(10,10),RLSE)                                RAINCODE
//** SELECT VALUE=(E,:4C:,209,1),                                       RAINCODE
//**              (E,:7C:,209,1)                                        RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0220),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0225 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WWMSR.T,DISP=SHR                        RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$02.CAESAR.T,                               RAINCODE
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DCB=(MODELDCB),                                          RAINCODE
//             SPACE=(TRK,(10,10),RLSE)                                 RAINCODE
//* SELECT VALUE=(E,:4C:,209,1),                                        RAINCODE
//*              (E,:7C:,209,1)                                         RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0220),DISP=SHR                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
  INCLUDE COND=(209,1,CH,EQ,X'4C',OR,209,1,CH,EQ,X'7C')                 RAINCODE
/*                                                                      RAINCODE
//*                                                                     DS000401
//PWGW0226 EXEC PGM=PNOWGM04,REGION=4M                                  DS000401
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS000401
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS000401
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS000401
//*INPUT                                                                DS000401
//MGRPCOMM DD  DSN=P10.PWGW0$02.CAESAR.T,                               DS000401
//             DISP=SHR,                                                DS000401
//             LABEL=(,SUL)                                             DS000401
//*                                                                     DS000401
//**ISSGROUK** MGROUP AGENT FILE                                        DS000401
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000401
//*                                                                     DS000401
//*OUTPUT                                                               DS000401
//MCAESAR  DD  DSN=P10.PWGW0$02.MGCAESAR.T,                             02MK2141
//             DISP=(,CATLG,DELETE),                                    DS000401
//*            UNIT=PROD1,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(100,25),RLSE),                               DS000401
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                         02MK2141
//*                                                                     DS000401
//SYSOUT   DD  SYSOUT=*                                                 DS000401
//SYSUDUMP DD  SYSOUT=*                                                 DS000401
//ABNLDUMP DD  DUMMY                                                    DS000401
//********************************************************************* 02MK2141
//* MERGE AND SORT THE MGROUP COMMON POLICY EXTRACTS (CPE) FILES        02MK2141
//********************************************************************* 02MK2141
//PWGW02S1 EXEC PGM=SORT,REGION=6784K,COND=(4,LT)                       02MK2141
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                02MK2141
//SYSOUT   DD  SYSOUT=*                                                 02MK2141
//SORTIN   DD  DSN=AC1.UVSUR$D2.BACKUP.VSDCP(0),DISP=SHR                02MK2141
//         DD  DSN=AC1.UVCOL$D4.BACKUP.CPVCOL(0),DISP=SHR               02MK2141
//         DD  DSN=AC1.UVCOL$D4.BACKUP.CPSVUL(0),DISP=SHR               02MK2141
//         DD  DSN=AC1.UVCOL$D4.BACKUP.CPMEVL(0),DISP=SHR               02MK2141
//         DD  DSN=AC1.UMGNA$D4.CPMGNA(0),DISP=SHR                      02MK2141
//         DD  DSN=AC1.UMGNA$D4.CPMGNJ(0),DISP=SHR                      02MK2141
//         DD  DSN=RE1.PLNKD$RW.FULL(0),DISP=SHR                        02MK2141
//SORTOUT  DD  DSN=P10.PWGW0$02.CPEEXT.T,                               02MK2141
//             DISP=(,CATLG,DELETE),                                    02MK2141
//*            UNIT=PROD1,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                         02MK2141
//*                                                                     02MK0797
//*    INREC FIELDS=(1:1,37,38:50)                                      02MK0797
//*    SORT FIELDS=(8,9,CH,A)        POLICY NUMBER                      02MK0797
//*      INCLUDE COND=(36,2,PD,EQ,3) CLIENT-ID = 3                      02MK0797
//*    OUTFIL CONVERT,                                                  02MK0797
//*      OUTREC=(1:5,78)                                                02MK0797
//*   END                                                               02MK0797
//*                                                                     02MK0797
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0224),DISP=SHR                  02MK2141
//*---------------------------------------------------------------------02MK2141
//********************************************************************* 02MK2141
//* SORT THE CAESAR FILE BY POLICY NUMBER TO MATCH CPE FILES            02MK2141
//********************************************************************* 02MK2141
//PWGW02S2 EXEC PGM=SORT,REGION=6784K,COND=(4,LT)                       02MK2141
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                02MK2141
//SYSOUT   DD  SYSOUT=*                                                 02MK2141
//SORTIN   DD  DSN=P10.PWGW0$02.MGCAESAR.T,DISP=SHR                     02MK2141
//SORTOUT  DD  DSN=P10.PWGW0$02.CAESAR.SORTED.T,                        02MK2141
//             DISP=(,CATLG,DELETE),                                    02MK2141
//*            UNIT=PROD1,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                         02MK2141
//*                                                                     02MK0797
//*  SORT FIELDS=(71,9,CH,A)         POLICY NUMBER                      02MK0797
//*                                                                     02MK0797
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0225),DISP=SHR                  02MK2141
//*---------------------------------------------------------------------02MK2141
//********************************************************************* 02MK2141
//*PGM PNOWGM06 RETRIEVES MGROUP POLICY OWNER NAME FROM THE  CPE        02MK2141
//*FILE OR THE VLI IMS MASTER FILE.                                     02MK2141
//********************************************************************* 02MK2141
//*                                                                     02MK2141
//PWGW0227 EXEC PGM=DFSRRC00,REGION=4700K,TIME=60,                      02MK2141
//*      PARM='DBB,PNOWGM06,RIDSRALL,,,,,,N,,,,,Y'                      RAINCODE
//      PARM='DLI,PNOWGM06,RIDSRALL,64,,,,,,,,,,IMS1,,,,,,'             RAINCODE
//*                                                                     02MK2141
//*        IMS1RES MUST PRECEDE THE DB2 LIBRARIES                       02MK2141
//*                                                                     02MK2141
//STEPLIB  DD  DSN=IMS1RES,DISP=SHR                                     02MK2141
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           02MK2141
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           02MK2141
//*        DD  DSN=SYS2.RIDS.LINKLIB,DISP=SHR                           02MK2141
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         02MK2141
//SYSOUT   DD  SYSOUT=*                                                 02MK2141
//SYSUDUMP DD  SYSOUT=*                                                 02MK2141
//SYSABOUT DD  SYSOUT=*                                                 02MK2141
//DFSRESLB DD  DSN=IMS1RES,DISP=SHR                                     02MK2141
//IMSACB   DD  DSN=IMS1.ACBLIB,DISP=SHR                                 02MK2141
//IEFRDER  DD  DUMMY,                                                   02MK2141
//             DCB=(MODELDCB,BLKSIZE=30000,OPTCD=W)                     02MK2141
//*FSVSAMP DD  DSN=IMS1.COPYLIB(VSRIDS00),DISP=SHR                      C090MIG1
//DFSVSAMP DD  DSN=SYS2.ESD.CTCLIB(VSRIDS00),DISP=SHR                   C090MIG1
//DFSSTAT  DD  SYSOUT=*                                                 02MK2141
//CPEFILE  DD  DSN=P10.PWGW0$02.CPEEXT.T,DISP=SHR                       02MK2141
//CESFILE  DD  DSN=P10.PWGW0$02.CAESAR.SORTED.T,DISP=SHR                02MK2141
//OUTFILE  DD  DSN=P10.PWGW0$02.CAESAR.PNOWGM06.T,                      02MK2141
//             DISP=(,CATLG,DELETE),                                    02MK2141
//*            UNIT=PROD1,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                         02MK2141
//VMSV0RM1 DD  DSN=IMS1.VMSV0RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV1RM1 DD  DSN=IMS1.VMSV1RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV2RM1 DD  DSN=IMS1.VMSV2RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV3RM1 DD  DSN=IMS1.VMSV3RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV4RM1 DD  DSN=IMS1.VMSV4RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV5RM1 DD  DSN=IMS1.VMSV5RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV6RM1 DD  DSN=IMS1.VMSV6RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV7RM1 DD  DSN=IMS1.VMSV7RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV8RM1 DD  DSN=IMS1.VMSV8RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSV9RM1 DD  DSN=IMS1.VMSV9RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSVARM1 DD  DSN=IMS1.VMSVARM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSVBRM1 DD  DSN=IMS1.VMSVBRM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VMSUBRM1 DD  DSN=IMS1.VMSUBRM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VFIF0RM1 DD  DSN=IMS1.VFIF0RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VFIF1RM1 DD  DSN=IMS1.VFIF1RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VFIF2RM1 DD  DSN=IMS1.VFIF2RM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VFIFARM1 DD  DSN=IMS1.VFIFARM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//VFIFBRM1 DD  DSN=IMS1.VFIFBRM1,DISP=SHR,DCB=BUFNO=15                  02MK2141
//*                                                                     02MK2141
//*                                                                     02MK2141
//********************************************************************* 02MK2141
//* SORT THE CAESAR FILE BY ORIGINAL MGROUP SORT SEQUENCE TO FTP        02MK2141
//*******************************************************************   02MK2141
//PWGW02S3  EXEC PGM=SORT,REGION=6784K,COND=(4,LT)                      02MK2141
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                02MK2141
//SYSOUT   DD  SYSOUT=*                                                 02MK2141
//SORTIN   DD  DSN=P10.PWGW0$02.CAESAR.PNOWGM06.T,DISP=SHR              02MK2141
//SORTOUT  DD  DSN=P11.PWGW0$02.CAESAR,                                 02MK2141
//             DISP=(,CATLG,DELETE),                                    02MK2141
//*            UNIT=PROD1,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                         02MK2141
//*                                                                     02MK0797
//* SORT FIELDS=(456,3,CH,A,        CACMAGYO FIRM NUMBER                02MK0797
//*              302,6,CH,A,        CAAGT PRDCR NUMBER                  02MK0797
//*              181,1,CH,A,        CADURNR DURATION                    02MK0797
//*              60,1,CH,A,         CBLOB LOB                           02MK0797
//*              71,9,CH,A,         CBPOLNO POLICY NUMBER               02MK0797
//*              463,4,CH,A,        CBISDATE YYYY                       02MK0797
//*              459,2,CH,A,        CBISDATE MM                         02MK0797
//*              461,2,CH,A)        CBISDATE DD                         02MK0797
//*                                                                     02MK0797
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0226),DISP=SHR                  02MK2141
//*---------------------------------------------------------------------DS000401
//*  FTP CAESAR FILE TO PAMPAS SERVER                               ----DS000401
//*---------------------------------------------------------------------DS000078
//*                                                                     DS000401
//*FTP01   EXEC PGM=FTP,REGION=2048K,PARM='PAMPAS (EXIT'                P#340710
//*                                                                     P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*SYSMDUMP DD  SYSOUT=*                                                P#340710
//*SYSOUT   DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*NETRC    DD  DSN=P11.PWGW0$02.NETRC,DISP=SHR                         P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0219),DISP=SHR                 P#340710
//*                                                                     P#340710
//*---------------------------------------------------------------------P#340710
//*  FTP CAESAR FILE TO MFT SERVER - STOP SENDING                   ----P#340710
//*---------------------------------------------------------------------P#340710
//*                                                                     P#340710
//*FTP01   EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//*         NETRC=IS2.COMMMGRP.NETRC,                                   P#340710
//*         INPUT=SYS2.COMM.CTCLIB(PWGW0219)                            P#340710
//*                                                                     P#340710
//*SYSMDUMP DD  SYSOUT=*                                                P#340710
//*SYSOUT   DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*                                                                     P#340710
//*RCGENC6 EXEC PGM=RCGEN,COND=(0,EQ,FTP01.MFTPROD),PARM='U999'         P#340710
//*                                                                     P#340710
//*************************************************************         02GV2145
//***                                                         *         02GV2145
//***    COMMA DELIMITED CAESAR FILE - JOB PNOWGM05           *         02GV2145
//***    SCUP THE OUTPUT FILE TO AN 8 GENERATION BACKUP       *         02GV2145
//***         FILE P11.PWGW0$02.CAESAR.BKUP.PCFILE(0)         *         02GV2145
//***                                                         *         02GV2145
//*************************************************************         02GV2145
//*                                                                     02GV2145
//**********************************************************************02GV2145
//*                                                                     02GV2145
//*                                                                     02GV2145
//PWGW0228 EXEC PGM=PNOWGM05,REGION=4096K,COND=(4,LT)                   02MK2141
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           02GV2145
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           02GV2145
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         02GV2145
//*                                                                     02GV2145
//INFILE   DD  DSN=P11.PWGW0$02.CAESAR,                                 02GV2145
//             DISP=SHR                                                 02GV2145
//OUTFILE  DD  DSN=P11.PWGW0$02.CAESAR.PCFILE,                          02GV2145
//             DISP=(,CATLG,DELETE),                                    02GV2145
//             SPACE=(TRK,(100,25),RLSE),                               02GV2145
//             DCB=(MODELDCB)                                           02GV2145
//*                                                                     02GV2145
//SYSOUT   DD  SYSOUT=*                                                 02GV2145
//SYSUDUMP DD  SYSOUT=D                                                 02GV2145
//ABNLDUMP DD  DUMMY                                                    02GV2145
//*                                                                     02GV2145
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE P11.PWGW0$02.CAESAR.PCFILE 
//*---------------------------------------------------------------------  
//EMTCHK02 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=P11.PWGW0$02.CAESAR.PCFILE,DISP=SHR                  RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN4 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN4  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK02),EVEN),PARM='U999'                 
//*                                               
//*---------------------------------------------------------------------P#340710
//*  FTP COMMA SEPARATED CAESAR FILE TO MFT SERVER                  ----P#340710
//*---------------------------------------------------------------------P#340710
//*                                                                     P#340710
//FTP01   EXEC FTPSMFTP,REGION=2048K,                                   SEP2026
//         NETRC=IS2.COMMMGRP.NETRC,                                    SEP2026
//         INPUT=SYS2.COMM.CTCLIB(PWGW0219)                             SEP2026
//*                                                                     SEP2026
//SYSMDUMP DD  SYSOUT=*                                                 SEP2026
//SYSOUT   DD  SYSOUT=*                                                 SEP2026
//SYSPRINT DD  SYSOUT=*                                                 SEP2026
//*                                                                     SEP2026
//RCGENC6 EXEC PGM=RCGEN,COND=(0,EQ,FTP01.MFTPROD),PARM='U999'          SEP2026
//*                                                                     02GV2145
//*---------------------------------------------------------------------02GV2145
//*  COPY THE COMMA DELIMITER CAESAR FILE TO A GDG BACKUP               02GV2145
//*---------------------------------------------------------------------02GV2145
//*                                                                     02GV2145
//*                                                                     02GV2145
//*SCUPCAE  EXEC PGM=SCUP,PARM='SELECT',REGION=1024K,COND=(4,LT)        RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$02.CAESAR.PCFILE,                         RAINCODE
//*             DISP=SHR                                                RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.CAESAR.BKUP.PCFILE(+1),                RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(100,25),RLSE),                              RAINCODE
//*             DCB=MODELDCB                                            RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPCAE  EXEC PGM=SORT,REGION=1024K,COND=(4,LT)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$02.CAESAR.PCFILE,                          RAINCODE
//             DISP=SHR                                                 RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.CAESAR.BKUP.PCFILE(+1),                 RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(100,25),RLSE),                               RAINCODE
//             DCB=MODELDCB                                             RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     02GV2145
//*---------------------------------------------------------------------DS000078
//*-  BEGINNING OF NEW STEPS TO DIVIDE MGROUP STATEMENTS INTO TWO       DS000078
//*-  SETS: TRAD AND VARIABLE                                           DS000078
//*---------------------------------------------------------------------DS000078
//*PWGW0231 EXEC PGM=SCUP,REGION=512K,COND=(4,LT)                       RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WWMSR.T,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$02.WWMSRT.T,                              RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//*             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,4,209,1,NE,7,209,1)                              RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0216),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0231 EXEC PGM=SORT,REGION=512K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WWMSR.T,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$02.WWMSRT.T,                               RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(NE,4,209,1,NE,7,209,1)                               RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0216),DISP=SHR                 RAINCODE
//SYSIN  DD  *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
  OMIT COND=(209,1,PD,EQ,4,OR,209,1,PD,EQ,7)                            RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//***************************************************************       RAINCODE
//*PWGW0232 EXEC PGM=SCUP,REGION=512K,COND=(4,LT)                       RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WWMSR.T,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$02.WWMSRV.T,                              RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//*             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(E,4,209,1),(E,7,209,1)                              RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0217),DISP=SHR                 RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0232 EXEC PGM=SORT,REGION=512K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WWMSR.T,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$02.WWMSRV.T,                               RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*  SELECT VALUE=(E,4,209,1),(E,7,209,1)                               RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0217),DISP=SHR                 RAINCODE
//SYSIN  DD  *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
  INCLUDE COND=(209,1,PD,EQ,4,OR,209,1,PD,EQ,7)                         RAINCODE
/*                                                                      RAINCODE
//*                                                                     DS000078
//***************************************************************       DS000078
//PWGW0233 EXEC PGM=PNOWGM03,REGION=4M,PARM='T ',COND=(4,LT)            4769DC01
//*            MGROUP AGENTS STATEMENT                                  DS000078
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS000078
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS000078
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS000078
//*                                                                     DS000078
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    DS000078
//             DISP=SHR                                                 DS000078
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR                    DS000078
//*                                                                     DS000078
//*GRPFILE DD  DSN=VDUS2.COMM.MGROUP,DISP=SHR                                   
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000293
//*                                                                     086MCF93
//*VARIABLE AND NON VARIABLE PAYEE TABLES.                              DS000078
//NVPAYT   DD  DSN=P18.PWGW0$02.CKET(0),DISP=SHR                        DS000078
//VPAYT    DD  DSN=P18.PWGW0$02.VARI(0),DISP=SHR                        DS000078
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//*                                                                     DS000078
//MGRPCOMM DD  DSN=P10.PWGW0$02.WWMSRT.T,                               DS000078
//             DISP=SHR,                                                DS000078
//             LABEL=(,SUL)                                             DS000078
//*                                                                     DS000078
//MGRPSTMT DD  DSN=P10.PWGW0$02.WWMST(+1),DISP=(,CATLG,DELETE),         DS000078
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),           RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FBSA,DSORG=PS),            RAINCODE
//             SPACE=(TRK,(450,90),RLSE)                                DS000078
//*                                                                     DS000078
//MPAYOUT  DD  DUMMY                                                    DS000078
//*                                                                     DS000078
//DMPAYOUT DD  DUMMY                                                    MR102129
//*                                                                     MR102129
//MGRPREC  DD  DUMMY                                                    DS000078
//*                                                                     DS000078
//SYSOUT   DD  SYSOUT=*                                                 DS000078
//*                                                                     DS000078
//MGRPSDR  DD  DUMMY                                                    RA079057
//*                                                                     RA079057
//SYSUDUMP DD  SYSOUT=*                                                 DS000078
//ABNLDUMP DD  DUMMY                                                    DS000078
//*                                                                     DS000078
//*******************************************************************   DS000078
//*                                                                     DS000078
//*******************************************************************   DS000078
//PWGW0234 EXEC PGM=PNOWGM03,REGION=4M,PARM='V ',COND=(4,LT)            4769DC01
//*            MGROUP AGENTS STATEMENT                                  DS000078
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS000078
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS000078
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS000078
//*                                                                     DS000078
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    DS000078
//             DISP=SHR                                                 DS000078
//*                                                                     DS000078
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR                    DS000078
//*                                                                     DS000078
//*GRPFILE DD  DSN=VDUS2.COMM.MGROUP,DISP=SHR                                   
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000293
//*                                                                     DS000078
//*VARIABLE AND NON VARIABLE PAYEE TABLES.                              DS000078
//NVPAYT   DD  DSN=P18.PWGW0$02.CKET(0),DISP=SHR                        DS000078
//VPAYT    DD  DSN=P18.PWGW0$02.VARI(0),DISP=SHR                        DS000078
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//*                                                                     DS000078
//MGRPCOMM DD  DSN=P10.PWGW0$02.WWMSRV.T,                               DS000078
//             DISP=SHR,                                                DS000078
//             LABEL=(,SUL)                                             DS000078
//*                                                                     DS000078
//MGRPSTMT DD  DSN=P10.PWGW0$02.WWMSV(+1),DISP=(,CATLG,DELETE),         DS000078
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),           RAINCODE
//             DCB=(MODELDCB,LRECL=151,RECFM=FBSA,DSORG=PS),            RAINCODE
//             SPACE=(TRK,(450,90),RLSE)                                DS000078
//*                                                                     DS000078
//MPAYOUT  DD  DUMMY                                                    DS000078
//*                                                                     DS000078
//DMPAYOUT DD  DUMMY                                                    MR102129
//*                                                                     MR102129
//MGRPREC  DD  DUMMY                                                    DS000078
//*                                                                     DS000078
//SYSOUT   DD  SYSOUT=*                                                 DS000078
//*                                                                     DS000078
//MGRPSDR  DD  DUMMY                                                    RA079057
//*                                                                     RA079057
//SYSUDUMP DD  SYSOUT=*                                                 DS000078
//ABNLDUMP DD  DUMMY                                                    DS000078
//*                                                                     DS000078
//*---------------------------------------------------------------------JM981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    JM981158
//*---------------------------------------------------------------------JM981158
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 JM981158
//*                                                                     086MCF93
//*---------------------------------------------------------------------DS000078
//VERIFY01 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS000242
//SYSPRINT DD SYSOUT=*                                                  DS000242
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(ISSGROUV),DISP=SHR                  C090MIG3
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(ISSGROUV),DISP=SHR                    C090MIG3
//*                                                                     DS000242
//*---------------------------------------------------------------------DS000078
//*  SCUP MGROUP AGENT STATEMENTS TO DATA SET P11.PWGW0$02.WWME(+1) TO  DS000078
//*      PRINT ON 9700 PRINTER                                          DS000078
//*  05/05/2000 SPLIT MGROUP STATEMENTS INTO TWO GROUPS:TRAD & VARIABLE DS000078
//*---------------------------------------------------------------------DS000078
//*PWGW0235 EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WWMST(+1),DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WWMET(+1),                             RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),           RAINCODE
//*             UNIT=PRINT,SPACE=(TRK,(1000,250),RLSE)                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0235 EXEC PGM=SORT,REGION=320K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WWMST(+1),DISP=SHR                      RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.WWMET(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     DS000078
//*                                                                     DS000078
//*JSCUP001 EXEC PGM=JESSCUP,REGION=512K,COND=(4,LT)                    SM425242
//*SYSPRINT DD  SYSOUT=*                                                SM425242
//*INPUT    DD  DSN=P11.PWGW0$02.WWMET(+1),DISP=SHR                     SM425242
//**SYSUT2   DD  SYSOUT=(1,,WWET),COPIES=002,DEST=U002                  SM425242
//*SYSUT2   DD  SYSOUT=(1,,WWET),COPIES=001,DEST=U002                   SM425242
//*GTPLIB   DD  DSN=JH.GTPLIB(WWMET),DISP=SHR                           SM425242
//*                                                                     DS000078
//*---------------------------------------------------------------------DS000078
//*PWGW0236 EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.WWMSV(+1),DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WWMEV(+1),                             RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),           RAINCODE
//*             UNIT=PRINT,SPACE=(TRK,(1000,250),RLSE)                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0236 EXEC PGM=SORT,REGION=320K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.WWMSV(+1),DISP=SHR                      RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.WWMEV(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             DCB=(MODELDCB,LRECL=150,RECFM=FBSA,DSORG=PS),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,250),RLSE)                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     DS000078
//*JSCUP002 EXEC PGM=JESSCUP,REGION=512K,COND=(4,LT)                    SM425242
//*SYSPRINT DD  SYSOUT=*                                                SM425242
//*INPUT    DD  DSN=P11.PWGW0$02.WWMEV(+1),DISP=SHR                     SM425242
//**SYSUT2   DD  SYSOUT=(1,,WWEV),COPIES=002,DEST=U002                  SM425242
//*SYSUT2   DD  SYSOUT=(1,,WWEV),COPIES=001,DEST=U002                   SM425242
//*GTPLIB   DD  DSN=JH.GTPLIB(WWMEV),DISP=SHR                           SM425242
//*---------------------------------------------------------------------DS000078
//* END OF NEW JCL TO SPLIT MGROUP STATEMENTS TO TRAD AND VARIABLE.     DS000078
//*---------------------------------------------------------------------DS000078
//*  BACKUP HANSECO PROPERTY AND CASULTY FILE                                   
//*PWGW0265 EXEC PGM=SCUP,REGION=256K,PARM='SELECT',COND=(4,LT)         RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=LA1.LCMAM$02.GAIF(0),DISP=SHR                       RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$02.HANPC(+1),DISP=(,CATLG,DELETE),        RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(100,25),RLSE),                   RAINCODE
//*             DCB=(MODELDCB,LRECL=17,RECFM=FB,DSORG=PS)               RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0265 EXEC PGM=SORT,REGION=256K,COND=(4,LT)                        RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=LA1.LCMAM$02.GAIF(0),DISP=SHR                        RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$02.HANPC(+1),DISP=(,CATLG,DELETE),         RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             DCB=(MODELDCB,LRECL=17,RECFM=FB,DSORG=PS)                RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//* SORT HANSECO P&C FILE BY AGENCY NUMBER                                      
//PWGW0270 EXEC PGM=SORT,REGION=2432K,COND=(4,LT)                       4769DC01
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0202),DISP=SHR                          
//SORTIN   DD  DSN=P10.PWGW0$02.HANPC(+1),DISP=SHR                              
//SORTOUT  DD  DSN=P10.T.PWGW0$02.HANPC.T,DISP=(,CATLG,DELETE),                 
//*             LABEL=(,SUL),UNIT=DISK,SPACE=(CYL,(5,5),RLSE),          RAINCODE
//             LABEL=(,SUL),UNIT=SYSDA,SPACE=(CYL,(5,5),RLSE),          RAINCODE
//             DCB=(MODELDCB,LRECL=17,RECFM=FB,DSORG=PS)                025MCF91
//*                                                                             
//PWGW0275 EXEC PGM=PNOWGWPC,REGION=4M,COND=(4,LT)                      4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//* TURN AROUND PROCESS.                                                        
//*                                                                             
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    MG990176
//             DISP=SHR                                                 MG990176
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,                            JM981158
//             DISP=SHR                                                 JM981158
//*                                                                             
//AGYTOTS  DD  DSN=P11.PWGW0$02.WWGCD(+1),DISP=SHR,                             
//             LABEL=(,SUL)                                                     
//*                                                                             
//PCFILE   DD  DSN=P10.T.PWGW0$02.HANPC.T,DISP=(SHR,DELETE,KEEP)                
//*                                                                             
//PCLIST   DD  DSN=P10.PWGW0$02.PCRP(+1),DISP=(,CATLG,DELETE),                  
//*             UNIT=PRINT,SPACE=(TRK,(100,25),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//*             DCB=(MODELDCB,LRECL=132,RECFM=FBA,DSORG=PS)             RAINCODE
//             DCB=(MODELDCB,LRECL=133,RECFM=FBA,DSORG=PS)              RAINCODE
//*                                                                             
//*                                                                             
//OUTAGCY  DD  DSN=P10.T.PWGW0$02.WWGCD.T,DISP=(,CATLG,DELETE),                 
//             LABEL=(,SUL),                                                    
//*             UNIT=DISK,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//*            DCB=(MODELDCB,LRECL=2019,RECFM=FB,DSORG=PS)              DP990821
//*            DCB=(MODELDCB,LRECL=2739,RECFM=FB,DSORG=PS)              DP990821
//*            DCB=(MODELDCB,LRECL=3039,RECFM=FB,DSORG=PS)              DP990958
//*            DCB=(MODELDCB,LRECL=3049,RECFM=FB,DSORG=PS)              MG990176
//             DCB=(MODELDCB,LRECL=3449,RECFM=FB,DSORG=PS)              DP000038
//*       FILE SIZE INCREASE TO INCORPORATE TUCKER ANTHONY PROCESSING           
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    JM981158
//*---------------------------------------------------------------------JM981158
//VERWD003 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 JM981158
//*---------------------------------------------------------------------JM981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    JM981158
//*---------------------------------------------------------------------JM981158
//VERWR001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG8
//*                                                                     JM981158
//*---------------------------------------------------------------------03DP0305
//DISBREG  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           03DP0305
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           03DP0305
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           03DP0305
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         03DP0305
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03DP0305
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03DP0305
//SYS002   DD  DSN=P12.PWGW0$02.WWGPX.NMGRP(+1),DISP=(,CATLG,DELETE),   03DP0305
//             DCB=(MODELDCB),                                          03DP0305
//*            UNIT=PROD1,SPACE=(TRK,(100,25),RLSE)                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE)                     RAINCODE
//SYS003   DD  DSN=P12.PWGW0$02.TURN.ADJ(+1),DISP=(,CATLG,DELETE),      03DP0305
//             DCB=(MODELDCB),                                          03DP0305
//*            UNIT=PROD1,SPACE=(TRK,(100,25),RLSE)                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE)                     RAINCODE
//EFTOUT   DD  DSN=P12.PWGW0$02.WEFT.NMGRP(+1),                         03DP0305
//             DISP=(,CATLG,DELETE),                                    03DP0305
//             SPACE=(TRK,(30,30),RLSE),                                03DP0305
//             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)               03DP0305
//*                                                                     03DP0305
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    03DP0305
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            03DP0305
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                    03DP0305
//*                                                                     03DP0305
//SYSOUT   DD  SYSOUT=*                                                 03DP0305
//SYSTSPRT DD  SYSOUT=*                                                 03DP0305
//SYSUDUMP DD  SYSOUT=D                                                 03DP0305
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0611),DISP=SHR                  03DP0305
//*                                                                     03DP0305
//*---------------------------------------------------------------------03DP0305
//**********************************************************************03DP0305
//*     DELETE/DEFINE THE VISS2.PWGW0$02.TURN.ADJ                      *03DP0305
//**********************************************************************03DP0305
//DEFTURN  EXEC PGM=IDCAMS,REGION=128K                                  03DP0305
//SYSPRINT DD  SYSOUT=*                                                 03DP0305
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(PWGW002C),DISP=SHR                 C090MIG5
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(PWGW002C),DISP=SHR                   C090MIG5
//*                                                                     03DP0305
//RCGEN4   EXEC PGM=RCGEN,PARM='U0222',COND=(0,EQ,DEFTURN)              03DP0305
//**********************************************************************03DP0305
//*  REPRO THE FLAT FILE INTO VISS2.PWGW0$02.TURN.ADJ                  *03DP0305
//**********************************************************************03DP0305
//RPROTURN  EXEC PGM=IDCAMS,REGION=1024K                                03DP0305
//SYSPRINT  DD  SYSOUT=*                                                03DP0305
//*                                                                     03DP0305
//INDD    DD  DSN=P12.PWGW0$02.TURN.ADJ(+1),DISP=SHR                    03DP0305
//OUTDD   DD  DSN=VISS2.PWGW0$02.TURN.ADJ,DISP=OLD                      03DP0305
//*                                                                     03DP0305
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWD00T2),DISP=SHR                 C090MIG5
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWD00T2),DISP=SHR                   C090MIG5
//*                                                                     03DP0305
//RCGEN5    EXEC PGM=RCGEN,PARM='U0333',COND=(0,EQ,RPROTURN)            03DP0305
//*-------------------------------------------------------------------- 03DP0305
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    03DP0305
//*---------------------------------------------------------------------03DP0305
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        03DP0305
//SYSPRINT DD SYSOUT=*                                                  03DP0305
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PWGW002V),DISP=SHR                  C090MIG5
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PWGW002V),DISP=SHR                    C090MIG5
//*                                                                     03DP0305
//*---------------------------------------------------------------------03DP0305
//*                                                                             
//*---------------------------------------------------------------------JM981158
//********************************************************************* DP010441
//*****   UNLOAD TURN_TABLE FOR TURNAROUND PROCESSING                   DP010441
//********************************************************************* DP010441
//UNLOAD1 EXEC PGM=IKJEFT01,DYNAMNBR=20,REGION=1024K,COND=(4,LT)        4769DC01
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
//SYSPUNCH DD DSN=P10.PWGW0$02.TURN.TABLE.PNCH.T,                       DP010441
//            DISP=(,DELETE,DELETE),                                    DP010441
//*           UNIT=DISK,                                                RAINCODE
//            UNIT=SYSDA,                                               RAINCODE
//            SPACE=(TRK,(1,1))                                         DP010441
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(CMSTABL1),DISP=SHR                   DP010441
//*****                                                                 DP010441
//*---------------------------------------------------------------------DP010441
//********************************************************************* DP010441
//* CONVERT THE UNLOADED DB2 TURNAROUND DATA IN A FORMAT ACCEPTABLE TO  DP010441
//* THE COMMISSION MODULES.                                             DP010441
//*---------------------------------------------------------------------DP010441
//CONVTUR1 EXEC PGM=CONVTUR1,COND=(4,LT)                                4769DC01
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DP010441
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DP010441
//SYSPRINT DD  SYSOUT=*                                                 DP010441
//INFILE   DD  DSN=P11.XXXXXXXX.TURN.TABLE.UNLD(+1),DISP=SHR            DP010441
//OUTFILE  DD  DSN=P10.PWGW0$02.TURN.TABLE.CONV.T,                      DP010441
//             DISP=(,CATLG,DELETE),                                    DP010441
//*             UNIT=DISK,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(20,10),RLSE),                                DP010441
//             DCB=(MODELDCB,DSORG=PS,LRECL=30,RECFM=FB)                DP010441
//SYSOUT   DD  SYSOUT=*                                                 DP010441
//*                                                                     DP010441
//********************************************************************* DP010441
//* SORT THE CONVERTED DATA ON THE AGENCY (ASCENDING OREDER)            DP010441
//********************************************************************* DP010441
//SORT1    EXEC PGM=SORT,REGION=2048K,COND=(4,LT)                       4769DC01
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                DP010441
//SYSOUT   DD  SYSOUT=*                                                 DP010441
//SORTIN   DD  DSN=P10.PWGW0$02.TURN.TABLE.CONV.T,DISP=SHR              DP010441
//SORTOUT  DD  DSN=P11.PWGW0$02.WWGKD(+1),                              DP010441
//             DISP=(,CATLG,DELETE),                                    DP010441
//*            UNIT=PROD1,SPACE=(TRK,(20,10),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(20,10),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=30,DSORG=PS)                DP010441
//*  SORT FIELDS=(1,3,CH,A)                                             DP010441
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0218),DISP=SHR                  01RB0504
//*---------------------------------------------------------------------JM981158
//**********************************************************************AS458803
//* BACKUP P12.PWGW0$02.PMAC  TO   P12.PWGW0$02.BKUP.PMAC               AS458803
//**********************************************************************AS458803
//*SCUPBKP  EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$02.PMAC(0),DISP=SHR                       RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$02.BKUP.PMAC(+1),DISP=(,CATLG,CATLG),     RAINCODE
//*             SPACE=(TRK,(50,50),RLSE),                               RAINCODE
//*             DCB=(LRECL=44,DSORG=PS,RECFM=FB)                        RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPBKP  EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$02.PMAC(+1),DISP=SHR                       RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$02.BKUP.PMAC(+1),DISP=(,CATLG,CATLG),      RAINCODE
//             SPACE=(TRK,(50,50),RLSE),                                RAINCODE
//             DCB=(LRECL=44,DSORG=PS,RECFM=FB)                         RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     AS458803
//********************************************************************* AS458803
//* FORMAT THE COMMA DELIMITED PMAC TURNAROUND FILE RECEIVED VIA MFT    AS458803
//* FROM PMAC SYSTEM TO DESIRED FORMAT IN LCS SYSTEM.                   AS458803
//**********************************************************************AS458803
//FORMTUR1 EXEC PGM=FORMTURN,REGION=4M,COND=(4,LT)                      AS458803
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AS458803
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AS458803
//SYSPRINT DD  SYSOUT=*                                                 AS458803
//INPMAC   DD  DSN=P12.PWGW0$02.PMAC(+1),DISP=SHR                       AS458803
//OUTPMAC  DD  DSN=P12.PWGW0$02.WWGKD.PMAC(+1),                         AS458803
//             DISP=(,CATLG,DELETE),                                    AS458803
//*            UNIT=PROD1,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=37,DSORG=PS)                AS458803
//SYSOUT   DD  SYSOUT=*                                                 AS458803
//*                                                                     AS458803
//******************************************************************    AS458803
//**********************************************************************AS458803
//* COMBINE THE LCS TURN AROUND FILE WITH PMACS TURNAROUND FILE         AS458803
//**********************************************************************AS458803
//COMBTUR1 EXEC PGM=COMBTURN,REGION=4M,COND=(4,LT)                      AS458803
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AS458803
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AS458803
//SYSPRINT DD  SYSOUT=*                                                 AS458803
//INLCST1  DD  DSN=P11.PWGW0$02.WWGKD(+1),DISP=SHR                      AS458803
//INPMACT2 DD  DSN=P12.PWGW0$02.WWGKD.PMAC(+1),DISP=SHR                 AS458803
//OUTTURN  DD  DSN=P12.PWGW0$02.WWGKD.LCSPMACS(+1),                     AS458803
//             DISP=(,CATLG,DELETE),                                    AS458803
//*            UNIT=PROD1,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=30,DSORG=PS)                AS458803
//SYSOUT   DD  SYSOUT=*                                                 AS458803
//*                                                                     AS458803
//******************************************************************    AS458803
//PWGW0280 EXEC PGM=PNOWGW12,REGION=4M,COND=(4,LT)                      4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//* TURN AROUND PROCESS.                                                        
//*                                                                             
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    MG990176
//             DISP=SHR                                                 MG990176
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,                            JM981158
//             DISP=SHR                                                 JM981158
//*                                                                     099MCF91
//**********************************************************************099MCF91
//*  MGROUP ENTITY FLAT FILE SORTED BY SORTED BY PRODUCER-ENTITY-ID     099MCF91
//*   PRODUCER-ENTITY-ID (VALUES: 1 = ENTITY, 2 = PRODUCER).            099MCF91
//*                                                                     099MCF91
//ENTITIES DD  DSN=IS1.XXXXXXXX.VSAM.MGROUP,DISP=SHR                    99DL0090
//*                                                                     099MCF91
//**********************************************************************099MCF91
//*                                                                             
//AGYTOTS  DD  DSN=P10.T.PWGW0$02.WWGCD.T,DISP=(OLD,DELETE,KEEP),               
//             LABEL=(,SUL)                                                     
//*                                                                             
//*OLDTURN  DD  DSN=P11.PWGW0$02.WWGKD(0),DISP=SHR                      DP010441
//*OLDTURN  DD  DSN=P11.PWGW0$02.WWGKD(+1),DISP=SHR                     DP010441
//OLDTURN  DD  DSN=P12.PWGW0$02.WWGKD.LCSPMACS(+1),DISP=SHR             AS458803
//*                                                                             
//VSAMTURN DD  DSN=VISS2.PWGW0$02.TURN.ADJ,DISP=SHR                     03DP0305
//*                                                                             
//PCFILE   DD  DUMMY                                                            
//*                                                                             
//PCLIST   DD  DUMMY                                                    DP990821
//*PCLIST   DD  DUMMY,                                                  DP990821
//*            DCB=(MODELDCB,LRECL=132,BLKSIZE=27984,RECFM=FBA)         DP990821
//*                                                                             
//*NEWTURN  DD  DSN=P11.PWGW0$02.WWGKD(+1),UNIT=PROD1,                  DP010441
//*NEWTURN  DD  DSN=P11.PWGW0$02.WWGKD(+2),UNIT=PROD1,                  DP010441
//*NEWTURN  DD  DSN=P12.PWGW0$02.WWGKD.LCSPMACS(+2),UNIT=PROD1,         RAINCODE
//NEWTURN  DD  DSN=P12.PWGW0$02.WWGKD.LCSPMACS(+2),UNIT=SYSDA,          RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,LRECL=30,RECFM=FB,DSORG=PS),               99RB0494
//             SPACE=(TRK,(3,1),RLSE)                                           
//*DELMTURN DD  DSN=P11.PWGW0$02.COMMADEL.WWGL(+1),UNIT=PROD1,          RAINCODE
//DELMTURN DD  DSN=P11.PWGW0$02.COMMADEL.WWGL(+1),UNIT=SYSDA,           RAINCODE
//             DISP=(,CATLG,DELETE),                                    MR102131
//             DCB=(MODELDCB,LRECL=38,RECFM=FB,DSORG=PS),               MR102131
//             SPACE=(TRK,(100,25),RLSE)                                MR102131
//* MUST GO THROUGH GCW TO PRODUCE INPUT TO DISPERSEMENT - PNOWGW13.            
//*                                                                             
//*                                                                             
//*TURNTOTS DD  DSN=P11.PWGW0$02.WWGKD.TURNTOTS(+1),UNIT=PROD1,         RAINCODE
//TURNTOTS DD  DSN=P11.PWGW0$02.WWGKD.TURNTOTS(+1),UNIT=SYSDA,          RAINCODE
//             DISP=(,CATLG,DELETE),                                    DP000410
//             DCB=(MODELDCB,LRECL=32,RECFM=FB,DSORG=PS),               DP000410
//             SPACE=(TRK,(3,1),RLSE)                                   DP000410
//OUTAGCY  DD  DSN=P11.PWGW0$02.WWGN(+1),DISP=(,CATLG,DELETE),                  
//             LABEL=(,SUL),                                                    
//*            UNIT=PROD1,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//*            DCB=(MODELDCB,LRECL=2019,RECFM=FB,DSORG=PS)              DP990821
//*            DCB=(MODELDCB,LRECL=2739,RECFM=FB,DSORG=PS)              DP990821
//*            DCB=(MODELDCB,LRECL=3039,RECFM=FB,DSORG=PS)              DP990958
//*            DCB=(MODELDCB,LRECL=3049,RECFM=FB,DSORG=PS)              MG990176
//             DCB=(MODELDCB,LRECL=3449,RECFM=FB,DSORG=PS)              DP000038
//*       FILE SIZE INCREASE TO INCORPORATE TUCKER ANTHONY PROCESSING           
//* GOES TO DISBERSEMENT EDIT - PNOWGW13 TO PRODUCE DISBERSEMENT                
//*                                                                             
//REPORT   DD  DSN=P10.PWGW0$02.WWGL(+1),DISP=(,CATLG,DELETE),                  
//*            UNIT=PRINT,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(100,25),RLSE),                    RAINCODE
//*            DCB=(MODELDCB,LRECL=150,RECFM=FB,DSORG=PS)               DP990821
//             DCB=(MODELDCB,LRECL=113,RECFM=FB,DSORG=PS)               DP990821
//*  PRODUCES TURNAROUND REPORT - MUST BE JESSCUP'D                             
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*---------------------------------------------------------------------        
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    JM981158
//*---------------------------------------------------------------------JM981158
//VERWD004 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 JM981158
//*---------------------------------------------------------------------JM981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    JM981158
//*---------------------------------------------------------------------JM981158
//VERWR002 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        JM981158
//SYSPRINT DD SYSOUT=*                                                  JM981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG8
//*---------------------------------------------------------------------JM981158
//**********************************************************************DP010441
//*--- CONVERT THE PROCESSED OUTPUT OF THE TURNAROUND FILE TO A FORMAT  DP010441
//*--- THAT CAN BE LOADED TO DB2 TABLE.                                 DP010441
//**********************************************************************DP010441
//CONVTURN EXEC PGM=CONVTURN,COND=(4,LT)                                4769DC01
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DP010441
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DP010441
//SYSPRINT DD  SYSOUT=*                                                 DP010441
//*INFILE   DD  DSN=P11.PWGW0$02.WWGKD(+2),DISP=SHR                     DP010441
//INFILE   DD  DSN=P12.PWGW0$02.WWGKD.LCSPMACS(+2),DISP=SHR             AS458803
//OUTFILE  DD  DSN=P10.PWGW0$02.WWGKD.NEW.CONV.T,                       DP010441
//             DISP=(,CATLG,DELETE),                                    DP010441
//*            UNIT=DISK,                                               RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(20,10),RLSE),                                DP010441
//             DCB=(MODELDCB,DSORG=PS,LRECL=23,RECFM=FB)                DP010441
//SYSOUT   DD  SYSOUT=*                                                 DP010441
//*                                                                     DP010441
//**********************************************************************DP010441
//*--- LOAD THE DATA PROCESSED THROUGH WEEKLY TO THE DB2 TABLE          DP010441
//**********************************************************************DP010441
//LOAD1 EXEC DB2JPLOA,SIZE=4096K,SYSTEM='DB21',                         DP010441
//          UID='TURNLOAD',                                             DP010441
//          SYSREC='P10.PWGW0$02.WWGKD.NEW.CONV.T',                     DP010441
//          SYSERR='P10.PWGW0$02.SYSERR.T',                             DP010441
//          SYSMAP='P10.PWGW0$02.SYSMAP.T',                             DP010441
//          SYSDISC='P10.PWGW0$02.SYSDISC.T',                           DP010441
//          SYSUT1='P10.PWGW0$02.SYSUT1.T',                             DP010441
//          SORTOUT='P10.PWGW0$02.SORTOUT.T'                            DP010441
//DSNUPROC.SYSIN DD  DSN=SYS2.COMM.CTCLIB(TURNPNCH),DISP=SHR            DP010441
//*                                                                     DP010441
//*---------------------------------------------------------------------DP010441
//********************************************************************* DP010441
//***  CREATE IMAGE COPY OF TURNAROUND TABLESPACE                   *** DP010441
//********************************************************************* DP010441
//*TURNIMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=TURNIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI102)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M2)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBU10.CMSAU102.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(2500,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBU10.CMSAU102.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.TURN_TABLE'                        RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//********************************************************************* DP010441
//*****   UNLOAD TURN_TABLE AFTER TURNAROUND PROCESSING                 DP010441
//********************************************************************* DP010441
//UNLOAD2 EXEC PGM=IKJEFT01,DYNAMNBR=20,REGION=1024K,COND=(4,LT)        4769DC01
//STEPLIB DD DSN=DB21.DBDC.DSNLOAD,DISP=SHR                             DP010441
//SYSTSPRT DD SYSOUT=*                                                  DP010441
//SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(CMSTUNLD),DISP=SHR                   DP010441
//SYSPRINT DD SYSOUT=*                                                  DP010441
//SYSUDUMP DD SYSOUT=*                                                  DP010441
//SYSREC00 DD DSN=P11.XXXXXXXX.TURN.TABLE.UNLD(+2),                     DP010441
//            DISP=(,CATLG,DELETE),                                     DP010441
//*           UNIT=PROD1,DCB=(MODELDCB),                                RAINCODE
//            UNIT=SYSDA,DCB=(MODELDCB),                                RAINCODE
//            SPACE=(TRK,(50,10),RLSE)                                  DP010441
//SYSPUNCH DD DSN=P10.PWGW0$02.TURN.TABLE.PNCH.T,                       DP010441
//            DISP=(,DELETE,DELETE),                                    DP010441
//*           UNIT=DISK,                                                RAINCODE
//            UNIT=SYSDA,                                               RAINCODE
//            SPACE=(TRK,(1,1))                                         DP010441
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(CMSTABL1),DISP=SHR                   DP010441
//*****                                                                 DP010441
//*---------------------------------------------------------------------DP010441
//*                                                                     JM981158
//*JSCUP003 EXEC PGM=JESSCUP,REGION=0K,COND=(4,LT)                      SM425242
//*SYSPRINT DD  SYSOUT=*                                                SM425242
//*OUT1  OUTPUT CHARS=P15,FORMDEF=L3SIMP,PAGEDEF=L3HOLE,                SM425242
//*  PRMODE=PAGE,FORMS=8511CUTD                                         SM425242
//*INPUT    DD  DSN=P10.PWGW0$02.WWGL(+1),DISP=SHR,DCB=RECFM=FBA        SM425242
//**SYSUT2   DD  SYSOUT=7,OUTPUT=*.OUT1,COPIES=003,CHARS=(P15)          SM425242
//*SYSUT2   DD  SYSOUT=7,OUTPUT=*.OUT1,COPIES=002,CHARS=(P15)           SM425242
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGL),DISP=SHR                                    
//*                                                                             
//*      CLEANUP DATASETS                                               065AMR94
//*                                                                     065AMR94
//PWGW0290 EXEC PGM=IDCAMS,REGION=256K,COND=((0,NE,PWGW0275),(4,LT))    4769DC01
//SYSPRINT DD  SYSOUT=*                                                 065AMR94
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0215),DISP=SHR                  065AMR94
//*                                                                     065AMR94
//*       CHECK PCRP FILE                                               065AMR94
//*                                                                     065AMR94
//*---------------------------------------------------------------------RAINCODE
//* REPLACED BELOW JHMTCHEK STEP WITH IDCAMS STEP                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*PWGW0291 EXEC PGM=JHMTCHEK,COND=((0,NE,PWGW0275),(4,LT))             RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$02.PCRP(+1),DISP=SHR                      RAINCODE
//*                                                                     RAINCODE
//PWGW0291 EXEC PGM=IDCAMS,COND=((0,NE,PWGW0275),(4,LT))                RAINCODE
//SYSUT1   DD  DSN=P10.PWGW0$02.PCRP(+1),DISP=SHR                       RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*                                                                     065AMR94
//*       CREATE DUMMY PC FILE IF PCRP IS EMPTY                         065AMR94
//*                                                                     065AMR94
//*PWGW0292 EXEC PGM=SCUP,PARM='SELECT',                                RAINCODE
//*          COND=((4,NE,PWGW0291),(0,NE,PWGW0275),(4,LT))              RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSUT2   DD DSN=P10.PWGW0$02.PC.T,DISP=(,CATLG,DELETE),              RAINCODE
//*            SPACE=(TRK,(1,1),RLSE),UNIT=DISK,                        RAINCODE
//*            DCB=(RECFM=FBA,LRECL=132)                                RAINCODE
//*SYSUT1   DD DSN=SYS2.COMM.CTCLIB(PWGW0211),DISP=SHR                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0292 EXEC PGM=SORT,                                               RAINCODE
//          COND=((4,NE,PWGW0291),(0,NE,PWGW0275),(4,LT))               RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTOUT  DD DSN=P10.PWGW0$02.PC.T,DISP=(,CATLG,DELETE),               RAINCODE
//            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,                        RAINCODE
//*            DCB=(RECFM=FBA,LRECL=132)                                RAINCODE
//            DCB=(RECFM=FBA,LRECL=133)                                 RAINCODE
//SORTIN   DD DSN=SYS2.COMM.CTCLIB(PWGW0211),DISP=SHR                   RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     97DW0535
//*       SCUP DUMMY DATASET TO PCRP.T IF PCRP IS EMPTY                 97DW0535
//*                                                                     97DW0535
//*PWGW292A EXEC PGM=SCUP,PARM='SELECT',                                RAINCODE
//*          COND=((4,NE,PWGW0291),(0,NE,PWGW0275),(4,LT))              RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD DSN=P11.PWGW0$02.DUMPCRP,DISP=SHR                        RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD DSN=P10.PWGW0$02.PCRP.T,DISP=(,CATLG,DELETE),            RAINCODE
//*            SPACE=(TRK,(1,1),RLSE),UNIT=DISK,                        RAINCODE
//*            DCB=(RECFM=FBA,LRECL=132)                                RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW292A EXEC PGM=SORT,                                               RAINCODE
//          COND=((4,NE,PWGW0291),(0,NE,PWGW0275),(4,LT))               RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD DSN=P11.PWGW0$02.DUMPCRP,DISP=SHR                         RAINCODE
//*                                                                     RAINCODE
//SORTOUT  DD DSN=P10.PWGW0$02.PCRP.T,DISP=(,CATLG,DELETE),             RAINCODE
//            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,                        RAINCODE
//            DCB=(RECFM=FBA,LRECL=132)                                 RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*     SORT PCRP FILE IF ITS NOT EMPTY                                 065AMR94
//*                                                                     065AMR94
//PWGW0293 EXEC PGM=SORT,REGION=2048K,                                  4769DC01
//          COND=((4,EQ,PWGW0291),(0,NE,PWGW0275),(4,LT))               4769DC01
//SYSOUT   DD  SYSOUT=*                                                 065AMR94
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                065AMR94
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(10,1),RLSE)                       RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(10,1),RLSE)                       RAINCODE
//*SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(10,1),RLSE)                       RAINCODE
//*SORTWK04 DD  UNIT=DISK,SPACE=(CYL,(10,1),RLSE)                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED UNIT=DISK WITH UNIT=SYSDA                                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,1),RLSE)                       RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,1),RLSE)                       RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(10,1),RLSE)                       RAINCODE
//SORTWK04 DD  UNIT=SYSDA,SPACE=(CYL,(10,1),RLSE)                       RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$02.PCRP(+1),                               065AMR94
//             DISP=SHR                                                 065AMR94
//SORTOUT  DD  DSN=P10.PWGW0$02.PC.T,                                   065AMR94
//*            SPACE=(TRK,(5,5),RLSE),UNIT=DISK,                        RAINCODE
//             SPACE=(TRK,(5,5),RLSE),UNIT=SYSDA,                       RAINCODE
//             DCB=(MODELDCB),DISP=(,CATLG,DELETE)                      065AMR94
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0212),DISP=SHR                  065AMR94
//*                                                                     97DW0535
//*  IF PCRP(+1) IS NOT EMPTY, SCUP PCRP(+1) DATASET TO PCRP.T          97DW0535
//*                                                                     97DW0535
//*PWGW293A EXEC PGM=SCUP,PARM='SELECT',                                RAINCODE
//*          COND=((4,EQ,PWGW0291),(0,NE,PWGW0275),(4,LT))              RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD DSN=P10.PWGW0$02.PCRP(+1),DISP=SHR                       RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD DSN=P10.PWGW0$02.PCRP.T,DISP=(,CATLG,DELETE),            RAINCODE
//*            SPACE=(TRK,(1,1),RLSE),UNIT=DISK,                        RAINCODE
//*            DCB=(RECFM=FBA,LRECL=132)                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW293A EXEC PGM=SORT,                                               RAINCODE
//          COND=((4,EQ,PWGW0291),(0,NE,PWGW0275),(4,LT))               RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD DSN=P10.PWGW0$02.PCRP(+1),DISP=SHR                        RAINCODE
//*                                                                     RAINCODE
//SORTOUT  DD DSN=P10.PWGW0$02.PCRP.T,DISP=(,CATLG,DELETE),             RAINCODE
//            SPACE=(TRK,(1,1),RLSE),UNIT=SYSDA,                        RAINCODE
//            DCB=(RECFM=FBA,LRECL=132)                                 RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*       CREATE SORTED FILE FROM COMM REPORT                           065AMR94
//*                                                                     065AMR94
//PWGW0294 EXEC PGM=SORT,REGION=4096K,COND=(4,LT)                       065AMR94
//SYSOUT   DD  SYSOUT=*                                                 065AMR94
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                065AMR94
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//*SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//*SORTWK04 DD  UNIT=DISK,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//*SORTWK05 DD  UNIT=DISK,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//*SORTWK06 DD  UNIT=DISK,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//*SORTWK07 DD  UNIT=DISK,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//*SORTWK08 DD  UNIT=DISK,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED UNIT=DISK WITH UNIT=SYSDA                                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//SORTWK04 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//SORTWK05 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//SORTWK06 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//SORTWK07 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//SORTWK08 DD  UNIT=SYSDA,SPACE=(CYL,(100,25),RLSE)                     RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$02.WWWW.OLD(+1),                           03DP0305
//             DISP=SHR                                                 065AMR94
//SORTOUT  DD  DSN=P10.PWGW0$02.SORT.T,                                 065AMR94
//*             SPACE=(TRK,(90,90),RLSE),UNIT=DISK,                     RAINCODE
//             SPACE=(TRK,(90,90),RLSE),UNIT=SYSDA,                     RAINCODE
//             DCB=(MODELDCB),DISP=(,CATLG,DELETE)                      065AMR94
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0214),DISP=SHR                  065AMR94
//*                                                                     065AMR94
//*        CREATE COMM DISBURSEMENT FILE                                065AMR94
//*                                                                     065AMR94
//PWGW0295 EXEC PGM=PNOWCRP1,REGION=4096K,COND=(4,LT)                   065AMR94
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           065AMR94
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           065AMR94
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         065AMR94
//AGTSTMNT DD  DSN=P10.PWGW0$02.SORT.T,DISP=SHR                         065AMR94
//PCFILE   DD  DSN=P10.PWGW0$02.PC.T,DISP=SHR                           065AMR94
//*RPTFILE  DD  DSN=P10.PWGW0$02.CDRT.T,UNIT=DISK,                      RAINCODE
//RPTFILE  DD  DSN=P10.PWGW0$02.CDRT.T,UNIT=SYSDA,                      RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     065AMR94
//             SPACE=(TRK,(100,25),RLSE)                                065AMR94
//SYSOUT   DD  SYSOUT=*                                                 065AMR94
//SYSABOUT DD  SYSOUT=*                                                 065AMR94
//SYSDBOUT DD  SYSOUT=*                                                 065AMR94
//SYSUDUMP DD  SYSOUT=*                                                 065AMR94
//*                                                                     065AMR94
//*        CREATE COMM DISBURSEMENT REPORT                              065AMR94
//*                                                                     065AMR94
//PWGW0296 EXEC PGM=PNOWCRP2,REGION=4096K,COND=(4,LT)                   065AMR94
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           065AMR94
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         065AMR94
//MASTER   DD  DSN=P10.PWGW0$02.CDRT.T,DISP=SHR                         065AMR94
//*COMMRPT  DD  DSN=P12.PWGW0$02.CDRT.OLD(+1),UNIT=PROD1,               RAINCODE
//COMMRPT  DD  DSN=P12.PWGW0$02.CDRT.OLD(+1),UNIT=SYSDA,                RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     065AMR94
//             SPACE=(TRK,(100,25),RLSE)                                065AMR94
//SYSOUT   DD  SYSOUT=*                                                 065AMR94
//SYSABOUT DD  SYSOUT=*                                                 065AMR94
//SYSDBOUT DD  SYSOUT=*                                                 065AMR94
//SYSUDUMP DD  SYSOUT=*                                                 065AMR94
//*                                                                     065AMR94
//*******************************************************************   DS990748
//* SORT THE FUTGA FILE BY AGENCY AND AGENTS                     ****   DS990748
//*******************************************************************   DS990748
//PWGW0298 EXEC PGM=PNOWD650,REGION=4096K,PARM=&SORT1,COND=(4,LT)       4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS990748
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS990748
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS990748
//SYSOUT   DD  SYSOUT=*                                                 DS990748
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                DS990748
//DISPFILE DD  DSN=P10.PWGW0$01.FUTGA.T,DISP=SHR,                       DS990748
//             LABEL=(,SUL)                                             DS990748
//*COMMFILE DD  DSN=P10.PWGW0$02.FUTGA.SORT.T,UNIT=DISK,                RAINCODE
//COMMFILE DD  DSN=P10.PWGW0$02.FUTGA.SORT.T,UNIT=SYSDA,                RAINCODE
//             DISP=(,CATLG,DELETE),SPACE=(TRK,(900,450),RLSE),         DS990748
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS),              DS990748
//             LABEL=(,SUL)                                             DS990748
//*                                                                     DS990748
//SYSUDUMP DD  SYSOUT=*                                                 DS990748
//*                                                                     DS990748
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
//*                                                                     DS990748
//****************************************************************      DS990748
//**  FUT REPORT BY AGENCY (CANOPAY = 60)--GA               ******      DS990748
//****************************************************************      DS990748
//PWGW0299 EXEC PGM=PNOWGW31,REGION=4096K,COND=(4,LT)                   4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS990748
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS990748
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS990748
//SYSPRINT DD  SYSOUT=*                                                 DS990748
//SYSSNAP  DD  SYSOUT=*                                                 DS990748
//SYSOUT   DD  SYSOUT=*                                                 DS990748
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,                    MG990176
//             DISP=SHR                                                 MG990176
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    DS990748
//DD1      DD  DSN=P10.PWGW0$02.FUTGA.SORT.T,DISP=SHR,                  DS990748
//             LABEL=(,SUL)                                             DS990748
//*                                                                     DS990748
//FUTRPT   DD  DSN=P11.PWGW0$02.FUTGA(+1),                              DS990748
//             DISP=(,CATLG,DELETE),                                    DS990748
//*            UNIT=PRINT,SPACE=(TRK,(150,010),RLSE),                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(150,010),RLSE),                   RAINCODE
//*             DCB=(MODELDCB,RECFM=FBA,LRECL=150,DSORG=PS)             RAINCODE
//             DCB=(MODELDCB,RECFM=FBA,LRECL=151,DSORG=PS)              RAINCODE
//*                                                                     DS990748
//SYSOUT   DD  SYSOUT=*                                                 DS990748
//SYSUDUMP DD  SYSOUT=*                                                 DS990748
//ABNLDUMP DD  SYSOUT=*                                                 DS990748
//*                                                                     DS990748
//*-------------------------------------------------------------------- DS990748
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    DS990748
//*---------------------------------------------------------------------DS990748
//VERWD005 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS990748
//SYSPRINT DD SYSOUT=*                                                  DS990748
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 DS990748
//*                                                                     DS990748
//*---------------------------------------------------------------------DS990748
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    DS990748
//*---------------------------------------------------------------------DS990748
//VERWDOB6 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS990748
//SYSPRINT DD SYSOUT=*                                                  DS990748
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWDOBT2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWDOBT2),DISP=SHR                    C090MIG8
//*                                                                     DS990748
//*---------------------------------------------------------------------DS990748
//*- CHANGED PARM FROM (SCRA,UNCA) TO (SCRA) TO AVOID R/C OF 8         -4769DC01
//*---------------------------------------------------------------------4769DC01
//*CLEANUP  EXEC PGM=DISKMGMT,COND=((0,NE,PWGW0265),(4,LT)),            RAINCODE
//*         PARM=(SCRA)                                                 RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSIN    DD DSN=LA1.LCMAM$02.GAIF.G0002V00,DISP=MOD,                 RAINCODE
//**        UNIT=PROD1,SPACE=(TRK,1)                                    RAINCODE
//*         UNIT=SYSDA,SPACE=(TRK,1)                                    RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REAPLCED DISKMGMT STEP WITH IEFBR4 TO DELETE THE FILE               RAINCODE
//*---------------------------------------------------------------------RAINCODE
//CLEANUP  EXEC PGM=IEFBR14,COND=((0,NE,PWGW0265),(4,LT)),              RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//TESTFILE  DD  DSN=LA1.LCMAM$02.GAIF.G0002V00,                         RAINCODE
//              DISP=(MOD,DELETE,DELETE),                               RAINCODE
//              SPACE=(TRK,(1,1),RLSE)                                  RAINCODE
//*                                                                     PR990586
//********************************************************************  PR990586
//***            NO LONGER NEEDED DO TO FILE CHANGE                  *  PR990586
//***================================================================*          
//***      UNEXPANSION BRIDGE STEP OF P10.PWGW0$02.WMSTT.            *          
//***      DS WMSTT.Y2K IS THE EXPANDED FILE CREATED IN THIS PROC,   *          
//***      WHICH IS UNEXPANDED TO GIVE DS P10.PWGW0$02.WMSTT.        *          
//********************************************************************          
//*                                                                     PR990586
//*BRGWMSTT EXEC PGM=UXPDWMST,REGION=4096K                              PR990586
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          PR990586
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          PR990586
//*         DD  DSN=ES1.LE.SCEERUN,DISP=SHR                             PR990586
//*SYSOUT   DD  SYSOUT=*                                                PR990586
//*                                                                     PR990586
//*INFILE   DD  DSN=P10.PWGW0$02.WMSTT.Y2K,DISP=SHR                     PR990586
//*OUTFILE  DD  DSN=P10.PWGW0$02.WMSTT,                                 PR990586
//*             DISP=(,CATLG,DELETE),                                   PR990586
//*             UNIT=PROD1,                                             PR990586
//*             SPACE=(TRK,(500,100),RLSE),                             PR990586
//*             DCB=(MODELDCB,LRECL=339,RECFM=FB,DSORG=PS)              PR990586
//*                                                                             
//*---------------------------------------------------------------------169LOK90
//*      STEP TO UNEXPAND THE P11.PWGW0$02.PRDX.Y2K FILE                169LOK90
//*---------------------------------------------------------------------169LOK90
//UNXPPRDX EXEC PGM=UXPDPRDX,REGION=4096K,COND=(4,LT)                   4769DC01
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//INFILE   DD  DSN=P11.PWGW0$02.PRDX.Y2K(+1),                                   
//             DISP=SHR                                                         
//OUTFILE  DD  DSN=P11.PWGW0$02.PRDX(+1),                                       
//             DISP=(,CATLG,DELETE),                                    166RPJ92
//*            UNIT=PROD1,                                              RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                              97MFM808
//             DCB=(MODELDCB,LRECL=259,RECFM=FB,DSORG=PS)               166RPJ92
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                     4769DC01
//*  THE NEXT STEP IS HERE TO TEST RETURN CODES AND STOP THE PROCESS    4769DC01
//*  SO THAT THINGS CAN BE CHECKED OUT IF NEED BE.                      4769DC01
//*                                                                     4769DC01
//*  IN THIS PROC, ZERO AND FOUR ARE THE ONLY ACCEPTABLE RETURN CODES.  4769DC01
//*  IF A HIGHER RETURN CODE IS PASSED BY A STEP, SUBSEQUENT STEPS      4769DC01
//*  WILL BE BYPASSED.  RCTEST (THE NEXT STEP) WILL ONLY EXECUTE IF     4769DC01
//*  THE PREVIOUS STEP UNXPPRDX HAS BEEN BYPASSED OR PASSES A R/C OTHER 4769DC01
//*  THAN 0. IF IT DOES, PROCESSING WILL STOP SO CORRECTIONS CAN BE     4769DC01
//*  MADE BEFORE ANY SUCCESSOR JOBS ARE KICKED OFF.                     4769DC01
//*                                                                     4769DC01
//RCTEST   EXEC PGM=RCGEN,PARM='U3210',COND=(0,EQ,UNXPPRDX)             4769DC01
//*                                                                     4769DC01
//**********************************************************************AT050545
//* STEP CREATES LFS COMPENSATION DETAIL FILE,CONTROL FILE,DETAIL REPORTAT050545
//* AND ERROR REPORT.                                                   AT050545
//**********************************************************************AT050545
//PWGW0282 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           AT050545
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           MN057636
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           MN057636
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MN057636
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AT050545
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AT050545
//COMMREC  DD  DSN=P10.PWGW0$02.WWG3.SORT.T,DISP=SHR,                   AT050545
//             LABEL=(,SUL)                                             MN057636
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  AT050545
//*OLDTURN  DD  DSN=P11.PWGW0$02.WWGKD(+1),DISP=SHR                     AT050545
//*NEWTURN  DD  DSN=P11.PWGW0$02.WWGKD(+2),DISP=SHR                     AT050545
//OLDTURN  DD  DSN=P12.PWGW0$02.WWGKD.LCSPMACS(+1),DISP=SHR             AS458803
//NEWTURN  DD  DSN=P12.PWGW0$02.WWGKD.LCSPMACS(+2),DISP=SHR             AS458803
//PROBACCT DD  DSN=P10.PWGW0$02.COMP.DTLAB.T,DISP=SHR,                  AT050545
//             LABEL=(,SUL)                                             AT050545
//LFSFILE  DD  DSN=P12.PWGW0$02.COMP.WWDAT(+1),                         AT050545
//             DISP=(,CATLG,DELETE),                                    AT050545
//             SPACE=(CYL,(50,50),RLSE)                                 AT050545
//LFSREPO  DD  DSN=P12.PWGW0$02.COMP.WWREP(+1),                         AT050545
//             DISP=(,CATLG,DELETE),                                    MN057636
//             SPACE=(CYL,(50,50),RLSE)                                 AT050545
//LFSERRF  DD  DSN=P12.PWGW0$02.COMP.WWERR(+1),                         AT050545
//             DISP=(,CATLG,DELETE),                                    AT050545
//             SPACE=(CYL,(50,50),RLSE)                                 AT050545
//LFSCNTL  DD  DSN=P12.PWGW0$02.COMP.WWCTL(+1),                         AT050545
//             DISP=(,CATLG,DELETE),                                    AT050545
//             SPACE=(CYL,(50,50),RLSE)                                 AT050545
//SYSOUT   DD  SYSOUT=*                                                 AT050545
//SYSTSPRT DD  SYSOUT=*                                                 AT050545
//SYSUDUMP DD  SYSOUT=D                                                 AT050545
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0231),DISP=SHR                  AT050545
//*SYSTSIN  DD *                                                        AT050545
//*DSN SYSTEM(DB2I) RETRY(0) TEST(0)                                    AT050545
//*RUN PROGRAM(PNOWLFSC) PLAN(PNOWLFSC)                                 AT050545
//**END                                                                 AT050545
//**********************************************************************AT050545
//*                FTP STEPS FOR FILES TO LFS COMPENSATION.             AT050545
//*         1)FTPPREP STEP 2)FTP001 STEP 3)RCGEN1 STEP                  AT050545
//**********************************************************************AT050545
//*FTPPREP EXEC PGM=IKJEFT01,PARM='PWGW0232'                            RAINCODE
//*SYSPROC  DD  DSN=SYS2.COMM.CTCLIB,DISP=SHR                           RAINCODE
//*SYSTSPRT DD  SYSOUT=*                                                RAINCODE
//*FTPEXEC  DD  DSN=&&FTPEXEC,DISP=(NEW,PASS),                          RAINCODE
//*             DCB=(RECFM=FB,LRECL=85,DSORG=PS)                        RAINCODE
//*SYSTSIN  DD  DUMMY,DCB=(LRECL=80,BLKSIZE=8000,RECFM=FB)              RAINCODE
//*                                                                     AT050545
//**********************************************************************RAINCODE
//* REPLACING PWGW0232 CLIST WITH THE POWERSHELL SCRIPT                 RAINCODE
//**********************************************************************RAINCODE
//FTPPREP EXEC PGM=PWGW0232                                             RAINCODE
//STEPLIB DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                             RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//FTPLOAD    EXEC PGM=IEFBR14,COND=(FTPPREP,0,NE)                       RAINCODE
//FILEOUT DD DSN=P12.PWGW0232.FTPPREP.TEMP,                             RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             DCB=(RECFM=LSEQ,LRECL=85,DSORG=PS),                      RAINCODE
//             SPACE=(TRK,(5,1),RLSE),CODEPAGE=1252,AUTOENCODE=YES,     RAINCODE
//             PATH=('/tmp/PWGW0232.txt',COPY)                          RAINCODE
//*                                                                     RAINCODE
//FTPCONV    EXEC PGM=IEBGENER,COND=(FTPPREP,0,NE)                      RAINCODE
//SYSUT1 DD DSN=P12.PWGW0232.FTPPREP.TEMP,                              RAINCODE
//          DISP=(OLD,DELETE,)                                          RAINCODE
//SYSUT2 DD DSN=P12.PWGW0232.FTPCNTL.TEMP,DISP=(NEW,CATLG,DELETE),      RAINCODE
//             DCB=(RECFM=FB,LRECL=85,DSORG=PS)                         RAINCODE
//******** Replacing PWGW0232 REXX with ps1 script ends*****            RAINCODE
//*                                                                     RAINCODE
//*FTP001  EXEC PGM=FTP,REGION=2M,PARM='MJHAPPCL001 (EXIT'              VK216796
//*FTP001  EXEC PGM=FTP,REGION=2M,PARM='MJHAPPCL002 (EXIT'              P#340710
//*INPUT    DD  DSN=&&FTPEXEC,DISP=(OLD,DELETE)                         P#340710
//*NETRC    DD  DSN=P12.PWGW0$02.COMP.NETRC,DISP=SHR                    P#340710
//*                                                                     AT050545
//*    INCLUDE MEMBER=PNOFTPTX                    <== BASIC FTP JCL     P#340710
//FTP001   EXEC FTPSMFTP,REGION=2M,                                     P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=P12.PWGW0232.FTPCNTL.TEMP                              P#340710
//*                                                                     AT050545
//*RCGEN1 EXEC PGM=RCGEN,PARM=U1001,COND=(1,GE,FTP001)                  P#340710
//RCGEN1 EXEC PGM=RCGEN,PARM=U1001,COND=(1,GE,FTP001.MFTPROD)           P#340710
//*                                                                     AT050545
//FTPDEL    EXEC PGM=IEFBR14                                     
//FILEOUT DD DSN=P12.PWGW0232.FTPCNTL.TEMP,                                     
//             DISP=(OLD,DELETE,DELETE)    
//**********************************************************************RA079057
//*  FTP SEMI-COLON DELIMITED COMB AGT STATEMENTS TO WHMM2489 SERVER   *RA079057
//**********************************************************************RA079057
//*FTPCOMD  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             RA079057
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        RA079057
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            RA079057
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            RA079057
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         RA079057
//*SYSUDUMP DD  SYSOUT=*                                                RA079057
//*SYSPRINT DD  SYSOUT=*                                                RA079057
//*OUTPUT   DD  SYSOUT=*                                                RA079057
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0206),DISP=SHR                 RA079057
//*** CD MGROUP_COMPENSATION                                            RA079057
//*** DIR                                                               RA079057
//*** PUT 'P12.PWGW0$02.WWMS.COMMADEL(0)' AGTST_Comb_Weekly.txt         RA079057
//*** QUIT                                                              RA079057
//*                                                                     RA079057
//*RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMD)            RA079057
//*                                                                     RA079057
//FTPCOMD  EXEC FTPSMFTP,REGION=2048K,                                  SEP2026
//         NETRC=IS2.COMMMGRP.NETRC,                                    SEP2026
//         INPUT=SYS2.COMM.CTCLIB(PWGW0206)                             SEP2026
//*                                                                     SEP2026
//RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMD.MFTPROD)     SEP2026
//*                                                                             
//**********************************************************************RA080705
//*  FTP SEMI-COLON DELIMITED DISBURSMENT REGISTER TO WHMM2489 SERVER  *RA080705
//**********************************************************************RA080705
//*FTPCOMDL EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             RA080705
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        RA080705
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            RA080705
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            RA080705
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         RA080705
//*SYSUDUMP DD  SYSOUT=*                                                RA080705
//*SYSPRINT DD  SYSOUT=*                                                RA080705
//*OUTPUT   DD  SYSOUT=*                                                RA080705
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0208),DISP=SHR                 RA080705
//*** CD MGROUP_COMPENSATION                                            RA080705
//*** DIR                                                               RA080705
//*** PUT 'P12.PWGW0$02.MPAY.COMMDEL(0)' DisbursementRegister2.csv      RA080705
//*** QUIT                                                              RA080705
//*                                                                     RA080705
//*RCGENSTL EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMDL)           RA080705
//*                                                                     RA080705
//FTPCOMDL EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWGW0208)                             P#340710
//*                                                                     P#340710
//RCGENSTL EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMDL.MFTPROD)    P#340710
//*                                                                     RA080705
//**********************************************************************MR102131
//*  FTP SEMI-COLON DELIMITED FILE OF P11.PWGW0$02.COMMADEL.WWGL    *   MR102131
//**********************************************************************MR102131
//*FTPSTEP  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             MR102131
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        MR102131
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            MR102131
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            MR102131
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         MR102131
//*SYSUDUMP DD  SYSOUT=*                                                MR102131
//*SYSPRINT DD  SYSOUT=*                                                MR102131
//*OUTPUT   DD  SYSOUT=*                                                MR102131
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGWG014),DISP=SHR                 MR102131
//*** CD MGROUP_COMPENSATION                                            MR102131
//*** DIR                                                               MR102131
//*** PUT 'P11.PWGW0$02.COMMADEL.WWGL(0)'  TurnaroundFile.csv           MR102131
//*** QUIT                                                              MR102131
//*                                                                     MR102131
//*RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPSTEP)            MR102131
//*                                                                     PS185199
//FTPSTEP  EXEC FTPSMFTP,REGION=2048K,                                  SEP2026
//         NETRC=IS2.COMMMGRP.NETRC,                                    SEP2026
//         INPUT=SYS2.COMM.CTCLIB(PWGWG014)                             SEP2026
//*                                                                     SEP2026
//RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPSTEP.MFTPROD)     SEP2026
//*                                                                     PS185199
//**********************************************************************PS185199
//*  FTP COMMA DELIMITED CAESAR FILE P11.PWGW0$02.CAESAR.PCFILE        *PS185199
//**********************************************************************PS185199
//*FTPCSR1  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             PS185199
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        PS185199
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            PS185199
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            PS185199
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         PS185199
//*SYSUDUMP DD  SYSOUT=*                                                PS185199
//*SYSPRINT DD  SYSOUT=*                                                PS185199
//*OUTPUT   DD  SYSOUT=*                                                PS185199
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGWG015),DISP=SHR                 PS185199
//*** CD MGROUP_COMPENSATION                                            PS185199
//*** DIR                                                               PS185199
//*** PUT 'P11.PWGW0$02.CAESAR.PCFILE '  Caesar_Data.txt                PS185199
//*** QUIT                                                              PS185199
//*                                                                     PS185199
//*RCGENCS  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCSR1)            PS185199
//*                                                                             
//FTPCSR1  EXEC FTPSMFTP,REGION=2048K,                                  SEP2026
//         NETRC=IS2.COMMMGRP.NETRC,                                    SEP2026
//         INPUT=SYS2.COMM.CTCLIB(PWGWG015)                             SEP2026
//*                                                                     SEP2026
//RCGENCS  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCSR1.MFTPROD)     SEP2026
//********************************************************************* AS458803
//* CLEAN UP P12.PWGW0$02.PMAC                                          AS458803
//********************************************************************* AS458803
//PWGW0209 EXEC PGM=IDCAMS,REGION=256K                                  AS458803
//SYSPRINT DD  SYSOUT=*                                                 AS458803
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0209),DISP=SHR                  AS458803
//*                                                                     AS458803
//********************************************************************* AS458803
//*RECREATE EMPTY GEN1 AFTER P12.PWGW0$02.PMAC CLEANED UP IN PREV STEP  AS458803
//********************************************************************* AS458803
//*SCUPMPT2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$02.PMAC.G0001V00,DISP=(,CATLG,DELETE),    RAINCODE
//*             SPACE=(TRK,(1,1),RLSE),                                 RAINCODE
//*             DCB=(LRECL=44,DSORG=PS,RECFM=FB)                        RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPMPT2 EXEC PGM=IEFBR14,REGION=64K                                  RAINCODE
//SYSUT1   DD  DSN=P12.PWGW0$02.PMAC.G0001V00,DISP=(,CATLG,DELETE),     RAINCODE
//             SPACE=(TRK,(1,1),RLSE),                                  RAINCODE
//             DCB=(LRECL=44,DSORG=PS,RECFM=FB)                         RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//**********************************************************************RAINCODE
//********************************************************************* 00010002
//*                       INFOPAC STEPS                               * 00020002
//*                                                                   * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//********************************************************************* 00060002
//*                                                                     00070002
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWIP02',      00010004
//         PFIX1='VDEB2.PWGW0$02',RUN='PWGWCD02',SYSOUT='*',            00020001
//         PFIX2='DE0.PWGW0$02'                                         00030000
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGW0$02),FREE=CLOSE                   97DW0535
//*                                                                     00480002
//**********************************************************************00490002
//* RIS1L091(WWWW) GA AGENTS STATEMENT(PAPER FOR THE FIELD)            *97DW0535
//* RIS1L107(CDRT) GA AGENTS COMMISSION STATEMENT                      *00500002
//* RIS1L297(PCRP) GA CASUALTY AND PROPERTY COMMISSION                 *        
//* RIS1L383(FUTGA)GA WEEKLY FUT AGENT STATEMENTS                      *DS990748
//**********************************************************************00520002
//INFOPAC.RIS1L091 DD  DSN=P10.PWGW0$02.WWWW(+1),DISP=SHR               97DW0535
//INFOPAC.RIS1L107 DD  DSN=P11.PWGW0$02.CDRT(+1),DISP=SHR               959ARC94
//INFOPAC.RIS1L297 DD  DSN=P10.PWGW0$02.PCRP.T,DISP=SHR                         
//INFOPAC.RIS1L383 DD  DSN=P11.PWGW0$02.FUTGA(+1),DISP=SHR              DS990748
//INFOPAC.RIS1L563 DD  DSN=P10.PWGW0$02.WWGL(+1),DISP=SHR               DS990748
//INFOPAC.RIS1O109 DD  DSN=P12.PWGW0$02.COMP.WWERR(+1),DISP=SHR         MN057964
//INFOPAC.RIS1O110 DD  DSN=P12.PWGW0$02.COMP.WWREP(+1),DISP=SHR         MN057964
//INFOPAC.RIS1A253 DD  DSN=P11.PWGW0$02.WWMET(+1),DISP=SHR              RA108333
//INFOPAC.RIS1A254 DD  DSN=P11.PWGW0$02.WWMEV(+1),DISP=SHR              RA108333
//*                                                                     00540002
//INFOPAC.WWWWAFP1 OUTPUT PRMODE=PAGE,FORMDEF=2042,PAGEDEF=2042,        97DW0535
//         WRITER=PWGW0$02                                              97DW0535
//*                                                                     00570002
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *           00580002
//* OPERATOR FOR RCGEN1:                                                00590002
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE         00600002
//* NOTIFY SWAT/OWNERS THAT PWGW0$02 ENCOUNTERED PROBLEMS               00610002
//* IN THE IDCAMS/INFOPAC STEPS.                                        00620002
//*                                                                     00630002
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'        00640002
//*=====================================================================00640000
//*******************************************************************   P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGW0$02.WWWW(+1),                                   P#454138
//       INFRM=FRM3                                                     P#454138
//*                                                                     P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGW0$02.CDRT(+1),                                   P#454138
//       INFRM=FRM4                                                     P#454138
//*                                                                     P#454138
//RCGENIP2 EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGW0$02.PCRP.T,                                     P#454138
//       INFRM=FRM5                                                     P#454138
//*                                                                     P#454138
//RCGENIP3 EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW04  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGW0$02.FUTGA(+1),                                  P#454138
//       INFRM=FRM6                                                     P#454138
//*                                                                     P#454138
//RCGENIP4 EXEC PGM=RCGEN,COND=(0,EQ,CAVW04.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW05  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGW0$02.WWGL(+1),                                   P#454138
//       INFRM=FRM7                                                     P#454138
//*                                                                     P#454138
//RCGENIP5 EXEC PGM=RCGEN,COND=(0,EQ,CAVW05.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW06  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGW0$02.COMP.WWERR(+1),                             P#454138
//       INFRM=FRM9                                                     P#454138
//*                                                                     P#454138
//RCGENIP6 EXEC PGM=RCGEN,COND=(0,EQ,CAVW06.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW07  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGW0$02.COMP.WWREP(+1),                             P#454138
//       INFRM=FRMA                                                     P#454138
//*                                                                     P#454138
//RCGENIP7 EXEC PGM=RCGEN,COND=(0,EQ,CAVW07.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW08  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGW0$02.WWMET(+1),                                  P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP8 EXEC PGM=RCGEN,COND=(0,EQ,CAVW08.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
//CAVW09  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGW0$02.WWMEV(+1),                                  P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENIP9 EXEC PGM=RCGEN,COND=(0,EQ,CAVW09.PSTEP01),PARM='U888'        P#454138
//*                                                                     P#454138
