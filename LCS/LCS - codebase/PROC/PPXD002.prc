//*                                                                             
//*  PROC:  PPXD002 , ON SYS2.RETAIL.PROCLIB                                    
//*                                                                             
//*  PRODUCTION JOB : PPXD0$02                                                  
//*                                                                             
//*  APPLICATION    : PROCESS MFC ADJUSTMENT SPREAD SHEETS FOR                  
//*                   LIFE AND ANNUITIES PRODUCTS.                              
//*                                                                             
//*  WHEN RUN       : DAILY                                                     
//*                                                                             
//*  PROJECT BY     : SHRISHANT                                                 
//*                                                                             
//*  LAST UPDATED:                                                              
//*  DATE       PR #     PROGRAMMER     COMMENTS                                
//*  -------    -------- -------------- --------------------------------        
//*  07/15/19   P#340710  RABINDRA      MFT SET UP CHANGE FOR MFT       P#340710
//*                                     PROJECT FOR FTP STEP FTPGET     P#340710
//*  04/01/19   US74252   DURBA K       DECOMMISSION ANNUITY            DK74252 
//*                       (KANJIDU)     PROCESSING.                     DK74252 
//*                       -COGNIZANT                                    DK74252 
//*  04/20/2017 PM364795   COGIZANT     REMOVE EBELGA@JHANCOCK.COM AND  SM364795
//*                        - SOURAV     INCLUDE NICA_BERRI@JHANCOCK.COM SM364795
//*                       (MODASOU)     & HIROKI_BAQUIRAN@JHANCOCK.COM  SM364795
//*                                     IN CONTROL-CARD PPXD0112 THAT   SM364795
//*                                     ALERTS BUSINESS BY EMAILING     SM364795
//*                                     ABOUT EMPTY LIFE UPLOAD FILE.   SM364795
//*  04/22/2015 PM218443/ANKANA SAHA    PPM218443/PPM218449             PM218443
//*             PM218449                MCCAMISH AIUL15 AND PIUL15      PM218443
//*                                     WITH HER RIDER.                 PM218443
//*                                     - ADD HER INDICATOR IN          PM218443
//*                                     ADJUSTMENT SPREADSHEET.         PM218443
//*  01/13/2015 PM213304 VINIT          ADD AN EMAIL STEP FOR LIFE AND  VK213304
//*                                     ANNUITY UPLOAD FILE IF THE FILESVK213304
//*                                     ARE EMPTY.                      VK213304
//*  08/09/2023 RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACED SCUP WITH IEFBR14 AND  RAINCODE
//*                                     REPLACED JHMTCHEK AND MINOR     RAINCODE
//*                                     CHANGES TO EMAIL STEP           RAINCODE
//*  03/17/2025 NS031225 NANDHINI       ADD AN STEP TO CHECK WHETHER    NS031725
//*                                     LIFE AND ANNUITY UPLOAD FILE    NS031725
//*                                     ARE AVAILABLE IN MFT LANDING    NS031725
//**********************************************************************        
//*                                                                             
//*                                                                             
//*---------------------------------------------------------------------        
//* CREATE THE GAPC VSAM FILE                                                   
//*---------------------------------------------------------------------        
//*                                                                             
//PWMFCGAP EXEC PGM=PWMFCGAP,DYNAMNBR=20,REGION=4096K                           
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//INPUT    DD  DSN=DE1.DGAPC$03.CCSG.Y2K(0),DISP=SHR                            
//OUTPUT   DD  DSN=P12.PPXD0$02.CCSG.Y2K.T,                                     
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PROD1,SPACE=(CYL,(30,30),RLSE)                      RAINCODE
//             UNIT=SYSDA,SPACE=(CYL,(30,30),RLSE)                      RAINCODE
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*--------------------------------------------------------------------         
//* SORT THE EXTRACTED GAPC FILE ON FIRST 28 BYTE                               
//*--------------------------------------------------------------------         
//*                                                                             
//PWMDSRT1 EXEC PGM=SORT,REGION=640K                                            
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P12.PPXD0$02.CCSG.Y2K.T,DISP=SHR                             
//SORTOUT  DD  DSN=P12.PPXD0$02.CCSG.Y2K.SRT.T,                                 
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(15,15),RLSE)                                         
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
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PPXD0201),DISP=SHR                          
//*                                                                             
//DEFGAPC  EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD SYSOUT=*                                                          
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PPXD0202),DISP=SHR                              
//*                                                                                                                                                   
//DEFAIXG  EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD SYSOUT=*                                                          
//SYSIN DD DSN=SYS2.COMM.CTCLIB(PPXD0204),DISP=SHR                              
//*                                                                     RAINCODE
//* MOVED REPRO AFTER AIX CREATION TO LOAD THE DATA PROPERLY            RAINCODE
//*                                                                     RAINCODE
//REPROG   EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD SYSOUT=*                                                          
//INDD     DD DSN=P12.PPXD0$02.CCSG.Y2K.SRT.T,DISP=SHR                          
//OUTDD    DD DSN=VISS2.PPXD0$02.GAPC.Y2K,DISP=SHR                              
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PPXD0203),DISP=SHR                           
//*       
//*BININXG  EXEC PGM=IDCAMS,REGION=2048K                                RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*IDCUT1   DD DUMMY                                                    RAINCODE
//*IDCUT2   DD DUMMY                                                    RAINCODE
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PPXD0205),DISP=SHR                  RAINCODE
//*                                                                     
//*PATHG    EXEC PGM=IDCAMS,REGION=2048K                                RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PPXD0206),DISP=SHR                  RAINCODE
//*                                                                             
//*--------------------------------------------------------------------         
//*SCUP1   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                        P#340710
//*SYSPRINT DD SYSOUT=*                                                 P#340710
//*SYSUT1   DD DUMMY                                                    P#340710
//*SYSUT2   DD DSN=P12.PPXD0$02.MFCUPLD.LIFE(+1),                       P#340710
//*            DISP=(NEW,CATLG,DELETE),                                 P#340710
//*            SPACE=(TRK,(1,1),RLSE),                                  P#340710
//*           DCB=(MODELDCB,DSORG=PS,LRECL=187,RECFM=FB)                PM218443
//*            DCB=(MODELDCB,DSORG=PS,LRECL=200,RECFM=FB)               P#340710
//*                                                                             
//*SCUP2   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                                
//*SYSPRINT DD SYSOUT=*                                                         
//*SYSUT1   DD DUMMY                                                            
//*SYSUT2   DD DSN=P12.PPXD0$02.MFCUPLD.ANN(+1),                                
//*            DISP=(NEW,CATLG,DELETE),                                         
//*            SPACE=(TRK,(1,1),RLSE),                                          
//*           DCB=(MODELDCB,DSORG=PS,LRECL=187,RECFM=FB)                PM218443
//*            DCB=(MODELDCB,DSORG=PS,LRECL=200,RECFM=FB)               PM218443
//*                                                                             
//******************************************************************    NS031725
//* CHECK  THE FILE FROM FTP LANDING FOLDER                        *    NS031725
//******************************************************************    NS031725
//FTPTEST  EXEC PGM=FILETEST,PARM='COMM,P12.PPXD0$02.MFCUPLD.LIFE(+1)'  NS031725
//SYSOUT DD SYSOUT=*                                                    NS031725
//CONDFTPA IF (FTPTEST.RC EQ 0) THEN                                    NS031725           
//******************************************************************    RAINCODE
//* CATALOG THE INBOUND FTP FILE                                   *    RAINCODE
//******************************************************************    RAINCODE
//FTPINBND  EXEC FTPINBNL,                                              RAINCODE
//          FTPFILEI=P12.PPXD0$02.MFCUPLD.LIFE(+1),                     RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=P12.PPXD0$02.MFCUPLD.LIFE(+1),                     RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECLI=400,                                                 RAINCODE
//          LRECL=200                                                   RAINCODE
//       ENDIF                                                          NS031725
//CONDFTPB IF (FTPTEST.RC EQ 4) THEN                                    NS031725                 
//CREATE   EXEC PGM=SORT                                                NS031725
//SYSOUT   DD SYSOUT=*                                                  NS031725
//SYSPRINT DD SYSOUT=*                                                  NS031725
//SORTIN   DD DSN=P12.PPXD0$02.MFCUPLD.LIFE.HEADER,DISP=OLD             NS031725
//SORTOUT  DD DSN=P12.PPXD0$02.MFCUPLD.LIFE(+1),                        NS031725
//             DISP=(NEW,CATLG,DELETE),                                 NS031725
//             DCB=(RECFM=FB,LRECL=200,DSORG=PS)                        NS031725
//SYSIN  DD *
    SORT FIELDS=COPY
