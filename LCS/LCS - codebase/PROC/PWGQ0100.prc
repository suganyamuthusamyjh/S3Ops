//PWGQ0100 PROC                                                         00010002
//******************************************************************************
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  10/22/19 PPM340710  CTS    :JH INS MANAGED FILE TRANSFER PROJECT   P#340710
//*  10/17/11    64939   CTS            COMPILER UPGRADE -              CTS64939
//*                                     ADDED NEW STEPLIB               CTS64939
//*                                     SYSC090.COBRPTWR.PROD.TCXRRUN   CTS64939
//*  11/26/09   09-56601 SHRISHANT      ADDED RCGEN STEP FOR THE        SD056601
//*                                     FTP STEP.                       SD056601
//*  10/25/02   02-2852  G. VOGLER      ADD STEPS FOR EXECUTION OF THE  02GV2852
//*                                     CONTRACT REINSURANCE QUARTERLY  02GV2852
//*                                     REPORT BEGINNING WITH PWGQ0140  02GV2852
//*  10/01/90   PR 169   M. FELIZARDO   CHANGE PROC TO ACCOMODATE       169MCF90
//*                                     GLEMIS ACCOUNTING SYSTEM        169MCF90
//*  08/11/23   RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*---------------------------------------------------------------------00020000
//****     LAST UPDATED BY SUE GRAY ON 7/88 FOR PR174                   174SG788
//****     STEP PWGQ0100 DELETED                                        174SG788
//****     NEW DATASET FOR SYSUT2 IN STEP PWGQ0100                      174SG788
//*---------------------------------------------------------------------00020000
//****     THIS IS A QUARTERLY JOB WHOSE PURPOSE IS TO BACK UP          00030000
//****        GAAP COMPENSATION FILES FOR GENERAL AGENTS.               00040000
//*---------------------------------------------------------------------00050000
//****     BACK UP YEAR-TO-DATE FILE FOR END OF LAST QUARTER            00060000
//****     DELETED FOR PR174 - NOW IN PROC PWCQ0100                     174SG788
//*---------------------------------------------------------------------00170000
//****     BACK UP QUARTER-TO-DATE FILE FOR END OF LAST QUARTER         00180000
//*                                                                     00190000
//*PWGQ0110 EXEC PGM=SCUP,PARM='SELECT',REGION=128K                     RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$04.WGQSM(0),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P11.PWGQ0$01.WGQSMB(+1),DISP=(,CATLG,DELETE),       RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             UNIT=TAPEA,                                             RAINCODE
//*             DCB=(MODELDCB,LRECL=62,BLKSIZE=3782,RECFM=FB)           RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGQ0110 EXEC PGM=SORT,REGION=128K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$04.WGQSM(0),DISP=SHR                       RAINCODE
//SORTOUT  DD  DSN=P11.PWGQ0$01.WGQSMB(+1),DISP=(,CATLG,DELETE),        RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             UNIT=TAPEA,                                              RAINCODE
//             DCB=(MODELDCB,LRECL=62,BLKSIZE=3782,RECFM=FB)            RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------00290000
//****     BACK UP SAME QUARTER-TO-DATE FILE FOR VITAL RECORDS          00300000
//*                                                                     00310000
//*PWGQ0120 EXEC PGM=SCUP,PARM='SELECT',REGION=128K                     RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$04.WGQSM(0),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P11.PWGQ0$01.WGQVR(+1),DISP=(,CATLG,DELETE),        RAINCODE
//*             UNIT=TAPEA,                                             RAINCODE
//*             DCB=(MODELDCB,LRECL=62,BLKSIZE=3782,RECFM=FB)           RAINCODE
//*                                                                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGQ0120 EXEC PGM=SORT,REGION=128K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$04.WGQSM(0),DISP=SHR                       RAINCODE
//SORTOUT  DD  DSN=P11.PWGQ0$01.WGQVR(+1),DISP=(,CATLG,DELETE),         RAINCODE
//             UNIT=TAPEA,                                              RAINCODE
//             DCB=(MODELDCB,LRECL=62,BLKSIZE=3782,RECFM=FB)            RAINCODE
//*                                                                     RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------00410000
//*****           CREATE DUMMY QUARTER-TO-DATE FILE                     00590000
//*****            FOR FIRST CYCLE OF NEW QUARTER.                      00600000
//*****  THIS WILL BE USED AS INPUT TO PWGW0$04, STEP PWGW0430.         00610012
//*****  ALTHOUGH THIS DATASET IS CREATED WEEKLY IN PWGW0$04,           00611012
//*****  STEP PWGW0430, IT MUST BE DUMMIED OUT AT THE START OF          00612012
//*****  EACH NEW QUARTER.                                              00613004
//*                                                                     00620000
//*PWGQ0130 EXEC PGM=SCUP,PARM='SELECT',REGION=128K,COND=(0,NE,PWGQ0110)RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$04.WGQSM(+1),DISP=(,CATLG,DELETE),        RAINCODE
//*             UNIT=PROD1,                                             RAINCODE
//*             SPACE=(TRK,(2,2),RLSE),                                 RAINCODE
//*             DCB=(MODELDCB,LRECL=62,BLKSIZE=3782,RECFM=FB)           RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*---------------------------------------------------------------------RAINCODE
//PWGQ0130 EXEC PGM=SORT,REGION=128K,COND=(0,NE,PWGQ0110)               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT  DD  DSN=P11.PWGW0$04.WGQSM(+1),DISP=(,CATLG,DELETE),         RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(2,2),RLSE),                                  RAINCODE
//             DCB=(MODELDCB,LRECL=62,BLKSIZE=3782,RECFM=FB)            RAINCODE
//SYSIN   DD *                                                          RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------00690000
//*    EXECUTION OF THE QUARTERLY CONTRACT REINSURANCE REPORT.          02GV2852
//*    THE JOB TAKES IN ALL GENERATIONS OF THE PWGW0$01.WWG8MQ FILE     02GV2852
//*    AND A REPORT FILE IS PRODUCED.  IN FOLLOWING STEPS THE FILE      02GV2852
//*    IS FTP TO THE FELIX SERVER AND THE WWG8MQ FILES ARE DELETED.     02GV2852
//*---------------------------------------------------------------------00690000
//*                                                                     02GV2852
//PWGQ0140 EXEC PGM=PWGQREIN,REGION=1024K                               02GV2852
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           02GV2852
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           02GV2852
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         02GV2852
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//*                                                                     02GV2852
//SYSOUT   DD  SYSOUT=*                                                 02GV2852
//SYSUDUMP DD  SYSOUT=V                                                 02GV2852
//*                                                                     02GV2852
//INCOMM   DD  DSN=P11.PWGW0$01.WWG8MQ,                                 02GV2852
//             DISP=SHR                                                 02GV2852
//INGADG   DD  DSN=DE1.DGAPC$00.GADG.Y2K(0),                                    
//             DISP=SHR                                                         
//OUTCOMM  DD  DSN=P11.PWMM0$01.REINSUR.RPT(+1),                        02GV2852
//             DISP=(,CATLG,DELETE),                                    02GV2852
//             SPACE=(TRK,(20,5),RLSE)                                  02GV2852
//SYSPRINT DD  SYSOUT=*                                                 02GV2852
//SYSOUT   DD  SYSOUT=*                                                 02GV2852
//SYSUDUMP DD  SYSOUT=D                                                 02GV2852
//*                                                                     02GV2852
//*FTP01    EXEC PGM=FTP,REGION=2048K,COND=(0,NE,PWGQ0140),             P#340710
//*           PARM='FELIX'                                              P#340710
//*STEPLIB  DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         P#340710
//*SYSTCPD  DD DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR             P#340710
//*SYSFTPD  DD DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR             P#340710
//*                                                                     02GV2852
//*NETRC    DD DSN=P12.PWMM0$01.NETRC,DISP=SHR                          P#340710
//*OUTPUT   DD SYSOUT=*                                                 P#340710
//*INPUT    DD DSN=SYS2.COMM.CTCLIB(PWMM0104),DISP=SHR                  P#340710
//*SYSMDUMP DD SYSOUT=*                                                 P#340710
//*SYSPRINT DD SYSOUT=*                                                 P#340710
//*                                                                     02GV2852
//*RCGEN2   EXEC PGM=RCGEN,COND=(0,EQ,FTP01),PARM='U012'                P#340710
//*                                                                     02GV2852
//*FTP02    EXEC PGM=FTP,REGION=2048K,COND=(0,NE,PWGQ0140),             P#340710
//*          PARM='FELIX (EXIT'                                         P#340710
//*STEPLIB  DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         P#340710
//*SYSTCPD  DD DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR             P#340710
//*SYSFTPD  DD DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR             P#340710
//*                                                                     02GV2852
//*NETRC    DD DSN=P12.PWMM0$01.NETRC,DISP=SHR                          P#340710
//*OUTPUT   DD SYSOUT=*                                                 P#340710
//*INPUT    DD DSN=SYS2.COMM.CTCLIB(PWMM0105),DISP=SHR                  P#340710
//*SYSMDUMP DD SYSOUT=*                                                 P#340710
//*SYSPRINT DD SYSOUT=*                                                 P#340710
//*                                                                     02GV2852
//FTP02   EXEC FTPSMFTP,REGION=2048K,                                   P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMM0105)                             P#340710
//*                                                                     02GV2852
//*RCGEN1   EXEC PGM=RCGEN,COND=(0,EQ,FTP02),PARM='U012'                02GV2852
//RCGEN1   EXEC PGM=RCGEN,COND=(0,EQ,FTP02.MFTPROD),PARM='U012'         P#340710
//*                                                                     020V2852
//*    DELETE THE WWG8MQ FILES FOR BEGINNING OF NEXT CYCLE              02GV2852
//CLEANUP2 EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE,PWGQ0140)             02GV2852
//SYSPRINT DD  SYSOUT=*                                                 02GV2852
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGQ0100),DISP=SHR                  02GV2852
//*                                                                             
