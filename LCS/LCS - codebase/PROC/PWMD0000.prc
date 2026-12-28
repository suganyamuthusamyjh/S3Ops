//**********************************************************************00010021
//**********************************************************************00010021
//*                                                                    *00100022
//*  PROC:  PWMD0000                                                   *00030022
//*                                                                    *00040022
//*  PRODUCTION JOB: PWMD0$01                                          *00050022
//*                                                                    *00060022
//*  APPLICATION: LIFE COMMISSIONS                                     *00070022
//*                                                                    *00080022
//*                                                                    *00080022
//*  WHEN RUN:  DAILY                                                  *00090022
//*                                                                    *00100022
//*  PROJECT LEADER:  LINDA TOOMEY                                     *00110022
//*                                                                    *00150139
//*  FUNCTION:  1) VALIDATE AND CONVERT FILES RECEIVED FROM DATALIFE   *00150139
//*                INTO PNO MASTER RECORDS                             *00150139
//*             2) BACKUP THE INPUT FILES                              *00150139
//*             3) VALIDATE MASTER RECORDS FILE BUILT BY LIFEPRO       *01OF0668
//*             4) BACKUP LIFEPRO FEED                                 *01OF0668
//*                                                                    *00150139
//*---------------------------------------------------------------------00150239
//*                                                                     00150339
//*   EFF/REV    PR.      CHGD                                          00150439
//*    DATE      NO.      BY                  REASON                    00150539
//*  --------  --------  -----------    ------------------------        00150639
//*  01/20/25  012025    COGNIZANT-     CONVERSION CHANGES FOR LCS      SA012025
//*                      SAI HYNDAVI                                    SA012025
//*                      (LUMBUSA)                                      SA012025
//*  11/13/17  400627    SOMASHIS  -    COMPARE THE PREVIOUS NIGHT'S WMAPM400627
//*                      (CHATSOM) -    HEADER RECORD TO THE CURRENT    PM400627
//*                      COGNIZANT      NIGHT'S WMA HEADER RECORD TO    PM400627
//*                                     INSURE THEY ARE NOT DUPLCATES.  PM400627
//*                                     NEW JOB PWVD0$01 IS INTRODUCED  PM400627
//*                                     FOR THIS. ALL THE AUDIT,        PM400627
//*                                     VALIDATION AND CORRESPONDING    PM400627
//*                                     RCGEN STEPS FOR DATALIFE FEEDS  PM400627
//*                                     HAVE BEEN MOVED TO THE NEW JOB. PM400627
//*                                     FILE NAMES HAVE BEEN MODIFIED   PM400627
//*                                     ACCORDINGLY.                    PM400627
//*  11/16/15  261016    ANKANA SAHA    REMOVE BUSINESS CUSTOMERS FROM  PM261016
//*                                     NOTIFICATION OF LATE LIFEPRO    PM261016
//*                                     FILE FROM MONDAY TO THURSDAY.   PM261016
//*  06/15/15  235915    VINIT KUMAR    AUTOMATE RELEASE OF JOB IF      PM235915
//*                                     LIFEPRO FILE IS NOT RECEIVED    PM235915
//*                                     BY 2:30 ON SATURDAY             PM235915
//*  03/13/98  970864    IMR            Y2K                                     
//*  07/10/98  98RJ0698  RPJ            REMOVE EXPAND BRIDGES           98RJ0698
//*                                     CHANGEMAN PACKAGE: RPRC000583   98RJ0698
//*  07/25/01  01OF0668  BIMAL          ADD VALIDATION & BACKUP OF      01OF0668
//*                                     LIFEPRO FEED.                   01OF0668
//*  06/02/03  03RJ4038  R. JEROME      PROCESS A BALANCING RECORD      03RJ4038
//*                                     FROM LIFEPRO.  REMOVE SCEERUN   03RJ4038
//*                                     LIB (ALREADY IN LINKLIST)       03RJ4038
//*  06/03/03  03RJ4842  R. JEROME      CLEANUP BASE IN DISP PARAMETER  03RJ4842
//*  08/14/09  09-47238  ASHAY A        ADDED AUDIT STEPS FOR DATALIFE *AA047238
//*                                     PRODUCTS ESTATE PROTECTION     *AA047238
//*                                     (EPCM) & MGROUP COLI (CLCM).   *AA047238
//*  01/19/11  CQI69517  MANDOSA        INCREASE THE SPACE TO AVOID    *CQI69517
//*                                     SPACE ABEND PROBLEM            *CQI69517
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT, IKJEFT1B  RAINCODE
//*                                     TO XMITIP SUPPORT IN RAINCODE.  RAINCODE
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 00001011
//SCRTCH1  EXEC PGM=IDCAMS,REGION=4096K                                 00002018
//SYSPRINT DD  SYSOUT=*                                                 00002218
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0001),DISP=SHR                  00002318
//*                                                                     00002418
//**********************************************************************AA047238
//*                                                                     00005718
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 00001011
//*  CONVERT DATALIFE ESTATE PROTECTION FILE FOR COMMISSIONS SYSTEM     00005918
//*                                                                     00005718
//****         CONVERT DATALIFE FILE TO PNO MASTERS FOR COMMISSIONS     00006218
//***     EXEC  PGM=PNOTDS10,REGION=384K,PARM='XXXXMM0DD0YY'            00006318
//***             PARM FORMAT 'XXXX' ANY ALPHAS                         00006418
//***                         'MM0DD0YY' MONTH0DAY0YEAR (ALL NUMERIC)   00006518
//*                                                                     00005718
//* P10.PWMD0$01.PDDC.T - DATE FILE                                     00005718
//* P11.PWMD0$01.PDLC.T - CONVERTED MASTERS (USED BY PWMD0$01)          00005718
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 00001011
//CLEAN1   EXEC PGM=IDCAMS                                              SA012025
//SYSPRINT DD  SYSOUT=*                                                 SA012025
//SYSIN    DD  *                                                        SA012025
  DEL   'VL2.VCOMDR$A.PVUL.LABEL' PURGE                                 SA012025
  SET MAXCC=0                                                           SA012025
