//PPXD0$1A JOB (D13171,0,AFS),'ïCREATE-M-VSAM ',MSGLEVEL=(1,1),         P       
//*                                                                             
//   MSGCLASS=Z,CLASS=N,                                                        
//             USER=@PPXD00                                             P       
/*JOBPARM S=C090,R=C03C                                                         
//*        EXEC OPRERUN  
//*
//CLEAN1  EXEC PGM=IDCAMS
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
  DEL   'P12.PPXD0$01.AGTLKP.INSFILE' PURGE
  DEL   'P12.PPXD0$01.AGTLKP.DELFILE' PURGE
  DEL   'P12.PPXD0$01.AGTLKP.MATFILE' PURGE
  DEL   'P12.PPXD0$01.AGTLKP.UPDFILE' PURGE
  DEL   'P12.PPXD0$01.AGTLKP.FINFILE' PURGE
  SET MAXCC=0
//*
//*******************************************************************
//*     SORT STEP TO CREATE AGENT LOOKUP DELTA FILE
//*******************************************************************
//STEP010  EXEC PGM=SORT,COND=(0,NE)
//SORTJNF1 DD DSN=P12.PPXD0$01.AGTLKP(-1),DISP=SHR
//SORTJNF2 DD DSN=P12.PPXD0$01.AGTLKP(0),DISP=SHR
//SORTOUT  DD DSN=P12.PPXD0$01.AGTLKP.INSFILE,
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(200,100),RLSE),
//            DCB=(LRECL=73)
//SYSOUT   DD SYSOUT=*
//SYSIN DD *
  SORT FIELDS=COPY
  JOINKEYS FILES=F1,FIELDS=(01,06,A)
  JOINKEYS FILES=F2,FIELDS=(01,06,A)
  JOIN UNPAIRED,F2,ONLY
  REFORMAT FIELDS=(F2:01,72)
  OUTREC FIELDS=(01,72,C'I')
/*
//STEP020  EXEC PGM=SORT,COND=(0,NE)
//SORTJNF1 DD DSN=P12.PPXD0$01.AGTLKP(-1),DISP=SHR
//SORTJNF2 DD DSN=P12.PPXD0$01.AGTLKP(0),DISP=SHR
//SORTOUT  DD DSN=P12.PPXD0$01.AGTLKP.DELFILE,
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(200,100),RLSE),
//            DCB=(LRECL=73)
//SYSOUT   DD SYSOUT=*
//SYSIN DD *
  SORT FIELDS=COPY
  JOINKEYS FILES=F1,FIELDS=(01,06,A)
  JOINKEYS FILES=F2,FIELDS=(01,06,A)
  JOIN UNPAIRED,F1,ONLY
  REFORMAT FIELDS=(F1:01,72)
  OUTREC FIELDS=(01,72,C'D')
/*
//STEP030  EXEC PGM=SORT,COND=(0,NE)
//SORTJNF1 DD DSN=P12.PPXD0$01.AGTLKP(-1),DISP=SHR
//SORTJNF2 DD DSN=P12.PPXD0$01.AGTLKP(0),DISP=SHR
//SORTOUT  DD DSN=P12.PPXD0$01.AGTLKP.MATFILE,
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(200,100),RLSE),
//            DCB=(LRECL=73)
//SYSOUT   DD SYSOUT=*
//SYSIN DD *
  SORT FIELDS=COPY
  JOINKEYS FILES=F1,FIELDS=(01,72,A)
  JOINKEYS FILES=F2,FIELDS=(01,72,A)
  REFORMAT FIELDS=(F1:01,72) 
  OUTREC FIELDS=(01,72,C'M')  
/*
//STEP040  EXEC PGM=SORT,COND=(0,NE)
//SORTJNF1 DD DSN=P12.PPXD0$01.AGTLKP(0),DISP=SHR
//SORTJNF2 DD DSN=P12.PPXD0$01.AGTLKP.MATFILE,DISP=SHR
//         DD DSN=P12.PPXD0$01.AGTLKP.INSFILE,DISP=SHR 
//SORTOUT  DD DSN=P12.PPXD0$01.AGTLKP.UPDFILE,
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(200,100),RLSE),
//            DCB=(LRECL=73)
//SYSOUT   DD SYSOUT=*
//SYSIN DD *
  SORT FIELDS=COPY
  JOINKEYS FILES=F1,FIELDS=(01,06,A)
  JOINKEYS FILES=F2,FIELDS=(01,06,A)
  JOIN UNPAIRED,F1,ONLY
  REFORMAT FIELDS=(F1:01,72)  
  OUTREC FIELDS=(01,72,C'U')
/*
//STEP050  EXEC PGM=SORT,COND=(0,NE)
//SORTIN   DD DSN=P12.PPXD0$01.AGTLKP.INSFILE,DISP=SHR 
//         DD DSN=P12.PPXD0$01.AGTLKP.DELFILE,DISP=SHR
//         DD DSN=P12.PPXD0$01.AGTLKP.UPDFILE,DISP=SHR 
//SORTOUT  DD DSN=P12.PPXD0$01.AGTLKP.FINFILE,
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(200,100),RLSE),
//            DCB=(LRECL=73)
//SYSOUT   DD SYSOUT=*
//SYSIN DD *
  SORT FIELDS=COPY
//* 
//*====================================================================*        
//* PNOWMGVP -LOAD DELTA AGENT FILE TO DB2 AGENT_LOOKUP TABLE                *        
//*====================================================================*        
//STEP60 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60,COND=(0,NE)                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYS1.LINKLIB,DISP=SHR    
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//*                                                                             
//AGCYFILE DD  DSN=P12.PPXD0$01.AGTLKP.FINFILE,DISP=SHR                                                                                                                                                              
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  *
  DSN SYSTEM(DB21) RETRY(0) TEST(0)                                             
  RUN PROGRAM(PNOWMGVP) PLAN(PNOWERA)                                          
  END                          
//* 
//*******************************************************************           
//* LOAD AGENT_LOOKUP TABLE                                             MJ040193
//*******************************************************************           
//*                                                                             
//*LOADA EXEC DB2JPLOA,SIZE=0M,SYSTEM='DB21',TIME=0,                     MJ040193
//*          UID='AGTLLOAD',                                             MJ040193
//*          SYSREC='P12.PPXD0$01.AGTLKP(0)',                            MJ040193
//*          SYSERR='P12.PPXD0$01.AGTLKP.SYSERR.T',                      MJ040193
//*          SYSMAP='P12.PPXD0$01.AGTLKP.SYSMAP.T',                      MJ040193
//*          SYSDISC='P12.PPXD0$01.AGTLKP.SYSDISC.T',                    MJ040193
//*          SYSUT1='P12.PPXD0$01.AGTLKP.SYSUT1.T',                      MJ040193
//*          SORTOUT='P12.PPXD0$01.AGTLKP.SORTOUT.T'                     MJ040193
//*DSNUPROC.SYSIN DD  DSN=SYS2.COMM.CTCLIB(LOADAGTL),DISP=SHR            MJ040193
//*                                                                             
//*****                                                                 MJ040193
//*****      MAKE IMAGE COPY OF THE 'AGENT_LOOKUP' TABLE                MJ040193
//*****                                                                 MJ040193
//*PRMIMG   EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=PPXD0$01,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI108)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M8)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.PPXD0$01.AGTLKP.FIC(+1),                RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(1000,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.PPXD0$01.AGTLKP.FIC.CPY(+1),            RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//*                                                                     RAINCODE
//BKUPSTE8 EXEC PGM=BKUPDB,PARM='CMS.TAGENT_LOOKUP'                     RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*****                                                                 MJ040193
//********************************************************************* DS080706
//*****  MGROUP AUTOMATION PROJECT STEPS ADDED AT THE END OF THE PROC * DS080706
//*****    CONVERT FLAT FILE TO SEMI-COLON DELIMITED FILE             * DS080706
//********************************************************************* DS080706
//COMMDEL  EXEC PGM=PNOWMGVS,REGION=4096K                               DS080706
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           DS080706
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           DS080706
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         DS080706
//SYSPRINT DD  SYSOUT=*                                                 DS080706
//MGROUP   DD  DSN=P11.PPXD0$01.MGROUP,DISP=SHR,                        DS080706
//             LABEL=(,SUL)                                             DS080706
//DELMMGRP DD  DSN=P12.PPXD0$01.MVSAM.COMMADEL(+1),                     DS080706
//             DISP=(,CATLG,DELETE),                                    DS080706
//*             UNIT=PROD1,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(100,10),RLSE),                               DS080706
//             DCB=(MODELDCB,DSORG=PS,LRECL=948,RECFM=FB)               DS080706
//SYSOUT   DD  SYSOUT=*                                                 DS080706
//*                                                                     DS080706
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE  P12.PPXD0$01.MVSAM.COMMADEL
//*---------------------------------------------------------------------  
//EMTCHK01 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=P12.PPXD0$01.MVSAM.COMMADEL(+1),DISP=SHR             RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK01),EVEN),PARM='U999'                 
//*  
//*FTPCOMD  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PPXD0107),DISP=SHR                 P#340710
//*** CD MGROUP_COMPENSATION                                            DS080706
//*** DIR                                                               DS080706
//*** PUT 'P12.PPXD0$01.MVSAM.COMMADEL(0)' MVSAM_Daily.txt              DS080706
//*** QUIT                                                              DS080706
//FTPCOMD  EXEC FTPSMFTP,REGION=2048K,                                  SEP2026
//         NETRC=IS2.COMMMGRP.NETRC,                                    SEP2026
//         INPUT=SYS2.COMM.CTCLIB(PPXD0107)                             SEP2026
//*                                                                     SEP2026
//*RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMD)            SEP2026
//RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPCOMD.MFTPROD)     SEP2026
//*                                                                     DS080706
//********************************************************************  PM231100
//* HEADER RECORDS CHECKED FOR AUDITING PURPOSES FOR WEALTH             PM231100
//* TAKES IN .MFCW BASE.  !! IF RESTARTING, LOOK AT STEPS BELOW !!      PM231100
//********************************************************************  PM231100
//*BALANCE  EXEC PGM=PNOWMFCA,REGION=4096K,PARM='COM   P',COND=EVEN     PM304619
//*BALANCE  EXEC PGM=PNOWMFCA,REGION=4096K,PARM='COM   P'               PM304619
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          PM231100
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          PM231100
//*VERIFY   DD  DSN=P19.COMMXXXX.MFCW,DISP=SHR                          PM231100
//*MSD      DD  DSN=P19.COMMXXXX.SIIMFCW(0),DISP=SHR                    PM231100
//*PREVTRLR DD  DSN=P12.PPXD0$01.MFC.WLTHTRLR(0),DISP=SHR               PM231100
//*OUTTRLR  DD  DSN=P12.PPXD0$01.MFC.WLTHTRLR(+1),DISP=(,CATLG,DELETE), PM231100
//*             SPACE=(TRK,(1,1),RLSE),DCB=MODELDCB                     PM231100
//*OUTLCS   DD  DSN=P12.PPXD0$01.MFC.WLTHLCS(+1),DISP=(,CATLG,DELETE),  PM231100
//*             SPACE=(TRK,(1000,50),RLSE),DCB=MODELDCB                 PM231100
//*OUTSII   DD  DSN=P12.PPXD0$01.MFC.WLTHSII(+1),DISP=(,CATLG,DELETE),  PM231100
//*             SPACE=(TRK,(1000,50),RLSE),DCB=MODELDCB                 PM231100
//*SYSUDUMP DD  SYSOUT=D                                                PM231100
//*SYSABOUT DD  SYSOUT=*                                                PM231100
//*SYSDBOUT DD  SYSOUT=*                                                PM231100
//*SYSOUT   DD  SYSOUT=*                                                PM231100
//*                                                                     PM231100
//********************************************************************  PM231100
//* EMAIL1  -  EMAIL NOTIFICATION IF THE MFC-NSCC FILES ARE EMPTY    *  PM231100
//********************************************************************  PM231100
//*MAIL1    EXEC PGM=IKJEFT1B,REGION=4096K,COND=(4,NE,BALANCE)          PM231100
//*SYSEXEC  DD DISP=SHR,DSN=TSO.SSS.REXXLIB                             PM231100
//*SYSPRINT DD SYSOUT=*                                                 PM231100
//*SYSTSPRT DD SYSOUT=*                                                 PM231100
//*INSTRUCT DD DSN=SYS2.COMM.CTCLIB(PWMD0014),DISP=SHR                  PM231100
//*SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(PWMD1EML),DISP=SHR                  PM231100
//*                                                                     PM231100