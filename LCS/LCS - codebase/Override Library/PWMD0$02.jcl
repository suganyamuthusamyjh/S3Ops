//PWMD0$02 JOB (D13171,0,AFS),'ï     DUE OUT = 1200',MSGLEVEL=(1,1),    P       
//*                                                                             
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWMD00                                             P       
/*JOBPARM R=C03C                                                                
//*        EXEC OPRERUN                                                         
//PWMD0235 EXEC PGM=PNOW0210,PARM='GA',COND=(0,NE),REGION=4096K,        01940039
//             DPRTY=(15,9)
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//*        DD  DSN=P11.TRADDATE.LINKLIB,DISP=SHR                                
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//MSTINPUT DD  DSN=P10.PWMD0$02.WDLB.T,DISP=(OLD,DELETE,KEEP),          01960043
//             LABEL=(,SUL),DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)      01590035
//         DD  DSN=P10.PWMD0$02.WDGA.T,DISP=(OLD,DELETE,KEEP),          01980043
//             LABEL=(,SUL),DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)      198PDD90
//RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                  02000035
//SYSOUT00 DD  DSN=NULLFILE,DCB=(RECFM=FBA,LRECL=133,BLKSIZE=3990)      02010035
//SYSOUT01 DD  DSN=P10.PWMD0$02.WD113(+1),DISP=(,CATLG,DELETE),         02020000
//             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                     02030000
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              02040000
//OUTBASIC DD  DSN=P12.PWMD0$02.OUTBASIC(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR004 DD  DSN=P12.PWMD0$02.OUTTR004(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR005 DD  DSN=P12.PWMD0$02.OUTTR005(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR082 DD  DSN=P12.PWMD0$02.OUTTR082(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR083 DD  DSN=P12.PWMD0$02.OUTTR083(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR110 DD  DSN=P12.PWMD0$02.OUTTR110(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR111 DD  DSN=P12.PWMD0$02.OUTTR111(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR131 DD  DSN=P12.PWMD0$02.OUTTR131(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//OUTTR132 DD  DSN=P12.PWMD0$02.OUTTR132(+1),DISP=(,CATLG,DELETE),      RL020019
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RL020019
//             DCB=(MODELDCB,RECFM=FB,LRECL=135,DSORG=PS)               RL020019
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       02050035
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       02060035
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(2),,CONTIG)                       02070035
//SYSUDUMP DD  SYSOUT=D                                                 02080035
//SYSOUT   DD  SYSOUT=*                                                 02090035
//*                                                                     02100000
//************************************************************          RL020019
//* SEND DAILY PNO GENEDIT ERROR FILES TO WHMM2489 SERVER    *          RL020019
//************************************************************          RL020019
//*FTP1     EXEC  PGM=FTP,REGION=2048K,PARM='WHMM2489  (EXIT'           P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMD1006),DISP=SHR                 P#340710
//*                                                                     RL020019
//* CD COMMHIST                                                         RL020019
//* DIR                                                                 RL020019
//* PUT 'P12.PWMD0$02.OUTBASIC(0)' PNO_BASIC.TXT                        RL020019
//* PUT 'P12.PWMD0$02.OUTTR004(0)' PNO_TRLR_4.TXT                       RL020019
//* PUT 'P12.PWMD0$02.OUTTR005(0)' PNO_TRLR_5.TXT                       RL020019
//* PUT 'P12.PWMD0$02.OUTTR082(0)' PNO_TRLR_82.TXT                      RL020019
//* PUT 'P12.PWMD0$02.OUTTR083(0)' PNO_TRLR_83.TXT                      RL020019
//* PUT 'P12.PWMD0$02.OUTTR110(0)' PNO_TRLR_110.TXT                     RL020019
//* PUT 'P12.PWMD0$02.OUTTR111(0)' PNO_TRLR_111.TXT                     RL020019
//* PUT 'P12.PWMD0$02.OUTTR131(0)' PNO_TRLR_131.TXT                     RL020019
//* PUT 'P12.PWMD0$02.OUTTR132(0)' PNO_TRLR_132.TXT                     RL020019
//* QUIT                                                                RL020019
//FTP1     EXEC FTPSMFTP,REGION=2048K,DPRTY=(15,9)                     P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                   P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMD1006)                            P#340710
//*                                                                    RL020019
//RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP1),DPRTY=(15,9)  P#340710
//*RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP1.MFTPROD)       P#340710
//*                                                                     RL020019
//*                                                                     RL020019
//*COMMENTED OUT DUE TO INFOPAC;  9/95  POH  PR# 950816                 02110035
//*GTPLIB STEP TAKEN OUT 4/99, PR#981158                                DS981158
//*                                                                     02180000
//*   DAILY AGENCY PREMIUM BALANCE                                      02190035
//*     THIS PROGRAM PUTS OUT A RETURN-CODE                             02200035
//*     OF 4 IF THE AGENCIES ARE IN BALANCE                             02210035
//PWMD0240 EXEC PGM=PNOW0201,REGION=6M,COND=(0,NE),DPRTY=(15,9)         038LOK91
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//*   POST BALANCE                                                      02240035
//DD1      DD  DSN=P11.PADDY$04.ADAP(0),DISP=SHR                        02250000
//*   DAILY COMMISSION                                                  02260035
//DD2      DD  DSN=P11.PWMD0$01.WD04D(0),DISP=SHR                       02270000
//*   DAILY MASTER FROM PLATEAU II                                      02280035
//DD3      DD  DUMMY                                                    AS458803
//*DD3      DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,LABEL=(,SUL),      AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*   OUT OF BALANCE FILE                                               02310035
//DD4      DD  DSN=P10.PWMD0$02.WD10.T(+1),DISP=(,CATLG,DELETE),        02320045
//             DCB=(MODELDCB,RECFM=FB,LRECL=21,DSORG=PS),UNIT=SYSDA,    038LOK91
//             SPACE=(TRK,(135,1),RLSE),LABEL=(,SUL)                    00JL1357
//SYSOUT   DD  SYSOUT=*                                                 02350000
//SYSUDUMP DD  SYSOUT=D                                                 02360000
//*                                                                     02370000
//*                                                                     02380000
//*   THIS STEP MAY BE BYPASSED IF                                      02390035
//*   ALL AGENCIES ARE IN BALANCE                                       02400035
//PWMD0245 EXEC PGM=PNOW0202,REGION=4096K,COND=(0,NE,PWMD0240),         02410039
//             DPRTY=(15,9)
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                02430000
//INBALDD  DD  DSN=P10.PWMD0$02.WD10.T(+1),DISP=(OLD,DELETE,KEEP),      02440045
//             LABEL=(,SUL)                                             02450000
//SRTBALDD DD  DSN=P10.PWMD0$02.WD10.T(+2),DISP=(,CATLG,DELETE),        02460045
//             UNIT=SYSDA,SPACE=(TRK,(135,1),RLSE),LABEL=(,SUL),        00JL1357
//             DCB=(MODELDCB,RECFM=FBS,LRECL=21,DSORG=PS)               038LOK91
//SORTWK01 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               02490000
//SORTWK02 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               02500000
//SORTWK03 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               02510000
//SORTWK04 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               00JL1357
//SORTWK05 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               00JL1357
//SORTWK06 DD  UNIT=SYSDA,SPACE=(CYL,(1))                               00JL1357
//SYSOUT   DD  SYSOUT=*                                                 02520035
//SYSUDUMP DD  SYSOUT=D                                                 02530035
//*                                                                     02540000
//*                                                                     02550000
//*  THIS STEP WILL RUN WHETHER THE AGENCIES ARE IN BALANCE OR NOT.     02560035
//*  IF THEY ARE IN BALANCE, IT WILL EDIT STATEMENT TO THAT AFFECT.     02570035
//PWMD0250 EXEC PGM=PNOW0203,COND=(5,LT,PWMD0240),REGION=4096K,         02580035
//             DPRTY=(15,9)
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           01250035
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         01250035
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//INDD     DD  DSN=P10.PWMD0$02.WD10.T,DISP=(OLD,DELETE,KEEP),          02600045
//             LABEL=(,SUL)                                             02610000
//OUTDD    DD  DSN=P10.PWMD0$02.WD111(+1),DISP=(,CATLG,DELETE),         02620000
//             UNIT=PRINT,SPACE=(TRK,(500,30),RLSE),LABEL=(,SUL),       00JL1357
//*            DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              CTS64939
//             DCB=(MODELDCB,RECFM=FB,LRECL=121,DSORG=PS)               CTS64939
//SYSOUT   DD  SYSOUT=*                                                 02650035
//SYSUDUMP DD  SYSOUT=D                                                 02660035
//* GTPLIB STEP TAKEN OUT 4/99, PR#981158                               DS981158
//*                                                                     064MCF91
//*JSCUP007 EXEC PGM=JESSCUP,REGION=320K,COND=(0,NE,PWMD0250)           CQ006839
//*INPUT    DD  DSN=P11.PWMD0$01.WDLUP(0),DISP=OLD,DCB=RECFM=FBA        CQ006839
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,CHARS=(P15)          CQ006839
//*GTPLIB   DD  DSN=JH.GTPLIB(WDLUP),DISP=SHR                           CQ006839
//*SYSPRINT DD  SYSOUT=*                                                CQ006839
//*                                                                     064MCF91
//*                                                                     064MCF91
//*PRINTING OF LIFEPRO                                                          
//*JSCUP008 EXEC PGM=JESSCUP,REGION=320K,COND=(0,NE,PWMD0250)           SD042651
//*INPUT    DD  DSN=P11.PWMD0$01.WDLLP(0),DISP=OLD,DCB=RECFM=FBA        SD042651
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,CHARS=(P15)          SD042651
//*GTPLIB   DD  DSN=JH.GTPLIB(WDLLP),DISP=SHR                           SD042651
//*SYSPRINT DD  SYSOUT=*                                                SD042651
//*                                                                     01OF0668
//**********************************************                        02750035
//*        BACKUP DATA SETS ONTO TAPE          *                        02760035
//**********************************************                        02770035
//*COPY01   EXEC PGM=SCUP,PARM='SELECT',REGION=128K                     AS458803
//*SYSUT1   DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,LABEL=(,SUL)       AS458803
//*SYSUT2   DD  DSN=P11.PWMD0$02.WDMI(+1),                              AS458803
//*             DISP=(,CATLG,DELETE),                                   AS458803
//*             LABEL=(,SUL),                                           AS458803
//*             DCB=(MODELDCB,RECFM=U,BLKSIZE=4253),                    AS458803
//*             UNIT=TAPEA,                                             AS458803
//*             SPACE=(TRK,(3000,1500),RLSE)                            AS458803
//*SYSPRINT DD  SYSOUT=*                                                AS458803
//*                                                                     02830035
//*COPY01A  EXEC PGM=SCUP,PARM='SELECT',REGION=128K                     RAINCODE
//*SYSUT1   DD  DSN=P11.PWMD0$01.PDLC.T,DISP=SHR,                       RAINCODE
//COPY01A  EXEC PGM=SORT,REGION=128K,DPRTY=(15,9)                       RAINCODE
//SORTIN   DD  DSN=P11.PWMD0$01.PDLC.T,DISP=SHR,                        RAINCODE
//             LABEL=(,SUL)                                             01440042
//         DD  DSN=P11.PWMD0$01.PDLCO.T,DISP=SHR,                       094MCF92
//             LABEL=(,SUL)                                             01440042
//*SYSUT2   DD  DSN=P11.PWMD0$02.WDLM(+1),                              RAINCODE
//*SORTOUT   DD  DSN=P11.PWMD0$02.WDLM(+1),                             RAINCODE
//SORTOUT   DD  DSN=P11.PWMD0$02.WDLM1(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    028LOK92
//             LABEL=(,SUL),                                            028LOK92
//*            DCB=(MODELDCB,RECFM=U,BLKSIZE=4253),                     028LOK92
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0),                     028LOK92
//             UNIT=TAPEA,                                              028LOK92
//             SPACE=(TRK,(30,15),RLSE)                                 028LOK92
//SYSPRINT DD  SYSOUT=*                                                 064MCF91
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD *                                                         RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*******************************************************************           
//SORT     EXEC PGM=SORT,DPRTY=(15,9)                                   01920000
//SORTIN   DD  DSN=P11.PWMD0$02.WDLM1(+1),DISP=SHR                      01920000
//SORTOUT  DD  DSN=P11.PWMD0$02.WDLM(+1),                               01920000
//             DISP=(,CATLG,DELETE),                                    01920000
//             SPACE=(CYL,(60,25),RLSE),                                01920000
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      01920000
//SYSOUT   DD  SYSOUT=*                                                 01920000
//SYSPRINT DD  SYSOUT=*                                                 01920000
//SYSIN    DD  *                                                        01920000
      SORT FIELDS=COPY,SKIPREC=1                                        01920000
//*                                                                     01930000
//*                                                                     03250035
//*                                                                     02830035
//CLEANUP  EXEC PGM=IDCAMS,REGION=256K,DPRTY=(15,9)                     064MCF91
//          COND=(0,NE,COPY01A)                                         AS458803
//SYSPRINT DD  SYSOUT=*                                                 064MCF91
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMD1005),DISP=SHR                  064MCF91
//*                                                                     00350000
//**************************************************************        03310035
//* BE CAUTIOUS WHEN ADDING STEPS WITH COND= TO THIS PROC.     *        03320035
//* STEP PWMD0240 PUTS OUT A RETURN CODE OF '4' WHEN THE       *        03330035
//* AGENCIES ARE IN BALANCE.  ANY LATER STEP WITH COND=(0,NE)  *        03340035
//* AND NO STEPNAME WILL THEREFORE BE BYPASSED.                *        03350035
//**************************************************************        03360035
//********************************************************************* 00010002
//*                       INFOPAC STEPS                               * 00020002
//*                                                                   * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//********************************************************************* 00060002
//*                                                                     00070002
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWMDIP02',      00010004
//             DPRTY=(15,9)
//         PFIX1='VDEB2.PWMD0$02',RUN='PWMDCD02',SYSOUT='*',            00020001
//         PFIX2='DE0.PWMD0$02'                                         00030000
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWMD0$02),FREE=CLOSE                   00260002
//*                                                                     00480002
//**********************************************************************00490002
//* RIS1L082(WD203) PNO COMMISSION HI-LIGHTS      *  NO PACKETS        *00500002
//* RIS1L254(WD112) PNO DA ERROR LISTING GENEDITS *  PACKETS           *00500002
//* RIS1L255(WD113) PNO GA ERROR LISTING GENEDITS *  PACKETS           *00500002
//* RIS1L256(WD201) PNO DA ERROR LISTING          *  PACKETS           *00500002
//* RIS1L257(WD202) PNO GA ERROR LISTING          *  PACKETS           *00500002
//* RIS1L327(WD111) PNO OUT OF BALANCE LIST       *  PACKETS           *00500002
//**********************************************************************00520002
//INFOPAC.RIS1L082 DD  DSN=P10.PWMD0$02.WD203(+1),DISP=SHR              00530002
//*INFOPAC.RIS1L254 DD  DSN=P10.PWMD0$02.WD112(+1),DISP=SHR             MG990176
//INFOPAC.RIS1L255 DD  DSN=P10.PWMD0$02.WD113(+1),DISP=SHR              00530002
//*INFOPAC.RIS1L256 DD  DSN=P10.PWMD0$02.WD201(+1),DISP=SHR             MG990176
//*INFOPAC.RIS1L257 DD  DSN=P10.PWMD0$02.WD202(+1),DISP=SHR             PM152834
//INFOPAC.RIS1L257 DD  DSN=P10.PWMD0$02.WD202.ERRLIFE(+1),DISP=SHR      PM152834
//INFOPAC.RIS1O347 DD  DSN=P10.PWMD0$02.WD202.ERRLTC(+1),DISP=SHR       PM152834
//INFOPAC.RIS1L327 DD  DSN=P10.PWMD0$02.WD111(+1),DISP=SHR              00530002
//INFOPAC.RIS1255P DD  DSN=P10.PWMD0$02.WD113(+1),DISP=SHR              00530002
//INFOPAC.RIS1L754 DD  DSN=P11.PWMD0$01.WDLLP(0),DISP=SHR               00540002
//INFOPAC.RIS1L974 DD  DSN=P11.PWMD0$01.PDRLP(0),DISP=SHR               MJ031772
//*                                                                     00550002
//*                                                                     00560002
//*                                                                     00570002
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *           00580002
//* OPERATOR FOR RCGEN1:                                                00590002
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE         00600002
//* NOTIFY SWAT/OWNERS THAT PWMD0$02 ENCOUNTERED PROBLEMS               00610002
//* IN THE IDCAMS/INFOPAC STEPS.                                        00620002
//*                                                                     00630002
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999',      00640002
//             DPRTY=(15,9)
//**====================================================================00650002
//CAVW01  EXEC CADELIV,IGEN=SHR,DPRTY=(15,9)                           P#454138
//       INDSN=P10.PWMD0$02.WD203(0),                                  P#454138
//       INFRM=FRM1                                                    P#454138
//*                                                                    P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U888',      P#454138
//             DPRTY=(15,9)
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,DPRTY=(15,9)                           P#454138
//       INDSN=P10.PWMD0$02.WD113(+1),                                 P#454138
//       INFRM=FRM2                                                    P#454138
//*                                                                    P#454138
//RCGENIP2  EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U888',     P#454138
//             DPRTY=(15,9)
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,DPRTY=(15,9)                           P#454138
//       INDSN=P10.PWMD0$02.WD202.ERRLIFE(0),                          P#454138
//       INFRM=FRM3                                                    P#454138
//*                                                                    P#454138
//RCGENIP3  EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U888',     P#454138
//             DPRTY=(15,9)
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW04  EXEC CADELIV,IGEN=SHR,DPRTY=(15,9)                           P#454138
//       INDSN=P10.PWMD0$02.WD111(+1),                                 P#454138
//       INFRM=FRM4                                                    P#454138
//*                                                                    P#454138
//RCGENIP4  EXEC PGM=RCGEN,COND=(0,EQ,CAVW04.PSTEP01),PARM='U888',     P#454138
//             DPRTY=(15,9)
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW05  EXEC CADELIV,IGEN=SHR,DPRTY=(15,9)                           P#454138
//       INDSN=P10.PWMD0$02.WD202.ERRLTC(0),                           P#454138
//       INFRM=FRM5                                                    P#454138
//*                                                                    P#454138
//RCGENIP5  EXEC PGM=RCGEN,COND=(0,EQ,CAVW05.PSTEP01),PARM='U888',     P#454138
//             DPRTY=(15,9)
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW06  EXEC CADELIV,IGEN=SHR,DPRTY=(15,9)                           P#454138
//       INDSN=P10.PWMD0$02.WD113(+1),                                 P#454138
//       INFRM=FRM6                                                    P#454138
//*                                                                    P#454138
//RCGENIP6  EXEC PGM=RCGEN,COND=(0,EQ,CAVW06.PSTEP01),PARM='U888',     P#454138
//             DPRTY=(15,9)
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW07  EXEC CADELIV,IGEN=SHR,DPRTY=(15,9)                           P#454138
//       INDSN=P11.PWMD0$01.WDLLP(0),                                  P#454138
//       INFRM=FRM7                                                    P#454138
//*                                                                    P#454138
//RCGENIP7  EXEC PGM=RCGEN,COND=(0,EQ,CAVW07.PSTEP01),PARM='U888',     P#454138
//             DPRTY=(15,9)
//*                                                                    P#454138
//**********************************************************************P#454138
//CAVW08  EXEC CADELIV,IGEN=SHR,DPRTY=(15,9)                           P#454138
//       INDSN=P11.PWMD0$01.PDRLP(0),                                  P#454138
//       INFRM=FRM8                                                    P#454138
//*                                                                    P#454138
//RCGENIP8  EXEC PGM=RCGEN,COND=(0,EQ,CAVW08.PSTEP01),PARM='U888',     P#454138
//             DPRTY=(15,9)
//*                                                                     P#454138