//*                                                                     SA012025
//CRLABL1  EXEC PGM=PWVULLBL,REGION=4096K,COND=(0,NE)                   SA012025        
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           SA012025       
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           SA012025        
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         SA012025        
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                    SA012025
//LABLMAST DD  DSN=VL2.VCOMDR$A.PVUL.LABEL,DISP=(,CATLG,DELETE),        SA012025       
//             LABEL=(,SUL),SPACE=(TRK,(01,01),RLSE),                   SA012025        
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   SA012025        
//SYSOUT   DD  SYSOUT=*                                                 SA012025        
//SYSUDUMP DD  SYSOUT=D                                                 SA012025        
//*                                                                     SA012025        
//CONVRT1 EXEC  PGM=PNOTDS10,REGION=4096K                               PM400627
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,                                   00003318
//             DISP=SHR                                                 00003318
//          DD DSN=SYS2.COMM.LINKLIB,                                   00003318
//             DISP=SHR                                                 00003318
//SYSUDUMP  DD SYSOUT=D                                                 00006718
//SYSPRINT  DD SYSOUT=*                                                 00006818
//SYSOUT    DD SYSOUT=*                                                 00006818
//*                                                                     00007518
//DLIFEFYL  DD DSN=P10.PWVD0$01.PDVC.T,                                 00007518
//             DISP=SHR                                                 00007118
//*                                                                     00007518
//DLIFDATE  DD DSN=P10.PWMD0$01.PDDC.T,                                 00007518
//             UNIT=SYSDA,                                              00007418
//             DISP=(,CATLG,DELETE),                                    00007318
//             SPACE=(TRK,(1,1),RLSE),                                  00007418
//             DCB=(RECFM=FB,LRECL=601,DSORG=PS)                        00007518
//*                                                                     00007518
//*MASTOUTS  DD DSN=P11.PWMD0$01.PDLC.T,                                00007518
//MASTOUTS  DD DSN=P11.PWMD0$01.PDLC.T1,                                00007518
//             UNIT=SYSDA,                                              00007918
//             LABEL=(,SUL),                                            00007818
//             DISP=(,CATLG,DELETE),                                    00007718
//             SPACE=(TRK,(60,10),RLSE),                                00008118
//*            DCB=(RECFM=U,BLKSIZE=4253)                                       
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//*                                                                             
//*******************************************************************           
//SORT     EXEC PGM=SORT                                                01920000
//SORTIN   DD  DSN=P11.PWMD0$01.PDLC.T1,DISP=SHR                        01920000
//SORTOUT  DD  DSN=P11.PWMD0$01.PDLC.T,                                 01920000
//             DISP=(,CATLG,DELETE),                                    01920000
//             SPACE=(CYL,(60,10),RLSE),                                01920000
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      01920000
//SYSOUT   DD  SYSOUT=*                                                 01920000
//SYSPRINT DD  SYSOUT=*                                                 01920000
//SYSIN    DD  *                                                        01920000
      SORT FIELDS=COPY,SKIPREC=1                                        01920000
//*                                                                     01930000
//******                                                                00008418
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 00001011
//*     BACKUP DATALIFE (ESTATE PROTECTION) COMMISSION FILES            00008618
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 00001011
//*COPY1C  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY1C  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE,CONVRT1)                                      00008818
//*                                                                     00008818
//SYSUDUMP  DD SYSOUT=D                                                 00008918
//SYSPRINT  DD SYSOUT=*                                                 00009018
//SYSOUT    DD SYSOUT=*                                                 00009118
//*                                                                     00008818
//*SYSUT1    DD DSN=P11.UESTP$D1.EPCM,           **BASE**               RAINCODE
//SORTIN    DD DSN=P11.UESTP$D1.EPCM,                                   RAINCODE
//             DISP=SHR                                                 00009518
//*                                                                     00008818
//*SYSUT2    DD DSN=P11.PWMD0$01.PDBC(+1),                              RAINCODE
//SORTOUT    DD DSN=P11.PWMD0$01.PDBC(+1),                              RAINCODE
//             UNIT=SYSDA,                                              00009818
//             DISP=(,CATLG,DELETE),                                    00009718
//             SPACE=(TRK,(60,10),RLSE),                                00009918
//             DCB=(MODELDCB,RECFM=FB,LRECL=601,DSORG=PS)               00010018
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                     00008818
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//* CONVERT DATALIFE COLI MGROUP RECORDS TO PNO MASTERS FOR COMMISSIONS.094MCF92
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//*                                                                     094MCF92
//CONVRT3 EXEC PGM=PNOTDS30,REGION=4096K                                PM400627
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,                                   00003318
//             DISP=SHR                                                 00003318
//          DD DSN=SYS2.COMM.LINKLIB,                                   00003318
//             DISP=SHR                                                 00003318
//*                                                                     094MCF92
//SYSUDUMP  DD SYSOUT=D                                                 094MCF92
//SYSPRINT  DD SYSOUT=*                                                 094MCF92
//SYSOUT    DD SYSOUT=*                                                 094MCF92
//*                                                                     094MCF92
//DLIFRECS  DD DSN=P10.PWVD0$01.PDVCO.T,                 *VALID MCOLI*  PM400627
//             DISP=SHR                                                 094MCF92
//*                                                                     094MCF92
//*MASTOUTS  DD DSN=P11.PWMD0$01.PDLCO.T,                *MCOLI MASTERS*094MCF92
//MASTOUTS  DD DSN=P11.PWMD0$01.PDLCO.T1,                *MCOLI MASTERS*094MCF92
//             UNIT=SYSDA,                                              094MCF92
//             LABEL=(,SUL),                                            094MCF92
//             DISP=(,CATLG,DELETE),                                    094MCF92
//             SPACE=(TRK,(60,10),RLSE),                                094MCF92
//*             DCB=(RECFM=U,BLKSIZE=4253)                              094MCF92
//            DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                       RAINCODE
//*                                                                     094MCF92
//*******************************************************************           
//SORT     EXEC PGM=SORT                                                01920000
//SORTIN   DD  DSN=P11.PWMD0$01.PDLCO.T1,DISP=SHR                       01920000
//SORTOUT  DD  DSN=P11.PWMD0$01.PDLCO.T,                                01920000
//             DISP=(,CATLG,DELETE),                                    01920000
//             SPACE=(CYL,(60,10),RLSE),                                01920000
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      01920000
//SYSOUT   DD  SYSOUT=*                                                 01920000
//SYSPRINT DD  SYSOUT=*                                                 01920000
//SYSIN    DD  *                                                        01920000
      SORT FIELDS=COPY,SKIPREC=1                                        01920000