/*
//       ENDIF
//*--------------------------------------------------------------------         
//* FTP STEP TO GET THE FILES FROM THE FELIX. THESE FILES CONTAIN               
//* MFC DAILY ADJUSTMENTS FOR LIFE AND ANNUITIES PRODUCTS.                      
//* MFC_DAILY_UPLOAD.CSV = LIFE                                                 
//* MFC_DAILY_ANN_UPLOAD.CSV = ANNUITIES                                        
//*--------------------------------------------------------------------         
//*                                                                             
//*FTPGET   EXEC PGM=FTP,REGION=2048K,PARM='FELIX  (EXIT'               P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P12.PWMD0$01.MFCP.NETRC,DISP=SHR                    P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMD0011),DISP=SHR                 P#340710
//*                                                                             
//FTPPUT   EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMD0011)                             P#340710
//*                                                                     P#340710
//*RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,FTPGET),PARM='U999'                P#340710
//RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,FTPPUT.MFTPROD),PARM='U999'         P#340710
//*                                                                             
//*--------------------------------------------------------------------         
//* EMPTY FILE CHECK TO SEE IF WE HAVE ANY OF THE SPREED SHEET IS EMPTY.        
//*-------------------------------------------------------------------- VK213304
//*                                                                     VK213304
//*EMTCHK01 EXEC PGM=JHMTCHEK                                           VK213304
//*SYSUT1   DD  DSN=P12.PPXD0$02.MFCUPLD.LIFE(+1),DISP=OLD              VK213304
//*                                                                     VK213304
//*EMTCHK02 EXEC PGM=JHMTCHEK                                           VK213304
//*SYSUT1   DD  DSN=P12.PPXD0$02.MFCUPLD.ANN(+1),DISP=OLD               VK213304
//*                                                                     VK213304
//* IF ((EMTCHK01.RC = 0) OR (EMTCHK02.RC = 0)) THEN                    VK213304
//*                                                                     VK213304
//*-------------------------------------------------------------------- VK213304
//* CHECK ANNUITY UPLOAD FILE TO SEE WHETHER THE SPREAD SHEET IS EMPTY. VK213304
//*-------------------------------------------------------------------- VK213304
//*SKIP1    EXEC PGM=SORT                                               VK213304
//*SYSOUT   DD SYSOUT=*                                                 VK213304
//*SYSPRINT DD SYSOUT=*                                                 VK213304
//*SORTIN   DD DSN=P12.PPXD0$02.MFCUPLD.ANN(+1),DISP=OLD                VK213304
//*SORTOUT  DD DSN=&&TEMP1,DISP=(NEW,PASS,)                             VK213304
//*SYSIN    DD DSN=SYS2.COMM.CTCLIB(PPXD0113),DISP=SHR                  VK213304
//*                                                                             
//*   SORT FIELDS=COPY,SKIPREC=1                                        VK213304
//*                                                                     PS213304
//*EMTCHK01 EXEC PGM=JHMTCHEK                                           VK213304
//*SYSUT1   DD  DSN=&&TEMP1,DISP=SHR                                    VK213304
//*                                                                     VK213304
//*-------------------------------------------------------------------- VK213304
//* IF ANNUITY UPLOAD FILE IS EMPTY, EMAIL IS SENT TO THE BUSINESS.     VK213304
//*-------------------------------------------------------------------- VK213304
//*IF (EMTCHK01.RC = 4) THEN                                            VK213304
//*EMAIL1   EXEC PGM=IKJEFT1B                                           VK213304
//*SYSIN    DD  DUMMY                                                   VK213304
//*SYSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                            VK213304
//*SYSPRINT DD  SYSOUT=*                                                VK213304
//*SYSTSPRT DD  SYSOUT=*                                                VK213304
//*INSTRUCT DD  DSN=SYS2.COMM.CTCLIB(PPXD0109),DISP=SHR                 VK213304
//*SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PPXD0110),DISP=SHR                 VK213304
//*ENDIF                                                                VK213304
//*                                                                     VK213304
//*-------------------------------------------------------------------- VK213304
//* CHECK LIFE UPLOAD FILE TO SEE WHETHER THE SPREAD SHEET IS EMPTY.    VK213304
//*-------------------------------------------------------------------- VK213304
//SKIP2    EXEC PGM=SORT                                                VK213304
//SYSOUT   DD SYSOUT=*                                                  VK213304
//SYSPRINT DD SYSOUT=*                                                  VK213304
//*SORTIN   DD DSN=P12.PPXD0$02.MFCUPLD.LIFE(+1),DISP=OLD               P#340710
//SORTIN   DD DSN=P12.PPXD0$02.MFCUPLD.LIFE(+1),DISP=OLD                P#340710
//SORTOUT  DD DSN=&&TEMP2,DISP=(NEW,PASS,)                              VK213304
//SYSIN  DD DSN=SYS2.COMM.CTCLIB(PPXD0113),DISP=SHR                     VK213304
//*                                                                             
//*   SORT FIELDS=COPY,SKIPREC=1                                        VK213304
//*                                                                     PS213304
//*EMTCHK02 EXEC PGM=JHMTCHEK                                           RAINCODE
//*SYSUT1   DD  DSN=&&TEMP2,DISP=SHR                                    RAINCODE
//EMTCHK02 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=&&TEMP2,DISP=SHR                                     RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*                                                                     VK213304
//*-------------------------------------------------------------------- VK213304
//* IF LIFE UPLOAD FILE IS EMPTY, EMAIL IS SENT TO THE BUSINESS.        VK213304
//*-------------------------------------------------------------------- VK213304
// IF (EMTCHK02.RC = 4) THEN                                            VK213304
//EMAIL2   EXEC PGM=XMITIP                                              RAINCODE
//SYSIN    DD  DUMMY                                                    VK213304
//*YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                             C090MIG4
//*SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                            RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 VK213304
//SYSTSPRT DD  SYSOUT=*                                                 VK213304
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//INSTRUCT DD  DSN=SYS2.COMM.CTCLIB(PPXD0111),DISP=SHR                  VK213304
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PPXD0112),DISP=SHR                  VK213304
// ENDIF                                                                VK213304
//*                                                                     VK213304
//*IF ((EMTCHK01.RC = 0) OR (EMTCHK02.RC = 0)) THEN                     VK213304
// IF (EMTCHK02.RC = 0) THEN                                            VK213304
//*                                                                     VK213304
//*--------------------------------------------------------------------         
//* RUN VALDITY STEP TO VALIDATE ADJUSTMENTS                                    
//*--------------------------------------------------------------------         
//VALDADJ  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//*INPUT    DD  DSN=P12.PPXD0$02.MFCUPLD.LIFE(+1),DISP=SHR              P#340710
//INPUT    DD  DSN=P12.PPXD0$02.MFCUPLD.LIFE(+1),DISP=SHR               P#340710
//*        DD  DSN=P12.PPXD0$02.MFCUPLD.ANN(+1),DISP=SHR                        
//GAPFILE  DD  DSN=VISS2.PPXD0$02.GAPC.Y2K,DISP=SHR                             
//*GAPFILE1 DD  DSN=VISS2.PPXD0$02.GAPC.Y2K.PATH,DISP=SHR               RAINCODE
//OUTPUT   DD  DSN=P12.PPXD0$02.MFCUPLD.CONVDATA(+1),                           
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//ERRVALD  DD  DSN=P12.PPXD0$02.MFCUPLD.ERROR.T,                                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//OUTPUT1  DD  DSN=P12.PPXD0$02.MFCUPLD.TRANDATA(+1),                           
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0013),DISP=SHR                          
//*DSN SYSTEM(DB21) RETRY(0) TEST(0)                                            
//*RUN PROGRAM(PWMFVALD) PLAN(PWMFCWLT)                                         
//*END                                                                          
//*                                                                             
//*--------------------------------------------------------------------         
//* STEP CREATES THE TRANSACTION ADJUSTMENT REPORT                              
//*--------------------------------------------------------------------         
//*                                                                     05AK6513
//VERGAPC  EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        05AK5876
//SYSPRINT DD SYSOUT=*                                                  05AK5876
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PPXD0207),DISP=SHR                   05AK5876
//*                                                                     05AW9974
//PNOWTRAN EXEC PGM=PWMFTRAN,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//INPUT    DD  DSN=P12.PPXD0$02.MFCUPLD.TRANDATA(+1),DISP=SHR                   
//REPORT   DD  DSN=P12.PPXD0$02.MFCUPLD.TRANRPT(+1),                            
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(1,5),RLSE)                                           
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*--------------------------------------------------------------------         
//* STEP TO SORT MFC VALID ADJUSTMENT FILE ON LOB.                              
//*--------------------------------------------------------------------         
//*                                                                             
//SRTCONV EXEC PGM=SORT,REGION=2548K                                            
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P12.PPXD0$02.MFCUPLD.CONVDATA(+1),                           
//             DISP=SHR                                                         
//SORTOUT  DD  DSN=P12.PPXD0$02.MFCUPLD.CONVDATA.SRT.T,                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0040),DISP=SHR                          
//*                                                                             
//*    SORT FIELDS=(1,1,PD,A,2,5,PD,A)                                          
//*                                                                             
//*---------------------------------------------------------------------        
//* VALIDITY MFC ADJUSTMENT REPORT.                                             
//*---------------------------------------------------------------------        
//PWMFCONV EXEC PGM=PWMFCONV,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//INPUT    DD  DSN=P12.PPXD0$02.MFCUPLD.CONVDATA.SRT.T,DISP=SHR                 
//*                                                                             
//ADSTRPT  DD  DSN=P12.PPXD0$02.MFCUPLD.RECONRPT(+1),                           
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(900,300),RLSE)                                       
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                             
//*---------------------------------------------------------------------        
//* STEP TO SORT MFC DAILY ERROR REPORT ON LOB.                                 
//*---------------------------------------------------------------------        
//SRTREPT EXEC PGM=SORT,REGION=2548K                                            
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=P12.PPXD0$02.MFCUPLD.ERROR.T,DISP=SHR                        
//SORTOUT  DD  DSN=P12.PPXD0$02.MFCUPLD.ERROR.SRT.T,                            
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(50,50),RLSE)                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0039),DISP=SHR                          
//*                                                                             
//*    SORT FIELDS=(3,3,CH,A,10,9,CH,A)                                         
//*                                                                             
//*---------------------------------------------------------------------        
//* STEP TO ADD HEADER TO MFC DAILY ERROR REPORT.                               
//*---------------------------------------------------------------------        
//PWMDHDR EXEC PGM=PWMDHEDR,REGION=4096K                                        
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//ERRVALD  DD  DSN=P12.PPXD0$02.MFCUPLD.ERROR.SRT.T,DISP=SHR                    
//*                                                                             
//ERRREPT  DD  DSN=P12.PPXD0$02.MFCUPLD.ERROR(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(50,50),RLSE)                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                             
// ELSE                                                                         
//*---------------------------------------------------------------------        
//* CREATE EMPTY FILES WHEN NO ADJUSTMENTS ARE UPLOADED                         
//*---------------------------------------------------------------------        
//*                                                                             
//*SCUP3   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                        RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD DUMMY                                                    RAINCODE
//*SYSUT2   DD DSN=P12.PPXD0$02.MFCUPLD.CONVDATA(+1),                   RAINCODE
//*            DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//*            SPACE=(TRK,(1,1),RLSE),                                  RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,LRECL=132,RECFM=FB)               RAINCODE
//*****************************************************************     RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//*****************************************************************     RAINCODE
//SCUP3   EXEC PGM=IEFBR14,REGION=512K                                  RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//CREATEDD  DD DSN=P12.PPXD0$02.MFCUPLD.CONVDATA(+1),                   RAINCODE
//            DISP=(NEW,CATLG,DELETE),                                  RAINCODE
//            SPACE=(TRK,(1,1),RLSE),                                   RAINCODE
//            DCB=(MODELDCB,DSORG=PS,LRECL=132,RECFM=FB)                RAINCODE
//*                                                                             
//*SCUP4   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                        RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PPXD0$02.MFCUPLD.ERROR(+1),                     RAINCODE
//*            DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//*            SPACE=(TRK,(1,1),RLSE),                                  RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=152,RECFM=FBA)             RAINCODE
//*****************************************************************     RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//*****************************************************************     RAINCODE
//SCUP4   EXEC PGM=IEFBR14,REGION=512K                                  RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//CREATEDD  DD DSN=P12.PPXD0$02.MFCUPLD.ERROR(+1),                      RAINCODE
//            DISP=(NEW,CATLG,DELETE),                                  RAINCODE
//            SPACE=(TRK,(1,1),RLSE),                                   RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=153,RECFM=FBA)              RAINCODE
//*                                                                             
//*SCUP5   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                        RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.PPXD0$02.MFCUPLD.TRANRPT(+1),                   RAINCODE
//*            DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//*            SPACE=(TRK,(900,300),RLSE),                              RAINCODE
//*             DCB=(MODELDCB,DSORG=PS,LRECL=152,RECFM=FBA)             RAINCODE
//*****************************************************************     RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//*****************************************************************     RAINCODE
//SCUP5   EXEC PGM=IEFBR14,REGION=512K                                  RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//CREATEDD  DD DSN=P12.PPXD0$02.MFCUPLD.TRANRPT(+1),                    RAINCODE
//            DISP=(NEW,CATLG,DELETE),                                  RAINCODE
//            SPACE=(TRK,(900,300),RLSE),                               RAINCODE
//             DCB=(MODELDCB,DSORG=PS,LRECL=152,RECFM=FBA)              RAINCODE
//*                                                                             
// ENDIF                                                                        
//*                                                                             
//CLEAN1   EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD   SYSOUT=*                                                        
//SYSIN    DD   DSN=SYS2.COMM.CTCLIB(PPXD0208),DISP=SHR                         
//*                                                                             
