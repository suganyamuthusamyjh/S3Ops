//*  PROC:  PWGB00V0, ON SYS2.RETAIL.PROCLIB                                    
//*                                                                             
//*  PRODUCTION JOB : PWGB0$V0                                                  
//*                                                                             
//*  APPLICATION    : GETS THE VISION FINANCIAL FILE FROM THE PAMPAS            
//*                   THE FILE IS PROCESSED IN JOB PWGW0$01                     
//*                                                                             
//*  WHEN RUN       : FORT-NIGHTLY AS PER VISION SCHEDULE                       
//*                                                                             
//*  PROJECT BY     : RAJIB AHMED                                               
//*                                                                             
//*  LAST UPDATED:                                                              
//*  DATE       PR #     PROGRAMMER     COMMENTS                                
//*  -------    -------- -------------- --------------------------------        
//*  07/13/15   PM218443 SNEHA PATHAK   REMOVED CONDITION CODE FROM     PM218443
//*                                     EASYEDIT STEP                   PM218443
//*  04/14/15   PM219357 SOMASHIS       MOVE VISION FILE                PM219357
//*                      CHATTERJEE     PROCESSING FROM PWGW0$01 TO     PM219357
//*                                     PWGD0$01                        PM219357
//*  09/10/13   PM156413 KANAI DUTTA    LCS:FIX PRODUCTION PROBLEM WITH PM156413
//*                                     VISION FTP CONTROL CARD         PM156413
//*  03/22/18   PM340710 COGNIZANT      MFTP CHANGES FOR FTP STEP :     P#340710
//*                                     FTPGET                          P#340710
//*  02/14/19   US78207  COGNIZANT      VISION FILE BACK UP AND EMPTY   P#340710
//*                      MAITICH        FILE CREATION MOVED TO PWGB0$V0 P#340710
//*  08/11/23   RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//**********************************************************************        
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//*--------------------------------------------------------------------         
//* FTP STEP TO GET THE FILES FROM THE PAMPAS                                   
//*--------------------------------------------------------------------         
//*                                                                             
//*FTPGET   EXEC PGM=FTP,REGION=2048K,PARM='PAMPAS (EXIT'               P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P11.PWGB0$V0.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSOUT   DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGB0001),DISP=SHR                 P#340710
//*                                                                             
//*RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,FTPGET),PARM='U999'                P#340710
//******************************************************************    RAINCODE
//* CATALOG THE INBOUND FTP FILE                                   *    RAINCODE
//******************************************************************    RAINCODE
//FTPINBND1  EXEC FTPINBND,                                             RAINCODE
//          FTPFILEI=P11.PWGB0$V0.WSMF(+1),                             RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=P11.PWGB0$V0.WSMF(+1),                             RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECL=165                                                   RAINCODE
//*                                                                     RAINCODE
//*--------------------------------------------------------------------         
//* EMPTY FILE CHECK FOR FIX FUND ACCURED DETAIL FILE                   P#340710
//********************************************************************* P#340710
//*FILEMTCK EXEC PGM=JHMTCHEK                                           P#340710
//*SYSUT1   DD  DSN=P11.PWGB0$V0.WSMF(0),DISP=SHR                       P#340710
//*                                                                     P#340710
//EMTCHK02 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=P11.PWGB0$V0.WSMF(+1),DISP=SHR                        RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*RCGEN1   EXEC PGM=RCGEN,PARM=U1001,COND=(4,NE,FILEMTCK)              P#340710
//RCGEN1   EXEC PGM=RCGEN,PARM=U1001,COND=(4,NE,EMTCHK02)               RAINCODE
//*---------------------------------------------------------------------95DL0953
//*AUDIT CHECKS TO COMPARE CURRENT VISION FILE WITH LAST PROCESSED ONE  DS078126
//*                                                                     DS078126
//*ONLY THE BELOW RETURN CODE IS CONSIDERED ACCEPTABLE:                 DS078126
//*               RC=01 - MISMATCH                                      DS078126
//*INVALID RETURN CODES THAT WILL CAUSE A FORCED ABEND ARE:             DS078126
//*               RC=00 - MATCH                                         DS078126
//*               RC=28 - BOTH FILES EMPTY -> CHECK WITH VISION FINANCE DS078126
//*---------------------------------------------------------------------95DL0953
//*COMPARE EXEC PGM=ISRSUPC,PARM=(NOLISTL,LINECMP)                      RAINCODE
//**                                                                    RAINCODE
//*NEWDD DD DSN=P11.PWGB0$V0.WSMF(0),DISP=SHR                           RAINCODE
//*OLDDD DD DSN=P11.PWGB0$V0.WSMF.BKUP(0),DISP=SHR                      RAINCODE
//*                                                                     RAINCODE
//COMPARE EXEC PGM=COMPARE                                              RAINCODE
//FILE1 DD DSN=P11.PWGB0$V0.WSMF(+1),DISP=SHR                            RAINCODE
//FILE2 DD DSN=P11.PWGB0$V0.BKUP.WSMF(0),DISP=SHR                       RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------95DL0953
//RCGENC2 EXEC PGM=RCGEN,REGION=512K,PARM='U999',COND=(6,EQ,COMPARE)    DS078126
//*---------------------------------------------------------------------95DL0953
//*BACKUP VISION FINANCIAL INPUT FILE TO BE USED FOR NEXT RUN'S AUDIT   95DL0953
//*---------------------------------------------------------------------95DL0953
//*COPY   EXEC PGM=SCUP,PARM='SELECT',REGION=256K                       RAINCODE
//**            COND=(0,NE)                                             RAINCODE
//*SYSUT1    DD DSN=P11.PWGB0$V0.WSMF,DISP=SHR                          RAINCODE
//*SYSUT2    DD DSN=P11.PWGB0$V0.WSMF.BKUP(+1),                         RAINCODE
//*             UNIT=PROD1,                                             RAINCODE
//*             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                    RAINCODE
//*             SPACE=(TRK,(60,10),RLSE)                                RAINCODE
//*SYSPRINT  DD SYSOUT=*                                                RAINCODE
//*---------------------------------------------------------------------95DL0953
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//COPY   EXEC PGM=SORT,REGION=256K                                      RAINCODE
//*            COND=(0,NE)                                              RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT  DD SYSOUT=*                                                 RAINCODE
//SORTIN    DD DSN=P11.PWGB0$V0.WSMF,DISP=SHR                           RAINCODE
//SORTOUT   DD DSN=P11.PWGB0$V0.BKUP.WSMF(+1),                          RAINCODE
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     RAINCODE
//             SPACE=(TRK,(60,10),RLSE)                                 RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------95DL0953
//********************************************************************* PM219357
//* WORKSITE MARKETING (ULI-GROUP) - COMMISSION FILE SECTION            PM219357
//* VALIDATE AND CREATE COMMISSION RECORDS OR ERROR RECORDS FROM THE    PM219357
//* VISION FINANCIAL INPUT FILE.                                        PM219357
//*---------------------------------------------------------------------PM219357
//*  P11.PWGB0$V0.WSMF -  VISION FINANCIAL INPUT FLAT FILE              PM219357
//*  P11.PWGB0$V0.WSO1 -  COMMISSION RECORD OUTPUT FILE                 PM219357
//*  P10.PWGB0$V0.WSERR - COMMISSION ERROR REPORT                       PM219357
//*---------------------------------------------------------------------PM219357
//*                                                                     PM219357
//PWGW0143 EXEC PGM=PNOWVSNC,REGION=4M                                  PM219357
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PM219357
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PM219357
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PM219357
//*                                                                     PM219357
//INFLAT   DD  DSN=P11.PWGB0$V0.WSMF,DISP=SHR                           PM219357
//*                                                                     PM219357
//OUTCOMM  DD  DSN=P11.PWGB0$V0.WSO1(+1),DISP=(,CATLG,DELETE),          PM219357
//             LABEL=(,SUL),                                            PM219357
//*             UNIT=PROD1,SPACE=(TRK,(1000,450),RLSE),                 RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(1000,450),RLSE),                  RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               PM219357
//ERRVALD  DD  DSN=P10.PWGB0$V0.WSERR(+1),                              PM219357
//             DISP=(,CATLG,DELETE),                                    PM219357
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//*            DCB=(MODELDCB,DSORG=PS,LRECL=150,RECFM=FBA)              PM219357
//             DCB=(MODELDCB,DSORG=PS,LRECL=151,RECFM=FB)               RAINCODE
//ERRMF    DD  DSN=P10.PWGB0$V0.WSMFERR(+1),                            PM219357
//             DISP=(,CATLG,DELETE),                                    PM219357
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//             DCB=(MODELDCB,LRECL=165,RECFM=FB)                        PM219357
//*                                                                     PM219357
//*  PROFILE EXTRACT                                                    PM219357
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            PM219357
//*                                                                     PM219357
//*  MGROUP VSAM FILE                                                   PM219357
//VSAMGRUP  DD  DSN=VISS2.ISSGROUK,DISP=SHR                             PM219357
//*                                                                     PM219357
//*  GAIF  PROFILE                                                      PM219357
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                    PM219357
//*                                                                     PM219357
//SYSOUT   DD  SYSOUT=*                                                 PM219357
//SYSUDUMP  DD SYSOUT=D                                                 PM219357
//*                                                                     PM219357
//*---------------------------------------------------------------------        
//*  CREATE FORMATTED WORKSITE MARKETING ERROR FILE.                    PM219357
//*         ALL INPUT FIELDS ARE LISTED ON THE ERROR REPORT             PM219357
//*---------------------------------------------------------------------97DL0353
//*                                                                     97DL0353
//*EASYEDIT EXEC PGM=EASYEDIT,REGION=4M,COND=(0,NE),                    PM218443
//EASYEDIT EXEC PGM=EASYEDIT,REGION=4M,                                 PM218443
//            PARM='NA99999'                                            PM219357
//STEPLIB  DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                            PM219357
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                            PM219357
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          PM219357
//INHEAD   DD DSN=SYS2.COMM.CTCLIB(HEADING),DISP=SHR                    PM219357
//INREC    DD DSN=SYS2.COMM.CTCLIB(PNOWSCPY),DISP=SHR                   PM219357
//SUBSET   DD DUMMY                                                     PM219357
//VCSINP01 DD DSN=P10.PWGB0$V0.WSMFERR(+1),DISP=SHR                     PM219357
//OUTREC   DD DSN=P10.PWGB0$V0.WSMFERR1(+1),DISP=(,CATLG,DELETE),       PM219357
//*         UNIT=PRINT,SPACE=(TRK,(150,75),RLSE),                       RAINCODE
//         UNIT=SYSDA,SPACE=(TRK,(150,75),RLSE),                        RAINCODE
//         DCB=(MODELDCB,RECFM=FBA,LRECL=151)                           PM219357
//OUTERR   DD DSN=P10.PWGB0$V0.WSMFERR2(+1),DISP=(,CATLG,DELETE),       PM219357
//*         UNIT=PRINT,SPACE=(TRK,(150,75),RLSE),                       RAINCODE
//         UNIT=SYSDA,SPACE=(TRK,(150,75),RLSE),                        RAINCODE
//         DCB=(MODELDCB,RECFM=FBA,LRECL=151)                           PM219357
//SYSOUT   DD SYSOUT=*                                                  PM219357
//SYSUDUMP DD SYSOUT=D                                                  PM219357
//*                                                                     PM219357
//*---------------------------------------------------------------------PM219357
//*     COMBINE THE FORMATTED WORKSITE ERROR FILES TO PASS TO JESSCUP   PM219357
//*---------------------------------------------------------------------PM219357
//*SCUPEASY EXEC PGM=SCUP,REGION=384K,PARM=SELECT,COND=(0,NE)           PM219357
//*SYSPRINT DD SYSOUT=*                                                 PM219357
//*SYSUT1   DD DSN=P10.PWGB0$V0.WSMFERR1(+1),DISP=SHR                   PM219357
//*         DD DSN=P10.PWGB0$V0.WSMFERR2(+1),DISP=SHR                   PM219357
//*SYSUT2   DD DSN=P10.PWGB0$V0.WSINPUT(+1),                            PM219357
//*            DISP=(,CATLG,DELETE),                                    PM219357
//*            LABEL=(,SUL),                                            PM219357
//*            DCB=(MODELDCB,RECFM=FBA,LRECL=151,BLKSIZE=0),            PM219357
//*            UNIT=PRINT,                                              PM219357
//*            SPACE=(TRK,(30,15),RLSE)                                 PM219357
//*                                                                     PM219357
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SCUPEASY EXEC PGM=SORT,REGION=384K,COND=(0,NE,EASYEDIT)               RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SYSOUT  DD SYSOUT=*                                                   RAINCODE
//SORTIN   DD DSN=P10.PWGB0$V0.WSMFERR1(+1),DISP=SHR                    RAINCODE
//         DD DSN=P10.PWGB0$V0.WSMFERR2(+1),DISP=SHR                    RAINCODE
//SORTOUT  DD DSN=P10.PWGB0$V0.WSINPUT(+1),                             RAINCODE
//            DISP=(,CATLG,DELETE),                                     RAINCODE
//            LABEL=(,SUL),                                             RAINCODE
//            DCB=(MODELDCB,RECFM=FBA,LRECL=151,BLKSIZE=0),             RAINCODE
//*            UNIT=PRINT,                                              RAINCODE
//            UNIT=SYSDA,                                               RAINCODE
//            SPACE=(TRK,(30,15),RLSE)                                  RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------95DL0953
//*        UNCATALOG VISION FINANCIAL INPUT (BASE)                      95DL0953
//*---------------------------------------------------------------------95DL0953
//*                                                                     95DL0953
//PWGW0144 EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE,SCUPEASY)             95DL0953
//SYSPRINT DD  SYSOUT=*                                                 95DL0953
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0112),DISP=SHR                  95DL0953
//*                                                                     95DL0953
//*---------------------------------------------------------------------95DL0953
//*  CREATE EMPTY GENERATION 1 OF THE VISION FINANCIAL INPUT FILE       95DL0953
//*  MTCOMM1 - VISION FINANCIAL INPUT FLAT FILE                         95DL0953
//*---------------------------------------------------------------------95DL0953
//*MTCOMM1  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P11.PWGB0$V0.WSMF.G0001V00,                         RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//**            SPACE=(TRK,1),                                          RAINCODE
//*             SPACE=(TRK,(60,10),RLSE),                               RAINCODE
//*             DCB=(MODELDCB,RECFM=FB,LRECL=165,DSORG=PS)              RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**                                                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH IEFBR14                                    RAINCODE
//*---------------------------------------------------------------------RAINCODE
//MTCOMM1  EXEC  PGM=IEFBR14,REGION=512K,                               RAINCODE
//                       COND=(0,NE,PWGW0144)                           RAINCODE
//*                                                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUT1       DD  DSN=P11.PWGB0$V0.WSMF.G0001V00,                      RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//*            SPACE=(TRK,1),                                           RAINCODE
//             SPACE=(TRK,(60,10),RLSE),                                RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=165,DSORG=PS)               RAINCODE
//*                                                                     RAINCODE
//********************************************************************* PM219357
//*                       INFOPAC STEPS                               * PM219357
//*                                                                   * PM219357
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * PM219357
//*                                                                   * PM219357
//********************************************************************* PM219357
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGBIP01',              
//         PFIX1='VDEB2.PWGB0$V0',RUN='PWGBCD01',SYSOUT='*',                    
//         PFIX2='P10.PWGB0$V0'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGB0$V0),FREE=CLOSE                           
//*                                                                             
//**********************************************************************        
//* RIS1O280     COMMISSION ERROR REPORT - MOVED TO THIS JOB          *         
//**********************************************************************        
//INFOPAC.RIS1O280 DD  DSN=P10.PWGB0$V0.WSERR(+1),DISP=SHR                      
//*                                                                             
//*********************************************************************         
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGB0$V0.WSERR(+1),                                  P#454138
//       INFRM=FRM1                                                     P#454138
//                                                                      P#454138
//                                                                      P#454138
 