//*                                                                     01930000
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//* BACKUP DATALIFE MGROUP COLI COMMISSION FILES                        094MCF92
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//*                                                                     094MCF92
//*COPY2C  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY2C  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE,CONVRT1)                                      094MCF92
//*                                                                     094MCF92
//SYSUDUMP  DD SYSOUT=D                                                 094MCF92
//SYSPRINT  DD SYSOUT=*                                                 094MCF92
//SYSOUT    DD SYSOUT=*                                                 094MCF92
//*                                                                     094MCF92
//*SYSUT1    DD DSN=P11.UCOLI$D1.CLCM,           **BASE**               RAINCODE
//SORTIN    DD DSN=P11.UCOLI$D1.CLCM,                                   RAINCODE
//             DISP=SHR                                                 094MCF92
//*                                                                     094MCF92
//*SYSUT2    DD DSN=P11.PWMD0$01.PDBCO(+1),                             RAINCODE
//SORTOUT    DD DSN=P11.PWMD0$01.PDBCO(+1),                             RAINCODE
//             UNIT=SYSDA,                                              094MCF92
//             DISP=(,CATLG,DELETE),                                    094MCF92
//             SPACE=(TRK,(60,10),RLSE),                                094MCF92
//             DCB=(MODELDCB,RECFM=FB,LRECL=387,DSORG=PS)               094MCF92
//SYSIN    DD  *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//********************************************************************* PM235915
//* CHECK WHETHER THE CURRENT DAY IS SATURDAY, BASED ON WHICH FOLLOWING PM235915
//* WILL BE THE RETURN CODE:                                            PM235915
//*    IF SATURDAY -> RETURN CODE = 0                                   PM235915
//*    OTHER DAYS  -> RETURN CODE = 4                                   PM235915
//********************************************************************* PM235915
//DAYCHECK EXEC PGM=DATECHCK                                                    
//SYSOUT DD SYSOUT=*                                                            
//*DAYCHECK  EXEC PGM=SORT,PARM='NULLOUT=RC4',COND=(0,NE)               PM235915
//*SYMNAMES DD DSN=SYS2.COMM.CTCLIB(PWMD0042),DISP=SHR                  PM235915
//**  CUR_DAY,S'&WDAY'                                                  PM235915
//**                                                                    PM235915
//*SYSOUT   DD SYSOUT=*                                                 PM235915
//*SORTIN   DD DSN=SYS2.COMM.CTCLIB(PWMD0043),DISP=SHR                  PM235915
//**  SATURDAY                                                          PM235915
//**                                                                    PM235915
//*SORTOUT DD SYSOUT=*                                                  PM235915
//*SYSIN   DD DSN=SYS2.COMM.CTCLIB(PWMD0044),DISP=SHR                   PM235915
//*  OPTION COPY                                                        PM235915
//*  INCLUDE COND=(1,3,CH,EQ,CUR_DAY)                                   PM235915
//*                                                                     PM235915
//********************************************************************* PM235915
//* CHECK WHETHER THE FRIDAY'S CYCLE LIFEPRO FEED IS RECEIVED, IF NOT   PM235915
//* BALANCE STEP IS NOT EXECUTED.                                       PM235915
//********************************************************************* PM235915
//  IF (DAYCHECK.RC=0) THEN                                             PM235915
//SORT1    EXEC PGM=SORT                                                PM235915
//SYSOUT   DD SYSOUT=*                                                  PM235915
//SORTIN   DD DISP=SHR,DSN=P12.FRLTC$10.LPTOLCS.CONTROL(0)              PM235915
//SORTOUT  DD DSN=&&TEMP1,DISP=(NEW,PASS),                              PM235915
//            SPACE=(23408,(2,1),RLSE)                                  PM235915
//*                                                                     PM235915
//SYSIN  DD DSN=SYS2.COMM.CTCLIB(PWMD0045),DISP=SHR                     PM235915
//*  OPTION COPY                                                        PM235915
//*  OUTREC IFTHEN=(WHEN=(7,2,CH,EQ,C'TR'),                             PM235915
//*                OVERLAY=(70:11,8,78:DATE1-1))                        PM235915
//*                                                                     PM235915
//SORT2     EXEC PGM=SORT,COND=(0,NE,SORT1)                             PM235915
//SYSOUT    DD SYSOUT=*                                                 PM235915
//SORTIN    DD DISP=SHR,DSN=&&TEMP1                                     PM235915
//SORTOUT   DD SYSOUT=                                                  PM235915
//SYSIN     DD DSN=SYS2.COMM.CTCLIB(PWMD0046),DISP=SHR                  PM235915
//*SYSIN    DD  *                                                               
//*  OPTION COPY                                                        PM235915
//*  OUTFIL FNAMES=OUT,INCLUDE=(70,8,CH,EQ,78,8,CH),                    PM235915
//*  STARTREC=1,ENDREC=1                                                PM235915
//*                                                                     PM235915
//********************************************************************* PM235915
//* EMAIL IS SENT TO THE COMM TEAM, IF THE FRIDAY'S LIFEPRO FEED IS     PM235915
//* NOT RECEIVED.                                                       PM235915
//********************************************************************* PM235915
//**********************C090-MIGRATION*****************************             
//*EMAIL1   EXEC PGM=IKJEFT1B,COND=(4,NE,SORT2)                         PM235915
//EMAIL1   EXEC PGM=XMITIP,COND=(4,NE,SORT2)                                    
//**********************C090-MIGRATION*****************************             
//SYSIN    DD  DUMMY                                                    PM235915
//*YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                             C090MIG5
//*SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                            C090MIG5
//SYSPRINT DD  SYSOUT=*                                                 PM235915
//SYSTSPRT DD  SYSOUT=*                                                 PM235915
//SYSOUT   DD  SYSOUT=*                                                         
//**********************C090-MIGRATION*****************************             
//*(SYSOUT   DD  SYSOUT=*                                                       
//**********************C090-MIGRATION*****************************             
//INSTRUCT DD  DSN=SYS2.COMM.CTCLIB(PWMD0047),DISP=SHR                  PM235915
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0048),DISP=SHR                  PM235915
//*SYSTSIN   DD   *                                                             
//*SYSIN DD  *                                                                  
//* %XMITIP ("SreelekhaP"<SPonnapaly@JHANCOCK.COM>)     -                       
//*     FROM("LCS Support" <ITSCOMMSUPPORT@JHANCOCK.COM>)  -                    
//*     MSGDD INSTRUCT -                                                        
//*     SUBJECT "LIFEPRO FEED WAS NOT PROCESSED FOR FRIDAY IN COMM"             
//*                                                                             
//*%XMITIP (<AGANGISETTI@JHANCOCK.COM>)              +                          
//*        FROM <ITSCOMMSUPPORT@JHANCOCK.COM>        +                          
//*        MSGDD INSTRUCT +                                                     
//*        MSG72 +                                                              
//*        SUBJECT "LIFEPRO FEED WAS NOT PROCESSED FOR FRIDAY IN COMM"          
//*                                                                             
//********************************************************************* PM235915
//* IF THE FRIDAY'S LIFEPRO FEED IS NOT RECEIVED TILL SATURDAY 2:30 PM  PM235915
//* EMAIL IS SENT TO THE COMMISSION DEV TEAM FOR THEIR FURTHER ACTIONS. PM235915
//********************************************************************* PM235915
//**********************C090-MIGRATION*****************************             
//*EMAIL2   EXEC PGM=IKJEFT1B,COND=(4,NE,SORT2)                         PM235915
//EMAIL2   EXEC PGM=XMITIP,COND=(4,NE,SORT2)                                    
//**********************C090-MIGRATION*****************************             
//SYSIN    DD  DUMMY                                                    PM235915
//*YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                             C090MIG5
//*SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                            C090MIG5
//SYSPRINT DD  SYSOUT=*                                                 PM235915
//SYSTSPRT DD  SYSOUT=*                                                 PM235915
//***********************C090-MIGRATION*****************************            
//SYSOUT   DD  SYSOUT=*                                                         
//***********************C090-MIGRATION*****************************            
//INSTRUCT DD  DSN=SYS2.COMM.CTCLIB(PWMD0051),DISP=SHR                  PM235915
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0052),DISP=SHR                  PM235915
//*SYSTSIN  DD  *                                                               
//*SYSIN DD  *                                                                  
//*%XMITIP ("SreelekhaP"<SPonnapaly@JHANCOCK.COM>)     -                        
//*      FROM("LCS Support" <ITSCOMMSUPPORT@JHANCOCK.COM>)    -                 
//*      MSGDD INSTRUCT -                                                       
//*      SUBJECT "PLEASE RUN MISSED LP OF FRIDAY THROUGH OUR COMM JOBS"         
//*                                                                             
//********************************************************************* PM235915
//* CHECK WHETHER FOR MON-THU CYCLE LIFEPRO FEED IS RECEIVED, IF NOT    PM235915
//* BALANCE STEP IS NOT EXECUTED.                                       PM235915
//********************************************************************* PM235915
//  ELSE                                                                PM235915
//SORT3    EXEC PGM=SORT                                                PM235915
//SYSOUT   DD SYSOUT=*                                                  PM235915
//SORTIN   DD DISP=SHR,DSN=P12.FRLTC$10.LPTOLCS.CONTROL(0)              PM235915
//SORTOUT DD DSN=&&TEMP2,DISP=(NEW,PASS),                               PM235915
//            SPACE=(23408,(2,1),RLSE)                                  PM235915
//*SYSIN  DD DSN=SYS1.CTCLIB(PWMD0045),DISP=SHR                         PM235915
//SYSIN DD *                                                                    
  OPTION COPY                                                           PM235915
  OUTREC IFTHEN=(WHEN=(7,2,CH,EQ,C'TR'),                                PM235915
                OVERLAY=(70:11,8,78:DATE1-1))                           PM235915
