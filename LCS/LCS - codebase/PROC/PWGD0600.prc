//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGD0600                                                   *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGD0$06                                          *        
//*                                                                    *        
//*  APPLICATION: DAILY LIABILITY REPORTING                            *        
//*                                                                    *        
//*  WHEN RUN:  DAILY                                                  *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  CREATE DAILY DISPERSEMENT REGISTER / CASHBOOK WARRANT  *        
//*             THIS PROC IS CREATED FOR DAILY LIABILITY REPORTING     *        
//*             (THIS IS A MINIATURE VERSION OF PWGW0100 PROC, WHICH   *        
//*              IS THE WEEKLY PROC)                                   *        
//*                                                                    *        
//*  RESTART INSTRUCTIONS:                                             *        
//*            -DO NOT RESTART THIS JOB.                               *        
//*            -MARK JOB PWGD0$06 COMPLETE.                            *        
//*            -NOTIFY COMMISSIONS TEAM IN THE MORNING.                *        
//**********************************************************************        
//*---------------------------------------------------------------------        
//*                                                                             
//*       EFF/REV    PR.      CHGD                                              
//*        DATE      NO.      BY               REASON                           
//*      --------  --------  -----------    --------------                      
//*   10/28/13     146720    MOHANA ROY  CHANGES FOR WEEKLY MGROUP      MR146720
//*                                      COMMA DELIMITED REPORT         MR146720
//*   10/08/13     102129    MOHANA ROY  MGROUP AUTOMATION PROD FIX     MR102129
//*   11/03/08      42552    MUDIT N     CHANGES TO REPORT FORMATS AND  MN042552
//*                                      LENGTH TO ADD COMPANY CODES.   MN042552
//*   07/23/07     25454     SHRISHANT   ADD NEW STEPS FOR GENERATION   SD025454
//*                                      OF NEW CASH JOURNAL AUDIT      SD025454
//*                                      REPORT FOR MGRP,NON-MGRP.      SD025454
//*   08/18/06     20385     AWB         ADD NEW STEPS FOR GENERATION   AW020385
//*                                      OF NEW NON CASH JOURNAL AUDIT  AW020385
//*                                      REPORT FOR MGRP,NMGRP          AW020385
//*   02/19/05     SWAT FIX  R. LUNDIN   ADD DD DUMMY STATEMENTS FOR    05RJL000
//*                                      GLEMFILE AND GLEMFILV IN STEPS 05RJL000
//*                                      NONMGRP, MGROUP AND STEPBCS    05RJL000
//*   09/10/03     034638    I. ANEDATH  ADD STEP TO CREATE THE DATE    03IA4638
//*                                      FILE WHICH WILL BE USED IN THE 03IA4638
//*                                      LIVELINK FTP PROC PWGD0700.    03IA4638
//*   08/27/03     035157    I. ANEDATH  1) ADD NEW MGRP AND NON-MGRP   03IA5157
//*                                         CONTROL CARDS FOR WARRANTS. 03IA5157
//*                                      2) MODIFY BCS CONTROL CARD.    03IA5157
//*   08/18/03     034638    I. ANEDATH  1) ADD BCS PROCESSING.         03IA4638
//*                                      2) ADD YTD AND MTD FILE IN     03IA4638
//*                                         NON-MGRP & MGRP PROCESSING. 03IA4638
//*                                      3) ADD DATE FILE.              03IA4638
//*   04/04/03     030305    DEEPU       AGENT STATEMENT & DISB REGISTER03DP0305
//*                                      BALANCING PROJECT              03DP0305
//*   01/28/02     RB010720  R.BABU       ERA REDESIGN                  01OF0720
//*   11/08/01     RB010762  R.BABU       ADD NOPAY 28 REPORT TO INFOPAC01OF0762
//*   06/25/01     RB000652  R.BABU       FIX WARRANT DATE & PAGING.    01RB0652
//*   01/22/01     DP000410  DEEPU        DEMU 10100 SPLIT PROJECT :    DP000410
//*                                       ADDED NEW ACCOUNTING PROGRAM  DP000410
//*                                       CASHBK.                       DP000410
//*                                      (ALSO, ADDED NEW FILE PROBACCT DP000410
//*                                       TO THE EXISTING STEPS PWGW0610DP000410
//*                                       AND PWGW0611.)                DP000410
//*   08/10/23     RAINCODE  INFOSYS      REPLACED SCUP WITH SORT AHD   RAINCODE
//*                                       IMAGE COPY WITH POWERSHELL    RAINCODE
//*                                       SCRIPT                        RAINCODE
//**********************************************************************        
//*---------------------------------------------------------------------        
//*  CREATE DAILY  COMMISSION DISBURSMENT REGISTER AND CASHBOOK WARANT          
//*---------------------------------------------------------------------        
//* !!MGRP!!-SEPARATION  - CHANGED THE CTC PWGW0601 TO INCLUDE                  
//*                        NEW FILES                                            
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
//PWGW0601 EXEC PGM=IDCAMS,REGION=256K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGD0601),DISP=SHR                          
//*                                                                             
//**********************************************************************03DP0305
//* SCUP DISBURSEMENT REGISTER (NON-MGROUP) CREATED IN PWGD0200. THIS  *03DP0305
//* IS DONE HERE SO THAT THE DISB REGITER OF MGROUP AND NON-MGROUP WILL*03DP0305
//* BE PRODUCED OUT OF THIS SAME PROC.                                 *03DP0305
//**********************************************************************03DP0305
//*SCUPREG  EXEC PGM=SCUP,PARM='SELECT',REGION=320K                     RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$02.WWGPX.NMGRP(0),DISP=SHR                RAINCODE
//*SYSUT2   DD  DSN=P10.PWGD0$06.WWGPX.NMGRP(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUPREG  EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$02.WWGPX.NMGRP(0),DISP=SHR                 RAINCODE
//SORTOUT  DD  DSN=P10.PWGD0$06.WWGPX.NMGRP(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FB)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     03DP0305
//**********************************************************************03DP0305
//* SCUP EFT  (NON-MGROUP) CREATED IN PWGD0200. THIS IS DONE HERE SO   *03DP0305
//* THAT THE EFT OF MGROUP AND NON-MGROUP WILL BE PRODUCED OUT OF THIS *03DP0305
//* SAME PROC.                                                         *03DP0305
//**********************************************************************03DP0305
//*SCUPEFT  EXEC PGM=SCUP,PARM='SELECT',REGION=320K                     RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$02.WEFT.NMGRP(0),DISP=SHR                 RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$06.WEFT.NMGRP,                            RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUPEFT  EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$02.WEFT.NMGRP(0),DISP=SHR                  RAINCODE
//SORTOUT   DD  DSN=P11.PWGD0$06.WEFT.NMGRP,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD  *                                                           RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     03DP0305
//*!!MGRP!!-SEPARATION----NEW-STEPS--------------START--------------            
//*THE FOLLOWING SCUP STEPS SEPARATES THE AGENCY FILE INTO MGROUP               
//*AND NON-MGROUP                                                               
//*                                                                             
//*SCUP1   EXEC PGM=SCUP,REGION=1024K,COND=EVEN                         RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGD0$02.WWGN(0),                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$06.WWGN.MGRP.T,                           RAINCODE
//*             SPACE=(TRK,(10,5),RLSE),LABEL=(,SUL),                   RAINCODE
//*             DCB=(MODELDCB),DISP=(,CATLG)                            RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0604),DISP=SHR                 RAINCODE
//* SELECT  VALUE=(E,'7',11,1),(G,'7',11,1),(E,'55{',11,3)                      
//*                                                                             
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUP1   EXEC PGM=SORT,COND=EVEN                                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGD0$02.WWGN(0),                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT   DD  DSN=P11.PWGD0$06.WWGN.MGRP.T,                           RAINCODE
//             SPACE=(TRK,(10,5),RLSE),LABEL=(,SUL),                    RAINCODE
//             DCB=(MODELDCB),DISP=(,CATLG)                             RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0604),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//*SCUP2   EXEC PGM=SCUP,REGION=1024K,COND=EVEN                         RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGD0$02.WWGN(0),                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGD0$06.WWGN.NMGRP.T,                          RAINCODE
//*             SPACE=(TRK,(10,5),RLSE),LABEL=(,SUL),                   RAINCODE
//*             DCB=(MODELDCB),DISP=(,CATLG)                            RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0605),DISP=SHR                 RAINCODE
//*  PURGE  VALUE=(E,'7',11,1),(G,'7',11,1),(E,'55{',11,3)                      
//*                                                                             
//**********************************************************************RAINCODE
//* REPALCED ABOVE SCUP WTIH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUP2   EXEC PGM=SORT,COND=EVEN                                       RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGD0$02.WWGN(0),                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT   DD  DSN=P11.PWGD0$06.WWGN.NMGRP.T,                          RAINCODE
//             SPACE=(TRK,(10,5),RLSE),LABEL=(,SUL),                    RAINCODE
//             DCB=(MODELDCB),DISP=(,CATLG)                             RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0605),DISP=SHR                  RAINCODE
//*!!MGRP!!-SEPARATION----NEW-STEPS--------------END----------------            
//*---------------------------------------------------------------------        
//*  CREATE WEEKLY COMMISSION DISBURSMENT REGISTER AND CASHBOOK WARANT          
//*  FOR NON-MGROUP AGENCIES.  !!MGRP!!-SEPARATION                              
//*---------------------------------------------------------------------        
//PWGW0610 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           01OF0720
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           01OF0720
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0720
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0720
//*    FOR DISPERSEMENT EDIT                                                    
//*AGENCY   DD  DSN=P11.PWGD0$02.WWGN(0),        !!MGRP!!-SEPARATION            
//AGENCY   DD  DSN=P11.PWGD0$06.WWGN.NMGRP.T,                                   
//             DISP=SHR,LABEL=(,SUL)                                            
//*                                                                             
//*ACHOUT   DD  DSN=P11.PWGD0$06.WEFT,           !!MGRP!!-SEPARATION            
//ACHOUT   DD  DSN=P12.PWGD0$06.WEFT.NMGRP.OLD(+1),                     03DP0305
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)                       
//*                                                                             
//*DISPMENT DD  DSN=P10.PWGD0$06.WWGPX(+1),      !!MGRP!!-SEPARATION            
//DISPMENT DD  DSN=P12.PWGD0$06.WWGPX.NMGRP.OLD(+1),                    03DP0305
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                             
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                       
//*    CASHBOOK WARRANT                                                         
//*                                        !!MGRP!!-SEPARATION                  
//*CASHBOOK DD  DSN=P10.PWGD0$06.WWGP2(+1),DISP=(,CATLG,DELETE),                
//*CASHBOOK DD  DSN=P10.PWGD0$06.WWGP2.NMGRP(+1),DISP=(,CATLG,DELETE),  DP000410
//* THE  CASHBOOK FROM THE OLD PROCESS IS RENAMED AS ".OLD"             DP000410
//CASHBOOK DD  DSN=P10.PWGD0$06.WWGP2.NMGRP.OLD(+1),                    DP000410
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                             
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)                       
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)                       
//PROBACCT DD  DSN=P11.PWGD0$06.PROBACCT.NMGRP(+1),                     DP000410
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       01RB0652
//             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                     DP000410
//             DCB=(MODELDCB,DSORG=PS,LRECL=70,RECFM=FB)                DP000410
//*                                                                             
//MGRPSDR  DD  DUMMY                                                    MR102129
//SYSTSPRT DD  SYSOUT=*                                                 01OF0720
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//ABNLDUMP DD  DUMMY                                                    01OF0720
//*                                                                             
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0608),DISP=SHR                  01OF0720
//*                                                                     01OF0720
//*                                                                             
//*---------------------------------------------------------------------        
//*  CREATE WEEKLY COMMISSION DISBURSMENT REGISTER AND CASHBOOK WARANT          
//*  FOR MGROUP AGENCIES. !!MGRP!!-SEPARATION - NEW STEP PWGW0611               
//*---------------------------------------------------------------------        
//PWGW0611 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           01OF0720
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           01OF0720
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           01OF0720
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01OF0720
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           01OF0720
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01OF0720
//*    FOR DISPERSEMENT EDIT                                                    
//*AGENCY   DD  DSN=P11.PWGD0$02.WWGN(0),         !!MGRP!!-SEPARATION           
//AGENCY   DD  DSN=P11.PWGD0$06.WWGN.MGRP.T,                                    
//             DISP=SHR,LABEL=(,SUL)                                            
//*                                                                             
//*ACHOUT   DD  DSN=P11.PWGD0$06.WEFT,            !!MGRP!!-SEPARATION           
//ACHOUT   DD  DSN=P11.PWGD0$06.WEFT.MGRP,                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)                       
//*                                                                             
//*DISPMENT DD  DSN=P10.PWGD0$06.WWGPX(+1),       !!MGRP!!-SEPARATION           
//DISPMENT DD  DSN=P10.PWGD0$06.WWGPX.MGRP(+1),                                 
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                             
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                       
//*    CASHBOOK WARRANT                                                         
//*                                     !!MGRP!!-SEPARATION                     
//*CASHBOOK DD  DSN=P10.PWGD0$06.WWGP2(+1),DISP=(,CATLG,DELETE),                
//*CASHBOOK DD  DSN=P10.PWGD0$06.WWGP2.MGRP(+1),DISP=(,CATLG,DELETE),   DP000410
//* THE  CASHBOOK FROM THE OLD PROCESS IS RENAMED AS ".OLD"             DP000410
//CASHBOOK DD  DSN=P10.PWGD0$06.WWGP2.MGRP.OLD(+1),                     DP000410
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                             
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)                       
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)                       
//PROBACCT DD  DSN=P11.PWGD0$06.PROBACCT.MGRP(+1),                      DP000410
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                       01RB0652
//             UNIT=PROD1,SPACE=(TRK,(30,30),RLSE),                     DP000410
//             DCB=(MODELDCB,DSORG=PS,LRECL=70,RECFM=FB)                DP000410
//MGRPSDR  DD  DUMMY                                                    MR102129
//SYSTSPRT DD  SYSOUT=*                                                 01OF0720
//SYSOUT   DD  SYSOUT=*                                                 01OF0720
//SYSUDUMP DD  SYSOUT=*                                                         
//ABNLDUMP DD  DUMMY                                                    01OF0720
//*                                                                     01OF0720
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0608),DISP=SHR                  01OF0720
//*                                                                     01OF0720
//*---------------------------------------------------------------------DP000410
//* THE FOLLOWING STEP WILL EXECUTE THE CASHBK PROGRAM TO PRODUCE THE   DP000410
//* DAILY, YTD & MTD WARRANTS FOR NON-MGROUP.                           DP000410
//*-NOTE :                                                              DP000410
//*- THE TURNTOTS FILE CONTAINS THE TURNAROUND TOTALS, CALCULATED BY THEDP000410
//*-                   PWGW0200 PROC.                                   DP000410
//*- THE PROBACCT FILE CONTAINS THE SALVAGE TOTALS (CALCULATED BY THE   DP000410
//*-                   OLD ACCOUNTING PROCESS. THE SALVAGE ACCTS HAS A  DP000410
//*-                   BUG IN THE EXISTING PRODUCTION. THIS APPROACH WASDP000410
//*-                   TAKEN TO MAKE SURE THAT THE "CASH" MATCHES WITH  DP000410
//*-                   THE DISBURSEMENT REG, AND AGENT STATEMENTS.      DP000410
//*---------------------------------------------------------------------DP000410
//NONMGRP  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           DP000410
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           DP000410
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           DP000410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DP000410
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DP000410
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DP000410
//TURNTOTS DD  DSN=P11.PWGD0$02.WWGKD.TURNTOTS(0),DISP=SHR              DP000410
//PROBACCT DD  DSN=P11.PWGD0$06.PROBACCT.NMGRP(+1),DISP=SHR,            DP000410
//             LABEL=(,SUL)                                             01RB0652
//DATECURR DD  DSN=OR1.PWGDD$01.QDAT.Y2K(0),DISP=SHR                    03IA4638
//DATEPREV DD  DSN=OR1.PWGDD$01.QDAT.Y2K(-1),DISP=SHR                   03IA4638
//MTDIN    DD  DSN=P12.PWGD0$06.ACCT.NMGRP.MTD(0),DISP=SHR              03IA4638
//YTDIN    DD  DSN=P12.PWGD0$06.ACCT.NMGRP.YTD(0),DISP=SHR              03IA4638
//MTDOUT   DD  DSN=P12.PWGD0$06.ACCT.NMGRP.MTD(+1),                     03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             SPACE=(TRK,(30,30),RLSE),                                03IA4638
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=5684)              03IA4638
//YTDOUT   DD  DSN=P12.PWGD0$06.ACCT.NMGRP.YTD(+1),                     03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             SPACE=(TRK,(30,30),RLSE),                                03IA4638
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=5684)              03IA4638
//CASHBOOK DD  DSN=P10.PWGD0$06.WWGP2.NMGRP(+1),                        DP000410
//             DISP=(,CATLG,DELETE),                                    DP000410
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     DP000410
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//CPRINTFL DD  DUMMY                                                    MR146720
//GLEMFILE DD  DUMMY                                                    DP000410
//GLEMFILV DD  DUMMY                                                    DP000410
//MTDRPT   DD  DSN=P12.PWGD0$06.WWGP2.NMGRP.MTD(+1),                    03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     03IA4638
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//YTDRPT   DD  DSN=P12.PWGD0$06.WWGP2.NMGRP.YTD(+1),                    03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     03IA4638
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 DP000410
//SYSTSPRT DD  SYSOUT=*                                                 DP000410
//SYSUDUMP DD  SYSOUT=D                                                 DP000410
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGD0603),DISP=SHR                  03IA5157
//*                                                                     DP000410
//*---------------------------------------------------------------------DP000410
//*---- IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE -----------------------DP000410
//*---------------------------------------------------------------------DP000410
//*ACCTIMG1 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI105)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M5)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC.CPY(+1),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------DP000410
//*---------------------------------------------------------------------DP000410
//* THE FOLLOWING STEP WILL EXECUTE THE CASHBK PROGRAM TO PRODUCE THE   DP000410
//* DAILY, YTD & MTD WARRANTS FOR MGROUP.                               DP000410
//*---------------------------------------------------------------------DP000410
//MGROUP   EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           DP000410
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           DP000410
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           DP000410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DP000410
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DP000410
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DP000410
//TURNTOTS DD  DSN=P11.PWGD0$02.WWGKD.TURNTOTS(0),DISP=SHR              DP000410
//PROBACCT DD  DSN=P11.PWGD0$06.PROBACCT.MGRP(+1),DISP=SHR,             DP000410
//             LABEL=(,SUL)                                             01RB0652
//DATECURR DD  DSN=OR1.PWGDD$01.QDAT.Y2K(0),DISP=SHR                    03IA4638
//DATEPREV DD  DSN=OR1.PWGDD$01.QDAT.Y2K(-1),DISP=SHR                   03IA4638
//MTDIN    DD  DSN=P12.PWGD0$06.ACCT.MGRP.MTD(0),DISP=SHR               03IA4638
//YTDIN    DD  DSN=P12.PWGD0$06.ACCT.MGRP.YTD(0),DISP=SHR               03IA4638
//MTDOUT   DD  DSN=P12.PWGD0$06.ACCT.MGRP.MTD(+1),                      03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             SPACE=(TRK,(30,30),RLSE),                                03IA4638
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB)                         03IA4638
//YTDOUT  DD   DSN=P12.PWGD0$06.ACCT.MGRP.YTD(+1),                      03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             SPACE=(TRK,(30,30),RLSE),                                03IA4638
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB)                         03IA4638
//CASHBOOK DD  DSN=P10.PWGD0$06.WWGP2.MGRP(+1),                         DP000410
//             DISP=(,CATLG,DELETE),                                    DP000410
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     DP000410
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               DP000410
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//CPRINTFL DD  DUMMY                                                    MR146720
//GLEMFILE DD  DUMMY                                                    DP000410
//GLEMFILV DD  DUMMY                                                    DP000410
//MTDRPT   DD  DSN=P12.PWGD0$06.WWGP2.MGRP.MTD(+1),                     03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     03IA4638
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               03IA4638
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//YTDRPT   DD  DSN=P12.PWGD0$06.WWGP2.MGRP.YTD(+1),                     03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     03IA4638
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               03IA4638
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 DP000410
//SYSTSPRT DD  SYSOUT=*                                                 DP000410
//SYSUDUMP DD  SYSOUT=D                                                 DP000410
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGD0604),DISP=SHR                  03IA5157
//*                                                                     DP000410
//*---------------------------------------------------------------------DP000410
//*---- IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE -----------------------DP000410
//*---------------------------------------------------------------------DP000410
//*ACCTIMG2 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI105)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M5)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC(+2),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC.CPY(+2),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE2 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------AW020385
//* CREATE NON CASH JOURNAL AUDIT REPORT FOR NMGRP                      AW020385
//*---------------------------------------------------------------------AW020385
//NONMGRP1 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           AW020385
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           AW020385
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           AW020385
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AW020385
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AW020385
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AW020385
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                    AW020385
//NONCASHR DD  DSN=P12.PWGD0$06.NCASH.NMGRP(+1),                        AW020385
//             DISP=(,CATLG,DELETE),                                    AW020385
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               MN042552
//NCSHDELM DD  DSN=P12.PWGD0$06.NCASH.NMGRP.COMADELM(+1),               AW020385
//             DISP=(,CATLG,DELETE),                                    AW020385
//*            UNIT=PRINT,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               MN042552
//SYSOUT   DD  SYSOUT=*                                                 AW020385
//SYSTSPRT DD  SYSOUT=*                                                 AW020385
//SYSUDUMP DD  SYSOUT=D                                                 AW020385
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGD0605),DISP=SHR                  AW020385
//*                                                                     AW020385
//*---------------------------------------------------------------------AW020385
//*---- IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE -----------------------AW020385
//*---------------------------------------------------------------------AW020385
//*ACCTIMG3 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI105)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M5)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC(+3),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC.CPY(+3),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE3 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------AW020385
//*---------------------------------------------------------------------AW020385
//* CREATE NON CASH JOURNAL AUDIT REPORT FOR MGRP                       AW020385
//*---------------------------------------------------------------------AW020385
//MGRP1    EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           AW020385
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           AW020385
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           AW020385
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AW020385
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AW020385
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AW020385
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                    AW020385
//NONCASHR DD  DSN=P12.PWGD0$06.NCASH.MGRP(+1),                         AW020385
//             DISP=(,CATLG,DELETE),                                    AW020385
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               MN042552
//NCSHDELM DD  DSN=P12.PWGD0$06.NCASH.MGRP.COMADELM(+1),                AW020385
//             DISP=(,CATLG,DELETE),                                    AW020385
//*            UNIT=PRINT,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               MN042552
//SYSOUT   DD  SYSOUT=*                                                 AW020385
//SYSTSPRT DD  SYSOUT=*                                                 AW020385
//SYSUDUMP DD  SYSOUT=D                                                 AW020385
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGD0606),DISP=SHR                  AW020385
//*                                                                     AW020385
//*---------------------------------------------------------------------AW020385
//*     IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE                        AW020385
//*---------------------------------------------------------------------AW020385
//*ACCTIMG4 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI105)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M5)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC(+4),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC.CPY(+4),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE4 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                     SD025454
//*---------------------------------------------------------------------SD025454
//* CREATE CASH JOURNAL AUDIT REPORT FOR NMGRP                          SD025454
//*---------------------------------------------------------------------SD025454
//NONMGRP2 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           SD025454
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           SD025454
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           SD025454
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SD025454
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD025454
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD025454
//CASHREPT DD  DSN=P12.PWGD0$06.CASH.NMGRP.T,                           SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE),                                SD025454
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               MN042552
//CASHDELM DD  DSN=P12.PWGD0$06.CASH.NMGRP.COMADELM.T,                  SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE),                                SD025454
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               MN042552
//SYSOUT   DD  SYSOUT=*                                                 SD025454
//SYSTSPRT DD  SYSOUT=*                                                 SD025454
//SYSUDUMP DD  SYSOUT=D                                                 SD025454
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGD0607),DISP=SHR                  SD025454
//*                                                                     SD025454
//*---------------------------------------------------------------------SD025454
//*        IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE                     SD025454
//*---------------------------------------------------------------------SD025454
//*ACCTIMG5 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI105)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M5)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC(+5),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC.CPY(+5),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE5 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                     SD025454
//*---------------------------------------------------------------------SD025454
//* CREATE CASH JOURNAL AUDIT REPORT FOR MGRP                           SD025454
//*---------------------------------------------------------------------SD025454
//MGRP2    EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           SD025454
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           SD025454
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           SD025454
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SD025454
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD025454
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD025454
//CASHREPT DD  DSN=P12.PWGD0$06.CASH.MGRP.T,                            SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE),                                SD025454
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               MN042552
//CASHDELM DD  DSN=P12.PWGD0$06.CASH.MGRP.COMADELM.T,                   SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE),                                SD025454
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               MN042552
//SYSOUT   DD  SYSOUT=*                                                 SD025454
//SYSTSPRT DD  SYSOUT=*                                                 SD025454
//SYSUDUMP DD  SYSOUT=D                                                 SD025454
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGD0608),DISP=SHR                  SD025454
//*                                                                     SD025454
//*---------------------------------------------------------------------SD025454
//*     IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE                        SD025454
//*---------------------------------------------------------------------SD025454
//*ACCTIMG6 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI105)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M5)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC(+6),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC.CPY(+6),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE6 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                     SD025454
//*---------------------------------------------------------------------SD025454
//* THIS STEP CONVERTS NONCASH REPORT AND COMMA DELIMITED FILE INTO     SD025454
//* CASH REPORT AND COMMA DELIMITED FILE FOR RESPECTIVE CASH ACCOUNTS.  SD025454
//*---------------------------------------------------------------------SD025454
//NCSH2CSH EXEC PGM=PWNCHCNV,REGION=4096K                               SD025454
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD025454
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD025454
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SD025454
//NMGRPNCR DD  DSN=P12.PWGD0$06.NCASH.NMGRP(+1),                        SD025454
//             DISP=SHR                                                 SD025454
//NMGRPNCD DD  DSN=P12.PWGD0$06.NCASH.NMGRP.COMADELM(+1),               SD025454
//             DISP=SHR                                                 SD025454
//MGRPNCR  DD  DSN=P12.PWGD0$06.NCASH.MGRP(+1),                         SD025454
//             DISP=SHR                                                 SD025454
//MGRPNCD  DD  DSN=P12.PWGD0$06.NCASH.MGRP.COMADELM(+1),                SD025454
//             DISP=SHR                                                 SD025454
//*                                                                     SD025454
//NMGRPCR  DD  DSN=P12.PWGD0$06.CONV.CSNMGRP.T,                         SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE),                                SD025454
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               MN042552
//NMGRPCD  DD  DSN=P12.PWGD0$06.CONV.CSNMGRP.COMADELM.T,                SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE),                                SD025454
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               MN042552
//MGRPCR   DD  DSN=P12.PWGD0$06.CONV.CSMGRP.T,                          SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE),                                SD025454
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               MN042552
//MGRPCD   DD  DSN=P12.PWGD0$06.CONV.CSMGRP.COMADELM.T,                 SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE),                                SD025454
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               MN042552
//SYSUDUMP DD  SYSOUT=*                                                 SD025454
//SYSOUT   DD  SYSOUT=*                                                 SD025454
//*                                                                     SD025454
//**********************************************************************SD025454
//*SCUPNMR  EXEC PGM=SCUP,PARM='SELECT',REGION=4096K                    RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$06.CASH.NMGRP.T,DISP=SHR                  RAINCODE
//*         DD  DSN=P12.PWGD0$06.CONV.CSNMGRP.T,DISP=SHR                RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$06.CONV.CSHNMGRP.T,                       RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUPNMR  EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$06.CASH.NMGRP.T,DISP=SHR                   RAINCODE
//         DD  DSN=P12.PWGD0$06.CONV.CSNMGRP.T,DISP=SHR                 RAINCODE
//SORTOUT   DD  DSN=P12.PWGD0$06.CONV.CSHNMGRP.T,                       RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD  *                                                           RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------SD025454
//* THIS STEP SORT NON-MGROUP REPORT ON BASIS OF POLICY NUMBER.         SD025454
//*---------------------------------------------------------------------SD025454
//SRTREP1  EXEC PGM=SORT,REGION=4096K                                   SD025454
//SYSOUT   DD  SYSOUT=*                                                 SD025454
//SORTIN   DD  DSN=P12.PWGD0$06.CONV.CSHNMGRP.T,                        SD025454
//             DISP=SHR                                                 SD025454
//SORTOUT  DD  DSN=P12.PWGD0$06.SORT.CSHNMGRP.T,                        SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE)                                 SD025454
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGDSRTR),DISP=SHR                  SD025454
//*                                                                     SD025454
//**********************************************************************SD025454
//*SCUPMR   EXEC PGM=SCUP,PARM='SELECT',REGION=4096K                    RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$06.CASH.MGRP.T,DISP=SHR                   RAINCODE
//*         DD  DSN=P12.PWGD0$06.CONV.CSMGRP.T,DISP=SHR                 RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$06.CONV.CSHMGRP.T,                        RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUPMR   EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$06.CASH.MGRP.T,DISP=SHR                    RAINCODE
//         DD  DSN=P12.PWGD0$06.CONV.CSMGRP.T,DISP=SHR                  RAINCODE
//SORTOUT   DD  DSN=P12.PWGD0$06.CONV.CSHMGRP.T,                        RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD  *                                                           RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------SD025454
//* THIS STEP SORT MGROUP REPORT ON BASIS OF POLICY NUMBER.             SD025454
//*---------------------------------------------------------------------SD025454
//SRTREP2  EXEC PGM=SORT,REGION=4096K                                   SD025454
//SYSOUT   DD  SYSOUT=*                                                 SD025454
//SORTIN   DD  DSN=P12.PWGD0$06.CONV.CSHMGRP.T,                         SD025454
//             DISP=SHR                                                 SD025454
//SORTOUT  DD  DSN=P12.PWGD0$06.SORT.CSHMGRP.T,                         SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE)                                 SD025454
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGDSRTR),DISP=SHR                  SD025454
//*                                                                     SD025454
//*---------------------------------------------------------------------SD025454
//* THIS PROGRAM ADD HEADER AND FOOTER TO CASH NON-MGROUP AND MGROUP    SD025454
//* REPORTS.                                                            SD025454
//*---------------------------------------------------------------------SD025454
//PWGWHEDR EXEC PGM=PWGWHEDR,REGION=4096K                               SD025454
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SD025454
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SD025454
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SD025454
//NMREPT   DD  DSN=P12.PWGD0$06.SORT.CSHNMGRP.T,                        SD025454
//             DISP=SHR                                                 SD025454
//MREPT    DD  DSN=P12.PWGD0$06.SORT.CSHMGRP.T,                         SD025454
//             DISP=SHR                                                 SD025454
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                    SD025454
//NMREPORT DD  DSN=P12.PWGD0$06.CASH.NMGRP(+1),                         SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//*            UNIT=PRINT,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               MN042552
//MREPORT  DD  DSN=P12.PWGD0$06.CASH.MGRP(+1),                          SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//*            UNIT=PRINT,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               MN042552
//SYSOUT   DD  SYSOUT=*                                                 SD025454
//SYSUDUMP DD  SYSOUT=D                                                 SD025454
//*                                                                     SD025454
//**********************************************************************SD025454
//*SCUPNMC  EXEC PGM=SCUP,PARM='SELECT',REGION=4096K                    RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$06.CASH.NMGRP.COMADELM.T,DISP=SHR         RAINCODE
//*         DD  DSN=P12.PWGD0$06.CONV.CSNMGRP.COMADELM.T,DISP=SHR       RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$06.CSHNMGRP.COMADELM.T,                   RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUPNMC  EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$06.CASH.NMGRP.COMADELM.T,DISP=SHR          RAINCODE
//         DD  DSN=P12.PWGD0$06.CONV.CSNMGRP.COMADELM.T,DISP=SHR        RAINCODE
//SORTOUT   DD  DSN=P12.PWGD0$06.CSHNMGRP.COMADELM.T,                   RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------SD025454
//* THIS STEP SORT NON-MGROUP COMMA DELIMITED FILE ON BASIS OF          SD025454
//* POLICY NUMBER.                                                      SD025454
//*---------------------------------------------------------------------SD025454
//SRTCMD1  EXEC PGM=SORT,REGION=4096K                                   SD025454
//SYSOUT   DD  SYSOUT=*                                                 SD025454
//SORTIN   DD  DSN=P12.PWGD0$06.CSHNMGRP.COMADELM.T,                    SD025454
//             DISP=SHR                                                 SD025454
//SORTOUT  DD  DSN=P12.PWGD0$06.CASH.NMGRP.COMADELM(+1),                SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE)                                 SD025454
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGDSRTC),DISP=SHR                  SD025454
//*                                                                     SD025454
//**********************************************************************SD025454
//*SCUPMC   EXEC PGM=SCUP,PARM='SELECT',REGION=4096K                    RAINCODE
//*SYSUT1   DD  DSN=P12.PWGD0$06.CASH.MGRP.COMADELM.T,DISP=SHR          RAINCODE
//*         DD  DSN=P12.PWGD0$06.CONV.CSMGRP.COMADELM.T,DISP=SHR        RAINCODE
//*SYSUT2   DD  DSN=P12.PWGD0$06.CSHMGRP.COMADELM.T,                    RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//SCUPMC   EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGD0$06.CASH.MGRP.COMADELM.T,DISP=SHR           RAINCODE
//         DD  DSN=P12.PWGD0$06.CONV.CSMGRP.COMADELM.T,DISP=SHR         RAINCODE
//SORTOUT   DD  DSN=P12.PWGD0$06.CSHMGRP.COMADELM.T,                    RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------SD025454
//* THIS STEP SORT MGROUP COMMA DELIMITED FILE ON BASIS OF POLICY NO.   SD025454
//*---------------------------------------------------------------------SD025454
//SRTCMD2  EXEC PGM=SORT,REGION=4096K                                   SD025454
//SYSOUT   DD  SYSOUT=*                                                 SD025454
//SORTIN   DD  DSN=P12.PWGD0$06.CSHMGRP.COMADELM.T,                     SD025454
//             DISP=SHR                                                 SD025454
//SORTOUT  DD  DSN=P12.PWGD0$06.CASH.MGRP.COMADELM(+1),                 SD025454
//             DISP=(,CATLG,DELETE),                                    SD025454
//             SPACE=(CYL,(30,30),RLSE)                                 SD025454
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGDSRTC),DISP=SHR                  SD025454
//*                                                                     SD025454
//*---------------------------------------------------------------------SD025454
//* LOAD COMM_ACCOUNT TABLE FROM P12.PWGD0$01.COMM.NOPAY64              03IA4638
//* TO PRODUCE THE WARRANTS FOR BCS.                                    03IA4638
//*---------------------------------------------------------------------03IA4638
//*                                                                     03IA4638
//LOAD1 EXEC DB2JPLOA,SIZE=4096K,SYSTEM='DB21',                         03IA4638
//          UID='BCSLOAD',                                              03IA4638
//          SYSREC='P12.PWGD0$01.COMM.NOPAY64(0)',                      03IA4638
//          SYSERR='P12.PWGD0$06.BCS.SYSERR.T',                         03IA4638
//          SYSMAP='P12.PWGD0$06.BCS.SYSMAP.T',                         03IA4638
//          SYSDISC='P12.PWGD0$06.BCS.SYSDISC.T',                       03IA4638
//          SYSUT1='P12.PWGD0$06.BCS.SYSUT1.T',                         03IA4638
//          SORTOUT='P12.PWGD0$06.BCS.SORTOUT.T'                        03IA4638
//DSNUPROC.SYSIN DD  DSN=SYS2.COMM.CTCLIB(ACCTPNCH),DISP=SHR            03IA4638
//*                                                                     03IA4638
//*-----------------------------------------------------------------    03IA4638
//*---- IMAGECOPY OF THE COMM_ACCOUNT TABLE                             03IA4638
//*-----------------------------------------------------------------    03IA4638
//*ACCTIMG7 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI103)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M3)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP101.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP101.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE7 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT'                      RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     03IA4638
//*-----------------------------------------------------------------    03IA4638
//* THE FOLLOWING STEP WILL EXECUTE THE CASHBOOK PROGRAM TO PRODUCE     03IA4638
//* DAILY,MTD & YTD WARRANTS FOR BCS.                                   03IA4638
//*---------------------------------------------------------------------03IA4638
//STEPBCS  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60           03IA4638
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                           03IA4638
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                           03IA4638
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         03IA4638
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03IA4638
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03IA4638
//TURNTOTS DD  DUMMY                                                    03IA4638
//PROBACCT DD  DSN=P11.PWGD0$06.PROBACCT.NMGRP(+1),DISP=SHR,            03IA4638
//             LABEL=(,SUL)                                             03IA4638
//DATECURR DD  DSN=OR1.PWGDD$01.QDAT.Y2K(0),DISP=SHR                    03IA4638
//DATEPREV DD  DSN=OR1.PWGDD$01.QDAT.Y2K(-1),DISP=SHR                   03IA4638
//MTDIN    DD  DSN=P12.PWGD0$06.ACCT.BCS.MTD(0),DISP=SHR                03IA4638
//YTDIN    DD  DSN=P12.PWGD0$06.ACCT.BCS.YTD(0),DISP=SHR                03IA4638
//MTDOUT   DD  DSN=P12.PWGD0$06.ACCT.BCS.MTD(+1),                       03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             SPACE=(TRK,(30,30),RLSE),                                03IA4638
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB)                         03IA4638
//YTDOUT   DD  DSN=P12.PWGD0$06.ACCT.BCS.YTD(+1),                       03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             SPACE=(TRK,(30,30),RLSE),                                03IA4638
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB)                         03IA4638
//CASHBOOK DD  DSN=P12.PWGD0$06.WWGP2.BCS(+1),                          03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               03IA4638
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//CPRINTFL DD  DUMMY                                                    MR146720
//GLEMFILE DD  DUMMY                                                    DP000410
//GLEMFILV DD  DUMMY                                                    DP000410
//MTDRPT   DD  DSN=P12.PWGD0$06.WWGP2.BCS.MTD(+1),                      03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               03IA4638
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//YTDRPT   DD  DSN=P12.PWGD0$06.WWGP2.BCS.YTD(+1),                      03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FB)               03IA4638
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 03IA4638
//SYSTSPRT DD  SYSOUT=*                                                 03IA4638
//SYSUDUMP DD  SYSOUT=D                                                 03IA4638
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGD0602),DISP=SHR                  03IA5157
//*                                                                     03IA4638
//*---------------------------------------------------------------------03IA4638
//*---- IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE -----------------------03IA4638
//*---------------------------------------------------------------------03IA4638
//*ACCTIMG8 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=ACCTIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI105)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M5)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC(+7),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(6000,1500),RLSE),DCB=(MODELDCB)   RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP102.FIC.CPY(+7),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//BKUPSTE8 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                     03IA4638
//*                                                                     03IA4638
//*---------------------------------------------------------------------03IA4638
//*---- TO CREATE DATE FILE WHICH WILL BE USED IN FTP PROC PWGD0700.    03IA4638
//*---------------------------------------------------------------------03IA4638
//STEP1    EXEC PGM=PNOWUDAT,REGION=1024K                               03IA4638
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           03IA4638
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           03IA4638
//INPUT    DD  DSN=OR1.PWGDD$01.QDAT.Y2K(0),DISP=SHR                    03IA4638
//OUTPUT   DD  DSN=P12.PWGD0$06.CURRDATE(+1),                           03IA4638
//             DISP=(,CATLG,DELETE),                                    03IA4638
//             SPACE=(TRK,(5,10),RLSE)                                  03IA4638
//SYSOUT   DD  SYSOUT=*                                                 03IA4638
//SYSUDUMP DD  SYSOUT=*                                                 03IA4638
//*                                                                     03IA4638
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*********************************************************************         
//*                                                                     P#454138
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGDIP06',              
//         PFIX1='VDEB2.PWGW0$06',RUN='PWGDCD06',SYSOUT='*',                    
//         PFIX2='DE0.PWGD0$06'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGD0$06),FREE=CLOSE                           
//*                                                                             
//**********************************************************************        
//* RIS1L495(WGP2MGRP)  MGRP DAILY CASHBOOK WARRWNT                    *        
//*                                                                    *        
//* RIS1L496(WGP2NONM)  NON-MGRP DAILY CASHBOOK WARRWNT                *        
//*                                                                    *01OF0762
//* RIS1L584(WWGA.NP28) NO PAY 28 REPORT                               *01OF0762
//**********************************************************************        
//INFOPAC.RIS1L495 DD  DSN=P10.PWGD0$06.WWGP2.MGRP(+1),DISP=SHR,                
//       DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L496 DD  DSN=P10.PWGD0$06.WWGP2.NMGRP(+1),DISP=SHR,               
//       DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L584 DD  DSN=P11.PWGD0$01.WWGA.NP28(0),DISP=SHR,          01OF0762
//       DCB=RECFM=FBA                                                  01OF0762
//INFOPAC.RIS1L937 DD  DSN=P12.PWGD0$06.NCASH.NMGRP(+1),DISP=SHR,       AW020385
//       DCB=RECFM=FBA                                                  AW020385
//INFOPAC.RIS1L938 DD  DSN=P12.PWGD0$06.NCASH.MGRP(+1),DISP=SHR,        AW020385
//       DCB=RECFM=FBA                                                  AW020385
//INFOPAC.RIS1L976 DD  DSN=P12.PWGD0$06.CASH.NMGRP(+1),DISP=SHR,        SD025454
//       DCB=RECFM=FBA                                                  SD025454
//INFOPAC.RIS1L977 DD  DSN=P12.PWGD0$06.CASH.MGRP(+1),DISP=SHR,         SD025454
//       DCB=RECFM=FBA                                                  SD025454
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGD0$06.WWGP2.MGRP(+1),                             P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGD0$06.WWGP2.NMGRP(+1),                            P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGD0$06.NCASH.NMGRP(+1),                            P#454138
//       INFRM=FRM3                                                     P#454138
//*                                                                     P#454138
//CAVW04  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGD0$06.NCASH.MGRP(+1),                             P#454138
//       INFRM=FRM4                                                     P#454138
//*                                                                     P#454138
//CAVW05  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGD0$06.CASH.NMGRP(+1),                             P#454138
//       INFRM=FRM5                                                     P#454138
//*                                                                     P#454138
//CAVW06  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGD0$06.CASH.MGRP(+1),                              P#454138
//       INFRM=FRM6                                                     P#454138
//*                                                                     P#454138
//CAVW07  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGD0$01.WWGA.NP28(0),                               P#454138
//       INFRM=FRM7                                                     P#454138
//*                                                                     P#454138
