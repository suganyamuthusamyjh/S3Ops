//**********************************************************************00000127
//*  10/24/96 C. POLITO UPDATE NEW 5.2 VERSION OF INFOPAC.             *00000227
//*  M647                                                              *00000346
//**********************************************************************00000427
//*                                                                    *00000227
//*  PROC:  PWGW0700, ON SYS2.PNO2.PROCLIB                             *00000346
//*                                                                    *00000427
//*  PRODUCTION JOB: PWGW0$07                                          *00000546
//*                                                                    *00000627
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *00000759
//*                                                                    *00000827
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *00000946
//*                                                                    *00001027
//*  PROJECT LEADER:  ROSS VROOM                                       *00001159
//*                                                                    *00001227
//*  LAST UPDATED:  FEB. 15, 1988          BY:  L. WIVAGG              *00001367
//*                                                                    *00001463
//*  FUNCTION:  CREATE THE CLIENT CARD                                 *00001727
//*                                                                    *00001827
//*---------------------------------------------------------------------00001970
//*                                                                     00002070
//*   EFF/REV    PR.      CHGD                                          00002170
//*    DATE      NO.      BY                  REASON                    00002270
//*  --------  --------  -----------     -----------------------        00002370
//*  05/15/23  PM458803  COGNIZANT -    PROJECT: @LAST CONVERSION       UV458803
//*                      ANKANA SAHA    INTEGRATION(#458803)            UV458803
//*                      (SAHAANK)      - U/V/F CONVERSION              UV458803
//*  02/21/22  PM458803  COGNIZANT -    PROJECT: @LAST CONVERSION       AS458803
//*                      ANKANA SAHA    INTEGRATION(#458803)            AS458803
//*                      (SAHAANK)      - PNO/MDO CONVERSION            AS458803
//*                                     - COMMENT OUT PNO FILES         AS458803
//*  10/15/15  PM250973  SNEHA          CHANGE PRINT OPTION IN          PM250973
//*                                     INFOPAC SO SOME OF THE REPORTS  PM250973
//*                                     NO LONGER AUTOMATICALLY PRINT   PM250973
//*  04/21/00   MG990176 IMR            MA ELIMINATION PROJECT -        MG990176
//*                                   - DUMMIED COMBINED AGENT FILE -   MG990176
//*                                     WW13D.                          MG990176
//*                                   - NEW GA PROFILE FILE BEING USED  MG990176
//*  08/03/99   990577   IMR            BDAM TO VSAM CONVERSION         IM990577
//*  04/13/99   981158   BRYANT SMITH   BDAM TO VSAM CONVERSION         DS981158
//*  05/17/99   980970   IMR            BDAM TO VSAM CONVERSION         DS981158
//*  08/24/98   RPRC614  M. FELIZARDO   REMOVE FICHE FOR WGCDDF         LM960900
//*  07/03/96   960900   L.MCRAE-LABERGE MODIFY INFOPAC STEP TO ALLOW   LM960900
//*                                      PRINTING PER USER REQUEST.     LM960900
//*  06/11/96   960900   L.MCRAE-LABERGE ADD P10.PWGW0$06.WWGP1(0) TO   LM960900
//*                                      INFOPAC STEP IN THIS JOB       LM960900
//*  05/01/96   960251   T. SHIPLEY     ADD P10.PWGW0$04.WGRP(0) TO     96TAS251
//*                                     INFOPAC STEP IN THIS JOB        96TAS251
//*  10/26/95   M404     C. POLITO      ADD FICHE BACK INTO JOB UNTIL   187LOK90
//*                                  NEW VERSION OF INFOPAC  INSTALLED  187LOK90
//*  03/14/95   M223     A. CAMPBELL    ADD INFOPAC STEP/REMOVE DXUTIL  187LOK90
//*                                     STEP FOR WGCDF.                 187LOK90
//*    9/90     PR 187   L. KNAPP       ADAPT DATA SET AND PRINT ON     187LOK90
//*                                     ANACOMP MICROFICHE EQUIPMENT:   187LOK90
//*                                     P11.PWGW0$07.WGCDF(+1)          187LOK90
//*                                                                     187LOK90
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       00002470
//*                                                                     00002570
//**********************************************************************00003044
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//*                                                                     00006127
//PWGW0700 EXEC PGM=IDCAMS,REGION=256K                                  00006268
//SYSPRINT DD  SYSOUT=*                                                 00006335
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0701),DISP=SHR                  00006446
//SYSUDUMP DD  SYSOUT=D                                                 00006536
//SYSOUT   DD  SYSOUT=*                                                 00006636
//*                                                                     00006744
//**********************************************************************00006844
//*  THIS STEP 1) READS THE FILE OF COMMISSION RECORDS                 *00006944
//*            2) SELECTS RECORDS APPLICABLE FOR CLIENT CARD           *00007044
//*            3) ADDS A SORT LEADER                                   *00007144
//*            4) WRITES THE RECORD OUT AS VB SO IT CAN BE SORTED      *00007244
//*               WITH THE SELECTED PNO AND VLI MASTER RECORDS         *00007344
//**********************************************************************00007444
//*                                                                     00007535
//PWGW0710 EXEC PGM=PNOWCSLC,REGION=4M                                  00007646
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SYSOUT   DD  SYSOUT=*                                                 00007843
//SYSUDUMP DD  SYSOUT=D                                                 00007943
//*                                                                     00008024
//*  DSN NAME CHANGE THIS FILE HAS TUCKER ANTHONY RECORDS ON IT NOW     00008167
//INCOMM   DD  DSN=P11.PWGW0$01.WWGJ(0),DISP=OLD,                       00008266
//             LABEL=(,SUL)                                             00008324
//*                                                                     00008424
//*           OBMT FILE                                                 00008560
//OBMT     DD  DSN=VISS2.PWORB$00.WDOBD.Y2K,DISP=SHR                    DS981158
//*                                                                     00008760
//*                                                                     00008760
//OUTSEL   DD  DSN=&WGCC,DISP=(NEW,PASS),                               00008846
//             UNIT=SYSDA,SPACE=(TRK,(200,100),RLSE),                   00008936
//             DCB=(MODELDCB,RECFM=VB,LRECL=718)                        00009140
//*---------------------------------------------------------------------DS981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    DS981158
//*---------------------------------------------------------------------DS981158
//VERWDOB1 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWDOBT2),DISP=SHR                  C090MIG8
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWDOBT2),DISP=SHR                    C090MIG8
//*                                                                     DS981158
//*---------------------------------------------------------------------DS981158
//**********************************************************************00620073
//*                                                                     00009224
//**********************C090-MIGRATION*****************************             
//*PWGW0715 EXEC PGM=SCUP,REGION=512K,PARM='SELECT'                     078LOK91
//PWGW0715 EXEC PGM=SORT,REGION=512K                                            
//**********************C090-MIGRATION*****************************             
//SYSPRINT DD  SYSOUT=*                                                 078LOK91
//**********************C090-MIGRATION*****************************             
//*SYSUT1   DD  DSN=&WGCC,DISP=SHR                                      078LOK91
//*SYSUT2   DD  DSN=P11.PWGW0$07.WGCC(+1),                              078LOK91
//SORTIN   DD  DSN=&WGCC,DISP=SHR                                               
//SORTOUT   DD  DSN=P11.PWGW0$07.WGCC(+1),                                      
//**********************C090-MIGRATION*****************************             
//             DISP=(NEW,CATLG,DELETE),UNIT=SYSDA,                      078LOK91
//             SPACE=(TRK,(100,50),RLSE),                               078LOK91
//             DCB=(MODELDCB,RECFM=VB,LRECL=4249,BLKSIZE=4253)          078LOK91
//**********************C090-MIGRATION*****************************             
//SYSIN    DD *                                                                 
  SORT FIELDS=COPY                                                              