//*                                                                             
//SORT4  EXEC PGM=SORT,COND=(0,NE,SORT3)                                PM235915
//SYSOUT DD SYSOUT=*                                                    PM235915
//SORTIN DD DISP=SHR,DSN=&&TEMP2                                        PM235915
//SORTOUT  DD SYSOUT=                                                   PM235915
//SYSIN  DD DSN=SYS2.COMM.CTCLIB(PWMD0046),DISP=SHR                     PM235915
//*SYSIN DD *                                                                   
//*OPTION COPY                                                          PM235915
//*OUTFIL FNAMES=OUT,INCLUDE=(70,8,CH,EQ,78,8,CH),                      PM235915
//*STARTREC=1,ENDREC=1                                   PM235915               
//*                                                                     PM235915
//********************************************************************* PM235915
//* EMAIL IS SENT TO THE COMM TEAM, IF LIFEPRO FEED IS NOT RECEIVED FOR PM235915
//* ANY OF THE CYCLE DAY FROM MONDAY TO THURSDAY.                       PM235915
//********************************************************************* PM235915
//**********************C090-MIGRATION*****************************             
//*EMAIL3   EXEC PGM=IKJEFT1B,COND=(4,NE,SORT4)                         PM235915
//EMAIL3   EXEC PGM=XMITIP,COND=(4,NE,SORT4)                                    
//**********************C090-MIGRATION*****************************             
//SYSIN    DD  DUMMY                                                    PM235915
//*YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                             C090MIG5
//*SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                            C090MIG5
//SYSPRINT DD  SYSOUT=*                                                 PM235915
//SYSTSPRT DD  SYSOUT=*                                                 PM235915
//***********************C090-MIGRATION*****************************            
//SYSOUT   DD  SYSOUT=*                                                         
//***********************C090-MIGRATION*****************************            
//INSTRUCT DD  DSN=SYS2.COMM.CTCLIB(PWMD0053),DISP=SHR                  PM235915
//*SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0048),DISP=SHR                 PM261016
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWMD0049),DISP=SHR                  PM261016
//*SYSTSIN  DD  *                                                               
//*SYSIN DD  *                                                                  
//*%XMITIP ("SreelekhaP"<SPonnapaly@JHANCOCK.COM>)          -                   
//*      FROM("LCS Support" <ITSCOMMSUPPORT@JHANCOCK.COM>)        -             
//*      MSGDD INSTRUCT -                                                       
//*      SUBJECT "LIFEPRO FEED WAS NOT PROCESSED FOR TODAY IN COMM"             
//*                                                                     PM235915
//  ENDIF                                                               PM235915
//********************************************************************* PM235915
//* CHECK WHETHER TWO DAYS LIFEPRO FEED IS BEING PROCESSED FOR THE      PM235915
//* CURRENT DAY'S CYCLE, IF SO THEN BALANCE STEP IS NOT EXECUTED.       PM235915
//* BASED ON THE CHECK, THE FOLLOWING WILL BE THE RETURN CODE:          PM235915
//*                                                                     PM235915
//*       RETURN CODE 0 -> TWO DAYS FEED                                PM235915
//*       RETURN CODE 4 -> ONE DAY FEED                                 PM235915
//********************************************************************* PM235915
//CHECK  EXEC PGM=IDCAMS                                                PM235915
//SYSPRINT DD SYSOUT=*                                                  PM235915
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWMD0050),DISP=SHR                   PM235915
//*  LISTC ENT('P11.FRLTC$10.LPTOLCS.G0003V00')                         PM235915
//*                                                                     PM235915
//****************************************************                  PM235915
//*  PNOWLPBL BALANCING PROGRAM WILL VERIFY THAT THE RECORD COUNT       PM235915
//*  RECORD COUNT \ CYCLE DATE    MATCH FOR:                            PM235915
//*  BALANCING FILE FROM LIFEPRO - P12.FRLTC$10.LPTOLCS.CONTROL  VS.    PM235915
//*  # OF ACTUAL RECORDS IN P11.FRLTC$10.LPTOLCS  /  ESP EVENT DATE     PM235915
//*                                                                     PM235915
//*  IF ANY COUNTS OR DATES DO NOT MATCH THE FOLLOWING ABENDS OCCUR:    PM235915
//*    10  - EMPTY COUNT FILE                                           PM235915
//*    15  - DATES  DO NOT MATCH                                        PM235915
//*    16  - COUNTS DO NOT MATCH                                        PM235915
//*    31  - BOTH DATES AND COUNTS DO NOT MATCH                         PM235915
//****************************************************                  PM235915
//  IF (SORT2.RC=0 OR SORT4.RC=0) AND (CHECK.RC=4) THEN                 PM235915
//BALANCE  EXEC PGM=PNOWLPBL,REGION=2400K,PARM='&CYCLEDT'               PM235915
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PM235915
//INFILE   DD  DSN=P11.FRLTC$10.LPTOLCS,DISP=SHR,                       PM235915
//             LABEL=(,SUL),                                            PM235915
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   PM235915
//COMMCNT  DD  DSN=P12.FRLTC$10.LPTOLCS.CONTROL(0),DISP=SHR             PM235915
//SYSPRINT DD  SYSOUT=*                                                 PM235915
//SYSOUT   DD  SYSOUT=*,DCB=(LRECL=133,RECFM=FB)                        PM235915
//SYSUDUMP DD  SYSOUT=*                                                 PM235915
//  ENDIF                                                               PM235915
//*                                                                     01OF0668
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 01OF0668
//*       LIFE PRO MASTER RECORDS VALIDATION                            01OF0668
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 01OF0668
//*                                                                     01OF0668
//*VALIDT5 EXEC PGM=PWVALPRO,REGION=4096K,COND=(0,NE)                   PM235915
//VALIDT5 EXEC PGM=PWVALPRO,REGION=4096K,COND=(4,LT)                    PM235915
//STEPLIB   DD DSN=SYS2.COMM.LINKLIB,                                   01OF0668
//             DISP=SHR                                                 01OF0668
//          DD DSN=SYS2.SHAR.LINKLIB,                                   01OF0668
//             DISP=SHR                                                 01OF0668
//*                                                                     01OF0668
//SYSUDUMP  DD SYSOUT=D                                                 01OF0668
//SYSPRINT  DD SYSOUT=*                                                 01OF0668
//SYSOUT    DD SYSOUT=*                                                 01OF0668
//*                                                                     01OF0668
//IMASTER   DD DSN=P11.FRLTC$10.LPTOLCS,                **BASE**        01OF0668
//             DISP=SHR,                                                01OF0668
//             LABEL=(,SUL),                                            01OF0668
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01OF0668
//*                                                                     01OF0668
//*MASTOUTS  DD DSN=P10.PWMD0$01.PDVLP.T,              *VALID L.PRO*    01OF0668
//MASTOUTS  DD DSN=P10.PWMD0$01.PDVLP.T1,              *VALID L.PRO*    01OF0668
//             UNIT=SYSDA,                                              01OF0668
//             LABEL=(,SUL),                                            01OF0668
//             DISP=(,CATLG,DELETE),                                    01OF0668
//*            SPACE=(TRK,(60,10),RLSE),                                CQI69517
//             SPACE=(TRK,(600,15),RLSE),                               CQI69517
//*            DCB=(RECFM=U,BLKSIZE=4253)                               01OF0668
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      01890000
//ERRORFIL  DD DSN=P11.PWMD0$01.PDRLP(+1),             *ERRORS L.PRO*   01OF0668
//             UNIT=SYSDA,                                              01OF0668
//             LABEL=(,SUL),                                            01OF0668
//             DISP=(,CATLG,DELETE),                                    01OF0668
//*            SPACE=(TRK,(60,10),RLSE),                                CQI69517
//             SPACE=(TRK,(600,15),RLSE),                               CQI69517
//             DCB=(MODELDCB,RECFM=FB,LRECL=101,DSORG=PS)               01OF0668
//*                                                                     01OF0668
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 01OF0668
//SORT     EXEC PGM=SORT                                                01920000
//SORTIN   DD  DSN=P10.PWMD0$01.PDVLP.T1,DISP=SHR                       01920000
//SORTOUT  DD  DSN=P10.PWMD0$01.PDVLP.T,                                01920000
//             DISP=(,CATLG,DELETE),                                    01920000
//             SPACE=(TRK,(600,15),RLSE),                               01920000
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      01920000
//SYSOUT   DD  SYSOUT=*                                                 01920000
//SYSPRINT DD  SYSOUT=*                                                 01920000
//SYSIN    DD  *                                                        01920000
      SORT FIELDS=COPY,SKIPREC=1                                        01920000
