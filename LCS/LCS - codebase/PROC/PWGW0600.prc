//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGW0600, ON SYS2.PNO2.PROCLIB                             *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGW0$06                                          *        
//*                                                                    *        
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *        
//*                                                                    *        
//*  PROJECT LEADER:  ROSS VROOM                                       *        
//*                                                                    *        
//*  FUNCTION:  CREATE DISPERSEMENT REGISTER / CASHBOOK WARRANT        *        
//*                                                                    *        
//**********************************************************************        
//*---------------------------------------------------------------------        
//*                                                                             
//*       EFF/REV    PR.      CHGD                                              
//*        DATE      NO.      BY               REASON                           
//*      --------  --------  -----------    --------------                      
//*   01/24/25      012025  COGNIZANT-   CONVERSION CHANGES FOR LCS     TA012425
//*                         ARSHAD T                                    TA012425
//*                         (TAMBOAR)                                   TA012425
//*   08/11/23    RAINCODE   INFOSYS    AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*   06/19/23     CO-1124   RAVEENDRA   REMOVE EMAIL STEPS-EMAIL1,             
//*                          (KUMMIRA)   EMAIL2,EMAIL3,EMAIL4                   
//*                          COGNIZANT                                          
//*   11/12/18     P#340710  SARKSAB     MFT CHANGES                            
//*   07/29/13      146720   MOHANA ROY  CREATION OF COMMA                      
//*                                      DELIMITED FILE FOR                     
//*                                      P10.PWGW0$06.WWGP2.MGRP                
//*   10/08/13      102129   MOHANA ROY  MGROUP AUTOMATION PROD FIX             
//*   07/03/12      80705    RAJIB AHMED MGROUP FEED AUTOMATION PROJECT         
//*   12/14/09      50545    ANANT T     SUBSID LCS-LFS CHANGES.                
//*   11/03/08      42552    MUDIT N     CHANGES TO REPORT FORMATS AND          
//*                                      LENGTH TO ADD COMPANY CODES.           
//*   07/23/07     25454     SHRISHANT   ADD NEW STEPS FOR GENERATION           
//*                                      OF NEW CASH JOURNAL AUDIT              
//*                                      REPORT FOR MGRP,NON-MGRP.              
//*   08/18/06     20385     AWB         ADD NEW STEPS FOR GENERATION           
//*                                      OF NEW NON CASH JOURNAL AUDIT          
//*                                      REPORT FOR MGRP,NMGRP                  
//*   09/28/05     CQ0534    HARSH. S    REMOVED IVA PROCESSING                 
//*   09/23/05     CQ6513    M JHA       CREATE EMPTY GENERATION OF             
//*                                      VCO8G FILE OF PVUL.                    
//*   FEB 2005     W65201    CBH         AUTOMATE GLEMIS FEEDS                  
//*   08/18/03     034638    I. ANEDATH  ADD DUMMY DD STATEMENTS FOR            
//*                                      THE DATE, MTD & YTD FILES AND          
//*                                      WARRANTS IN THE NON-MGRP AND           
//*                                      MGRP PROCESSING.                       
//*   04/04/03     030305    DEEPU       AGENT STATEMENT & DISB REGISTER        
//*                                      BALANCING PROJECT                      
//*   01/28/02     010720    R BABU      ERA REDESIGN                           
//*   06/11/01     010635    JAYA N      FIX WARRANT DATE & PAGING              
//*   01/27/01     RPRC1539  R LUNDIN    MODIFY COND CODES ON STEPS             
//*                                      SCUP001 THRU PWGW0680 TO               
//*                                      ALLOW FOR ACCEPTABLE RC=4              
//*                                      IN NORMAL DB2 PROCESSING               
//*   01/22/01     DP000410  DEEPU        DEMU 10100 SPLIT PROJECT :            
//*                                       ADDED NEW ACCOUNTING PROGRAM          
//*                                       CASHBK.                               
//*                                      (ALSO, ADDED NEW FILE PROBACCT         
//*                                       TO THE EXISTING STEPS PWGW0610        
//*                                       AND PWGW0611.)                        
//*   10/09/99     RPRC1128  R LUNDIN    CHANGE /* TO //* TO PREVENT            
//*                                      JCL ERROR HANGS                        
//*   09/28/99     PR 990736 DEEPU       CHANGE THE EFT FILE NAME FROM          
//*                                      P10. TO P11. , SO AS TO MAKE           
//*                                      IT A SECURE DATASET.                   
//*   09/24/99     PR 990736 DEEPU       1) CREATE SEPARATE WARRANTS            
//*                                         FOR MGROUP AND NON-MGROUP           
//*                                         AGENCIES.                           
//*                                         (SCAN FOR !!MGRP!!)                 
//*                                       2) CHANGE JESSCUP STEPS TO            
//*                                          INFOPAC                            
//*   07/26/96     PR 930069 M. FELIZARDO   FIX STEP NAMES                      
//*   07/19/96     PR 930069 M. FELIZARDO   INCLUDE MGROUP PAYOR OUTPUT         
//*                                         TO JESSCUP.                         
//*   11/04/93  PR 148   M. FELIZARDO   REMOVE RCGEN STEP PWGW0650              
//*                                     DISKMGMT CHANGED TO IDCAMS AND          
//*                                     THIS STEP IS NOT REQUIRED.              
//*   10/28/93  PR 148   A. ROISMAN     IMPROVE EFFICIENCY OF PROC              
//*   12/09/92  PR 169   M. FELIZARDO   FIX COND CODES ON RCGEN STEPS           
//*   12/07/92  PR 169   M. FELIZARDO   REMOVE REFERENCES TO CHECK              
//*                                     WRITER AND INSERT FILE TO               
//*                                     BE DOWNLOADED TO PC AND BACKED          
//*                                     UP FOR 2 GENERATIONS.                   
//*   12/30/91  PR 094   M. FELIZARDO   INCREASE LRECT OF WWGP1 TO 150          
//*   04/04/91  PR 025   M. FELIZARDO   INCREASE # COPIES (WWGP1,WWGP2)         
//*                                     AT THE SAME TIME DO BLKSIZE             
//*                                     CHANGES AND ANY NECESSARY               
//*                                     REGION SIZE CHANGE.                     
//*         07/89   PR 87    R. OPHIR      HANCORE FILES WERE ADDED ON          
//*                                        STEP PWGW0610; A NEW STEP            
//*                                        PWGW0680 ADDED                       
//*                                                                    *        
//*       04/05/89           S.BRASSARD                                 
//**********************************************************************        
//*---------------------------------------------------------------------        
//*  CREATE WEEKLY COMMISSION DISBURSMENT REGISTER AND CASHBOOK WARANT          
//*---------------------------------------------------------------------        
//* !!MGRP!!-SEPARATION  - CHANGED THE CTC PWGW0601 TO INCLUDE                  
//*                        NEW FILES                                            
//**********************************************************************        
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION                   
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *          
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *          
//********************************************************************          
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *          
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *          
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *          
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *          
//**********************************************************************        
//PWGW0601 EXEC PGM=IDCAMS,REGION=256K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0601),DISP=SHR                          
//*                                                                             
//**********************************************************************        
//* SCUP DISBURSEMENT REGISTER (NON-MGROUP) CREATED IN PWGW0200. THIS  *        
//* IS DONE HERE SO THAT THE DISB REGITER OF MGROUP AND NON-MGROUP WILL*        
//* BE PRODUCED OUT OF THIS SAME PROC.                                 *        
//**********************************************************************        
//*SCUPREG  EXEC PGM=SCUP,PARM='SELECT',REGION=320K                     RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$02.WWGPX.NMGRP(0),DISP=SHR                RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$06.WWGPX.NMGRP(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPREG  EXEC PGM=SORT,REGION=320K                                    RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$02.WWGPX.NMGRP(0),DISP=SHR                 RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$06.WWGPX.NMGRP(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FB)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//**********************************************************************        
//* SCUP EFT  (NON-MGROUP) CREATED IN PWGW0200. THIS IS DONE HERE SO   *        
//* THAT THE EFT OF MGROUP AND NON-MGROUP WILL BE PRODUCED OUT OF THIS *        
//* SAME PROC.                                                         *        
//**********************************************************************        
//*SCUPEFT  EXEC PGM=SCUP,PARM='SELECT',REGION=320K                     RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$02.WEFT.NMGRP(0),DISP=SHR                 RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$06.WEFT.NMGRP,                            RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPEFT  EXEC PGM=SORT,REGION=320K                                    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$02.WEFT.NMGRP(0),DISP=SHR                  RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$06.WEFT.NMGRP,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//**********************************************************************        
//*!!MGRP!!-SEPARATION----NEW-STEPS--------------START--------------            
//*THE FOLLOWING SCUP STEPS SEPARATES THE AGENCY FILE INTO MGROUP               
//*AND NON-MGROUP                                                               
//*                                                                             
//*SCUP1   EXEC PGM=SCUP,REGION=1024K,COND=EVEN                         RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$02.WWGN(0),                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WWGN.MGRP.T,                           RAINCODE
//*             SPACE=(TRK,(10,5),RLSE),LABEL=(,SUL),                   RAINCODE
//*             DCB=(MODELDCB),DISP=(,CATLG)                            RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0604),DISP=SHR                 RAINCODE
//* SELECT  VALUE=(E,'7',11,1),(G,'7',11,1),(E,'55{',11,3)              RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUP1   EXEC PGM=SORT,REGION=1024K,COND=EVEN                          RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$02.WWGN(0),                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.WWGN.MGRP.T,                            RAINCODE
//             SPACE=(TRK,(10,5),RLSE),LABEL=(,SUL),                    RAINCODE
//             DCB=(MODELDCB),DISP=(,CATLG)                             RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0604),DISP=SHR                  RAINCODE
//* SELECT  VALUE=(E,'7',11,1),(G,'7',11,1),(E,'55{',11,3)              RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*SCUP2   EXEC PGM=SCUP,REGION=1024K,COND=EVEN                         RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$02.WWGN(0),                               RAINCODE
//*             DISP=SHR,LABEL=(,SUL)                                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$02.WWGN.NMGRP.T,                          RAINCODE
//*             SPACE=(TRK,(10,5),RLSE),LABEL=(,SUL),                   RAINCODE
//*             DCB=(MODELDCB),DISP=(,CATLG)                            RAINCODE
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0605),DISP=SHR                 RAINCODE
//*  PURGE  VALUE=(E,'7',11,1),(G,'7',11,1),(E,'55{',11,3)              RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*!!MGRP!!-SEPARATION----NEW-STEPS--------------END----------------    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUP2   EXEC PGM=SORT,REGION=1024K,COND=EVEN                          RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$02.WWGN(0),                                RAINCODE
//             DISP=SHR,LABEL=(,SUL)                                    RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$02.WWGN.NMGRP.T,                           RAINCODE
//             SPACE=(TRK,(10,5),RLSE),LABEL=(,SUL),                    RAINCODE
//             DCB=(MODELDCB),DISP=(,CATLG)                             RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0605),DISP=SHR                  RAINCODE
//*  PURGE  VALUE=(E,'7',11,1),(G,'7',11,1),(E,'55{',11,3)              RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//*!!MGRP!!-SEPARATION----NEW-STEPS--------------END----------------            
//*---------------------------------------------------------------------        
//*  CREATE WEEKLY COMMISSION DISBURSMENT REGISTER AND CASHBOOK WARANT          
//*  FOR NON-MGROUP AGENCIES.  !!MGRP!!-SEPARATION                              
//*---------------------------------------------------------------------        
//PWGW0610 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//*    FOR DISPERSEMENT EDIT                                                    
//*AGENCY   DD  DSN=P11.PWGW0$02.WWGN(0),        !!MGRP!!-SEPARATION            
//AGENCY   DD  DSN=P11.PWGW0$02.WWGN.NMGRP.T,                                   
//             DISP=SHR,LABEL=(,SUL)                                            
//*                                                                             
//*ACHOUT   DD  DSN=P11.PWGW0$06.WEFT,           !!MGRP!!-SEPARATION            
//ACHOUT   DD  DSN=P12.PWGW0$06.WEFT.NMGRP.OLD(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)                       
//*                                                                             
//*DISPMENT DD  DSN=P10.PWGW0$06.WWGPX(+1),      !!MGRP!!-SEPARATION            
//DISPMENT DD  DSN=P12.PWGW0$06.WWGPX.NMGRP.OLD(+1),                            
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                       
//MGRPSDR  DD  DUMMY                                                            
//*                                                                             
//*    CASHBOOK WARRANT                                                         
//*                                        !!MGRP!!-SEPARATION                  
//*CASHBOOK DD  DSN=P10.PWGW0$06.WWGP2(+1),DISP=(,CATLG,DELETE),                
//*CASHBOOK DD  DSN=P10.PWGW0$06.WWGP2.NMGRP(+1),DISP=(,CATLG,DELETE),          
//* THE  CASHBOOK FROM THE OLD PROCESS IS RENAMED AS ".OLD"                     
//CASHBOOK DD  DSN=P10.PWGW0$06.WWGP2.NMGRP.OLD(+1),                            
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)                       
//PROBACCT DD  DSN=P11.PWGW0$06.PROBACCT.NMGRP(+1),                             
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                               
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=70,RECFM=FB)                        
//*                                                                             
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//ABNLDUMP DD  DUMMY                                                            
//*                                                                             
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0608),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//*  CREATE WEEKLY COMMISSION DISBURSMENT REGISTER AND CASHBOOK WARANT          
//*  FOR MGROUP AGENCIES. !!MGRP!!-SEPARATION - NEW STEP PWGW0611               
//*---------------------------------------------------------------------        
//PWGW0611 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//*    FOR DISPERSEMENT EDIT                                                    
//*AGENCY   DD  DSN=P11.PWGW0$02.WWGN(0),         !!MGRP!!-SEPARATION           
//AGENCY   DD  DSN=P11.PWGW0$02.WWGN.MGRP.T,                                    
//             DISP=SHR,LABEL=(,SUL)                                            
//*                                                                             
//*ACHOUT   DD  DSN=P11.PWGW0$06.WEFT,            !!MGRP!!-SEPARATION           
//ACHOUT   DD  DSN=P11.PWGW0$06.WEFT.MGRP,                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=110,RECFM=FB)                       
//*                                                                             
//*DISPMENT DD  DSN=P10.PWGW0$06.WWGPX(+1),       !!MGRP!!-SEPARATION           
//DISPMENT DD  DSN=P10.PWGW0$06.WWGPX.MGRP(+1),                                 
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)                       
//*SEMI COLON DELIMITED FILE                    !!MGRP!!-SEPARATION-SDL         
//MGRPSDR  DD  DSN=P12.PWGW0$06.WWGPX.COMMADEL(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=413,RECFM=FB)                       
//*    CASHBOOK WARRANT                                                         
//*                                     !!MGRP!!-SEPARATION                     
//*CASHBOOK DD  DSN=P10.PWGW0$06.WWGP2(+1),DISP=(,CATLG,DELETE),                
//*CASHBOOK DD  DSN=P10.PWGW0$06.WWGP2.MGRP(+1),DISP=(,CATLG,DELETE),           
//* THE  CASHBOOK FROM THE OLD PROCESS IS RENAMED AS ".OLD"                     
//CASHBOOK DD  DSN=P10.PWGW0$06.WWGP2.MGRP.OLD(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)                       
//PROBACCT DD  DSN=P11.PWGW0$06.PROBACCT.MGRP(+1),                              
//             DISP=(,CATLG,DELETE),LABEL=(,SUL),                               
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=70,RECFM=FB)                        
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//ABNLDUMP DD  DUMMY                                                            
//*                                                                             
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0608),DISP=SHR                          
//*   
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE  P12.PWGW0$06.WWGPX.COMMADEL
//*---------------------------------------------------------------------  
//EMTCHK01 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=P12.PWGW0$06.WWGPX.COMMADEL(+1),DISP=SHR             RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK01),EVEN),PARM='U999'                 
//*    
//*---------------------------------------------------------------------        
//* THE FOLLOWING STEP WILL EXECUTE THE CASHBK PROGRAM TO PRODUCE THE           
//* CASHBOOK WARRANT FOR NON-MGROUP.                                            
//*-NOTE :                                                                      
//*- THE TURNTOTS FILE CONTAINS THE TURNAROUND TOTALS, CALCULATED BY THE        
//*-                   PWGW0200 PROC.                                           
//*- THE PROBACCT FILE CONTAINS THE SALVAGE TOTALS (CALCULATED BY THE           
//*-                   OLD ACCOUNTING PROCESS. THE SALVAGE ACCTS HAS A          
//*-                   BUG IN THE EXISTING PRODUCTION. THIS APPROACH WAS        
//*-                   TAKEN TO MAKE SURE THAT THE "CASH" MATCHES WITH          
//*-                   THE DISBURSEMENT REG, AND AGENT STATEMENTS.              
//*---------------------------------------------------------------------        
//NONMGRP  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//TURNTOTS DD  DSN=P11.PWGW0$02.WWGKD.TURNTOTS(0),DISP=SHR                      
//PROBACCT DD  DSN=P11.PWGW0$06.PROBACCT.NMGRP(+1),DISP=SHR,                    
//             LABEL=(,SUL)                                                     
//DATECURR DD  DUMMY                                                            
//DATEPREV DD  DUMMY                                                            
//MTDIN    DD  DUMMY                                                            
//YTDIN    DD  DUMMY                                                            
//MTDOUT   DD  DUMMY                                                            
//YTDOUT   DD  DUMMY                                                            
//CASHBOOK DD  DSN=P10.PWGW0$06.WWGP2.NMGRP(+1),                                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)                       
//GLEMFILE DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILE(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(20,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=172,DSORG=PS)                                
//GLEMFILV DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILV(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(20,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=172,DSORG=PS)                                
//CPRINTFL DD  DUMMY                                                            
//MTDRPT   DD  DUMMY                                                            
//YTDRPT   DD  DUMMY                                                            
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0606),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//*---- IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE -----------------------        
//*---------------------------------------------------------------------        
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
//*---------------------------------------------------------------------RAINCODE
//*CPYGLEM1 EXEC PGM=SCUP,PARM=SELECT,REGION=1024K                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILE(+1),DISP=SHR            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILE.BKUP(+1),               RAINCODE
//*             DCB=RECFM=FB,SPACE=(TRK,(10,5),RLSE),                   RAINCODE
//*             DISP=(,CATLG,DELETE)                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//CPYGLEM1 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILE(+1),DISP=SHR             RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILE.BKUP(+1),                RAINCODE
//             DCB=RECFM=FB,SPACE=(TRK,(10,5),RLSE),                    RAINCODE
//             DISP=(,CATLG,DELETE)                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*CPYGLMV1 EXEC PGM=SCUP,PARM=SELECT,REGION=1024K                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILV(+1),DISP=SHR            RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILV.BKUP(+1),               RAINCODE
//*             DCB=RECFM=FB,SPACE=(TRK,(10,5),RLSE),                   RAINCODE
//*             DISP=(,CATLG,DELETE)                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//CPYGLMV1 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILV(+1),DISP=SHR             RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILV.BKUP(+1),                RAINCODE
//             DCB=RECFM=FB,SPACE=(TRK,(10,5),RLSE),                    RAINCODE
//             DISP=(,CATLG,DELETE)                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//****************************************************************              
//*        GLEMIS - EMAIL SUMMARY REPORT                                        
//****************************************************************              
//*MTCHK1  EXEC PGM=JHMTCHEK                                            RAINCODE
//*SYSUT1  DD DSN=P12.PWGW0$06.NMGRP.GLEMFILE(+1),DISP=SHR              RAINCODE
//MTCHK1   EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1  DD DSN=P12.PWGW0$06.NMGRP.GLEMFILE(+1),DISP=SHR               RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//****************************************************************              
//  IF (MTCHK1.RC  =  0) THEN                                                   
//*                                                                             
//PNOWHSRT EXEC PGM=PNOWHSRT,REGION=2560K                                       
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//GLEMFILE DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILE(+1),                             
//             DISP=SHR                                                         
//GLEMMSG  DD  DSN=P12.PWGW0$06.NMGRP.GLEMMSG(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(4,1),RLSE),                                          
//             DCB=(RECFM=FB,LRECL=080,DSORG=PS)                                
//GLEMHASH DD  DSN=P12.PWGW0$06.NMGRP.GLEMHASH(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(20,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=080,DSORG=PS)                                
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//ABNLDUMP DD  DUMMY                                                            
//*                                                                             
//*EMAIL1  EXEC PGM=IKJEFT1B                                            RAINCODE
//*SYSIN    DD  DUMMY                                                   RAINCODE
//**YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                            RAINCODE
//*SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSTSPRT DD  SYSOUT=*                                                RAINCODE
//*SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(XMITNMGL),DISP=SHR                 RAINCODE
//*CONTENT  DD  DSN=P12.PWGW0$06.NMGRP.GLEMMSG(+1),DISP=SHR             RAINCODE
//*HASHTOTL DD  DSN=P12.PWGW0$06.NMGRP.GLEMHASH(+1),                    RAINCODE
//*             DISP=SHR                                                RAINCODE
//     ENDIF                                                                    
//******************************************************************            
//*MTCHK2  EXEC PGM=JHMTCHEK                                            RAINCODE
//*SYSUT1  DD DSN=P12.PWGW0$06.NMGRP.GLEMFILV(+1),DISP=SHR              RAINCODE
//MTCHK2  EXEC PGM=IDCAMS,REGION=256K                                   RAINCODE
//SYSUT1  DD DSN=P12.PWGW0$06.NMGRP.GLEMFILV(+1),DISP=SHR               RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//****************************************************************              
//  IF (MTCHK2.RC  =  0) THEN                                                   
//*                                                                             
//PNOWHSR2 EXEC PGM=PNOWHSRT,REGION=2560K                                       
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//GLEMFILE DD  DSN=P12.PWGW0$06.NMGRP.GLEMFILV(+1),                             
//             DISP=SHR                                                         
//GLEMMSG  DD  DSN=P12.PWGW0$06.NMGRP.GLEMMSGV(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(4,1),RLSE),                                          
//             DCB=(RECFM=FB,LRECL=080,DSORG=PS)                                
//GLEMHASH DD  DSN=P12.PWGW0$06.NMGRP.GLEMHASV(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(20,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=080,DSORG=PS)                                
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//ABNLDUMP DD  DUMMY                                                            
//*                                                                             
//*EMAIL2  EXEC PGM=IKJEFT1B                                            RAINCODE
//*SYSIN    DD  DUMMY                                                   RAINCODE
//**YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                            RAINCODE
//*SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSTSPRT DD  SYSOUT=*                                                RAINCODE
//*SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(XMITNMGV),DISP=SHR                 RAINCODE
//*CONTENT  DD  DSN=P12.PWGW0$06.NMGRP.GLEMMSGV(+1),DISP=SHR            RAINCODE
//*HASHTOTL DD  DSN=P12.PWGW0$06.NMGRP.GLEMHASV(+1),                    RAINCODE
//*             DISP=SHR                                                RAINCODE
//     ENDIF                                                                    
//******************************************************************            
//*---------------------------------------------------------------------        
//* THE FOLLOWING STEP WILL EXECUTE THE CASHBK PROGRAM TO PRODUCE THE           
//* CASHBOOK WARRANT FOR MGROUP.                                                
//*---------------------------------------------------------------------        
//MGROUP   EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//TURNTOTS DD  DSN=P11.PWGW0$02.WWGKD.TURNTOTS(0),DISP=SHR                      
//PROBACCT DD  DSN=P11.PWGW0$06.PROBACCT.MGRP(+1),DISP=SHR,                     
//             LABEL=(,SUL)                                                     
//DATECURR DD  DUMMY                                                            
//DATEPREV DD  DUMMY                                                            
//MTDIN    DD  DUMMY                                                            
//YTDIN    DD  DUMMY                                                            
//MTDOUT   DD  DUMMY                                                            
//YTDOUT   DD  DUMMY                                                            
//CASHBOOK DD  DSN=P10.PWGW0$06.WWGP2.MGRP(+1),                                 
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)                       
//CPRINTFL DD  DSN=P10.PWGW0$06.WWGP2.COMADEL.MGRP(+1),                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=206,RECFM=FB)                       
//GLEMFILE DD  DSN=P12.PWGW0$06.MGRP.GLEMFILE(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(20,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=172,DSORG=PS)                                
//GLEMFILV DD  DSN=P12.PWGW0$06.MGRP.GLEMFILV(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(20,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=172,DSORG=PS)                                
//MTDRPT   DD  DUMMY                                                            
//YTDRPT   DD  DUMMY                                                            
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0607),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//*---------------------------------------------------------------------        
//*---- IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE -----------------------        
//**---------------------------------------------------------------------       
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
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*---------------------------------------------------------------------        
//* CREATE NON CASH JOURNAL AUDIT REPORT FOR NMGRP                              
//*---------------------------------------------------------------------        
//NONMGRP1 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                              
//NONCASHR DD  DSN=P12.PWGW0$06.NCASH.NMGRP(+1),                                
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)                       
//NCSHDELM DD  DSN=P12.PWGW0$06.NCASH.NMGRP.COMADELM(+1),                       
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PRINT,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0612),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//*---- IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE -----------------------        
//*---------------------------------------------------------------------        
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
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*---------------------------------------------------------------------        
//*---------------------------------------------------------------------        
//* CREATE NON CASH JOURNAL AUDIT REPORT FOR MGRP                               
//*---------------------------------------------------------------------        
//MGRP1    EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                              
//NONCASHR DD  DSN=P12.PWGW0$06.NCASH.MGRP(+1),                                 
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)                       
//NCSHDELM DD  DSN=P12.PWGW0$06.NCASH.MGRP.COMADELM(+1),                        
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PRINT,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0613),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//*     IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE                                
//*---------------------------------------------------------------------        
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
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//* CREATE CASH JOURNAL AUDIT REPORT FOR NMGRP                                  
//*---------------------------------------------------------------------        
//NONMGRP2 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//CASHREPT DD  DSN=P12.PWGW0$06.CASH.NMGRP.T,                                   
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)                       
//CASHDELM DD  DSN=P12.PWGW0$06.CASH.NMGRP.COMADELM.T,                          
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0614),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//*         IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE                            
//*---------------------------------------------------------------------        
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
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//* CREATE CASH JOURNAL AUDIT REPORT FOR MGRP                                   
//*---------------------------------------------------------------------        
//MGRP2    EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//CASHREPT DD  DSN=P12.PWGW0$06.CASH.MGRP.T,                                    
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)                       
//CASHDELM DD  DSN=P12.PWGW0$06.CASH.MGRP.COMADELM.T,                           
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGW0615),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//*         IMAGECOPY OF THE COMM_ACCOUNT_TEMP TABLE                            
//*---------------------------------------------------------------------        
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
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.COMM_ACCOUNT_TEMP'                 RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//* THIS STEP CONVERTS NONCASH REPORT AND COMMA DELIMITED FILE INTO             
//* CASH REPORT AND COMMA DELIMITED FILE FOR RESPECTIVE CASH ACCOUNTS.          
//*---------------------------------------------------------------------        
//NCSH2CSH EXEC PGM=PWNCHCNV,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//NMGRPNCR DD  DSN=P12.PWGW0$06.NCASH.NMGRP(+1),                                
//             DISP=SHR                                                         
//NMGRPNCD DD  DSN=P12.PWGW0$06.NCASH.NMGRP.COMADELM(+1),                       
//             DISP=SHR                                                         
//MGRPNCR  DD  DSN=P12.PWGW0$06.NCASH.MGRP(+1),                                 
//             DISP=SHR                                                         
//MGRPNCD  DD  DSN=P12.PWGW0$06.NCASH.MGRP.COMADELM(+1),                        
//             DISP=SHR                                                         
//*                                                                             
//NMGRPCR  DD  DSN=P12.PWGW0$06.CONV.CSNMGRP.T,                                 
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)                       
//NMGRPCD  DD  DSN=P12.PWGW0$06.CONV.CSNMGRP.COMADELM.T,                        
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)                       
//MGRPCR   DD  DSN=P12.PWGW0$06.CONV.CSMGRP.T,                                  
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)                       
//MGRPCD   DD  DSN=P12.PWGW0$06.CONV.CSMGRP.COMADELM.T,                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)                       
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*                                                                             
//**********************************************************************        
//*SCUPNMR  EXEC PGM=SCUP,PARM='SELECT',REGION=4096K                    RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$06.CASH.NMGRP.T,DISP=SHR                  RAINCODE
//*         DD  DSN=P12.PWGW0$06.CONV.CSNMGRP.T,DISP=SHR                RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$06.CONV.CSHNMGRP.T,                       RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPNMR  EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$06.CASH.NMGRP.T,DISP=SHR                   RAINCODE
//         DD  DSN=P12.PWGW0$06.CONV.CSNMGRP.T,DISP=SHR                 RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$06.CONV.CSHNMGRP.T,                        RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//* THIS STEP SORT NON-MGROUP REPORT ON BASIS OF POLICY NUMBER.                 
//*---------------------------------------------------------------------        
//SRTREP1  EXEC PGM=SORT,REGION=4096K                                           
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P12.PWGW0$06.CONV.CSHNMGRP.T,                                
//             DISP=SHR                                                         
//SORTOUT  DD  DSN=P12.PWGW0$06.SORT.CSHNMGRP.T,                                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE)                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWSRTR),DISP=SHR                          
//*                                                                             
//**********************************************************************        
//*SCUPMR   EXEC PGM=SCUP,PARM='SELECT',REGION=4096K                    RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$06.CASH.MGRP.T,DISP=SHR                   RAINCODE
//*         DD  DSN=P12.PWGW0$06.CONV.CSMGRP.T,DISP=SHR                 RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$06.CONV.CSHMGRP.T,                        RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPMR   EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$06.CASH.MGRP.T,DISP=SHR                    RAINCODE
//         DD  DSN=P12.PWGW0$06.CONV.CSMGRP.T,DISP=SHR                  RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$06.CONV.CSHMGRP.T,                         RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//* THIS STEP SORT MGROUP REPORT ON BASIS OF POLICY NUMBER.                     
//*---------------------------------------------------------------------        
//SRTREP2  EXEC PGM=SORT,REGION=4096K                                           
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P12.PWGW0$06.CONV.CSHMGRP.T,                                 
//             DISP=SHR                                                         
//SORTOUT  DD  DSN=P12.PWGW0$06.SORT.CSHMGRP.T,                                 
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE)                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWSRTR),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//* THIS PROGRAM ADD HEADER AND FOOTER TO CASH NON-MGROUP AND MGROUP            
//* REPORTS.                                                                    
//*---------------------------------------------------------------------        
//PWGWHEDR EXEC PGM=PWGWHEDR,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//NMREPT   DD  DSN=P12.PWGW0$06.SORT.CSHNMGRP.T,                                
//             DISP=SHR                                                         
//MREPT    DD  DSN=P12.PWGW0$06.SORT.CSHMGRP.T,                                 
//             DISP=SHR                                                         
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                              
//NMREPORT DD  DSN=P12.PWGW0$06.CASH.NMGRP(+1),                                 
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PRINT,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)                       
//MREPORT  DD  DSN=P12.PWGW0$06.CASH.MGRP(+1),                                  
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PRINT,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=119,RECFM=FB)                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//**********************************************************************        
//*SCUPNMC  EXEC PGM=SCUP,PARM='SELECT',REGION=4096K                    RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$06.CASH.NMGRP.COMADELM.T,DISP=SHR         RAINCODE
//*         DD  DSN=P12.PWGW0$06.CONV.CSNMGRP.COMADELM.T,DISP=SHR       RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$06.CSHNMGRP.COMADELM.T,                   RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPNMC  EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$06.CASH.NMGRP.COMADELM.T,DISP=SHR          RAINCODE
//         DD  DSN=P12.PWGW0$06.CONV.CSNMGRP.COMADELM.T,DISP=SHR        RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$06.CSHNMGRP.COMADELM.T,                    RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//* THIS STEP SORT NON-MGROUP COMMA DELIMITED FILE ON BASIS OF                  
//* POLICY NUMBER.                                                              
//*---------------------------------------------------------------------        
//SRTCMD1  EXEC PGM=SORT,REGION=4096K                                           
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P12.PWGW0$06.CSHNMGRP.COMADELM.T,                            
//             DISP=SHR                                                         
//SORTOUT  DD  DSN=P12.PWGW0$06.CASH.NMGRP.COMADELM(+1),                        
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE)                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWSRTC),DISP=SHR                          
//*                                                                             
//**********************************************************************RAINCODE
//*SCUPMC   EXEC PGM=SCUP,PARM='SELECT',REGION=4096K                    RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$06.CASH.MGRP.COMADELM.T,DISP=SHR          RAINCODE
//*         DD  DSN=P12.PWGW0$06.CONV.CSMGRP.COMADELM.T,DISP=SHR        RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$06.CSHMGRP.COMADELM.T,                    RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(CYL,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPMC   EXEC PGM=SORT,REGION=4096K                                   RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$06.CASH.MGRP.COMADELM.T,DISP=SHR           RAINCODE
//         DD  DSN=P12.PWGW0$06.CONV.CSMGRP.COMADELM.T,DISP=SHR         RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$06.CSHMGRP.COMADELM.T,                     RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=100,RECFM=FB)               RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//* THIS STEP SORT MGROUP COMMA DELIMITED FILE ON BASIS OF POLICY NO.           
//*---------------------------------------------------------------------        
//SRTCMD2  EXEC PGM=SORT,REGION=4096K                                           
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P12.PWGW0$06.CSHMGRP.COMADELM.T,                             
//             DISP=SHR                                                         
//SORTOUT  DD  DSN=P12.PWGW0$06.CASH.MGRP.COMADELM(+1),                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(30,30),RLSE)                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWSRTC),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------RAINCODE
//*CPYGLEM2 EXEC PGM=SCUP,PARM=SELECT,REGION=1024K                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$06.MGRP.GLEMFILE(+1),DISP=SHR             RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$06.MGRP.GLEMFILE.BKUP(+1),                RAINCODE
//*             DCB=RECFM=FB,SPACE=(TRK,(10,5),RLSE),                   RAINCODE
//*             DISP=(,CATLG,DELETE)                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//CPYGLEM2 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$06.MGRP.GLEMFILE(+1),DISP=SHR              RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$06.MGRP.GLEMFILE.BKUP(+1),                 RAINCODE
//             DCB=RECFM=FB,SPACE=(TRK,(10,5),RLSE),                    RAINCODE
//             DISP=(,CATLG,DELETE)                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*CPYGLMV2 EXEC PGM=SCUP,PARM=SELECT,REGION=1024K                      RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$06.MGRP.GLEMFILV(+1),DISP=SHR             RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$06.MGRP.GLEMFILV.BKUP(+1),                RAINCODE
//*             DCB=RECFM=FB,SPACE=(TRK,(10,5),RLSE),                   RAINCODE
//*             DISP=(,CATLG,DELETE)                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//CPYGLMV2 EXEC PGM=SORT,REGION=1024K                                   RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$06.MGRP.GLEMFILV(+1),DISP=SHR              RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$06.MGRP.GLEMFILV.BKUP(+1),                 RAINCODE
//             DCB=RECFM=FB,SPACE=(TRK,(10,5),RLSE),                    RAINCODE
//             DISP=(,CATLG,DELETE)                                     RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//****************************************************************              
//*        GLEMIS - EMAIL SUMMARY REPORT                                        
//****************************************************************              
//*MTCHK3  EXEC PGM=JHMTCHEK                                            RAINCODE
//*SYSUT1  DD DSN=P12.PWGW0$06.MGRP.GLEMFILE(+1),DISP=SHR               RAINCODE
//MTCHK3  EXEC PGM=IDCAMS,REGION=256K                                   RAINCODE
//SYSUT1  DD DSN=P12.PWGW0$06.MGRP.GLEMFILE(+1),DISP=SHR                RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//****************************************************************              
//  IF (MTCHK3.RC  =  0) THEN                                                   
//*                                                                             
//PNOWHSR3 EXEC PGM=PNOWHSRT,REGION=2560K                                       
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//GLEMFILE DD  DSN=P12.PWGW0$06.MGRP.GLEMFILE(+1),                              
//             DISP=SHR                                                         
//GLEMMSG  DD  DSN=P12.PWGW0$06.MGRP.GLEMMSG(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(4,1),RLSE),                                          
//             DCB=(RECFM=FB,LRECL=080,DSORG=PS)                                
//GLEMHASH DD  DSN=P12.PWGW0$06.MGRP.GLEMHASH(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(20,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=080,DSORG=PS)                                
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//ABNLDUMP DD  DUMMY                                                            
//*                                                                             
//*EMAIL3  EXEC PGM=IKJEFT1B                                            RAINCODE
//*SYSIN    DD  DUMMY                                                   RAINCODE
//**YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                            RAINCODE
//*SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSTSPRT DD  SYSOUT=*                                                RAINCODE
//*SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(XMITMGL),DISP=SHR                  RAINCODE
//*CONTENT  DD  DSN=P12.PWGW0$06.MGRP.GLEMMSG(+1),DISP=SHR              RAINCODE
//*HASHTOTL DD  DSN=P12.PWGW0$06.MGRP.GLEMHASH(+1),                     RAINCODE
//*             DISP=SHR                                                RAINCODE
//     ENDIF                                                                    
//******************************************************************            
//*MTCHK4  EXEC PGM=JHMTCHEK                                            RAINCODE
//*SYSUT1  DD DSN=P12.PWGW0$06.MGRP.GLEMFILV(+1),DISP=SHR               RAINCODE
//MTCHK4  EXEC PGM=IDCAMS,REGION=256K                                   RAINCODE
//SYSUT1  DD DSN=P12.PWGW0$06.MGRP.GLEMFILV(+1),DISP=SHR                RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//****************************************************************              
//  IF (MTCHK4.RC  =  0) THEN                                                   
//*                                                                             
//PNOWHSR4 EXEC PGM=PNOWHSRT,REGION=2560K                                       
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//GLEMFILE DD  DSN=P12.PWGW0$06.MGRP.GLEMFILV(+1),                              
//             DISP=SHR                                                         
//GLEMMSG  DD  DSN=P12.PWGW0$06.MGRP.GLEMMSGV(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(4,1),RLSE),                                          
//             DCB=(RECFM=FB,LRECL=080,DSORG=PS)                                
//GLEMHASH DD  DSN=P12.PWGW0$06.MGRP.GLEMHASV(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(20,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=080,DSORG=PS)                                
//SYSOUT   DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//ABNLDUMP DD  DUMMY                                                            
//*                                                                             
//*EMAIL4  EXEC PGM=IKJEFT1B                                            RAINCODE
//*SYSIN    DD  DUMMY                                                   RAINCODE
//**YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                            RAINCODE
//*SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSTSPRT DD  SYSOUT=*                                                RAINCODE
//*SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(XMITMGV),DISP=SHR                  RAINCODE
//*CONTENT  DD  DSN=P12.PWGW0$06.MGRP.GLEMMSGV(+1),DISP=SHR             RAINCODE
//*HASHTOTL DD  DSN=P12.PWGW0$06.MGRP.GLEMHASV(+1),                     RAINCODE
//*             DISP=SHR                                                RAINCODE
//     ENDIF                                                                    
//******************************************************************            
//*---------------------------------------------------------------------        
//*    SCUP THE FILE TO BE DOWNLOADED TO THE PC FOR THE ELECTRONIC              
//*    FUND TRANSFERS TO A PERMANENT GDG BASE OF 2.                             
//*    (FOR NON-MGROUP AGENCIES)    !!MGRP!!-SEPARATION                         
//*---------------------------------------------------------------------        
//*SCUP001  EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//**SYSUT1   DD  DSN=P11.PWGW0$06.WEFT,DISP=SHR                         RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$06.WEFT.NMGRP,DISP=SHR                    RAINCODE
//**SYSUT2   DD  DSN=P11.PWGW0$06.WEFTB(+1),                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$06.WEFTB.NMGRP(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,LRECL=110,RECFM=FB,DSORG=PS)              RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUP001  EXEC PGM=SORT,COND=(4,LT),REGION=320K                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$06.WEFT,DISP=SHR                          RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$06.WEFT.NMGRP,DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$06.WEFTB(+1),                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$06.WEFTB.NMGRP(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,LRECL=110,RECFM=FB,DSORG=PS)               RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//*    SCUP THE FILE TO BE DOWNLOADED TO THE PC FOR THE ELECTRONIC              
//*    FUND TRANSFERS TO A PERMANENT GDG BASE OF 2.                             
//*    (FOR MGROUP AGENCIES)  !!MGRP!!-SEPARATION                               
//*---------------------------------------------------------------------        
//*SCUP011  EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//**SYSUT1   DD  DSN=P11.PWGW0$06.WEFT,DISP=SHR                         RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$06.WEFT.MGRP,DISP=SHR                     RAINCODE
//**SYSUT2   DD  DSN=P11.PWGW0$06.WEFTB(+1),                            RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$06.WEFTB.MGRP(+1),                        RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,LRECL=110,RECFM=FB,DSORG=PS)              RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUP011  EXEC PGM=SORT,REGION=320K,COND=(4,LT)                  	    RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$06.WEFT,DISP=SHR                          RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$06.WEFT.MGRP,DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$06.WEFTB(+1),                             RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$06.WEFTB.MGRP(+1),                         RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,LRECL=110,RECFM=FB,DSORG=PS)               RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*SCUP002  EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//**SYSUT1   DD  DSN=P10.PWGW0$06.WWGPX(+1),DISP=SHR !!MGRP!!-SEPARATIONRAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$06.WWGPX.NMGRP(+1),DISP=SHR               RAINCODE
//**        DD  DSN=P11.PWGW0$02.MPAY(0),DISP=SHR  !!MGRP!!-SEPARATION  RAINCODE
//**SYSUT2   DD  DSN=P10.PWGW0$06.WWGP1(+1),                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$06.WWGP1.NMGRP(+1),                       RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FB)              RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUP002  EXEC PGM=SORT,REGION=320K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$06.WWGPX(+1),DISP=SHR !!MGRP!!-SEPARATION RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$06.WWGPX.NMGRP(+1),DISP=SHR                RAINCODE
//*        DD  DSN=P11.PWGW0$02.MPAY(0),DISP=SHR  !!MGRP!!-SEPARATION   RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$06.WWGP1(+1),                             RAINCODE
//SORTOUT  DD  DSN=P10.PWGW0$06.WWGP1.NMGRP(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FB)               RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*SCUP021  EXEC PGM=SCUP,PARM='SELECT',REGION=320K,COND=(4,LT)         RAINCODE
//**SYSUT1   DD  DSN=P10.PWGW0$06.WWGPX(+1),DISP=SHR !!MGRP!!-SEPARATIONRAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$06.WWGPX.MGRP(+1),DISP=SHR                RAINCODE
//*         DD  DSN=P11.PWGW0$02.MPAY(0),DISP=SHR                       RAINCODE
//**SYSUT2   DD  DSN=P10.PWGW0$06.WWGP1(+1),                            RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$06.WWGP1.MGRP(+1),                        RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(30,30),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FB)              RAINCODE
//**                                                                    RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUP021  EXEC PGM=SORT,REGION=320K,COND=(4,LT)                        RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUDUMP DD  SYSOUT=D                                                 RAINCODE
//*SYSUT1   DD  DSN=P10.PWGW0$06.WWGPX(+1),DISP=SHR !!MGRP!!-SEPARATION RAINCODE
//SORTIN   DD  DSN=P10.PWGW0$06.WWGPX.MGRP(+1),DISP=SHR                 RAINCODE
//         DD  DSN=P11.PWGW0$02.MPAY(0),DISP=SHR                        RAINCODE
//*SYSUT2   DD  DSN=P10.PWGW0$06.WWGP1(+1),                             RAINCODE
//SORTOUT   DD  DSN=P10.PWGW0$06.WWGP1.MGRP(+1),                        RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(30,30),RLSE),                                RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FB)               RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//*     PRINT WEEKLY COMMISSION DISBURSMENT REGISTER                            
//*     (NON-MGROUP) !!MGRP!!-SEPARATION                                        
//*     NOTE : NEW GTPLIB MEMBERS ADDED                                         
//*---------------------------------------------------------------------        
//*JSCUP001 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                              
//**INPUT    DD  DSN=P10.PWGW0$06.WWGP1(+1),DISP=SHR,DCB=RECFM=FBA              
//*INPUT    DD  DSN=P10.PWGW0$06.WWGP1.NMGRP(+1),DISP=SHR,DCB=RECFM=FBA         
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=005,FCB=RPX1,CHARS=(P15)                
//**GTPLIB   DD  DSN=JH.GTPLIB(WWGP1),DISP=SHR                                  
//*GTPLIB   DD  DSN=JH.GTPLIB(WGP1NONM),DISP=SHR                                
//*SYSPRINT DD  SYSOUT=*                                                        
//*                                                                             
//*---------------------------------------------------------------------        
//*     PRINT WEEKLY COMMISSION DISBURSMENT REGISTER                            
//*     (MGROUP)  !!MGRP!!-SEPARATION                                           
//*     NOTE : NEW GTPLIB MEMBERS ADDED                                         
//*---------------------------------------------------------------------        
//*JSCUP011 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                              
//**INPUT    DD  DSN=P10.PWGW0$06.WWGP1(+1),DISP=SHR,DCB=RECFM=FBA              
//*INPUT    DD  DSN=P10.PWGW0$06.WWGP1.MGRP(+1),DISP=SHR,DCB=RECFM=FBA          
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=005,FCB=RPX1,CHARS=(P15)                
//**GTPLIB   DD  DSN=JH.GTPLIB(WWGP1),DISP=SHR                                  
//*GTPLIB   DD  DSN=JH.GTPLIB(WGP1MGRP),DISP=SHR                                
//*SYSPRINT DD  SYSOUT=*                                                        
//*                                                                             
//*---------------------------------------------------------------------        
//*     PRINT CASH DISBURSEMENT AND JOURNAL ENTRY WARANTS                       
//*     (NON-MGROUP) !!MGRP!!-SEPARATION                                        
//*     NOTE : NEW GTPLIB MEMBERS ADDED                                         
//*---------------------------------------------------------------------        
//*JSCUP002 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                              
//**INPUT    DD  DSN=P10.PWGW0$06.WWGP2(+1),DISP=SHR,DCB=RECFM=FBA              
//*INPUT    DD  DSN=P10.PWGW0$06.WWGP2.NMGRP(+1),DISP=SHR,DCB=RECFM=FBA         
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=004,FCB=RPX1,CHARS=(P15)                
//**GTPLIB   DD  DSN=JH.GTPLIB(WWGP2),DISP=SHR                                  
//*GTPLIB   DD  DSN=JH.GTPLIB(WGP2NONM),DISP=SHR                                
//*SYSPRINT DD  SYSOUT=*                                                        
//*                                                                             
//*---------------------------------------------------------------------        
//*---------------------------------------------------------------------        
//*     PRINT CASH DISBURSEMENT AND JOURNAL ENTRY WARANTS                       
//*     (MGROUP) !!MGRP!!-SEPARATION                                            
//*     NOTE : NEW GTPLIB MEMBERS ADDED                                         
//*---------------------------------------------------------------------        
//*JSCUP002 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                              
//**INPUT    DD  DSN=P10.PWGW0$06.WWGP2(+1),DISP=SHR,DCB=RECFM=FBA              
//*INPUT    DD  DSN=P10.PWGW0$06.WWGP2.MGRP(+1),DISP=SHR,DCB=RECFM=FBA          
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=004,FCB=RPX1,CHARS=(P15)                
//**GTPLIB   DD  DSN=JH.GTPLIB(WWGP2),DISP=SHR                                  
//*GTPLIB   DD  DSN=JH.GTPLIB(WGP2MGRP),DISP=SHR                                
//*SYSPRINT DD  SYSOUT=*                                                        
//*                                                                             
//*---------------------------------------------------------------------        
//*STOP PROCESSING BEFORE DELETING FILES IF PRIOR STEP(S) HAVE PROBLEMS         
//*---------------------------------------------------------------------        
//PWGW0619 EXEC PGM=RCGEN,PARM='U888',COND=(0,EQ,SCUP021)                       
//*                                                                             
//*---------------------------------------------------------------------        
//*     DELETE ALL GENERATIONS OF TOTAL AND COMMISSION FILES                    
//*---------------------------------------------------------------------        
//PWGW0620 EXEC PGM=IDCAMS,REGION=256K,COND=(4,LT)                              
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0603),DISP=SHR                          
//*                                                                             
//*---------------------------------------------------------------------        
//PWGW0630 EXEC PGM=RCGEN,PARM='U999',COND=(0,EQ,PWGW0620)                      
//*                                                                             
//*---------------------------------------------------------------------        
//PWGW0640 EXEC PGM=IDCAMS,REGION=320K,COND=(4,LT)                              
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0602),DISP=SHR                          
//SYSPRINT DD  SYSOUT=*                                                         
//*                                                                             
//*      CREATE FIRST GENERATION OF PNO GA TOTALS FILE                          
//*---------------------------------------------------------------------        
//*                                                                             
//PWGW0660 EXEC PGM=PNOWDS01,REGION=4M,COND=(4,LT)                              
//STEPLIB   DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                  
//          DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                  
//          DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                
//TOTFILE  DD  DSN=P11.XXXXXXXX.WD08G.G0001V00,DISP=(,CATLG,DELETE),            
//             SPACE=(TRK,(1,1),RLSE),                                          
//             DCB=(MODELDCB,DSORG=PS,RECFM=F,LRECL=240)                        
//*                                                                             
//*---------------------------------------------------------------------        
//*      CREATE FIRST GENERATION OF IVA GA TOTALS FILE                          
//*---------------------------------------------------------------------        
//*                                                                             
//*WGW0670 EXEC PGM=PNOWDS01,REGION=4M,COND=(4,LT)                              
//*TEPLIB   DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                  
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                  
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                
//*OTFILE  DD  DSN=P11.XXXXXXXX.WWITG.G0001V00,DISP=(,CATLG,DELETE),            
//*            SPACE=(TRK,(1,1),RLSE),                                          
//*            DCB=(MODELDCB,DSORG=PS,RECFM=F,LRECL=240)                        
//*                                                                             
//*---------------------------------------------------------------------        
//*      CREATE FIRST GENERATION OF VLI GA TOTALS FILE                          
//*---------------------------------------------------------------------        
//*                                                                             
//PWGW0680 EXEC PGM=PNOWDS01,REGION=4M,COND=(4,LT)                              
//STEPLIB   DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                  
//          DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                  
//          DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                
//TOTFILE  DD  DSN=VL1.XXXXXXXX.VCO8G.G0001V00,DISP=(,CATLG,DELETE),            
//             SPACE=(TRK,(1,1),RLSE),                                          
//             DCB=(MODELDCB,DSORG=PS,RECFM=F,LRECL=240)                        
//*                                                                             
//*                                                                             
//********************************************************************  RAINCODE
//* CREATE EMPTY GEN-1 OF ACCRUAL INPUT FILE.                           RAINCODE
//********************************************************************  RAINCODE
//*SCUPACRL EXEC PGM=SCUP,REGION=64K,PARM=SELECT                       RAINCODE 
//*SYSUT1   DD  DUMMY                                                  RAINCODE 
//*SYSUT2   DD  DSN=P12.PWGD0$01.ACC.COMMIN.G0001V00,                  RAINCODE 
//*             DISP=(,CATLG,DELETE),                                  RAINCODE 
//*             SPACE=(TRK,(1,1),RLSE),                                RAINCODE 
//*             DCB=(LRECL=679,DSORG=PS,RECFM=FB)                      RAINCODE 
//*SYSPRINT DD  SYSOUT=*                                               RAINCODE 
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPACRL EXEC PGM=IEFBR14,REGION=64K                                  RAINCODE
//SYSUT1   DD  DSN=P12.PWGD0$01.ACC.COMMIN.G0001V00,                    RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(1,1),RLSE),                                  RAINCODE
//             DCB=(LRECL=679,DSORG=PS,RECFM=FB)                        RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------        
//*      CREATE INITIALLIZED FILE OF VLI GA TOTALS FILE FROM VCOMDRSA           
//*---------------------------------------------------------------------        
//*                                                                     TA012425        
//*PWGW0690 EXEC PGM=PNOWDS01,REGION=4M,COND=(4,LT)                     TA012425         
//*STEPLIB   DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                         TA012425         
//*          DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                         TA012425         
//*          DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                       TA012425         
//*TOTFILE  DD  DSN=VL2.VCOMDR$A.VCO8G(+1),DISP=(,CATLG,DELETE),        TA012425         
//*             SPACE=(TRK,(1,1),RLSE),                                 TA012425         
//*             DCB=(MODELDCB,DSORG=PS,RECFM=F,LRECL=240)               TA012425         
//*                                                                     TA012425        
//*---------------------------------------------------------------------        
//*   TEST TO ENSURE THAT LAST NON-INFOPAC STEP PASSED RC=0                     
//*---------------------------------------------------------------------        
//*ENDTEST  EXEC PGM=RCGEN,PARM='U999',COND=(0,EQ,PWGW0690)             TA012425         
//**********************************************************************        
//*  FTP SEMI-COLON DELIMITED DISBURSMENT REGISTER TO WHMM2489 SERVER  *        
//**********************************************************************        
//*FTPCOMD  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'                     
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR                    
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR                    
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                                 
//*SYSUDUMP DD  SYSOUT=*                                                        
//*SYSPRINT DD  SYSOUT=*                                                        
//*OUTPUT   DD  SYSOUT=*                                                        
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0207),DISP=SHR                         
//*** CD MGROUP_COMPENSATION                                                    
//*** DIR                                                                       
//*** PUT 'P12.PWGW0$06.WWGPX.COMMADEL(0)' DisbursementRegister1.csv            
//*** QUIT                                                                      
//*                                                                             
//*                                                                             
//FTPCOMD  EXEC FTPSMFTP,REGION=2048K,                                  SEP2026         
//         NETRC=IS2.COMMMGRP.NETRC,                                    SEP2026         
//         INPUT=SYS2.COMM.CTCLIB(PWGW0207)                             SEP2026         
//*                                                                     SEP2026        
//*RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMD)            SEP2026        
//RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMD.MFTPROD)     SEP2026          
//*                                                                             
//**********************************************************************        
//*  FTP SEMI-COLON DELIMITED FILE OF P10.PWGW0$06.WWGP2.MGRP                   
//**********************************************************************        
//*FTPSTEP  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'                     
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR                    
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR                    
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                                 
//*SYSUDUMP DD  SYSOUT=*                                                        
//*SYSPRINT DD  SYSOUT=*                                                        
//*OUTPUT   DD  SYSOUT=*                                                        
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0616),DISP=SHR                         
//*** CD MGROUP_COMPENSATION                                                    
//*** DIR                                                                       
//*** PUT 'P10.PWGW0$06.WWGP2.COMADEL.MGRP(0)' Mdefer_Comdel_Mgrp.txt           
//*** QUIT                                                                      
//*                                                                             
//*                                                                             
//FTPSTEP  EXEC FTPSMFTP,REGION=2048K,                                          
//         NETRC=IS2.COMMMGRP.NETRC,                                            
//         INPUT=SYS2.COMM.CTCLIB(PWGW0616)                                     
//*                                                                             
//*RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPSTEP)                    
//RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPSTEP.MFTPROD)             
//*                                                                             
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*********************************************************************         
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWIP06',              
//         PFIX1='VDEB2.PWGW0$06',RUN='PWGWCD06',SYSOUT='*',                    
//         PFIX2='DE0.PWGW0$06'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGW0$06),FREE=CLOSE                           
//*                                                                             
//**********************************************************************        
//* RIS1L378(WGP1NONM)  NON-MGRP DISBURSEMENT REGISTER                 *        
//*                                                                    *        
//* RIS1L379(WGP1MGRP)  MGRP DISBURSEMENT REGISTER                     *        
//*                                                                    *        
//* RIS1L380(WGP2NONM)  NON-MGRP CASHBOOK WARRWNT                      *        
//*                                                                    *        
//* RIS1L381(WGP2MGRP)  MGRP CASHBOOK WARRWNT                          *        
//**********************************************************************        
//INFOPAC.RIS1L378 DD  DSN=P10.PWGW0$06.WWGP1.NMGRP(+1),DISP=SHR               
//*      DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L379 DD  DSN=P10.PWGW0$06.WWGP1.MGRP(+1),DISP=SHR                
//*      DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L380 DD  DSN=P10.PWGW0$06.WWGP2.NMGRP(+1),DISP=SHR               
//*      DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L381 DD  DSN=P10.PWGW0$06.WWGP2.MGRP(+1),DISP=SHR                
//*      DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L939 DD  DSN=P12.PWGW0$06.NCASH.NMGRP(+1),DISP=SHR               
//*      DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L940 DD  DSN=P12.PWGW0$06.NCASH.MGRP(+1),DISP=SHR                
//*      DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L978 DD  DSN=P12.PWGW0$06.CASH.NMGRP(+1),DISP=SHR                
//*      DCB=RECFM=FBA                                                          
//INFOPAC.RIS1L979 DD  DSN=P12.PWGW0$06.CASH.MGRP(+1),DISP=SHR                 
//*      DCB=RECFM=FBA                                                          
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
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'                
//*                                                                             
//**************************************************************                
//CAVW01  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P10.PWGW0$06.WWGP1.NMGRP(+1),                                    
//       INFRM=FRM2                                                             
//RCGENIP1  EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'               
//*                                                                             
//CAVW02  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P10.PWGW0$06.WWGP1.MGRP(+1),                                     
//       INFRM=FRM3                                                             
//RCGENIP2  EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'               
//*                                                                             
//CAVW03  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P10.PWGW0$06.WWGP2.NMGRP(+1),                                    
//       INFRM=FRM4                                                             
//RCGENIP3  EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U999'               
//*                                                                             
//CAVW04  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P10.PWGW0$06.WWGP2.MGRP(+1),                                     
//       INFRM=FRM5                                                             
//RCGENIP4  EXEC PGM=RCGEN,COND=(0,EQ,CAVW04.PSTEP01),PARM='U999'               
//*                                                                             
//*                                                                             
//CAVW05  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P12.PWGW0$06.NCASH.NMGRP(+1),                                    
//       INFRM=FRM6                                                             
//RCGENIP5  EXEC PGM=RCGEN,COND=(0,EQ,CAVW05.PSTEP01),PARM='U999'               
//*                                                                             
//*                                                                             
//CAVW06  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P12.PWGW0$06.NCASH.MGRP(+1),                                     
//       INFRM=FRM7                                                             
//RCGENIP6  EXEC PGM=RCGEN,COND=(0,EQ,CAVW06.PSTEP01),PARM='U999'               
//*                                                                             
//*                                                                             
//CAVW07  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P12.PWGW0$06.CASH.NMGRP(+1),                                     
//       INFRM=FRM8                                                             
//RCGENIP7  EXEC PGM=RCGEN,COND=(0,EQ,CAVW07.PSTEP01),PARM='U999'               
//*                                                                             
//CAVW08  EXEC CADELIV,IGEN=SHR,                                                
//       INDSN=P12.PWGW0$06.CASH.MGRP(+1),                                      
//       INFRM=FRM9                                                             
//RCGENIP8  EXEC PGM=RCGEN,COND=(0,EQ,CAVW08.PSTEP01),PARM='U999'               
//*                                                                            
