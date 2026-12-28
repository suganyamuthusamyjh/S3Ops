//*                                                                     00000100
//**********************************************************************00000200
//*                                                                    *00000300
//*         PROC: PWMMRLS2, ON SYS2.RETAIL.PROCLIB                     *00000400
//*                                                                    *00000500
//*          JOB: PWMMRL$2                                             *00000600
//*                                                                    *00000700
//*  APPLICATION: COMMISSIONS (LCS)                                    *00000800
//*                                                                    *00000900
//*     EFF DATE: APRIL 21, 2017         PPM#345823                    *00001000
//*                                                                    *00001100
//*           BY: SOURAV MODAK                                         *00001200
//*                                                                    *00001300
//*     WHEN RUN: MONTHLY                                              *00001400
//*                                                                    *00001500
//*     FUNCTION:  PRODUCES REINSURANCE SERIATIM ACCOUNTING GL DATA    *00001600
//*                                                                    *00001700
//**********************************************************************00001800
//*                     MAINTENANCE LOG                                *00001900
//**********************************************************************00002000
//*  DATE       PPM#     PROGRAMMER     COMMENTS                       *00002100
//*  -------    -------- -------------- ------------------------------ *00002200
//*                                                                     PM368020
//* MAY 2017   PM368020  COGNIZANT -    PM368020 - IMPLEMENT FTP FOR    PM368020
//*                      SOMASHIS  -    LCS REINSURANCE REPORT.         PM368020
//*                      (CHATSOM)      -FTPPREP STEP IS ADDED TO       PM368020
//*                                      PREPARE THE INPUT FTP CARD     PM368020
//*                                      WITH FILE NAME IN THE GIVEN    PM368020
//*                                      FORMAT (LCS_MMYYYY_HHMM.CSV)   PM368020
//*                                     -FTP001 STEP IS ADDED TO        PM368020
//*                                      TRANSMIT THE FILES TO MFT.     PM368020
//**********************************************************************PM368020
//*--------------------------------------------------------------------*00003300
//* EXTRACTING LATEST DATE UPTO WHICH TRANSACTIONS WILL BE CONSIDERED  *00003400
//* FOR REFLECTING IN THE LTC REINSURANCE REPORT                       *00003500
//*--------------------------------------------------------------------*00003600
//SORTDT2 EXEC PGM=SORT,REGION=512K                                     00003700
//SYSPRINT DD  SYSOUT=*                                                 00003800
//SYSOUT   DD  SYSOUT=*                                                 00003900
//SORTIN   DD  DSN=P12.PWGW0$02.COMM.LTCR,DISP=SHR                      00004000
//SORTOUT  DD  DSN=P12.PWMMRL$2.LTC.EXTRACT.DATE(+1),                   00004100
//             DISP=(,CATLG,DELETE),                                    00004200
//             SPACE=(TRK,(7000,900),RLSE),                             00004300
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               00004400
//SORTWK01 DD  SPACE=(TRK,90)                                           00004500
//SORTWK02 DD  SPACE=(TRK,90)                                           00004600
//SORTWK03 DD  SPACE=(TRK,90)                                           00004700
//SORTWK04 DD  SPACE=(TRK,90)                                           00004800
//SORTWK05 DD  SPACE=(TRK,90)                                           00004900
//SORTWK06 DD  SPACE=(TRK,90)                                           00005000
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMMRL01),DISP=SHR                  00005100
//*                                                                     00005200
//*                                                                     00005300
//*--------------------------------------------------------------------*00005400
//* EXTRACTING RECORDS FROM LTCR FILE FOR WHICH REINSURANCE REPORT IS  *00005500
//* TO BE CREATED                                                      *00005600
//*--------------------------------------------------------------------*00005700
//SORTEXT EXEC PGM=SORT,REGION=512K                                     00005800
//SYSPRINT DD  SYSOUT=*                                                 00005900
//SYSOUT   DD  SYSOUT=*                                                 00006000
//SORTIN   DD  DSN=P12.PWGW0$02.COMM.LTCR,DISP=SHR                      00006100
//SORTOUT  DD  DSN=P12.PWMMRL$2.LTC.EXTRACT.SORT(+1),                   00006200
//             DISP=(,CATLG,DELETE),                                    00006300
//             SPACE=(TRK,(7000,900),RLSE),                             00006400
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               00006500
//*                                                                     00006600
//SORTWK01 DD  SPACE=(TRK,90)                                           00006700
//SORTWK02 DD  SPACE=(TRK,90)                                           00006800
//SORTWK03 DD  SPACE=(TRK,90)                                           00006900
//SORTWK04 DD  SPACE=(TRK,90)                                           00007000
//SORTWK05 DD  SPACE=(TRK,90)                                           00007100
//SORTWK06 DD  SPACE=(TRK,90)                                           00007200
//*                                                                     00007300
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMMRL02),DISP=SHR                  00007400
//*                                                                     00007500
//*                                                                     00007600
//*--------------------------------------------------------------------*00007700
//* CREATION OF LTC REINSURANCE REPORT                                 *00007800
//*--------------------------------------------------------------------*00007900
//LTCRPT  EXEC PGM=PNOWLTC5,DYNAMNBR=20,REGION=4096K,TIME=1439          00008000
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00008100
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00008200
//* *** TRANSACTIONS AFTER THIS DATE WILL BE REFLECTED IN THE REPORT ***00008300
//DATEFILE DD  DSN=P12.PWMMRL$2.LTC.EXTRACT.DATE(+0),DISP=SHR           00008400
//* *** TRANSACTIONS UPTO  THIS DATE WILL BE REFLECTED IN THE REPORT ***00008500
//DAT2FILE DD  DSN=P12.PWMMRL$2.LTC.EXTRACT.DATE(+1),DISP=SHR           00008600
//EXTRFILE DD  DSN=P12.PWMMRL$2.LTC.EXTRACT.SORT(+1),DISP=SHR           00008700
//SUMMFILE DD  DSN=P12.PWMMRL$2.LTC.SUMMARY(+1),                        00008800
//             DISP=(,CATLG,CATLG),                                     00008900
//             SPACE=(TRK,(5,5),RLSE),                                  00009000
//             DCB=(LRECL=147)                                          00009100
//SYSTSPRT DD  SYSOUT=*                                                 00009200
//SYSABOUT DD  SYSOUT=D                                                 00009300
//SYSOUT   DD  SYSOUT=*                                                 00009400
//SYSUDUMP DD  SYSOUT=D                                                 00009500
//*                                                                     00009600
//**********************************************************************PM368020
//*                FTP STEPS FOR FILES TO LTC FINANCE.                  PM368020
//*                   1)FTPPREP STEP 2)FTP001 STEP                      PM368020
//**********************************************************************PM368020
//******** Replacing PWMMRL08 REXX with ps1 script start*******                 
//*FTPPREP EXEC PGM=IKJEFT01,PARM='PWMMRL08'                            PM368020
//*SYSPROC  DD  DSN=SYS2.COMM.CTCLIB,DISP=SHR                           PM368020
//*SYSTSPRT DD  SYSOUT=*                                                PM368020
//*FTPEXEC  DD  DSN=&&FTPEXEC,DISP=(NEW,PASS),                          PM368020
//*             DCB=(RECFM=FB,LRECL=85,DSORG=PS)                        PM368020
//*SYSTSIN  DD  DUMMY,DCB=(LRECL=80,BLKSIZE=8000,RECFM=FB)              PM368020
//*                                                                     PM368020
//FTPPREP EXEC PGM=PWMMRL08                                                     
//STEPLIB DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                     
//SYSOUT DD SYSOUT=*                                                            
//*                                                                             
//FTPLOAD    EXEC PGM=IEFBR14,COND=(0,NE)                                       
//FILEOUT DD DSN=P12.PWMMRL08.FTPPREP.TEMP,                                     
//             DISP=(NEW,CATLG,DELETE),                                         
//             DCB=(RECFM=LSEQ,LRECL=85,DSORG=PS),                              
//             SPACE=(TRK,(5,1),RLSE),CODEPAGE=1252,AUTOENCODE=YES,             
//             PATH=('/tmp/PWMMRL08.txt',COPY)                                  
//*                                                                             
//FTPCONV    EXEC PGM=IEBGENER,COND=(0,NE)                                      
//SYSUT1 DD DSN=P12.PWMMRL08.FTPPREP.TEMP,                                      
//          DISP=(OLD,DELETE,)                                                  
//SYSUT2 DD DSN=P12.PWMMRL08.FTPCNTL.TEMP,DISP=(NEW,CATLG,DELETE),                                      
//             DCB=(RECFM=FB,LRECL=85,DSORG=PS)                                 
//******** Replacing PWMMRL08 REXX with ps1 script ends********                 
//*                                                                     PM368020
//FTP001  EXEC FTPSMFTP,                                                PM368020
//         NETRC=P12.PWMMRL$2.COMM.NETRC,                               PM368020
//         INPUT=P12.PWMMRL08.FTPCNTL.TEMP,                             PM368020
//         COND.MFTPROD=(0,NE)                                          PM368020
//*                                                                     PM368020
//FTPDEL    EXEC PGM=IDCAMS,COND=(0,NE)    
//SYSPRINT DD  SYSOUT=*
//SYSOUT   DD SYSOUT=*
//SYSIN    DD  *
  DEL P12.PWMMRL08.FTPCNTL.TEMP    PURGE
  SET MAXCC=0
/*
