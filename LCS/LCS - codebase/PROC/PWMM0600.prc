//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWMM0600, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWMM0$06                                          *        
//*  APPLICATION: COMMISSIONS (LCS)                                    *        
//*                                                                    *        
//*  WHEN RUN:  MONTHLY                                                *        
//*                                                                    *        
//*  FUNCTION:  PWMM0600 FACILITATES CREATION OF LCS TO LFS ACCURAL    *        
//*             DETAILS AS WELL AS CONTROL FEEDS.                      *        
//**********************************************************************        
//*                                                                             
//*   EFF/REV       PR.        CHGD                                             
//*    DATE         NO.         BY              REASON                          
//*-----------    --------  -----------  -----------------------       
//*  01/24/25      012025   COGNIZANT-   CONVERSION CHANGES FOR LCS     TA012425
//*                         ARSHAD T                                    TA012425
//*                         (TAMBOAR)                                   TA012425
//*  11/12/18     P#340710  SARKSAB      MFT CHANGES                    P#340710
//*  04/01/15      216796   VINIT        LFS MOVING TO OSPREY SERVERS.  VK216796
//*  08/26/14      197485   PRIYANKA     MODIFIED SUBJECT LINE IN MAIL. PS197485
//*  08/05/14      134620   PRIYANKA     MONTHLY CRR REPORT CREATION.   PS134620
//*  04/19/10     CQ-60655  SHRISHANT    ADD DATE FILE.                 SD060552
//*  03/18/10     CQ-59432  ANANT T      MODIFIED LOGICAL RECORD        AT059432
//*                                      TO ADD NEW FIELD OF COMPANY    AT059432
//*                                      CODE.                          AT059432
//*  01/13/10     CQ-58089  ANANT T      MODIFIED LOGICAL RECORD        AT058089
//*                                      LENGTH.                        AT058089
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT, EMAIL     RAINCODE
//*                                     STEP WILL BE REMOVED            RAINCODE
//*                                     TO SUPPORT IN RAINCODE.         RAINCODE
//**********************************************************************        
//*---------------------------------------------------------------------PS134620
//*    CONSOLIDATE THE CRR FILES FOR THE MONTH                          PS134620
//*---------------------------------------------------------------------PS134620
//*SCUPCRR  EXEC PGM=SCUP,REGION=1024K                                  TA012425
//*SCUPCRR  EXEC PGM=SORT,REGION=1024K                                  TA012425
//*SYSPRINT DD SYSOUT=*                                                 TA012425
//**                                                                    TA012425
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.CRRFILE.BKUP,DISP=SHR             TA012425
//*                                                                     TA012425
//*SYSUT2   DD  DSN=P12.PWMM0$06.CRRFILE.COMB(+1),                      TA012425
//*SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.CRRFILE.BKUP,DISP=SHR             TA012425
//*SORTOUT   DD  DSN=P12.PWMM0$06.CRRFILE.COMB(+1),                     TA012425
//*             DISP=(,CATLG,DELETE),                                   TA012425
//*             SPACE=(CYL,(200,200),RLSE)                              TA012425
//*SYSOUT DD SYSOUT=*                                                   TA012425
//*SYSIN    DD  *                                                       TA012425
//*  SORT FIELDS=COPY                                                   TA012425
//*                                                                     TA012425
//**********************************************************************TA012425
//*RCGENC1  EXEC PGM=RCGEN,COND=(0,EQ,SCUPCRR),PARM='U999'              TA012425
//**********************************************************************PS134620
//*---------------------------------------------------------------------PS134620
//*      CREATE CRR REPORT FOR PRODUCTION CREDIT FOR THE MONTH          PS134620
//*      FOR MCCAMISH/DIANE/MARKOFF                                     PS134620
//*---------------------------------------------------------------------PS134620
//*PG9STEP  EXEC PGM=PWVULPG9,REGION=4096K                              TA012425
//*STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          TA012425
//*                                                                     TA012425
//*CRRINPT  DD  DUMMY                                                   TA012425
//*            DISP=SHR                                                 TA012425
//*DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                   TA012425
//*                                                                     TA012425
//*PRODCRDT DD  DSN=P12.PWMM0$06.CRRREPT(+1),                           TA012425
//*            DISP=(,CATLG,DELETE),                                    TA012425
//*             SPACE=(TRK,(100,100),RLSE),                             TA012425
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=52)               TA012425
//*                                                                     TA012425
//*SYSTSIN1 DD  DSN=P12.PWMM0$06.CTLCARD.T,                             TA012425
//*             DISP=(,CATLG,DELETE),                                   TA012425
//*             SPACE=(TRK,(50,50),RLSE),                               TA012425
//*             DCB=(DSORG=PS,RECFM=FB,LRECL=80)                        TA012425
//*                                                                     TA012425
//**********************************************************************TA012425
//*RCGENC2  EXEC PGM=RCGEN,COND=(0,EQ,PG9STEP),PARM='U999'              TA012425
//**********************************************************************PS134620
//*---------------------------------------------------------------------PS134620
//*     EMAIL CRR REPORT                                                PS134620
//*---------------------------------------------------------------------PS134620
//*EMAIL1  EXEC PGM=IKJEFT1B,REGION=4096K                               RAINCODE
//*SYSIN    DD DUMMY                                                    RAINCODE
//*YSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                                      
//*SYSEXEC  DD DSN=SYS2.ESD.CTCLIB,DISP=SHR                             RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSTSPRT DD SYSOUT=*                                                 RAINCODE
//*YSTSIN  DD DSN=SYS2.COMM.CTCLIB(PWMM0605),DISP=SHR                           
//*SYSTSIN  DD DSN=P12.PWMM0$06.CTLCARD.T,DISP=SHR                      RAINCODE
//*TXT      DD DSN=P12.PWMM0$06.CRRREPT(+1),DISP=SHR                    RAINCODE
//*CONTENT  DD DSN=SYS2.COMM.CTCLIB(PWMM0606),DISP=SHR                  RAINCODE
//*                                                                     RAINCODE
//**********************************************************************PS134620
//*---------------------------------------------------------------------        
//*        UNCATALOG TEMPORARY DATASETS                                         
//*        UNCATALOG BACKUP OF ALL CRR FILES FOR THE MONTH              PS134620
//*---------------------------------------------------------------------        
//PWMM0601 EXEC PGM=IDCAMS,REGION=256K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMM0604),DISP=SHR                          
//*                                                                             
//**********************************************************************        
//*  STEP EXCLUDES OVERRIDE SALVAGE, NOPAY CODE OTHER THAN 0 AND 64,            
//*  AND GA INDICATOR IS 0 RECORDS. SORTS RECORDS IN ASCENDING ORDER            
//*  OF POLICY NUMBER AND DURATION.                                             
//**********************************************************************        
//SORT1   EXEC PGM=SORT,REGION=512K                                             
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P12.PWGD0$01.ACC.COMMIN,DISP=SHR,                            
//             LABEL=(,SUL)                                                     
//SORTOUT  DD  DSN=P12.PWMM0$06.ACRL.SORT.T,                                    
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(7000,900),RLSE),                                     
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)                       
//SORTWK01 DD  SPACE=(TRK,90)                                                   
//SORTWK02 DD  SPACE=(TRK,90)                                                   
//SORTWK03 DD  SPACE=(TRK,90)                                                   
//SORTWK04 DD  SPACE=(TRK,90)                                                   
//SORTWK05 DD  SPACE=(TRK,90)                                                   
//SORTWK06 DD  SPACE=(TRK,90)                                                   
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMM0601),DISP=SHR                          
//**********************************************************************        
//* STEP CREATES ACCRUAL DETAIL FILE AND CONTROL FILE.                          
//**********************************************************************        
//PWMM0602 EXEC PGM=PNOWLFSA,DYNAMNBR=20,REGION=4096K,TIME=1439                 
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                    SD060552
//COMMREC  DD  DSN=P12.PWMM0$06.ACRL.SORT.T,                                    
//             DISP=SHR                                                         
//ACRLFILE DD  DSN=P12.PWMM0$06.ACRL.DAT(+1),                                   
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=SYSDA,                                                      
//             SPACE=(CYL,(20,10),RLSE),                                        
//*            DCB=(MODELDCB,DSORG=PS,LRECL=62,RECFM=FB)                AT058089
//             DCB=(MODELDCB,DSORG=PS,LRECL=66,RECFM=FB)                AT059432
//CNTLFILE DD  DSN=P12.PWMM0$06.ACRL.CTL(+1),                                   
//             DISP=(,CATLG,DELETE),                                            
//             UNIT=SYSDA,                                                      
//             SPACE=(CYL,(20,10),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,LRECL=40,RECFM=FB)                AT058089
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSABOUT DD  SYSOUT=D                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//**********************************************************************        
//*                FTP STEPS FOR FILES TO ACCRUALS.                             
//*         1)FTPPREP STEP 2)FTP001 STEP 3)RCGEN1 STEP                          
//**********************************************************************        
//******** Replacing PWMM0602 REXX with ps1 script start*******                 
//*FTPPREP EXEC PGM=IKJEFT01,PARM='PWMM0602'                                    
//*SYSPROC  DD  DSN=SYS2.COMM.CTCLIB,DISP=SHR                                   
//*SYSTSPRT DD  SYSOUT=*                                                        
//*FTPEXEC  DD  DSN=&&FTPEXEC,DISP=(NEW,PASS),                                  
//*             DCB=(RECFM=FB,LRECL=85,DSORG=PS)                                
//*SYSTSIN  DD  DUMMY,DCB=(LRECL=80,BLKSIZE=8000,RECFM=FB)                      
//FTPPREP EXEC PGM=PWMM0602                                                     
//STEPLIB DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                     
//SYSOUT DD SYSOUT=*                                                            
//*                                                                             
//FTPLOAD    EXEC PGM=IEFBR14,COND=(0,NE)                                       
//FILEOUT DD DSN=P12.PWMM0602.FTPPREP.TEMP,                                     
//             DISP=(NEW,CATLG,DELETE),                                         
//             DCB=(RECFM=LSEQ,LRECL=85,DSORG=PS),                              
//             SPACE=(TRK,(5,1),RLSE),CODEPAGE=1252,AUTOENCODE=YES,             
//             PATH=('/tmp/PWMM0602.txt',COPY)                                  
//*                                                                             
//FTPCONV    EXEC PGM=IEBGENER,COND=(0,NE)                                      
//SYSUT1 DD DSN=P12.PWMM0602.FTPPREP.TEMP,                                      
//          DISP=(OLD,DELETE,)                                                  
//SYSUT2 DD DSN=P12.PWMM0602.FTPCNTL.TEMP,DISP=(NEW,CATLG,DELETE),                                      
//             DCB=(RECFM=FB,LRECL=85,DSORG=PS)                                 
//******** Replacing PWMM0602 REXX with ps1 script ends********                 
//*                                                                             
//*FTP001  EXEC PGM=FTP,REGION=2M,PARM='MJHAPPCL001 (EXIT'              VK216796
//*FTP001  EXEC PGM=FTP,REGION=2M,PARM='MJHAPPCL002 (EXIT'              P#340710
//*INPUT    DD  DSN=&&FTPEXEC,DISP=(OLD,DELETE)                         P#340710
//*NETRC    DD  DSN=P12.PWMM0$06.ACRL.NETRC,DISP=SHR                    P#340710
//*                                                                             
//*    INCLUDE MEMBER=PNOFTPTX                    <== BASIC FTP JCL     P#340710
//*                                                                     P#340710
//FTP001   EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=P12.PWMM0602.FTPCNTL.TEMP                              P#340710
//*                                                                             
//*RCGEN1 EXEC PGM=RCGEN,PARM=U1001,COND=(1,GE,FTP001)                  P#340710
//RCGEN1 EXEC PGM=RCGEN,PARM=U1001,COND=(1,GE,FTP001.MFTPROD)           P#340710
//*                                                                             
//FTPDEL    EXEC PGM=IEFBR14                                      
//FILEOUT DD DSN=P12.PWMM0602.FTPCNTL.TEMP,                                     
//             DISP=(OLD,DELETE,DELETE)    