//*                                                                     01930000
//*                                                                     01OF0668
//*                                                                     01OF0668
//*  BACKUP THE LIFE PRO VALID FILE                                     01OF0668
//*                                                                     01OF0668
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 01OF0668
//*                                                                     01OF0668
//*COPY4C  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY4C  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//          COND=(0,NE,VALIDT5)                                         01OF0668
//*                                                                     01OF0668
//SYSUDUMP  DD SYSOUT=D                                                 01OF0668
//SYSPRINT  DD SYSOUT=*                                                 01OF0668
//SYSOUT    DD SYSOUT=*                                                 01OF0668
//*                                                                     01OF0668
//*SYSUT1    DD DSN=P10.PWMD0$01.PDVLP.T,                *VALID L.PRO*  RAINCODE
//SORTIN    DD DSN=P10.PWMD0$01.PDVLP.T,                                RAINCODE
//             DISP=SHR,                                                01OF0668
//             LABEL=(,SUL)                                             01OF0668
//*                                                                     01OF0668
//*SYSUT2    DD DSN=P11.PWMD0$01.PDLP(+1),                              RAINCODE
//SORTOUT    DD DSN=P11.PWMD0$01.PDLP(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    01OF0668
//             LABEL=(,SUL),                                            01OF0668
//             UNIT=SYSDA,                                              01OF0668
//*            SPACE=(TRK,(60,10),RLSE),                                CQI69517
//             SPACE=(TRK,(600,15),RLSE),                               CQI69517
//             DCB=(MODELDCB)                                           01OF0668
//SYSIN    DD  *                                                        RAINCODE
     SORT FIELDS=COPY                                                   RAINCODE
