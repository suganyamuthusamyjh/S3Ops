//NSCCD$01 PROC P12Q='P12',
//             DE1Q='DE1',
//             DE2Q='DE2',
//             CTCQ='SYS2.COMM.CTCLIB'
//*
//**********************************************************************
//*       ******** JOHN HANCOCK NSCC INTERFACE SYSTEM ********
//**********************************************************************
//* JOB NSCCC$01 - THIS JOB WILL CREATE THE SUPPORTING POLICY AND AGENT
//*                FILES FOR THE COMMISSION FILE RECEIVED FROM BCS.
//**********************************************************************
//* CHANGE HISTORY
//* ==============
//* 01/10/05 Paul Swaddle - Initial release.
//* 05/05/05 Paul Swaddle - changed for Acord processing.
//* 02/23/07 Paul Swaddle - Combined Match on NSCC & Acord data into
//*                         one step.
//* 09/2008  MOHAN CTS    - NSCC SUBSIDIARY REORG CHANGES
//*                         PID: 07-00616
//* 12/2021  NIKHIL CTS   - DECOMMISSION MASTER FILE STEPS(LN0083)
//*                 AND CREATING EMPTY MASTER FILE AT THE END
//* 01/10/2024 CTS  - Changed library from NSCC to COMM
//**********************************************************************
//* DELETE LEFTOVER TEMPORARY FILE FROM PRIOR RUN
//**********************************************************************
//CLEANUP  EXEC PGM=IDCAMS,REGION=256K
//SYSPRINT DD SYSOUT=*
//SYSIN    DD DSN=&CTCQ(NSCCD011),DISP=SHR
//*
//**********************************************************************
//*        CLEANUP OLD BACKUPS - LTCMFR
//**********************************************************************
//CLEANUP1 EXEC PGM=IDCAMS,REGION=256K
//SYSPRINT DD SYSOUT=*
//SYSIN    DD DSN=&CTCQ(NSCCD015),DISP=SHR
//*
//******************************************************************    RAINCODE
//FTPINBND  EXEC FTPINBND,                                              RAINCODE
//          FTPFILEI=&DE2Q..DBCSW$20.NSCCLTC.MFT,                       RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=&DE1Q..DBCSW$20.NSCCLTC(+1),                       RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECL=364                                                   RAINCODE
//*                                                                     RAINCODE
//******************************************************************    RAINCODE
//FTPINBD2  EXEC FTPINBND,                                              RAINCODE
//          FTPFILEI=&DE2Q..DBCSW$25.LTCACORD.MFT,                      RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=&DE1Q..DBCSW$25.LTCACORD(+1),                      RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECL=364                                                   RAINCODE
//*                                                                     RAINCODE
//******************************************************************    RAINCODE
//FTPINBD3  EXEC FTPINBND,                                              RAINCODE
//          FTPFILEI=&P12Q..FRLTC$29.ACORDATA.POLC(+1),                 RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=&P12Q..FRLTC$29.ACORDATA.POLC(+1),                 RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECL=350                                                   RAINCODE
//*                                                                     RAINCODE
//******************************************************************    RAINCODE
//FTPINBD4  EXEC FTPINBND,                                              RAINCODE
//          FTPFILEI=&P12Q..FRLTC$98.LTCMFR.FILETRGR(+1),               RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=&P12Q..FRLTC$98.LTCMFR.FILETRGR(+1),               RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECL=80                                                    RAINCODE
//*                                                                     RAINCODE
//**********************************************************************RAINCODE
//SORT01   EXEC PGM=SORT,COND=(0,NE,FTPINBND)                           RAINCODE
//SYSOUT   DD SYSOUT=*                                                  RAINCODE
//SORTIN   DD DSN=&DE1Q..DBCSW$20.NSCCLTC(+1),                          RAINCODE
//            DISP=SHR                                                  RAINCODE
//SORTOUT  DD DSN=&DE1Q..DBCSW$20.NSCCLTC.BACKUP(+1),                   RAINCODE
//            DCB=(MODELDCB,LRECL=364,BLKSIZE=0,RECFM=FB),              RAINCODE
//            SPACE=(CYL,(60,5),RLSE),DISP=(NEW,CATLG,DELETE)           RAINCODE
//SYSIN    DD *                                                         RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//**********************************************************************RAINCODE
//SORT02   EXEC PGM=SORT,,COND=(0,NE,FTPINBD2)                          RAINCODE
//SYSOUT   DD SYSOUT=*                                                  RAINCODE
//SORTIN   DD DSN=&DE1Q..DBCSW$25.LTCACORD(+1),                         RAINCODE
//            DISP=SHR                                                  RAINCODE
//SORTOUT  DD DSN=&DE1Q..DBCSW$25.LTCACORD.BACKUP(+1),                  RAINCODE
//            DCB=(MODELDCB,LRECL=364,BLKSIZE=0,RECFM=FB),              RAINCODE
//            SPACE=(CYL,(60,5),RLSE),DISP=(NEW,CATLG,DELETE)           RAINCODE
//SYSIN    DD *                                                         RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//**********************************************************************
//* SORT BCS NSCC & ACORD COMMISSION FILES
//**********************************************************************
//SORTBCS  EXEC PGM=SORT
//SYSUDUMP DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR
//SYSIN    DD DSN=&CTCQ(SORTBCS),DISP=SHR
//SORTIN   DD DSN=&DE1Q..DBCSW$20.NSCCLTC,
//            DISP=(OLD,DELETE,KEEP)
//         DD DSN=&DE1Q..DBCSW$25.LTCACORD,
//            DISP=(OLD,DELETE,KEEP)
//SORTOUT  DD DSN=&P12Q..NSCCD$01.BCSCOMM.SORT.T,
//            DISP=(NEW,CATLG,CATLG),
//            SPACE=(CYL,(20,5),RLSE),
//*SUBREORG   DCB=(RECFM=FB,LRECL=358,BLKSIZE=0)
//            DCB=(RECFM=FB,LRECL=364,BLKSIZE=0)
//SORTWK01 DD UNIT=SYSDA,SPACE=(CYL,4)
//SORTWK02 DD UNIT=SYSDA,SPACE=(CYL,4)
//SORTWK03 DD UNIT=SYSDA,SPACE=(CYL,4)
//SORTWK04 DD UNIT=SYSDA,SPACE=(CYL,4)
//*
//**********************************************************************
//* MATCH POLICY AND BCS COMMISSION FILES TO REMOVE UNCESSARY RECORDS
//**********************************************************************
//MTCHBCS  EXEC PGM=NSCCPNBC,REGION=256K
//STEPLIB  DD DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR
//SYSOUT   DD SYSOUT=*
//SYSABOUT DD SYSOUT=*
//SYSDBOUT DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//SYSUDUMP DD SYSOUT=*
//*MASTIN   DD DSN=&P12Q..NSCCW$01.PNOMAST(+0),DISP=SHR
//POLCIN   DD DSN=&P12Q..FRLTC$29.ACORDATA.POLC,DISP=SHR
//COMMIN   DD DSN=&P12Q..NSCCD$01.BCSCOMM.SORT.T,
//            DISP=(OLD,DELETE,KEEP)
//RECIOG   DD DSN=VISS2.PPXD0$00.WD00D.Y2K,DISP=SHR
//*MASTOUT  DD DSN=&P12Q..NSCCD$01.PNOMAST.EXTR(+1),
//*           DISP=(NEW,CATLG,DELETE),
//*           SPACE=(CYL,(80,20),RLSE),
//*           DCB=(RECFM=FB,LRECL=13892,BLKSIZE=0)
//POLCOUT  DD DSN=&P12Q..NSCCD$01.POLC.EXTR(+1),
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(CYL,(10,5),RLSE),
//            DCB=(RECFM=FB,LRECL=350,BLKSIZE=0)
//COMMOUT  DD DSN=&P12Q..NSCCD$01.BCSCOMM.EXTR(+1),
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(CYL,(20,5),RLSE),
//*SUBREORG   DCB=(RECFM=FB,LRECL=358,BLKSIZE=0)
//            DCB=(RECFM=FB,LRECL=364,BLKSIZE=0)
//AGENT    DD DSN=&P12Q..NSCCD$01.AGENTS.T,
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(CYL,(20,5),RLSE),
//            DCB=(RECFM=FB,LRECL=1000,BLKSIZE=0)
//ERROR    DD DSN=&P12Q..NSCCD$01.ERROR(+1),
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(CYL,(20,5),RLSE),
//            DCB=(RECFM=FBA,LRECL=133,BLKSIZE=0)
//*
//**********************************************************************
//* SORT AGENT FILE TO REMOVE DUPLICATES
//**********************************************************************
//SORTGAP  EXEC PGM=SORT
//SYSUDUMP DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR
//SYSIN    DD DSN=&CTCQ(SORTGAP),DISP=SHR
//SORTIN   DD DSN=&P12Q..NSCCD$01.AGENTS.T,
//            DISP=(OLD,DELETE,KEEP)
//SORTOUT  DD DSN=&P12Q..NSCCD$01.AGENTS.EXTR(+1),
//            DISP=(NEW,CATLG,CATLG),
//            SPACE=(CYL,(20,5),RLSE),
//            DCB=(RECFM=FB,LRECL=1000,BLKSIZE=0)
//SORTWK01 DD UNIT=SYSDA,SPACE=(CYL,4)
//SORTWK02 DD UNIT=SYSDA,SPACE=(CYL,4)
//SORTWK03 DD UNIT=SYSDA,SPACE=(CYL,4)
//SORTWK04 DD UNIT=SYSDA,SPACE=(CYL,4)
//*
//**********************************************************************RAINCODE
//SORT03   EXEC PGM=SORT                                                RAINCODE
//SYSOUT   DD SYSOUT=*                                                  RAINCODE
//SORTIN   DD DSN=&P12Q..NSCCD$01.POLC.EXTR(+1),                        RAINCODE
//            DISP=SHR                                                  RAINCODE
//SORTOUT  DD DSN=&P12Q..NSCCD$01.POLC.EXTR.BACKUP(+1),                 RAINCODE
//            DISP=(NEW,CATLG,DELETE),                                  RAINCODE
//            SPACE=(CYL,(10,5),RLSE),                                  RAINCODE
//            DCB=(RECFM=FB,LRECL=350,BLKSIZE=0)                        RAINCODE
//SYSIN    DD *                                                         RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//**********************************************************************RAINCODE
//SORT04   EXEC PGM=SORT                                                RAINCODE
//SYSOUT   DD SYSOUT=*                                                  RAINCODE
//SORTIN   DD DSN=&P12Q..NSCCD$01.BCSCOMM.EXTR(+1),                     RAINCODE
//            DISP=SHR                                                  RAINCODE
//SORTOUT  DD DSN=&P12Q..NSCCD$01.BCSCOMM.EXTR.BACKUP(+1),              RAINCODE
//            DISP=(NEW,CATLG,DELETE),                                  RAINCODE
//            SPACE=(CYL,(20,5),RLSE),                                  RAINCODE
//            DCB=(RECFM=FB,LRECL=364,BLKSIZE=0)                        RAINCODE
//SYSIN    DD *                                                         RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//**********************************************************************RAINCODE
//SORT05   EXEC PGM=SORT                                                RAINCODE
//SYSOUT   DD SYSOUT=*                                                  RAINCODE
//SORTIN   DD DSN=&P12Q..NSCCD$01.AGENTS.EXTR(+1),                      RAINCODE
//            DISP=SHR                                                  RAINCODE
//SORTOUT  DD DSN=&P12Q..NSCCD$01.AGENTS.EXTR.BACKUP(+1),               RAINCODE
//            DISP=(NEW,CATLG,DELETE),                                  RAINCODE
//            SPACE=(CYL,(20,5),RLSE),                                  RAINCODE
//            DCB=(RECFM=FB,LRECL=1000,BLKSIZE=0)                       RAINCODE
//SYSIN    DD *                                                         RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//**********************************************************************
//*    CREATE EMPTY GDG GEN 1 FILES
//**********************************************************************
//*GDGBCSN  EXEC PGM=SCUP,PARM=SELECT,REGION=4096K
//*SYSPRINT DD SYSOUT=*
//*SYSUT1   DD DUMMY
//*SYSUT2   DD DSN=&DE1Q..DBCSW$20.NSCCLTC(+1),
//*            DISP=(,CATLG,DELETE),
//*            SPACE=(TRK,(1,1),RLSE),
//*SUBREORG   DCB=(MODELDCB,DSORG=PS,LRECL=358,RECFM=FB)
//*            DCB=(MODELDCB,DSORG=PS,LRECL=364,RECFM=FB)
//*
//**********************************************************************
//*    CHNAGED SCUP to SORT for RAINCODE Migration
//**********************************************************************
//GDGBCSN  EXEC PGM=SORT,REGION=4096K
//SORTIN   DD DUMMY
//SYSIN     DD *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//SORTOUT  DD DSN=&DE1Q..DBCSW$20.NSCCLTC(+1),
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(1,1),RLSE),
//*SUBREORG   DCB=(MODELDCB,DSORG=PS,LRECL=358,RECFM=FB)
//            DCB=(MODELDCB,DSORG=PS,LRECL=364,RECFM=FB)
//SYSOUT    DD SYSOUT=*                                                 RAINCODE
//SYSPRINT  DD SYSOUT=*                                                 RAINCODE
//*
//**********************************************************************
//*GDGBCSA  EXEC PGM=SCUP,PARM=SELECT,REGION=4096K
//*SYSPRINT DD SYSOUT=*
//*SYSUT1   DD DUMMY
//*SYSUT2   DD DSN=&DE1Q..DBCSW$25.LTCACORD(+1),
//*            DISP=(,CATLG,DELETE),
//*            SPACE=(TRK,(1,1),RLSE),
//*SUBREORG   DCB=(MODELDCB,DSORG=PS,LRECL=358,RECFM=FB)
//*            DCB=(MODELDCB,DSORG=PS,LRECL=364,RECFM=FB)
//*
//**********************************************************************
//*    CHNAGED SCUP to SORT for RAINCODE Migration
//**********************************************************************
//GDGBCSA  EXEC PGM=SORT,REGION=4096K
//SORTIN   DD DUMMY
//SYSIN     DD *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//SORTOUT  DD DSN=&DE1Q..DBCSW$25.LTCACORD(+1),
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(1,1),RLSE),
//*SUBREORG   DCB=(MODELDCB,DSORG=PS,LRECL=358,RECFM=FB)
//            DCB=(MODELDCB,DSORG=PS,LRECL=364,RECFM=FB)
//SYSOUT    DD SYSOUT=*                                                 RAINCODE
//SYSPRINT  DD SYSOUT=*                                                 RAINCODE
//*
//**********************************************************************
//*           BACKUP BCS FILE - LTCMFR
//**********************************************************************
//BCSBK EXEC PGM=SORT
//SYSUDUMP DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR
//SORTIN   DD DSN=P12.NSCCD$01.BCSCOMM.EXTR,DISP=SHR
//SORTOUT  DD DSN=P12.NSCCD$01.BCSCOMM.EXTR.COPY,
//            DISP=(NEW,CATLG,CATLG),
//            SPACE=(CYL,(20,5),RLSE),
//            DCB=MODELDCB
//SYSIN    DD DSN=&CTCQ(SORTCPY),DISP=SHR
//*
//**********************************************************************
//*          BACKUP POLC FILE - LTCMFR
//**********************************************************************
//POLCBK EXEC PGM=SORT
//SYSUDUMP DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR
//SORTIN   DD DSN=P12.NSCCD$01.POLC.EXTR,DISP=SHR
//SORTOUT  DD DSN=P12.NSCCD$01.POLC.EXTR.COPY,
//            DISP=(NEW,CATLG,CATLG),
//            SPACE=(CYL,(20,5),RLSE),
//            DCB=MODELDCB
//SYSIN    DD DSN=&CTCQ(SORTCPY),DISP=SHR
//*
//**********************************************************************
//*         BACKUP PNOMAST FILE - LTCMFR
//**********************************************************************
//*PNOMSBK EXEC PGM=SORT
//*SYSUDUMP DD SYSOUT=*
//*SYSPRINT DD SYSOUT=*
//*SYSOUT   DD SYSOUT=*
//*SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR
//*SORTIN   DD DSN=P12.NSCCD$01.PNOMAST.EXTR,DISP=SHR
//*SORTOUT  DD DSN=P12.NSCCD$01.PNOMAST.EXTR.COPY,
//*           DISP=(NEW,CATLG,CATLG),
//*           SPACE=(CYL,(20,5),RLSE),
//*           DCB=MODELDCB
//*SYSIN    DD DSN=&CTCQ(SORTCPY),DISP=SHR
//*
//**********************************************************************
//*         BACKUP AGENTS FILE - LTCMFR
//**********************************************************************
//AGENTSBK EXEC PGM=SORT
//SYSUDUMP DD SYSOUT=*
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//SORTLIB  DD DSN=SYS1.SORTLIB,DISP=SHR
//SORTIN   DD DSN=P12.NSCCD$01.AGENTS.EXTR,DISP=SHR
//SORTOUT  DD DSN=P12.NSCCD$01.AGENTS.EXTR.COPY,
//            DISP=(NEW,CATLG,CATLG),
//            SPACE=(CYL,(20,5),RLSE),
//            DCB=MODELDCB
//SYSIN    DD DSN=&CTCQ(SORTCPY),DISP=SHR
//*********************************************************************
//*    CREATE EMPTY MASTER FILE  - LN0083
//*********************************************************************
//STEP0A   EXEC PGM=IEFBR14
//MAST    DD DSN=P12.NSCCD$01.PNOMAST.EXTR.COPY,
//           DISP=(NEW,CATLG,CATLG),
//           SPACE=(CYL,(80,20),RLSE),
//           DCB=(RECFM=FB,LRECL=13892,BLKSIZE=0)
//SYSPRINT DD SYSOUT=*
//SYSOUT   DD SYSOUT=*
//*
