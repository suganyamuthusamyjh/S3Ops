//*                                                                    *        
//*  PROC:  PWGD0100                                                   *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGD0$01                                          *        
//*                                                                    *        
//*  APPLICATION: GA DAILY COMMISSION JOURNAL                          *        
//*                                                                    *        
//*  WHEN RUN:  DAILY                                                  *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  CREATES A DAILY COMMISSION JOURNAL                     *        
//*             THIS PROC IS CREATED FOR DAILY LIABILITY REPORTING     *        
//*             (THIS IS A MINIATURE VERSION OF PWGW0100 PROC, WHICH   *        
//*              IS THE WEEKLY PROC)                                   *        
//*                                                                    *        
//*  RESTART INSTRUCTIONS:                                         *            
//*            -DO NOT RESTART THIS JOB.                               *        
//*            -DO NOT ALLOW PREDECESSOR JOBS PWGD0$02, OR PWGD0$06    *        
//*             TO KICK OFF, FORCE PWGD0$02, PWGD0$06 COMPLETE.        *        
//*            -MARK JOB PWGD0$01 COMPLETE.                            *        
//*            -NOTIFY COMMISSIONS TEAM IN THE MORNING.                *        
//*---------------------------------------------------------------------        
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -------------  -----------------------------   
//*  01/20/25  012025    COGNIZANT-     CONVERSION CHANGES FOR LCS      SA012025
//*                      SAI HYNDAVI                                    SA012025
//*                      (LUMBUSA)                                      SA012025
//*  08/11/23   RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*  10/09/20  US188335   KANJIDU       MAIL STEP ADD                   P#340710
//*  11/12/18  P#340710   SARKSAB       MFT CHANGES                     P#340710
//*  08/30/18   471799    SOMASHIS      FTPCOMM AND  RCGENFT3 STEPS ARE PM471799
//*                       CHATTERJEE    COMMENTED OUT SINCE COMMISSION  PM471799
//*                                     FILES ARE NO LONGER TO BE FTPED.PM471799
//*  10/19/15   252962    SOMASHIS      CONTROL CARD PWGW0905 IS        PM252962
//*                       CHATTERJEE    UPDATED SO THAT LTC DATA FILE   PM252962
//*                                     IS FTPED                        PM252962
//*  04/18/16   288063    CHANDAN       CHANGE SERVER NAME FROM         PM288063
//*                                     MJHINFLB01 TO MJHINFLB02        PM288063
//*  04/14/15   219357    SOMASHIS      MOVE VISION FILE                PM219357
//*                       CHATTERJEE    PROCESSING FROM PWGW0$01 TO     PM219357
//*                                     PWGD0$01                        PM219357
//*  04/14/15   216647    SOMASHIS      ANALYZE DIFFERENCE IN LVCC      PM216647
//*                       CHATTERJEE    PROCESSING FOR DAILY VS. WEEKLY PM216647
//*                                     COMMISSION FILES                PM216647
//*  11/24/14   203947    VINIT KUMAR   ADDED A FTP STEP FTPCOMM TO SENDPM203947
//*                                     COMMISSION FILES FOR CALLIDUS   PM203947
//*  11/16/12   122708    SAGAR SAXENA  CHANGES DUE TO DECOMMISSION OF  PM122708
//*                                     GARB FILE                       PM122708
//*  11/02/11   78281     CTS           CHANGED THE SORT STEPS TO       CTS78281
//*                                     EXECUTE PROGRAM RATHER THAN THE CTS78281
//*                                     SCUP EXIT BECAUSE THE SORT WAS  CTS78281
//*                                     NOT RECOGNIZING THE LABELS IN   CTS78281
//*                                     THE OUTPUT FILE                 CTS78281
//*  10/17/11   64939     CTS           COMPILER UPGRADE -              CTS64939
//*                                     A) ADDED NEW STEPLIB            CTS64939
//*                                     SYSC090.COBRPTWR.PROD.TCXRRUN   CTS64939
//*                                     B) CHANGED SCUP TO SORT         CTS64939
//*  08/31/10   10-59816  PRIYANKA      CHANGES TO INCLUDE GAL VSAM FILEPP059816
//*  12/14/09   09-50545  ANANT T       SUBSID LCS-LFS CHANGES.         AT050545
//*  12/29/08   07-07741  M JHA         JHFN COMP REDESIGN CHANGES     *MJ070741
//*  11/06/08   08-41361  ASHAY A       CHANGES IN RESPONSE TO          AA041361
//*                                     LTC MAY PROJECT                 AA041361
//*  01/23/08   08-36897  NILESH J      ADDED A SORT STEP AND OTHER    *NJ036897
//*                                     STEP TO CREATE SALVAGE REPORT  *NJ036897
//*  06/04/07   07-18830  AMITESH K     JHFN WHOLESALE PROJECT         *AK018830
//*  11/21/06   06-19749  AWB           PROC CHANGES FOR THE REPLACEMENTAW019749
//*                                     PROJECT.                        AW019749
//*  09/07/06  0621255    M JHA         B4 MOVE CHANGES FOR DBOSSQL56   MJ021255
//*  09/05/05  050534     HARSH S       REMOVE IVA PROCESSING           05HS0534
//*  07/21/05  056513     SIVA          ADD PVUL ANNUALIZATION REPORT   05SK6513
//*  07/12/05  056513     MJHA          ADD MCCAMISH COMMISSION FILE    05MJ6513
//*  03/09/05  056481     SIVA          TO PRODUCE DAILY WWG8 GA        05SK6481
//*                                     COMMISSION JOURNAL FILE.        05SK6481
//*  11/05/04  046220     R. LUNDIN     ADD NEW WWGA.COMMADEL JOURNAL   04RL6220
//*                                     FILE FOR FTP INPUT              04RL6220
//*  08/06/04  046127     R. LUNDIN     ADD STEPS COMHISQL AND FTPCOMH  04RL6127
//*  04/20/04  040193     M. JHA        ADD STEPS FOR THE MFC PROJECT   MJ040193
//*  03/19/04  045592     R. JEROME     ADD FTP FOR DAILY ERROR LISTS   04RJ5593
//*  08/18/03  034638     I. ANEDATH    ADD SCUP STEP FOR NOPAY64 RECS. 03IA4638
//*  01/28/02  010720     R.BABU        ERA REDESIGN                    01OF0720
//*  10/05/01  010762     R.BABU        ADD NEW STEPS TO CREATE         01OF0762
//*                                     'NOPAY 28' ERROR REPORT         01OF0762
//*  11/05/01  010777    MOORTHY         CHANGE 1ST YEAR COMM & ALLOW   01OF0777
//*                      (IMR OFFSITE)   ERA ON EXCESS ON MVL-EDGE &    01OF0777
//*                                      VEP-EDGE FOR BD/BANKS.         01OF0777
//*                                      INCLUDE CHANNEL FILE           01OF0777
//*  03/23/01  010530     UDAY (OFFSHORE)CORRECT THE DAILY JOURNAL      01OF0530
//*                                      TO EXCLUDE THE ERRORS          01OF0530
//*                                      FROM PREVIOUS RUN              01OF0530
//*  000293   10/24/00    B. SMITH      CORRECT ISSGROUK VERIFY CARDS   DS000293
//*  000293   10/20/00    B. SMITH      REVERT TO EXPANDED ISSGROUK FILEDS000293
//*  08/01/00  --------  DEEPU          INITIAL RELEASE                         
//**********************************************************************        
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  PRATEEK    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (SRIVPRA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#454138
//*                                                                    *        
//         PROC SORT1=3000200000                                                
//*                                                                    *        
//**********************************************************************        
//*DP- REMOVED BACKUP STEPS                                                     
//*                                                                             
//*---------------------------------------------------------------------        
//*        UNCATALOG TEMPORARY DATASETS                                         
//*---------------------------------------------------------------------        
//*                                                                             
//PWGW0100 EXEC PGM=IDCAMS,REGION=256K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0101),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//*DP- REMOVED THE BALANCING STEPS                                              
//*---------------------------------------------------------------------        
//*                                                                             
//*********************************************************************         
//*!!!! DP !!! REMOVED WORKSITE PROCESSING ****************************         
//*********************************************************************         
//*                                                                             
//*---------------------------------------------------------------------        
//*   THIS IS ALL GENERATIONS OF THE IVA/FPA/VLI/ULI                            
//*   COMMISSION RECORD PUT TO TAPE FOR CONCATENATION                           
//*---------------------------------------------------------------------        
//*                                                                     RAINCODE
//*PWGW0145 EXEC PGM=SCUP,REGION=1024K,PARM=SELECT                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=VL1.XXXXXXXX.VCO1(0),DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P11.PWGB0$V0.WSO1,DISP=SHR,                         RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=VL1.VCOMDR$1.MGNAVAL(0),DISP=SHR,                   RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=(,CATLG,DELETE),         RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),             RAINCODE
//*             UNIT=TAPEA,LABEL=(,SUL),SPACE=(TRK,(1000,450),RLSE)     RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*                                                                     RAINCODE
//PWGW0145 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=VL1.XXXXXXXX.VCO1(0),DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P11.PWGB0$V0.WSO1,DISP=SHR,                          RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=VL1.VCOMDR$1.MGNAVAL(0),DISP=SHR,                    RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=(,CATLG,DELETE),          RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),              RAINCODE
//             UNIT=TAPEA,LABEL=(,SUL),SPACE=(TRK,(1000,450),RLSE)      RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//********************************************************************          
//** THE FOLLOWING SCUP SELECTS LV RECORDS OFF THE WD01 AND WWG1     *          
//** FILES. THESE RECORDS CAN BE IDENTIFIED BY CTBATCH = 1234. THESE *          
//** RECORDS (ALONG WITH OTHERS TO BE SELECTED IN LATER STEPS) WILL  *          
//** BE USED TO CREATE VARIOUS REPORTS AND FILES.                    *          
//********************************************************************          
//*PWGW0146 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD01(0),DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P12.PWMD0$01.MFCCOMM(0),DISP=SHR,                   RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$01.WWLV.T,DISP=(,CATLG,DELETE),           RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//*             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(E,1234,402,3)                                       RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0106),DISP=SHR                 RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0146 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD01(0),DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P12.PWMD0$01.MFCCOMM(0),DISP=SHR,                    RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGD0$01.WWLV.T,DISP=(,CATLG,DELETE),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(700,350),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*SELECT VALUE=(E,1234,437,3)                                          RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0106),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//*******************************************************************   RAINCODE
//* FROM COMMISSION RECORDS, SELECT ONLY NOPAY 60 FOR FUT REPORT ****           
//* FUTGA DATASET WILL BE PASSED TO PWGW0200 TO CREATE FUT       ****           
//* COMMISSIONS WEEKLY REPORT.                                   ****           
//********************************************************************          
//*PWGW146A EXEC PGM=SCUP,REGION=4096K                                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD01(0),                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$01.FUTGA.T,                               RAINCODE
//*             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                   RAINCODE
//*             UNIT=DISK,SPACE=(CYL,(50,10),RLSE)                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0140),                         RAINCODE
//*             DISP=SHR                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW146A EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD01(0),                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P10.PWGD0$01.FUTGA.T,                                RAINCODE
//             DISP=(NEW,CATLG,DELETE),LABEL=(,SUL),                    RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(50,10),RLSE)                      RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0140),                          RAINCODE
//             DISP=SHR                                                 RAINCODE
//*                                                                     RAINCODE
//********************************************************************          
//** THE FOLLOWING SCUPS SELECT ALL OTHER RECORDS OFF THE WD01 AND   *          
//** WWG1 FILES. THEY WILL CONTINUE ON WITH USUAL COMMISSION         *          
//** PROCESSING.                                                     *          
//********************************************************************          
//*PWGW0147 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD01(0),DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$01.WD01.T,DISP=(,CATLG,DELETE),           RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(2500,800),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,1234,402,3)                                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*****                                                                 RAINCODE
//PWGW0147 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD01(0),DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGD0$01.WD01.T,DISP=(,CATLG,DELETE),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(2500,800),RLSE),                  RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*  SELECT VALUE=(NE,1234,437,3)                                       RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                  RAINCODE
//*****                                                                 RAINCODE
//*PWGW0148 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$01.WWG1.T,DISP=(,CATLG,DELETE),           RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,1234,402,3)                                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 RAINCODE
//*****                                                                         
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0148 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGD0$01.WWG1.T,DISP=(,CATLG,DELETE),            RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*  SELECT VALUE=(NE,1234,437,3)                                       RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                  RAINCODE
//*****                                                                         
//*****                                                                         
//*PWGW0149 EXEC PGM=SCUP,REGION=512K                                   MJ040193
//*SYSUT1   DD  DSN=P12.PWMD0$01.MFCCOMM(0),DISP=SHR,                   MJ040193
//*             LABEL=(,SUL)                                            MJ040193
//*SYSUT2   DD  DSN=P12.PWGD0$01.MFCCOMM.T,DISP=(,CATLG,DELETE),        MJ040193
//*             UNIT=DISK,SPACE=(TRK,(1000,450),RLSE),                  MJ040193
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             MJ040193
//*             LABEL=(,SUL)                                            MJ040193
//*SYSPRINT DD  SYSOUT=*                                                MJ040193
//**  SELECT VALUE=(NE,1234,402,3)                                      MJ040193
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 MJ040193
//******                                                                        
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0149 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWMD0$01.MFCCOMM(0),DISP=SHR,                    RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P12.PWGD0$01.MFCCOMM.T,DISP=(,CATLG,DELETE),         RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*  SELECT VALUE=(NE,1234,437,3)                                       RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                  RAINCODE
//*****                                                                         
//*PWGW0155 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.COMMREC(0),DISP=SHR,              RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$01.PVULCOMM.T,DISP=(,CATLG,DELETE),       RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**  SELECT VALUE=(NE,1234,402,3)                                      RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 RAINCODE
//******                                                                   
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*PWGW0155 EXEC PGM=SORT,REGION=512K                                   SA012025
//*SYSPRINT DD  SYSOUT=*                                                SA012025
//*SYSOUT   DD  SYSOUT=*                                                SA012025
//*SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMMREC(0),DISP=SHR,              SA012025
//*             LABEL=(,SUL)                                            SA012025
//*SORTOUT  DD  DSN=P12.PWGD0$01.PVULCOMM.T,DISP=(,CATLG,DELETE),       SA012025
//*             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                 SA012025
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             SA012025
//*             LABEL=(,SUL)                                            SA012025
//**  SELECT VALUE=(NE,1234,437,3)                                      SA012025
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0107),DISP=SHR                 SA012025
//*****                                                                         
//****************************************************************      03IA4638
//* THIS STEPS SELECTS COMMISSION RECORDS WHERE AGENTS ARE              03IA4638
//* BEING PAID BY BCS -> CANOPAY = 64.                                  03IA4638
//****************************************************************      03IA4638
//*SCUPNP64 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$01.WD01.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P10.PWGD0$01.WWG1.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P12.PWGD0$01.MFCCOMM.T,DISP=SHR,                    RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$01.COMM.NOPAY64(+1),                      RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(450,450),RLSE),                             RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0103),DISP=SHR                 RAINCODE
//*****                                                                 03IA4638
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPNP64 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$01.WD01.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P10.PWGD0$01.WWG1.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P12.PWGD0$01.MFCCOMM.T,DISP=SHR,                     RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P12.PWGD0$01.COMM.NOPAY64(+1),                       RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(450,450),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*  SELECT VALUE=(E,64,17,2)                                           RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0103),DISP=SHR                  RAINCODE
//*****                                                                 03IA4638
//****************************************************************      NJ036897
//* THIS STEPS SELECTS COMMISSION RECORDS WHERE POLICIES GO TO          NJ036897
//* SALVAGE I.E. CANOPAY = 23 FOR LIFE CASES AND CANOPAY = 07           NJ036897
//* FOR ANNUITY CASES                                                   NJ036897
//****************************************************************      NJ036897
//SORTSALV EXEC PGM=SORT,REGION=640K                                    NJ036897
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                NJ036897
//SYSPRINT DD  SYSOUT=*                                                 NJ036897
//SYSOUT   DD  SYSOUT=*                                                 NJ036897
//SORTIN   DD  DSN=P10.PWGD0$01.WD01.T,DISP=SHR,                        NJ036897
//             LABEL=(,SUL)                                             NJ036897
//         DD  DSN=P10.PWGD0$01.WWG1.T,DISP=SHR,                        NJ036897
//             LABEL=(,SUL)                                             NJ036897
//         DD  DSN=P12.PWGD0$01.MFCCOMM.T,DISP=SHR,                     NJ036897
//             LABEL=(,SUL)                                             NJ036897
//SORTOF1  DD  DSN=P12.PWGD0$01.LIFE.NOPAY23.T,                         NJ036897
//             DISP=(,CATLG,DELETE),                                    NJ036897
//             SPACE=(TRK,(450,450),RLSE),                              NJ036897
//             LABEL=(,SUL)                                             NJ036897
//SORTOF2  DD  DSN=P12.PWGD0$01.ANNU.NOPAY07.T,                         NJ036897
//             DISP=(,CATLG,DELETE),                                    NJ036897
//             SPACE=(TRK,(450,450),RLSE),                              NJ036897
//             LABEL=(,SUL)                                             NJ036897
//SORTOF3  DD  DSN=P12.PWGD0$01.LTC.NOPAY23.T,                          NJ036897
//             DISP=(,CATLG,DELETE),                                    NJ036897
//             SPACE=(TRK,(450,450),RLSE),                              NJ036897
//             LABEL=(,SUL)                                             NJ036897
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
//SYSPRINT DD  SYSOUT=*                                                 NJ036897
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0107),DISP=SHR                  NJ036897
//*****                                                                 NJ036897
//SALVRPT  EXEC PGM=PWSALVGR,REGION=4096K                               NJ036897
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ036897
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ036897
//INPUTDD  DD  DSN=P12.PWGD0$01.LIFE.NOPAY23.T,                         NJ036897
//             LABEL=(,SUL),DISP=SHR                                    NJ036897
//         DD  DSN=P12.PWGD0$01.ANNU.NOPAY07.T,                         NJ036897
//             LABEL=(,SUL),DISP=SHR                                    NJ036897
//         DD  DSN=P12.PWGD0$01.LTC.NOPAY23.T,                          NJ036897
//             LABEL=(,SUL),DISP=SHR                                    NJ036897
//REPDD    DD  DSN=P12.PWGD0$01.COMM.SALVRPT(+1),                       NJ036897
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       NJ036897
//             SPACE=(CYL,(1,5),RLSE)                                   NJ036897
//SYSOUT   DD  SYSOUT=*                                                 NJ036897
//SYSUDUMP DD  SYSOUT=D                                                 NJ036897
//*                                                                     NJ036897
//*---------------------------------------------------------------------        
//*      PNOWGW01 INPUTS A MERGED COMMISSION FILE (FIVE DAYS) AND               
//*      DISPERSES COMMISSION RECORDS IN EIGHT DIRECTIONS.                      
//*                                                                             
//* NOTE: STEPS HAVE BEEN ADDED BEFORE PWGW0150 TO STRIP OFF LV                 
//*       RECORDS FROM THE COMMISSION FILES. THIS IS SO THESE                   
//*       RECORDS WILL NOT CONTINUE THROUGH THE REST OF COMMISSION              
//*       PROCESSING. PWGW0150 NOW TAKES IN .T VERSIONS OF WD01 AND             
//*       WWG1 CREATED IN THE PREVIOUS STEPS.                                   
//*                                                                             
//* NOTE: CVS1 FILE VISS2.COMMXXXX.CVS1.Y2K HAS BEEN ADDED TO THE STEP  PM122708
//*       BELOW                                                         PM122708
//*       TO FIND OUT IF THE TRANSACTION IS A JHFN AGENCY OR NOT.       MJ070741
//*---------------------------------------------------------------------        
//*                                                                             
//PWGW0150 EXEC PGM=PNOWGW01,REGION=4M,COND=(0,NE)                              
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//DATEFILE DD  DSN=P11.XXXXXXXX.WA00D.Y2K,DISP=SHR                              
//*                                                                             
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                            
//*                                                                             
//VSAMGRUP DD  DSN=VISS2.ISSGROUK,DISP=SHR                              DS000293
//*                                                                             
//CVS1FILE DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM122708
//*                                                                             
//*GALFILE ADDED                                                        PP059816
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   PP059816
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             RAINCODE
//*                                                                     PP059816
//COMMIS   DD  DSN=P10.PWGD0$01.WD01.T,DISP=SHR,                                
//             LABEL=(,SUL)                                                     
//         DD  DSN=P10.PWGD0$01.WWG1.T,DISP=SHR,                                
//             LABEL=(,SUL)                                                     
//         DD  DSN=P12.PWGD0$01.MFCCOMM.T,DISP=SHR,                     MJ040193
//             LABEL=(,SUL)                                             MJ040193
//*         DD  DSN=P12.PWGD0$01.PVULCOMM.T,DISP=SHR,                   SA012025
//*             LABEL=(,SUL)                                            SA012025
//         DD  DSN=DUMMY                                                SA012025
//*                                                                             
//*-------- GOES TO S.T.E.P. (DSTEP$02) --------------------------------        
//STEPDD   DD  DSN=P11.PWGD0$01.WWG0(+1),DISP=(,CATLG,DELETE),                  
//             LABEL=(,SUL),                                                    
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),                      
//*             UNIT=PROD1,SPACE=(TRK,(500,200),RLSE)                   RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(500,200),RLSE)                    RAINCODE
//*                                                                             
//OVRDDD   DD  DSN=P10.PWGD0$01.WWG2D.T,DISP=(,CATLG,DELETE),                   
//             LABEL=(,SUL),                                                    
//*             UNIT=(DISK,4),                                          RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(1000,450),RLSE)                                      
//*                                                                             
//* THIS FILE CARIES THE MGROUP OVERRIDE RECORDS WHICH WILL BE TAKEN            
//* INTO PNOWGM15                                                               
//MGRPOVR  DD  DSN=P10.PWGD0$01.WWG2M.T,                                        
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             SPACE=(TRK,(1000,450),RLSE),                                     
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB)                       
//*                                                                             
//AGNTDD   DD  DSN=P10.PWGD0$01.WWG3D.T,DISP=(,CATLG,DELETE),                   
//             LABEL=(,SUL),                                                    
//*             UNIT=(DISK,4),                                          RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(1000,450),RLSE)                                      
//*                                                                             
//IPADD    DD  DSN=P10.PWGD0$01.WWG7D.T,DISP=(,CATLG,DELETE),                   
//             LABEL=(,SUL),                                                    
//*             UNIT=(DISK,4),                                          RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(600,300),RLSE)                                       
//*                                                                             
//SALVDD   DD  DSN=P10.PWGD0$01.WWG6D.T,DISP=(,CATLG,DELETE),                   
//             LABEL=(,SUL),                                                    
//*             UNIT=(DISK,4),                                          RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(600,300),RLSE)                                       
//*                                                                             
//POSTDD   DD  DSN=P10.PWGD0$01.WWG5D.T,DISP=(,CATLG,DELETE),                   
//             LABEL=(,SUL),                                                    
//*             UNIT=(DISK,4),                                          RAINCODE
//             UNIT=(SYSDA,4),                                          RAINCODE
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB),                               
//             SPACE=(TRK,(600,300),RLSE)                                       
//*                                                                             
//* ------- WEEKLY GA COMMISSION JOURNAL -  PWGW0$07 -------------------        
//JRNLDD   DD  DSN=P12.PWGD0$01.WWGJP(+1),DISP=(,CATLG,DELETE),         05MJ6513
//             UNIT=TAPEA,SPACE=(TRK,(2400,800),RLSE),                          
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),                      
//             LABEL=(,SUL)                                                     
//*------- DATA SET NAME CHANGED FOR TUCKER ANTHONY --------------------        
//*                                                                             
//*--------GOES TO IVA MONTHLY PROCESSING - PWGW0$04 -------------------        
//*                                                                             
//*  WWG1D NO LONGER WRITTEN.  WRITE STATEMENT IN PROGRAM COMMENTED OUT         
//*---------------------------------------------------------------------        
//IVADD    DD  DSN=P11.PWGD0$01.WWG1D(+1),DISP=(,CATLG,DELETE),                 
//             LABEL=(,SUL),                                                    
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),                      
//*             UNIT=PROD1,SPACE=(TRK,(60,40),RLSE)                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(60,40),RLSE)                      RAINCODE
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//COMLIST  DD  DSN=P10.PWGD0$01.WWGT(+1),DISP=(,CATLG,DELETE),                  
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=152,RECFM=FB)                      
//*                                                                             
//********************************************************************* MJ070741
//*VERIFY  STEP FOR THE VSAM CLUSTER                                            
//*---------------------------------------------------------------------        
//VERIFY01 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG 
//*                                                                             
//*---------------------------------------------------------------------        
//VERIFY02 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(ISSGROUV),DISP=SHR                  C090MIG3
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(ISSGROUV),DISP=SHR                    C090MIG3
//*---------------------------------------------------------------------MJ070741
//*VERIFY  STEP FOR THE VSAM CLUSTERS - GARB                            MJ070741
//*---------------------------------------------------------------------MJ070741
//VERIFY03 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        MJ070741
//SYSPRINT DD SYSOUT=*                                                  MJ070741
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(GARBVRFY),DISP=SHR                   MJ070741
//*                                                                     MJ070741
//*---------------------------------------------------------------------MJ070741
//********************************************************************* MJ070741
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP PWGW0150 IS GREATER   MJ070741
//* THAN 8. IF THE GARB FILE IS NOT PROPER, IT WILL PUT A RETURN CODE   MJ070741
//* OF 12.                                                              MJ070741
//********************************************************************* MJ070741
//*                                                                     MJ070741
//RCGENC1 EXEC PGM=RCGEN,COND=(8,GE,PWGW0150),PARM='U999'               MJ070741
//*                                                                     MJ070741
//********************************************************************* MJ070741
//* THE STEP NONJHFA WILL SELECT ONLY THE NON JHFN TRANSACTION          MJ070741
//* IDENTIFIED BY THE FIELD CTEXCEP1 = 0.                               MJ070741
//********************************************************************* MJ070741
//*NONJHFA EXEC PGM=SCUP,REGION=2048K                                   RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$01.WWG3D.T,                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$01.NJHFN.WWG3D(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),LABEL=(,SUL),                      RAINCODE
//*             SPACE=(TRK,(1000,450),RLSE)                             RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0153),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//NONJHFA EXEC PGM=SORT,REGION=2048K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$01.WWG3D.T,                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P12.PWGD0$01.NJHFN.WWG3D(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       RAINCODE
//             SPACE=(TRK,(1000,450),RLSE)                              RAINCODE
//*  SELECT VALUE=(E,'0',613,1)                                         RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0153),DISP=SHR                  RAINCODE
//********************************************************************* MJ070741
//* THE STEP NONJHFO WILL SELECT ONLY THE NON JHFN TRANSACTION          MJ070741
//* IDENTIFIED BY THE FIELD CTEXCEP1 = 0.                               MJ070741
//********************************************************************* MJ070741
//*NONJHFO EXEC PGM=SCUP,REGION=2048K                                   RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$01.WWG2D.T,                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$01.NJHFN.WWG2D(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),LABEL=(,SUL),                      RAINCODE
//*             SPACE=(TRK,(1000,450),RLSE)                             RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0153),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//NONJHFO EXEC PGM=SORT,REGION=2048K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$01.WWG2D.T,                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P12.PWGD0$01.NJHFN.WWG2D(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       RAINCODE
//             SPACE=(TRK,(1000,450),RLSE)                              RAINCODE
//*  SELECT VALUE=(E,'0',613,1)                                         RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0153),DISP=SHR                  RAINCODE
//********************************************************************* 05AW9974
//*                                                                             
//*---------------------------------------------------------------------AK018830
//*THIS SCUP STEP DELETES THE WHOLESALE RECORDS FOR THE FILE WHICH IS   AK018830
//*NEEDED BY BCS ONLY.                                                  AK018830
//*---------------------------------------------------------------------AK018830
//*SCUPWSL1 EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$01.WWGJP(+1),                             RAINCODE
//*             LABEL=(,SUL),DISP=SHR                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$01.WWGJP1(+1),                            RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE)                             RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0106),DISP=SHR                 RAINCODE
//*PURGE VALUE=(E,:F8:,115,1),                                          RAINCODE
//*            (E,:F9:,115,1)                                           RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPWSL1 EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$01.WWGJP(+1),                              RAINCODE
//             LABEL=(,SUL),DISP=SHR                                    RAINCODE
//SORTOUT  DD  DSN=P12.PWGD0$01.WWGJP1(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE)                              RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0106),DISP=SHR                  RAINCODE
//*PURGE VALUE=(E,:F8:,115,1),                                          RAINCODE
//*            (E,:F9:,115,1)                                           RAINCODE
//*---------------------------------------------------------------------AK018830
//* THIS STEP DELETES THE NOPAY 72 AND 73 RECORDS FROM THE FILE         AK018830
//* TO BE SENT TO BCS.                                                  AK018830
//*---------------------------------------------------------------------AK018830
//*SCUPWSL2 EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$01.WWGJP(+1),                             RAINCODE
//*             LABEL=(,SUL),DISP=SHR                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$01.WWGJP2(+1),                            RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             SPACE=(TRK,(2400,800),RLSE)                             RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0105),DISP=SHR                 RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPWSL2 EXEC PGM=SORT,REGION=1024K,COND=(0,NE)                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$01.WWGJP(+1),                              RAINCODE
//             LABEL=(,SUL),DISP=SHR                                    RAINCODE
//SORTOUT  DD  DSN=P12.PWGD0$01.WWGJP2(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE)                              RAINCODE
//*     PURGE VALUE=(E,72,17,2),                                        RAINCODE
//*                 (E,73,17,2),                                        RAINCODE
//*                 (E,74,17,2)                                         RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0105),DISP=SHR                  RAINCODE
//*---------------------------------------------------------------------AK018830
//* THIS STEP IS REQUIRE TO REMOVE THE TUCKER ANTHONY POLICIES          AK018830
//* (REPEATED THE SAME WHICH WAS DONE FOR WWG8.Y2K FILE WHICH WAS       AK018830
//*   SENT TO BCS BEFORE)                                               AK018830
//*---------------------------------------------------------------------AK018830
//*PWGW0151 EXEC PGM=SCUP,REGION=1024K,COND=(0,NE)                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$01.WWGJP1(+1),                            RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$01.WWGJ(+1),                              RAINCODE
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
//SORTIN   DD  DSN=P12.PWGD0$01.WWGJP1(+1),                             RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P11.PWGD0$01.WWGJ(+1),                               RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),LABEL=(,SUL)                 RAINCODE
//*     PURGE VALUE=(E,72,17,2),                                        RAINCODE
//*                 (E,73,17,2),                                        RAINCODE
//*                 (E,74,17,2)                                         RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0105),DISP=SHR                  RAINCODE
//********************************************************************  PM216647
//** PWGW0200 READS WD01 AND WWG1, SELECTS LV RECORDS THAT DO NOT    *  PM216647
//** REQUIRE LV RATES, AND WRITES THEM TO A TEMPORARY FILE. THESE    *  PM216647
//** RECORDS WILL NOT BE PICKED UP IN THE EARLIER CTBATCH = 1234     *  PM216647
//** SELECTION, BUT WE STILL WANT TO REPORT ON THEM SO WE SELECT     *  PM216647
//** THEM HERE.                                                      *  PM216647
//********************************************************************  PM216647
//*PWGW0200 EXEC PGM=EZTPA00                                            RAINCODE
//PWGW0200 EXEC PGM=SORT                                                RAINCODE
//*EZTVFM   DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                      RAINCODE
//*PANDD    DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                           RAINCODE
//*                                                                     PM216647
//*INFILE   DD  DSN=P11.PWMD0$01.WD01(0),DISP=SHR,                      RAINCODE
//SORTIN    DD  DSN=P11.PWMD0$01.WD01(0),DISP=SHR,                      RAINCODE
//              LABEL=(,SUL)                                            PM216647
//          DD  DSN=P12.PWMD0$01.MFCCOMM(0),DISP=SHR,                   PM216647
//              LABEL=(,SUL)                                            PM216647
//          DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=SHR,                     PM216647
//              LABEL=(,SUL)                                            PM216647
//*                                                                     PM216647
//*OUTFILE  DD  DSN=P10.PWGD0$01.WWLH.T,                                RAINCODE
//SORTOUT   DD  DSN=P10.PWGD0$01.WWLH.T,                                RAINCODE
//*              DISP=(,CATLG,DELETE),UNIT=DISK,                        RAINCODE
//              DISP=(,CATLG,DELETE),UNIT=SYSDA,                        RAINCODE
//              SPACE=(TRK,(600,300),RLSE),                             PM216647
//              DCB=(DSORG=PS,RECFM=FB,LRECL=679),                      PM216647
//              LABEL=(,SUL)                                            PM216647
//*                                                                     PM216647
//SYSPRINT DD  SYSOUT=*                                                 PM216647
//*SYSSNAP  DD  SYSOUT=D                                                PM216647
//SYSOUT   DD  SYSOUT=*                                                 PM216647
//*SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                      RAINCODE
//*                                                                     PM216647
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PNOWLVH),DISP=SHR                    PM216647
//*                                                                     PM216647
//********************************************************************  PM216647
//** PWGW0210 SCUPS ALL LV RECORDS INTO ONE FILE                     *  PM216647
//********************************************************************  PM216647
//*PWGW0210 EXEC PGM=SCUP,REGION=512K,PARM=SELECT                       RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$01.WWLV.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P10.PWGD0$01.WWLH.T,DISP=SHR,                       RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$01.WWLV(+1),DISP=(,CATLG,DELETE),         RAINCODE
//*             UNIT=PROD1,SPACE=(TRK,(600,300),RLSE),                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//********************************************************************  PM216647
//** PWGW0210 SCUPS ALL LV RECORDS INTO ONE FILE                     *  PM216647
//********************************************************************  PM216647
//PWGW0210 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$01.WWLV.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P10.PWGD0$01.WWLH.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGD0$01.WWLV(+1),DISP=(,CATLG,DELETE),          RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(600,300),RLSE),                   RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=679,RECFM=FB),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//****************************************************************      PM216647
//* CREATE EMPTY TEMP FILE WITH THE SAME LABLE AS WEEKLY COMM.   *      PM216647
//* JOURNAL FOR THE FOLLOWING STEP.                              *      PM216647
//****************************************************************      PM216647
//*PWGW0368  EXEC PGM=SCUP,REGION=512K                                  RAINCODE
//*SYSUT1   DD  DSN=P11.PWGD0$01.WWGJ(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$01.WWGJD.T,       *** EMPTY TEMP FILE     RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//*             SPACE=(TRK,(1,1),RLSE),                                 RAINCODE
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0130),DISP=SHR                 RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0368  EXEC PGM=SORT,REGION=512K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGD0$01.WWGJ(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGD0$01.WWGJD.T,       *** EMPTY TEMP FILE      RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(1,1),RLSE),                                  RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*    SELECT VALUE=(E,'DUMMY ',320,6)                                  RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0130),DISP=SHR                  RAINCODE
//*                                                                     PM216647
//****************************************************************      PM216647
//* SELECT RECORDS TO REPORT ON LEVELIZED JOUNAL REPORT          *      PM216647
//* SPLIT UP SELECT, BECAUSE SCUP SELECT ONLY PERMIT 3 FIELD TO  *      PM216647
//* BE SELECTED AT ONE TIME.                                     *      PM216647
//****************************************************************      PM216647
//*PWGW0370 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$01.WWGJD.T,DISP=SHR,  *** EMPTY TEMP FILE RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P11.PWGD0$01.WWLV(+1),DISP=SHR, *** LEVELIZED RECS  RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$01.WWLVD.T,                               RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=DISK,SPACE=(TRK,(600,300),RLSE),                   RAINCODE
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0116),DISP=SHR                 RAINCODE
//****************************************************************      PM216647
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0370 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$01.WWGJD.T,DISP=SHR,  *** EMPTY TEMP FILE  RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P11.PWGD0$01.WWLV(+1),DISP=SHR, *** LEVELIZED RECS   RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGD0$01.WWLVD.T,                                RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(600,300),RLSE),                   RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//* SELECT VALUE=(NE,:F6:,10,1,E,'LV',121,2,NE,:005C:,17,2)             RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0116),DISP=SHR                  RAINCODE
//****************************************************************      PM216647
//****************************************************************
//* SELECT RECORDS TO REPORT ON LEVELIZED JOUNAL REPORT.         *      PM216647
//* SPLIT UP SELECT, BECAUSE SCUP SELECT ONLY PERMIT 3 FIELD TO  *      PM216647
//* BE SELECTED AT ONE TIME.                                     *      PM216647
//****************************************************************      PM216647
//*PWGW0371 EXEC PGM=SCUP,REGION=512K                                   RAINCODE
//*SYSUT1   DD  DSN=P10.PWGD0$01.WWLVD.T,DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$01.WWDLC.T,                               RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//*             SPACE=(TRK,(600,300),RLSE),                             RAINCODE
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0117),DISP=SHR                 RAINCODE
//**********************************************************************PM216647
//PWGW0371 EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P10.PWGD0$01.WWLVD.T,DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGD0$01.WWDLC.T,                                RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//*  SELECT VALUE=(NE,:0999999C:,498,4,NE,:099C:,435,2)                 RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0117),DISP=SHR                  RAINCODE
//**********************************************************************
//* NEW STEP PWGW0300 REMOVES THE LV RECORDS THAT DO NOT REQUIRE LV    *PM216647
//* RATES. THESE RECORDS ARE ALREADY IN THE FILE P12.PWGD0$01.WWGJP1   *PM216647
//**********************************************************************PM216647
//*PWGW0300 EXEC PGM=EZTPA00,REGION=640K                                PM216647
//*PWGW0300 EXEC PGM=EZTPA00                                            RAINCODE
//PWGW0300 EXEC PGM=SORT                                                RAINCODE
//*EZTVFM  DD  UNIT=DISK,SPACE=(CYL,(20,10),RLSE)                       RAINCODE
//*PANDD   DD  DSN=SYS2.COMM.MACLIB,DISP=SHR                            RAINCODE
//*                                                                     PM216647
//*INFILE  DD  DSN=P10.PWGD0$01.WWDLC.T,DISP=SHR,                       RAINCODE
//SORTIN  DD  DSN=P10.PWGD0$01.WWDLC.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             PM216647
//*                                                                     PM216647
//*OUTFILE DD  DSN=P10.PWGD0$01.WWDLD.T,                                RAINCODE
//SORTOUT DD  DSN=P10.PWGD0$01.WWDLD.T,                                 RAINCODE
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              PM216647
//             DCB=(DSORG=PS,RECFM=FB,LRECL=679),                       PM216647
//             LABEL=(,SUL)                                             PM216647
//*                                                                     PM216647
//SYSPRINT DD SYSOUT=*                                                  PM216647
//*SYSSNAP DD  SYSOUT=D                                                 RAINCODE
//SYSOUT  DD  SYSOUT=*                                                  PM216647
//*SORTWK01 DD UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                       RAINCODE
//*SORTWK02 DD UNIT=DISK,SPACE=(CYL,(10,10),RLSE)                       RAINCODE
//SORTWK01 DD UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                       RAINCODE
//SORTWK02 DD UNIT=SYSDA,SPACE=(CYL,(10,10),RLSE)                       RAINCODE
//*                                                                     PM216647
//SYSIN   DD DSN=SYS2.COMM.CTCLIB(PNOWLVH1),DISP=SHR                    PM216647
//**********************************************************************PM216647
//* NEW STEP PWGW0310 POPULATE CAMUTREG FIELD IN LV COMM REC FILE      *PM216647
//**********************************************************************PM216647
//PWGW0310 EXEC PGM=PNOWLV01,REGION=4M                                  PM216647
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PM216647
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PM216647
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PM216647
//*                                                                     PM216647
//*GAL FILE                                                             PM216647
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   PM216647
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             RAINCODE
//*                                                                     PM216647
//*GARB FILE                                                            PM216647
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM216647
//CVS1FILE DD DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                      PM216647
//*                                                                     PM216647
//COMMIN   DD  DSN=P10.PWGD0$01.WWDLD.T,DISP=SHR,                       PM216647
//             LABEL=(,SUL)                                             PM216647
//COMMOUT  DD  DSN=P10.PWGD0$01.WWDLF.T,                                PM216647
//*             DISP=(,CATLG,DELETE),UNIT=DISK,                         RAINCODE
//             DISP=(,CATLG,DELETE),UNIT=SYSDA,                         RAINCODE
//             SPACE=(TRK,(600,300),RLSE),                              PM216647
//             DCB=(MODELDCB,RECFM=FB,LRECL=679),                       PM216647
//             LABEL=(,SUL)                                             PM216647
//SYSPRINT DD SYSOUT=*                                                  PM216647
//*                                                                     PM216647
//*-------------------------------------------------------------------- PM216647
//SCUPWSL3 EXEC PGM=PNOWWWG8,REGION=1024K,COND=(0,NE)                   CTS78281
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           CTS78281
//SYSPRINT DD  SYSOUT=*                                                 CTS78281
//COMMINF   DD DSN=P10.PWGD0$01.WWGJD.T,            *** EMPTY TEMP FILE PM216647
//             DISP=SHR,                                                PM216647
//             LABEL=(,SUL)                                             PM216647
//*OMMINF   DD DSN=P10.PWGW0$01.WWDLF.T,                   LV COMM RECS PM216647
//          DD DSN=P10.PWGD0$01.WWDLF.T,                   LV COMM RECS PM216647
//             DISP=SHR,                                                PM216647
//             LABEL=(,SUL)                                             PM216647
//          DD DSN=P12.PWGD0$01.WWGJP2(+1),                             CTS78281
//             DISP=SHR,                                                PP055875
//             LABEL=(,SUL)                                             PP055875
//COMMOUTF DD  DSN=P12.PWGD0$01.WWG8.BCS(+1),                           CTS78281
//             DISP=(,CATLG,DELETE),                                    CTS78281
//             LABEL=(,SUL),                                            CTS78281
//             SPACE=(TRK,(2400,800),RLSE),                             CTS78281
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               CTS78281
//SYSOUT   DD  SYSOUT=*                                                 CTS78281
//SYSUDUMP DD  SYSOUT=D                                                 CTS78281
//*                                                                     CTS78281
//*-------------------------------------------------------------------- CTS78281
//PWGD0155 EXEC PGM=PNOWWWG8,REGION=1024K,COND=(0,NE)                   CTS78281
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           CTS78281
//SYSPRINT DD  SYSOUT=*                                                 CTS78281
//COMMINF  DD  DSN=P11.PWGD0$01.WWGJ(+1),                               CTS78281
//             DISP=SHR,                                                CTS78281
//             LABEL=(,SUL)                                             CTS78281
//COMMOUTF DD  DSN=P12.PWGD0$01.WWG8.Y2K(+1),                           CTS78281
//             DISP=(,CATLG,DELETE),                                    CTS78281
//             LABEL=(,SUL),                                            CTS78281
//             SPACE=(TRK,(2400,800),RLSE),                             CTS78281
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               CTS78281
//SYSOUT   DD  SYSOUT=*                                                 CTS78281
//SYSUDUMP DD  SYSOUT=D                                                 CTS78281
//*                                                                     CTS78281
//*---------------------------------------------------------------------CTS78281
//*---------------------------------------------------------------------        
//*------ PURGE TUCKER ANTHONY 'FREEDOM RECORDS' FROM FILE WWGJ --------        
//*------ REMAINING GA COMMISSION JOURNAL RECORDS GO TO DGAPW$A0  ------        
//*                                                                             
//* STEP PWDWG155 USES AN EXITDD WHICH EXECUTES A COBOL PROGRAM.                
//* THE PGM NAME IS PNOWWWG8, THE SOURCE IS IN SYS2.COMM.SOURCLIB AND           
//*                           THE LINK   IS IN SYS2.COMM.LINKLIB                
//*---------------------------------------------------------------------        
//*                                                                             
//*---------------------------------------------------------------------        
//*DP - DELETED PWGW0155 STEP ( THE BACKUP STEP FOR WWG8.Y2K.X ) -------        
//*                                                                             
//*        PVUL ANNUALIZATION REPORT                                    05SK6513
//*                                                                     05SK6513
//PWGD0156 EXEC PGM=PWMFRPTA,REGION=1024K,COND=(0,NE)                   05SK6513
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05SK6513
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05SK6513
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05SK6513
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//COMMINF  DD  DSN=P12.PWGD0$01.WWG8.Y2K(+1),                           05SK6513
//             DISP=SHR,                                                05SK6513
//             LABEL=(,SUL)                                             05SK6513
//ANNURPT  DD  DSN=P12.PWGD0$01.PVUL.REPT(+1),                          05SK6513
//             DISP=(,CATLG,DELETE),                                    05SK6513
//             LABEL=(,SUL),                                            05SK6513
//*             UNIT=PRINT,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(2400,800),RLSE),                             05SK6513
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               05SK6513
//SYSOUT   DD  SYSOUT=*                                                 05SK6513
//SYSUDUMP DD  SYSOUT=D                                                 05SK6513
//*                                                                             
//*---------------------------------------------------------------------        
//*------ COMBINE GA WEEKLY JOURNAL AND ERRORS AND CREATE ERROR REPORTS-        
//*---------------------------------------------------------------------        
//*******************************************************************           
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD                  
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM                      
//*   IN THE FORMAT                                                             
//*          SORT1=XXYYYYYYYY                                                   
//*   XX         NUMBER OF SORTWORKS                                            
//*   YYYYYYYY   ESTIMATED FILE SIZE                                            
//*   DEFAULTS  SORTWORKS 30 FILE-SIZE 00200000                                 
//*******************************************************************           
//*                                                                             
//PWGW0165 EXEC PGM=PNOWGW02,REGION=4096K,COND=(0,NE),                          
//         PARM=&SORT1                                                          
//*                                                                             
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//*                                                                             
//*                                                                     01OF0777
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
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
//*                                                                             
//*------ WEEKLY COMMISSION JOURNAL (REFLECTS TUCKER ANTHONY CHANGE) ---        
//COMMRECD DD  DSN=P12.PWGD0$01.WWGJP1(+1),DISP=OLD,                    AK018830
//             LABEL=(,SUL)                                                     
//*                                                                             
//ERRCOMRD DD  DSN=P11.PWMD0$01.WD06D(0),DISP=SHR,                      01OF0530
//             LABEL=(,SUL)                                                     
//         DD  DSN=P12.PWMD0$01.ER06D(0),DISP=SHR,                      AA041361
//             LABEL=(,SUL)                                             AA041361
//         DD  DSN=VL1.XXXXXXXX.VCO6(0),DISP=SHR,                       01OF0530
//             LABEL=(,SUL)                                                     
//*-------DEDICATED AGENCY FILE-----------------------------------------        
//DEDICATE DD  DSN=P11.PWGD0$01.WDED(+1),DISP=(,CATLG,DELETE),                  
//*             UNIT=PROD1,LABEL=(,SUL),                                RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),                                 RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                                      
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                      
//*                                                                             
//*                                                                             
//*-------WILL BE GTP'D FOR JOURNAL LIST -------------------------------        
//JOURNAL  DD  DSN=P11.PWGD0$01.WWGA(+1),DISP=(,CATLG,DELETE),                  
//*             UNIT=PROD1,LABEL=(,SUL),                                RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),                                 RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                                      
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                      
//*                                                                             
//*-------GA JOURNAL FILE FOR RIDS -------------------------------------        
//RIDSJNL  DD  DSN=P11.PWGD0$01.RIDS(+1),DISP=(,CATLG,DELETE),                  
//             UNIT=TAPEA,LABEL=(,SUL),SPACE=(TRK,(600,300),RLSE),              
//             DCB=(MODELDCB,DSORG=PS,LRECL=156,RECFM=FB)                       
//*                                                                             
//*------ WILL BE GTP'D FOR VLI ERR LIST.                                       
//ERRVLI   DD  DSN=P10.PWGD0$01.WWGP9(+1),DISP=(,CATLG,DELETE),                 
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                      
//*                                                                             
//*----- TEMPORARY GAAP FILE TO BE SORTED IN SORTSTEP ------------------        
//GAPFILE  DD  DSN=P10.T.PWGD0$01.WGGP.T,DISP=(,CATLG,DELETE),                  
//             LABEL=(,SUL),                                                    
//*             UNIT=DISK,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=62)                                 
//*                                                                             
//*----- GAAP ERROR LISTING TO BE GTP'D --------------------------------        
//ERRGAP   DD  DSN=P10.PWGD0$01.WGPR.T,DISP=(,CATLG,DELETE),                    
//             LABEL=(,SUL),                                                    
//*             UNIT=DISK,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             DCB=(DSORG=PS,RECFM=FB,LRECL=62)                                 
//*                                                                             
//*----- GAAP COMMISSION RECORDS IN ERROR ------------------------------        
//ERRCOMM  DD  DSN=P11.PWGD0$01.WGCOM(+1),DISP=(,CATLG,DELETE),                 
//*             LABEL=(,SUL),UNIT=PROD1,                                RAINCODE
//             LABEL=(,SUL),UNIT=SYSDA,                                 RAINCODE
//             SPACE=(TRK,(40,40),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)                       
//*                                                                             
//*------ INPUT FOR FTP TO WHMM2489  -----------------------------------MJ021255
//JRNLCMD  DD  DSN=P12.PWGD0$01.WWGA.COMMADEL(+1),DISP=(,CATLG,DELETE),         
//*             UNIT=PROD1,LABEL=(,SUL),                                RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),                                 RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                                      
//             DCB=(MODELDCB,DSORG=PS,LRECL=176,RECFM=FB)                      
//*    
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE  P11.PWGD0$01.WWGA(+1)
//*---------------------------------------------------------------------  
//EMTCHK01 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=P11.PWGD0$01.WWGA(+1),DISP=SHR                       RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK01),EVEN),PARM='U999'                 
//*
//****************************************************************      01OF0762
//* THIS STEPS SELECTS COMMISSION RECORD WHERE AGENTS ARE               01OF0762
//* NOT LICENSED.                                                       01OF0762
//****************************************************************      01OF0762
//*                                                                     01OF0762
//*SCUPNP28 EXEC PGM=SCUP,REGION=0M,COND=(0,NE)                         RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGD0$01.WWGJ(+1),                              RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$01.WWGJ.NP28(+1),                         RAINCODE
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE
//*             SPACE=(CYL,(51,20),RLSE),LABEL=(,SUL)                   RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0102),DISP=SHR                 RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPNP28 EXEC PGM=SORT,REGION=0M,COND=(0,NE)                          RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGD0$01.WWGJ(+1),                               RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P11.PWGD0$01.WWGJ.NP28(+1),                          RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             SPACE=(CYL,(51,20),RLSE),LABEL=(,SUL)                    RAINCODE
//*   SELECT VALUE=(E,:028C:,17,2)                                      RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0102),DISP=SHR                  RAINCODE
//*                                                                     01OF0762
//*******************************************************************   01OF0762
//*CREATE 'NO PAY 28' REPORT.                                           01OF0762
//*******************************************************************   01OF0762
//*                                                                     01OF0762
//PWGW0170 EXEC PGM=PNOWGW02,REGION=4096K,COND=(0,NE),                  01OF0762
//         PARM=&SORT1                                                  01OF0762
//*                                                                     01OF0762
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0762
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0762
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0762
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                01OF0762
//*                                                                     01OF0762
//*                                                                     01OF0762
//SYSOUT   DD  SYSOUT=*                                                 01OF0762
//SYSUDUMP DD  SYSOUT=D                                                 01OF0762
//*                                                                     01OF0762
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
//*                                                                     01OF0762
//*------ DAILY COMMISSION RECORDS WITH NO PAY CODE 28----------------- 01OF0762
//COMMRECD DD  DSN=P11.PWGD0$01.WWGJ.NP28(+1),DISP=SHR,                 01OF0762
//             LABEL=(,SUL)                                             01OF0762
//*                                                                     01OF0762
//*-------DAILY NO PAY 28 ERROR REPORT ---------------------------------01OF0762
//JOURNAL  DD  DSN=P11.PWGD0$01.WWGA.NP28(+1),DISP=(,CATLG,DELETE),     01OF0762
//*             UNIT=PROD1,LABEL=(,SUL),                                RAINCODE
//             UNIT=SYSDA,LABEL=(,SUL),                                 RAINCODE
//             SPACE=(TRK,(500,100),RLSE),                              01OF0762
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               01OF0762
//*                                                                     01OF0762
//ERRCOMRD DD  DUMMY                                                    01OF0762
//DEDICATE DD  DUMMY                                                    01OF0762
//RIDSJNL  DD  DUMMY                                                    01OF0762
//ERRVLI   DD  DUMMY                                                    01OF0762
//GAPFILE  DD  DUMMY                                                    01OF0762
//ERRGAP   DD  DUMMY                                                    01OF0762
//ERRCOMM  DD  DUMMY                                                    01OF0762
//JRNLCMD  DD  DUMMY,                                                           
//             DCB=(MODELDCB,DSORG=PS,LRECL=176,RECFM=FB)                      
//*                                                                     01OF0762
//********************************************************************  AT050545
//** THE FOLLOWING STEP SELECTS RECORDS OF THE WD01,WWG1 AND MFCCOMM *  AT050545
//** FILES. CREATES INPUT FILE FOR THE LCS-LFS ACCRUAL FEED.         *  AT050545
//********************************************************************  AT050545
//*PWGW0171 EXEC PGM=SCUP,REGION=1024K,PARM=SELECT                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.WD01(0),DISP=SHR,                      RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=SHR,                     RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*         DD  DSN=P12.PWMD0$01.MFCCOMM(0),DISP=SHR,                   RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$01.ACC.COMMIN(+1),                        RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(800,400),RLSE),                             RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),             RAINCODE
//*             LABEL=(,SUL)                                            RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGW0171 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.WD01(0),DISP=SHR,                       RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P11.PWGD0$01.WWG1(+1),DISP=SHR,                      RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//         DD  DSN=P12.PWMD0$01.MFCCOMM(0),DISP=SHR,                    RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SORTOUT  DD  DSN=P12.PWGD0$01.ACC.COMMIN(+1),                         RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(800,400),RLSE),                              RAINCODE
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679),              RAINCODE
//             LABEL=(,SUL)                                             RAINCODE
//SYSIN   DD *                                                          RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//************************************************************          04RJ5593
//* SEND DAILY PNO/VAR/ANN ERROR LISTS TO CHARLESTOWN FOR    *          04RJ5593
//* 'CORRECTION TURNAROUND STATS".  PER BOB JEROME, DO NOT   *          04RJ5593
//* DELAY REST OF CYCLE IF THIS STEP ENCOUNTERS PROBLEMS.    *          04RJ5593
//************************************************************          04RJ5593
//*FTPERLST EXEC  PGM=FTP,REGION=2048K,PARM='WHMM2489  (EXIT'           MJ021255
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            04RJ5593
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            04RJ5593
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         04RJ5593
//*SYSUDUMP DD  SYSOUT=*                                                04RJ5593
//*SYSPRINT DD  SYSOUT=*                                                04RJ5593
//*OUTPUT   DD  SYSOUT=*                                                04RJ5593
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0905),DISP=SHR                 04RJ5593
//*                                                                     04RJ5593
//* CD COMMHIST                                                         04RJ5593
//* DIR                                                                 04RJ5593
//* 'P12.PWMDI$01.ANNDATA(0)' ANNDATA.TXT                               04RJ5593
//* 'P12.PWMDI$01.ANNTRLR(0)' ANNTRLR.TXT                               04RJ5593
//* 'P12.PWMD0$02.PNODATA(0)' PNODATA.TXT                               04RJ5593
//* 'P12.PWMD0$02.LTCDATA(0)' LTCDATA.TXT                               PM252962
//* 'P12.PWMD0$02.PNOTRLR(0)' PNOTRLR.TXT                               04RJ5593
//* 'V12.VCOMDR$2.VARDATA(0)' VARDATA.TXT                               04RJ5593
//* 'V12.VCOMDR$2.VARTRLR(0)' VARTRLR.TXT                               04RJ5593
//* QUIT                                                                04RJ5593
//*                                                                     04RJ5593
//*RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTPERLST)           04RJ5593
//*                                                                     04RJ5593
//FTPERLST EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWGW0905)                             P#340710
//*                                                                             
//RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTPERLST.MFTPROD)    P#340710
//**                                                                            
//***************************************************************       04RL6127
//*  CREATE SEMI COLON DELIMITED COMM HIST FILE FOR SQL SERVER.**       04RL6127
//***************************************************************       04RL6127
//*COMHISQL EXEC PGM=EZTPA00,REGION=6500K,                              RAINCODE
//COMHISQL EXEC PGM=PWGW0151,REGION=6500K,                              RAINCODE
//         PARM='&CYCLEDT'                                              04RL6127
//STEPLIB DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                             RAINCODE
//*EXTVFM   DD UNIT=DISK,SPACE=(4096,(100,100))                         RAINCODE
//SYSPRINT DD SYSOUT=*                                                  04RL6127
//*SYSSNAP  DD SYSOUT=*                                                 RAINCODE
//SYSOUT   DD SYSOUT=*                                                  04RL6127
//*SORTWK01 DD UNIT=DISK,SPACE=(CYL,1)                                  RAINCODE
//SORTWK01 DD UNIT=SYSDA,SPACE=(CYL,1)                                  RAINCODE
//*EZTVFM   DD UNIT=DISK,SPACE=(4096,(100,100))                         RAINCODE
//COMREC   DD DSN=P12.PWGD0$01.WWGA.COMMADEL(+1),                       04RL6127
//            DISP=SHR                                                  04RL6127
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGW0151),DISP=SHR                  RAINCODE
//COMMOUT  DD DSN=P12.PWGD0$01.SQLSERVR(+1),                            04RL6127
//            DISP=(NEW,CATLG,KEEP),                                    04RL6127
//            SPACE=(TRK,(700,500),RLSE)                                04RL6127
//SYSPRT2  DD DSN=P12.PWGD0$01.SQLTRAIL(+1),                            04RL6127
//            DISP=(,CATLG,KEEP),                                       04RL6127
//            SPACE=(TRK,(1,1),RLSE)                                    04RL6127
//*                                                                             
//*FTPCOMH  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             MJ021255
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        04RL6127
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            04RL6127
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            04RL6127
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         04RL6127
//*SYSUDUMP DD  SYSOUT=*                                                04RL6127
//*SYSPRINT DD  SYSOUT=*                                                04RL6127
//*OUTPUT   DD  SYSOUT=*                                                04RL6127
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGD0104),DISP=SHR                 04RL6127
//*** CD COMMHIST                                                       04RL6127
//*** DIR                                                               04RL6127
//*** PUT 'P12.PWGD0$01.SQLSERVR(0)' COMMHIST.DLY.TXT                   04RL6127
//*** PUT 'P12.PWGD0$01.SQLTRAIL(0)' COMMTRAIL.DLY.TXT                  04RL6127
//*** QUIT                                                              04RL6127
//*                                                                     04RL6127
//*RCGENFT2 EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMH)            04RL6127
//*                                                                     PM471799
//FTPCOMH  EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWGD0104)                             P#340710
//*                                                                     P#340710
//RCGENFT2 EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMH.MFTPROD)     P#340710
//*                                                                             
//*FTPCOMM  EXEC PGM=FTP,REGION=2048K,PARM='MJHINFLB02 (EXIT'           PM471799
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        PM471799
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            PM471799
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            PM471799
//*NETRC    DD  DSN=IS2.COMMCADS.NETRC,DISP=SHR                         PM471799
//*SYSUDUMP DD  SYSOUT=*                                                PM471799
//*SYSPRINT DD  SYSOUT=*                                                PM471799
//*OUTPUT   DD  SYSOUT=*                                                PM471799
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGD0109),DISP=SHR                 PM471799
//*** TYPE I                                                            PM471799
//*** CD /DATA/SII/FTP                                                  PM471799
//*** PUT 'P12.PWGD0$01.WWG8.Y2K(0)' lcs_wealth_comm.dat                PM471799
//*** PUT 'P12.PWGD0$01.WWG8.BCS(0)' lcs_protection_comm.dat            PM471799
//*** QUIT                                                              PM471799
//*                                                                             
//*RCGENFT3   EXEC PGM=RCGEN,COND=(0,EQ,FTPCOMM),PARM='U0020'           PM471799
//*                                                                             
//**********************************************************************KD102617
//*      EMAIL COMM ERROR REPORT                                        KD102617
//**********************************************************************KD102617
//*---------------------------------------------------------------------KD102617
//*EMAIL1  EXEC PGM=IKJEFT1B,REGION=4096K                               KD102617
//EMAIL1   EXEC PGM=XMITIP                                              RAINCODE
//SYSIN    DD DUMMY                                                     KD102617
//*YSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                              C090MIG7
//*SYSEXEC  DD DSN=SYS2.ESD.CTCLIB,DISP=SHR                             RAINCODE
//SYSPRINT DD SYSOUT=*                                                  KD102617
//SYSTSPRT DD SYSOUT=*                                                  KD102617
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSTSIN  DD DSN=P12.PWGD0$01.ADDRESS.MAIL,DISP=SHR                    KD102617
//CONTENT  DD DSN=P12.PWGD0$01.CONTENT.MAIL,DISP=SHR                    KD102617
//*                                                                     KD102617
//********************************************************************* NJ036897
//*                       INFOPAC STEPS                               * NJ036897
//********************************************************************* NJ036897
//*                                                                     NJ036897
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGDIP02',      NJ036897
//         PFIX1='VDEB2.PWGD0$01',RUN='PWGD0108',SYSOUT='*',            NJ036897
//         PFIX2='P12.PWGD0$01'                                         NJ036897
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGD0$01),FREE=CLOSE                   NJ036897
//INFOPAC.RIS1O001 DD DSN=P12.PWGD0$01.COMM.SALVRPT(+1),DISP=SHR        NJ036897
//*                                                                     NJ036897
//********************************************************************* P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGD0$01.COMM.SALVRPT(+1),                           P#454138
//       INFRM=FRM2                                                     P#454138
//                                                                      04RJ5593