/*                                                                      RAINCODE
//*                                                                     01OF0668
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 01OF0668
//*                                                                     01OF0668
//*  BACKUP THE MASTER RECORDS BUILT BY LIFE PRO                        01OF0668
//*                                                                     01OF0668
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 01OF0668
//*                                                                     01OF0668
//*COPY5C  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY5C  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//          COND=(0,NE,VALIDT5)                                         01OF0668
//*                                                                     01OF0668
//SYSUDUMP  DD SYSOUT=D                                                 01OF0668
//SYSPRINT  DD SYSOUT=*                                                 01OF0668
//SYSOUT    DD SYSOUT=*                                                 01OF0668
//*                                                                     01OF0668
//*SYSUT1    DD DSN=P11.FRLTC$10.LPTOLCS,                * BASE *       RAINCODE
//SORTIN    DD DSN=P11.FRLTC$10.LPTOLCS,                                RAINCODE
//             DISP=(OLD,DELETE,CATLG),                                 03RJ4842
//             LABEL=(,SUL)                                             01OF0668
//*                                                                     01OF0668
//*SYSUT2    DD DSN=P11.PWMD0$01.PDBLP(+1),                             RAINCODE
//SORTOUT    DD DSN=P11.PWMD0$01.PDBLP(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    01OF0668
//             UNIT=SYSDA,                                              01OF0668
//*            SPACE=(TRK,(60,10),RLSE),                                CQI69517
//             SPACE=(TRK,(600,15),RLSE),                               CQI69517
//             DCB=(MODELDCB)                                           01OF0668
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                     094MCF92
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//*                                                                     00010118
//*  BACKUP CONVERTED COMMISSION RECORDS                                00010318
//*           P11.PWMD0$01.PDLC.T IS CONVERTED ESTATE PROTECTION RECORDS00010118
//*           P11.PWMD0$01.PDLCO.T IS CONVERTED MGROUP COLI RECORDS     00010118
//*                                                                     00010118
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//*                                                                     00010418
//*COPY3C  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY3C  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//          COND=((0,NE,CONVRT1),(0,NE,CONVRT3))                        00010518
//*                                                                     00010418
//SYSUDUMP  DD SYSOUT=D                                                 00010718
//SYSPRINT  DD SYSOUT=*                                                 00010818
//SYSOUT    DD SYSOUT=*                                                 00010918
//*                                                                     00010418
//*SYSUT1    DD DSN=P11.PWMD0$01.PDLC.T,                 *EP MASTERS*   RAINCODE
//SORTIN    DD DSN=P11.PWMD0$01.PDLC.T,                                 RAINCODE
//             DISP=SHR,                                                00011118
//             LABEL=(,SUL)                                             00011218
//*                                                                     094MCF92
//          DD DSN=P11.PWMD0$01.PDLCO.T,                 *MCOLI MASTERS*094MCF92
//             DISP=SHR,                                                094MCF92
//             LABEL=(,SUL)                                             094MCF92
//*                                                                     094MCF92
//*SYSUT2    DD DSN=P11.PWMD0$01.PDCC(+1),                              RAINCODE
//SORTOUT    DD DSN=P11.PWMD0$01.PDCC(+1),                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    00011518
//             LABEL=(,SUL),                                            00011618
//             UNIT=SYSDA,                                              00011718
//             SPACE=(TRK,(60,10),RLSE),                                00011818
//             DCB=(MODELDCB)                                           00011918
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//****                                                                  094MCF92
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//***                     ERROR LISTS                                   00042518
//*  P10.PWVD0$01.PDRC.T  - ESTATE PROTECTION                           PM400627
//*  GENER01 CONVERTS E/P ERRORS TO THE SAME LRECL AS MCOLI ERRORS      094MCF92
//*  SCUP01  SCUPS ALL ERROR LISTS TO ONE DATA SET.                     094MCF92
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//*GENER01  EXEC PGM=IEBGENER,REGION=1024K,COND=(0,NE)                  PM235915
//GENER01  EXEC PGM=SORT,REGION=1024K,COND=(4,LT)                       PM235915
//SYSPRINT DD  SYSOUT=*                                                 094MCF92
//SORTIN   DD  DSN=P10.PWVD0$01.PDRC.T,                *EP ERRORS*      PM400627
//             DISP=SHR                                                 094MCF92
//SORTOUT   DD  DSN=P10.PWMD0$01.PDXR.T,                                094MCF92
//             UNIT=SYSDA,                                              094MCF92
//             DISP=(,CATLG,DELETE),                                    094MCF92
//             SPACE=(TRK,(05,2),RLSE),                                 094MCF92
//             DCB=(RECFM=FB,LRECL=151,BLKSIZE=0)                       094MCF92
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                     094MCF92
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0004),DISP=SHR                 094MCF92
//*   GENERATE MAXFLDS=2,MAXLITS=20                                             
//*   RECORD FIELD=(131,1,,1),                                                  
//*          FIELD=(20,'                    ',,132)                     094MCF92
//******                                                                094MCF92
//*SCUP01   EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                    RAINCODE
//SCUP01   EXEC PGM=SORT,REGION=256K,                                   RAINCODE
//*          COND=(0,NE)                                                PM235915
//           COND=(4,LT)                                                PM235915
//*                                                                     094MCF92
//SYSUDUMP DD  SYSOUT=D                                                 094MCF92
//SYSPRINT DD  SYSOUT=*                                                 094MCF92
//SYSOUT   DD  SYSOUT=*                                                 094MCF92
//*                                                                     094MCF92
//*SYSUT1   DD  DSN=P10.PWMD0$01.PDXR.T,                  *EP ERRORS*   RAINCODE
//SORTIN   DD  DSN=P10.PWMD0$01.PDXR.T,                                 RAINCODE
//             DISP=SHR                                                 094MCF92
//         DD  DSN=P10.PWVD0$01.PDRCO.T,                 *MCOLI ERRORS* PM400627
//             DISP=SHR                                                 094MCF92
//*                                                                     094MCF92
//*SYSUT2   DD  DSN=P11.PWMD0$01.PDXR(+1),                              RAINCODE
//SORTOUT   DD  DSN=P11.PWMD0$01.PDXR(+1),                              RAINCODE
//             UNIT=SYSDA,                                              094MCF92
//             DISP=(,CATLG,DELETE),                                    094MCF92
//             SPACE=(TRK,(05,2),RLSE),                                 094MCF92
//             DCB=(MODELDCB,RECFM=FB,LRECL=151,BLKSIZE=0)              094MCF92
//SYSIN    DD  *                                                        RAINCODE
     SORT FIELDS=COPY                                                   RAINCODE
/*                                                                      RAINCODE
//***                                                                   00045818
//********************************************************************* 00045818
//***     SCRATCH TEMPORARY DATASETS                                    00045918
//********************************************************************* 00046018
//*                                                                     00046118
//***         DELETE NON-GENERATIONAL OUTPUT FILES                      00046318
//*SCRTCH2  EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE)                     PM235915
//SCRTCH2  EXEC PGM=IDCAMS,REGION=256K,COND=(4,LT)                      PM235915
//SYSPRINT DD  SYSOUT=*                                                 00046418
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0003),DISP=SHR                  00046518
//******                                                                00046618
//********************************************************************* 00046718
//***     SCRATCH DATALIFE DATASETS                                     00046818
//********************************************************************* 00046918
//**   DELETE ALL GENERATIONS OF INPUT FILES                            00047118
//*SCRTCH3  EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE)                     PM235915
//SCRTCH3  EXEC PGM=IDCAMS,REGION=256K,COND=(4,LT)                      PM235915
//SYSPRINT DD  SYSOUT=*                                                 00047218
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD0002),DISP=SHR                  00047318
//*                                                                     00047418
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//*                                                                     00042518
//* CREATE EMPTY GENERATION 1 OF THE INPUT FILES                        00042518
//* MTCOMM1 -  ESTATE PROTECTION COMMISSION FILE                        00042518
//* MTCOMM2 -  MGROUP COLI COMMISSION FILE                              00042518
//*                                                                     00042518
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * * 094MCF92
//*MTCOMM1  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//MTCOMM1  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//*        PARM='SELECT',COND=(0,NE)                                    RAINCODE
//*         PARM='SELECT',COND=(4,LT)                                   RAINCODE
//         COND=(4,LT)                                                          
//*                                                                     00036300
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//*                                                                     00036300
//*SYSUT2   DD  DSN=P11.UESTP$D1.EPCM.G0001V00,                         RAINCODE
//SORTOUT   DD  DSN=P11.UESTP$D1.EPCM.G0001V00,                         RAINCODE
//             UNIT=SYSDA,                                              00036200
//             DISP=(,CATLG,DELETE),                                    00035800
//             SPACE=(TRK,(1,1),RLSE),                                  00036200
//             DCB=(MODELDCB,RECFM=FB,LRECL=601,DSORG=PS)               98RJ0698
//SYSPRINT DD  SYSOUT=*                                                 00035600
//SYSIN    DD  *                                                        RAINCODE
     SORT FIELDS=COPY                                                   RAINCODE
/*                                                                      RAINCODE
//*                                                                     00036300
//*MTCOMM2  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*        PARM='SELECT',COND=(0,NE)                                    RAINCODE
//*         PARM='SELECT',COND=(4,LT)                                   RAINCODE
//MTCOMM2  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//               COND=(4,LT)                                            RAINCODE
//*                                                                     094MCF92
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*                                                                     RAINCODE
//*SYSUT2   DD  DSN=P11.UCOLI$D1.CLCM.G0001V00,                         RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT   DD  DSN=P11.UCOLI$D1.CLCM.G0001V00,                         RAINCODE
//             UNIT=SYSDA,                                              094MCF92
//             DISP=(,CATLG,DELETE),                                    094MCF92
//             SPACE=(TRK,(1,1),RLSE),                                  094MCF92
//             DCB=(MODELDCB,RECFM=FB,LRECL=387,DSORG=PS)               98RJ0698
//SYSPRINT DD  SYSOUT=*                                                 094MCF92
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                     00036300
//*MTCOMM3  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*        PARM='SELECT',COND=(0,NE)                                    RAINCODE
//*         PARM='SELECT',COND=(4,LT)                                   RAINCODE
//*                                                                     RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*                                                                     RAINCODE
//*SYSUT2   DD  DSN=P11.FRLTC$10.LPTOLCS.G0001V00,                      RAINCODE
//MTCOMM3  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//                        COND=(4,LT)                                   RAINCODE
//*                                                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//*                                                                     RAINCODE
//SORTOUT  DD  DSN=P11.FRLTC$10.LPTOLCS.G0001V00,                       RAINCODE
//             UNIT=SYSDA,                                              01OF0668
//             DISP=(,CATLG,DELETE),                                    01OF0668
//             SPACE=(TRK,(1,1),RLSE),LABEL=(,SUL),                     01OF0668
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253)                     RAINCODE
//            DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 01OF0668
//SYSIN    DD  *                                                        RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                     01OF0668
//********************************************************************* 00049718
//***     CHECK THAT EPCM HAS BEEN CLEANED UP PROPERLY                  00050018
//********************************************************************* 00060018
//******                                                                00070018
//*EPCMCHEK EXEC PGM=JHMTCHEK                                           RAINCODE
//*SYSUT1   DD DSN=P11.UESTP$D1.EPCM,DISP=SHR                           RAINCODE
//EPCMCHEK EXEC PGM=IDCAMS                                              RAINCODE
//SYSUT1   DD DSN=P11.UESTP$D1.EPCM,DISP=SHR                            RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//******                                                                00070018
//*=====================================================================08890000
//*   NOTE: UHANG WILL BE BYPASSED IF THE PRECEDING EPCMCHEK ISSUED AN  08930000
//*         RC OF 4 (MEANING THE ONLY GENERATION IS AN EMPTY DUMMY)     08940000
//**                                                                  * 08950000
//********************************************************************* 00060018
//UHANG    EXEC PGM=RCGEN,                                              08970000
//             REGION=512K,                                             08980000
//             PARM='U4095',                                            08990000
//             COND=(04,EQ,EPCMCHEK)                                    09000000
//**                                                                  * 09030000