/*                                                                              
//**********************C090-MIGRATION*****************************             
//*                                                                     00610073
//**********************************************************************00620073
//*                                                                     00009327
//**********************************************************************00009427
//*  THIS STEP SORTS THE SELECTED PNO AND VLI MASTER RECORDS SO THAT   *00009527
//*  THE MASTER AND COMMISSION RECORDS FOR EACH POLICY WILL BE GROUPED *00009627
//*  TOGETHER FOR INPUT TO THE EDIT MODULE.                            *00009727
//**********************************************************************00009827
//*                                                                     00009927
//PWGW0720 EXEC PGM=SORT,REGION=2432K,COND=(0,NE)                       00010070
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00010124
//SYSOUT   DD  SYSOUT=*                                                 00010226
//SYSUDUMP DD  SYSOUT=D                                                 00010326
//*SORTIN   DD  DSN=P11.PWMD0$02.WGCM,DISP=SHR                          AS458803
//*SORTIN   DD  DSN=VL1.VCOMDR$2.VGCM,DISP=SHR                          RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$07.WGCC(+1),DISP=SHR                       00010427
//*                                                                     00010427
//SORTOUT  DD  DSN=P10.PWGW0$07.WGCS.T,DISP=(NEW,CATLG,DELETE),         00010971
//             UNIT=SYSDA,SPACE=(TRK,(200,100),RLSE),                   RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   00011131
//*                                                                     00011227
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0702),DISP=SHR                  00011346
//*                                                                     00011424
//*                                                                     00011527
//**********************************************************************00011627
//* THIS MODULE CREATES AND EDITS CLIENT CARDS WHICH ARE ISSUED AT THE *00012049
//* FIRST PREMIUM PAYMENT OF A NEW POLICY.  IT BELONGS TO THE COMMIS-  *00012149
//* SION SYSTEM.  IT ALSO PUTS OUT A LIST OF CONTROL MESSAGES AND      *00012249
//* CONTINUES TO EDIT.                                                 *00012349
//**********************************************************************00012427
//*                                                                     00012527
//PWGW0730 EXEC PGM=PNOWCCED,REGION=4M,COND=(0,NE)                      00012646
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SYSOUT   DD  SYSOUT=*                                                 00014136
//SYSUDUMP DD  SYSOUT=D                                                 00014236
//*                                                                     00014327
//CLMSTCMM DD  DSN=P10.PWGW0$07.WGCS.T,DISP=SHR,                        00014471
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   00014562
//*                                                                     00014627
//*           CLIENT CARD FILE                                          00014730
//CLOUT    DD  DSN=P11.PWGW0$07.WGCD(+1),DISP=(NEW,CATLG,DELETE),       00014846
//             UNIT=SYSDA,SPACE=(TRK,(200,100),RLSE),                   00014936
//             DCB=(MODELDCB,RECFM=FB,LRECL=80,DSORG=PS)                187LOK90
//*                                                                     00015227
//*           CLIENT CARD ERROR FILE                                    00015330
//CLERR    DD  DSN=P11.PWGW0$07.WGCE(+1),DISP=(NEW,CATLG,DELETE),       00015446
//             UNIT=SYSDA,SPACE=(TRK,(50,20),RLSE),                     00015536
//             DCB=(MODELDCB,RECFM=FBA,LRECL=80,DSORG=PS)               00015763
//*                                                                     00015825
//*           COMBINED AGENTS FILE                                      00016227
//*RECIOD   DD  DSN=P11.PWCW0$05.WW13D.Y2K,DISP=SHR,                    IM990577
//RECIOD   DD  DUMMY,                                                   MG990176
//             DSN=VISS2.PWCW0$05.WW13D.Y2K,DISP=SHR                    IM990577
//*             DCB=(BLKSIZE=8200)                                      IM990577
//*                                                                     00016527
//*           PROFILE EXTRACT                                           00016627
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,DISP=SHR                   DS981158
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            MG990176
//*                                                                     00016927
//*                                                                     00017425
//*---------------------------------------------------------------------DS981158
//*VERIFY  STEP FOR THE VSAM CLUSTER                                    DS981158
//*---------------------------------------------------------------------DS981158
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        DS981158
//SYSPRINT DD SYSOUT=*                                                  DS981158
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG6
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG6
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                 DS981158
//*                                                                     DS981158
//*---------------------------------------------------------------------IM990577
//*              VERIFY FOR VISS2.PWCW0$05.WW13D.Y2K                    IM990577
//*---------------------------------------------------------------------IM990577
//VERWW131 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        IM990577
//SYSPRINT DD  SYSOUT=*                                                 IM990577
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VVWW13T1),                         C090MIG7
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VVWW13T1),                           C090MIG7
//             DISP=SHR                                                 IM990577
//*                                                                     IM990577
//*---------------------------------------------------------------------IM990577
//**********************************************************************00017530
//*   THE CLIENT CARD IS PRINTED ON THE 9700 PRINTER.                  *00017637
//**********************************************************************00017730
//*                                                                     00017830
//*JSCUP001 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P11.PWGW0$07.WGCD(+1),DISP=SHR                      PM250973
//*SYSUT2   DD  SYSOUT=(1,,@GCD),COPIES=001,DEST=U028                   PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WGCD),DISP=SHR                            PM250973
//*                                                                     00037044
//**********************C090-MIGRATION*****************************             
//*PWGW0750 EXEC PGM=SCUP,PARM=SELECT,REGION=512K,COND=(0,NE)           00039352
//PWGW0750 EXEC PGM=SORT,REGION=512K,COND=(0,NE)                                
//**********************C090-MIGRATION*****************************             
//SYSPRINT DD  SYSOUT=*                                                 00039444
//**********************C090-MIGRATION*****************************             
//*SYSUT1   DD  DSN=P11.PWGW0$07.WGCD(+1),DISP=SHR                      00039552
//SORTIN   DD  DSN=P11.PWGW0$07.WGCD(+1),DISP=SHR                               
//**********************C090-MIGRATION*****************************             
//         DD  DSN=P11.PWGW0$07.WGCE(+1),DISP=SHR                       00039662
//**********************C090-MIGRATION*****************************             
//*SYSUT2   DD  DSN=P11.PWGW0$07.WGCDF(+1),DISP=(,CATLG,DELETE),        00039752
//SORTOUT   DD  DSN=P11.PWGW0$07.WGCDF(+1),DISP=(,CATLG,DELETE),                
//**********************C090-MIGRATION*****************************             
//             UNIT=PRINT,SPACE=(TRK,(300,150),RLSE),                   00039844
//             DCB=(MODELDCB,RECFM=FBA,LRECL=80,DSORG=PS)               00039952
//**********************C090-MIGRATION*****************************             
//SYSIN    DD *                                                                 
  SORT FIELDS=COPY                                                              
/*                                                                              
//**********************C090-MIGRATION*****************************             
//*                                                                     00018472
//**********************************************************************02900037
//*  AN EMPTY DATA SET, P11.PWGW0$07.WGBU, IS BEING CREATED FOR        *02910046
//*  THE PURPOSE OF MATCHING THE TAPE LABEL AND DSNAME FOR             *02920037
//*  THE STACKGTP TAPE.                                                *02930037
//**********************************************************************02940037
//*                                                                     02941037
//**********************C090-MIGRATION*****************************             
//*PWGW0760 EXEC PGM=SCUP,PARM=SELECT,REGION=512K,COND=(0,NE)           02950046
//*PWGW0760 EXEC PGM=SORT,REGION=512K,COND=(0,NE)                               
//***********************C090-MIGRATION*****************************            
//*SYSPRINT DD  SYSOUT=*                                                02960037
//***********************C090-MIGRATION*****************************            
//**SYSUT1   DD  DUMMY                                                  02970037
//**SYSUT2   DD  DSN=P10.PWGW0$07.WGBU,DISP=(,PASS),                    02980046
//*SORTIN   DD  DUMMY                                                           
//*SORTOUT   DD  DSN=P10.PWGW0$07.WGBU,DISP=(,PASS),                            
//***********************C090-MIGRATION*****************************            
//*             DCB=(RECFM=FB,LRECL=80,DSORG=PS),                       02990044
//*             UNIT=SYSDA,SPACE=(TRK,1)                                03000071
//***********************C090-MIGRATION*****************************            
//*SYSIN    DD *                                                                
//*SORT FIELDS=COPY                                                             
/*                                                                              
//**********************************************************************03011137
//*  THIS IS THE BACKUP STEP.                                          *03011437
//**********************************************************************03011537
//*                                                                     03012037
//*PWGW0770 EXEC PGM=STACKGTP,REGION=512K,COND=(0,NE)                   03020046
//*SYSPRINT DD  SYSOUT=*                                                03030037
//*STACKOUT DD  DSN=P10.PWGW0$07.WGBU,DISP=(,KEEP),UNIT=TAPEA           03040046
//*BACKUP1  DD  DSN=P10.PWGW0$07.WGBU,DISP=SHR                  LABEL=1 03060063
//**BACKUP2  DD  DSN=P11.PWMD0$02.WGCM,LABEL=(,SUL),DISP=SHR    LABEL=2 AS458803
//**BACKUP3  DD  DSN=VL1.VCOMDR$2.VGCM,LABEL=(,SUL),DISP=SHR     LABEL=303100063
//*BACKUP4  DD  DSN=P11.PWGW0$07.WGCC(+1),LABEL=(,SUL),DISP=SHR LABEL=4 03120063
//*                                                                     03260037
//******************************************************************************
//*REPLACED STACKGTP WITH IEBGENER        AS A PART OF C090 RAINCODE MIGRATION**
//******************************************************************************
//PWGW0770 EXEC PGM=IEBGENER,REGION=512K,COND=(0,NE)                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSUT1   DD  DSN=P11.PWGW0$07.WGCC(+1),DISP=SHR,LABEL=(,SUL) LABEL=1  RAINCODE
//SYSUT2   DD  DSN=P10.PWGW0$07.WGBU(+1),                               RAINCODE
//             DISP=(NEW,CATLG,DELETE),UNIT=TAPEA,                      RAINCODE
//             SPACE=(TRK,(100,50),RLSE),                               RAINCODE
//             DCB=(MODELDCB,RECFM=VB,LRECL=4249,BLKSIZE=4253)          RAINCODE
//******************************************************************************
//*REPLACED DISKMGMT WITH IEFBR14         AS A PART OF C090 RAINCODE MIGRATION**
//******************************************************************************
//*                                                                     RAINCODE
//CLEANUP  EXEC PGM=IEFBR14,REGION=46K,COND=(0,NE),                     RAINCODE
//         PARM='SCRA,UNCA,RC=0000'                                     RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  DSN=P10.PWGW0$07.WGCS.T,DISP=(MOD,DELETE,DELETE)         RAINCODE
//*                                                                     03266054
//*                                                                     03270054
//**********************C090-MIGRATION*****************************             
//*CLEANGDG EXEC PGM=DISKMGMT,REGION=46K,COND=(0,NE),                   03280054
//*CLEANGDG EXEC PGM=IEFBR14,REGION=46K,COND=(0,NE),                            
//**********************C090-MIGRATION*****************************             
//*         PARM='SCRA,UNCA,GDG,RC=0000'                                03290069
//*SYSPRINT DD  SYSOUT=*                                                03300054
//*DD1      DD  DSN=P11.PWMD0$02.WGCM,DISP=OLD                          AS458803
//*DD2      DD  DSN=VL1.VCOMDR$2.VGCM,DISP=OLD                          03320057
//*                                                                     03330054
//*                                                                     03340054
//*RCCHECK  EXEC PGM=RCGEN,PARM='U999',COND=(0,EQ,CLEANGDG)             03350054
//*                                                                     03360054
//**UTIL   EXEC PGM=JHDXUTIL,REGION=512K                                00490000
//**ILIST  DD  SYSOUT=*                                                 00500000
//**DXPARMS  DD  DSN=JH.DXUTIL.SETUPLIB(DXPARMS),                       00510000
//**             DISP=SHR                                               00520000
//**PARMSIN  DD  DSN=JH.DXUTIL.SETUPLIB(WGCDF),                         00540000
//**             DISP=SHR                                               00550000
//**PRTFILE  DD  DSN=P11.PWGW0$07.WGCDF(+1),                            00560000
//**             DISP=SHR,                                              00570000
//**             DCB=(RECFM=FBA,LRECL=80)                               00580000
//**COMOUT   DD  SYSOUT=G,                                              00590000
//**             DCB=(RECFM=FBA,LRECL=80)                               00600000
//**GTPLIB   DD  DSN=JH.COM.GTPLIB(WGCDF),                              00610000
//**             DISP=SHR                                               00620000
//*                                                                     00630000
//********************************************************************* 00010002
//*                       INFOPAC STEPS                               * 00020002
//*                                                                   * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//********************************************************************* 00060002
//*                                                                     P#454138
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWIP07',      P#454138
//         PFIX1='VDEB2.PWGW0$07',RUN='PWGWCD07',SYSOUT='*',            P#454138
//         PFIX2='DE0.PWGW0$07'                                         P#454138
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGW0$07),FREE=CLOSE                   P#454138
//*                                                                     P#454138
//**********************************************************************00490002
//* RIS1L190(WGCDF) GA CLIENT CARDS                      **VDIRECT**   *00500004
//* RIS1L275(WGRP)  GAAP SUMMARY REPORT                  **VDIRECT**   *96TAS251
//* RIS1L292(WWGP1) GA WEEKLY DISPURSEMENT REGISTER      **VDIRECT**   *LM960900
//*                                                                    *00510002
//**********************************************************************00520002
//INFOPAC.RIS1L190 DD  DSN=P11.PWGW0$07.WGCDF(+1),DISP=SHR                      
//INFOPAC.RIS1L275 DD  DSN=P10.PWGW0$04.WGRP(0),DISP=SHR                        
//INFOPAC.RIS1L292 DD  DSN=P10.PWGW0$06.WWGP1(0),DISP=SHR                       
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *                   
//* OPERATOR FOR RCGEN1:                                                        
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE                 
//* NOTIFY SWAT/OWNERS THAT PWGW0$07 ENCOUNTERED PROBLEMS                       
//* IN THE IDCAMS/INFOPAC STEPS.                                                
//*                                                                             
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'                
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWGW0$07.WGCDF(+1),                                  P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGW0$04.WGRP(0),                                    P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENIP2 EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGW0$06.WWGP1(0),                                   P#454138
//       INFRM=FRM3                                                     P#454138
//*                                                                     P#454138
//RCGENIP3 EXEC PGM=RCGEN,COND=(0,EQ,CAVW03.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//*=====================================================================00650002
