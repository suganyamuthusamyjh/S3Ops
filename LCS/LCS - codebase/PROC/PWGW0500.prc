//**********************************************************************        
//*  02/17/04 J.ROA - ADDED RIS1L779 TO INFOPAC STEP (PDS 58598)       *        
//**********************************************************************        
//*  10/24/96 C. POLITO UPDATE NEW 5.2 VERSION OF INFOPAC.             *        
//*   M647                                                             *        
//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGW0500, ON SYS2.PNO2.PROCLIB                             *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGW0$05                                          *        
//*                                                                    *        
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *        
//*                                                                    *        
//*  PROJECT LEADER:  ROSS VROOM                                       *        
//*                                                                    *        
//*  FUNCTION:  EDIT OUTPUT REPORTS                                    *        
//*                                                                             
//*---------------------------------------------------------------------********
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*   06/19/23  CO-1124   COGNIZANT-    REMOVE EMAIL STEPS-EMAILFPU     PM250973
//*                       RAVEENDRA     AND EMAILGPU                            
//*                       (KUMMIRA)                                     PM250973
//*   10/15/15  PM250973  SNEHA         CHANGE PRINT OPTION IN          PM250973
//*                                     INFOPAC SO SOME OF THE REPORTS  PM250973
//*                                     NO LONGER AUTOMATICALLY PRINT   PM250973
//*   10/27/11  64939     CTS           CHANGED LRECL OF FEW FILES      CTS64939
//*                                     FOR COMPILER OPTION CHANGE.     CTS64939
//*   10/17/11  64939     CTS           ADDED NEW STEPLIB FOR           CTS64939
//*                                     COMPILER OPTION CHANGE.         CTS64939
//*   06/11/09  CQ-52044 SUJATHA        DISCONTINUE ALL MICRO FICHE     CQI52044
//*   02/04/05  04-00694 CGI            GLEMIS TO LAWSON MIGRATION.     PDS65208
//*             PDS #65208              Included 6 new files and 2      PDS65208
//*             PDS #65209              email steps.                    PDS65208
//*                                     The new files can be id'ed by   PDS65208
//*                                     the ddnames GLEMGPU,HASHGPU,    PDS65208
//*                                     MESGGPU,GLEMFPU,HASHFPU,MESGFPU.PDS65208
//*   06/23/98  98-0423  D. LANE        ADD SORTWORKS TO PWGW0540 AND   98DL0423
//*                                     PWGW0570 TO ACCOMMODATE VOLUME  98DL0423
//*                                     FOR PC WEEK.                    98DL0423
//*   03/08/95  M220     A. CAMPBELL    REMOVE DXUTIL STEP FOR WWGX1,   112AMR93
//*                                     ADD TO VDIRECT.                 112AMR93
//*   12/21/93  PR 112   L. MCRAE       COMMENTED OUT JESSCUP STEP      112AMR93
//*                                     (JSCUP002). SUPPRESS PRINTING   112AMR93
//*                                     OF THE VLI REPORT.              112AMR93
//*   04/04/91  PR 025   M. FELIZARDO   INCREASE # COPIES (VCOW)        025MCF91
//*                                     AT THE SAME TIME DO BLKSIZE     025MCF91
//*                                     CHANGES AND ANY NECESSARY       025MCF91
//*                                     REGION SIZE CHANGE.             025MCF91
//*    9/90     PR 187   L. KNAPP       ADAPT DATA SETS AND PRINT ON    187LOK90
//*                                     ANACOMP MICROFICHE EQUIPMENT:   187LOK90
//*                                     P10.PWGW0$05.WWGX1(+1)          187LOK90
//*                                     P10.PWGW0$05.WWGX2(+1)          187LOK90
//*                                     P10.PWGW0$05.WWGX6(+1)          187LOK90
//*                                     P11.PWGW0$05.WWGS(+1)           187LOK90
//*                                                                     187LOK90
//*                                     STEPS REMOVED: PWGW0525         187LOK90
//*                                                    PWGW0555         187LOK90
//*                                                    PWGW0560         187LOK90
//*                                                    PWGW0565         187LOK90
//*                                                    STACK            187LOK90
//*                                                    WIPEALL          187LOK90
//*                                                                     187LOK90
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       0253OR90
//*                                                                             
//*---------------------------------------------------------------------0077OR88
//*  LAST UPDATED:   MAY 27, 1987          BY:  LIZ FYE                *A028JA86
//*                                                                    *        
//**********************************************************************        
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//*                                                                     00025400
//*         PROC SORT1=1200010000,SORT2=1200008000,                     00000100
//*            SORT3=1200008000                                         00000200
//PWGW0500 EXEC PGM=IDCAMS,REGION=256K                                  00000300
//SYSPRINT DD  SYSOUT=*                                                 00000400
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0501),DISP=SHR                  00000500
//*                                                                     00000600
//PWGW0510 EXEC PGM=PNOWGS17,REGION=4096K,PARM=1200010000               00000700
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00001000
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00001000
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00001000
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00001100
//*                                                                     00001200
//INPOST   DD  DSN=P10.PWGW0$01.WWG5D.T,DISP=SHR,                       00001300
//             LABEL=(,SUL)                                             00001400
//*                                                                     00001500
//SRTPOST  DD  DSN=P10.PWGW0$05.WWG5.T,DISP=(,CATLG,DELETE),            00001600
//             LABEL=(,SUL),                                            00001700
//             UNIT=(SYSDA,3),SPACE=(TRK,(200,75),RLSE),                00001800
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB)                        025MCF91
//*                                                                     00002000
//SYSOUT   DD  SYSOUT=*                                                 00002100
//*******************************************************************   00002200
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD          00002300
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM              00002400
//*   IN THE FORMAT                                                     00002500
//*         SORT1=XXYYYYYYYY                                            00002600
//*   XX         NUMBER OF SORTWORKS                                    00002700
//*   YYYYYYYY   ESTIMATED FILE SIZE                                    00002800
//*******************************************************************   00002900
//*   DEFAULTS  SORTWORKS 12 FILE-SIZE 00010000                         00003000
//*******************************************************************   00003100
//SYSUDUMP DD  SYSOUT=*                                                 00003200
//*                                                                     00003300
//PWGW0520 EXEC PGM=PNOWGW17,REGION=4M,COND=(0,NE)                      00003400
//* POST-TERM PROCESS.                                                  00003500
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00003800
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00003800
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00003800
//*                                                                     00003900
//COMMIS   DD  DSN=P10.PWGW0$05.WWG5.T,DISP=(OLD,DELETE,KEEP),          00004000
//             LABEL=(,SUL)                                             00004100
//*                                                                     00004200
//*      THIS IS THE POST TERM REPORT                                   00004600
//REPORT   DD  DSN=P10.PWGW0$05.WWGX1(+1),DISP=(,CATLG,DELETE),         00004300
//             UNIT=SYSDA,SPACE=(TRK,(45,30),RLSE),                     00004400
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               025MCF91
//*                                                                     00004700
//*      THIS IS THE VLI POST TERM REPORT                               00005100
//VLIREPRT DD  DSN=P10.PWGW0$05.VCOX1(+1),DISP=(,CATLG,DELETE),         00004800
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     00004900
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               025MCF91
//*      THIS IS THE TEMPORARY GPU WARRANT                              00005500
//WARRGPU  DD  DSN=P10.PWGW0$05.VCOWG.T,DISP=(,CATLG,DELETE),           00005200
//             UNIT=SYSDA,SPACE=(TRK,(1,1),RLSE),                       00005300
//             DCB=(DSORG=PS,LRECL=134,RECFM=FB)                        025MCF91
//*      THIS IS THE TEMPORARY FPU WARRANT                              00005900
//WARRFPU  DD  DSN=P10.PWGW0$05.VCOWF.T,DISP=(,CATLG,DELETE),           00005600
//             UNIT=SYSDA,SPACE=(TRK,(1,1),RLSE),                       00005700
//             DCB=(DSORG=PS,LRECL=134,RECFM=FB)                        025MCF91
//*      THIS IS THE GPU GLEMIS AUTO FEED FILE.                         PDS65208
//GLEMGPU  DD  DSN=P12.PWGW0$05.GPUGLEM(+1),                            PDS65208
//             DISP=(,CATLG,DELETE),                                    PDS65208
//             SPACE=(TRK,(40,10),RLSE),                                PDS65208
//             DCB=(DSORG=PS,LRECL=172,RECFM=FB)                        PDS65208
//*      THIS IS THE FPU GLEMIS AUTO FEED FILE.                         PDS65208
//GLEMFPU  DD  DSN=P12.PWGW0$05.FPUGLEM(+1),                            PDS65208
//             DISP=(,CATLG,DELETE),                                    PDS65208
//             SPACE=(TRK,(40,10),RLSE),                                PDS65208
//             DCB=(DSORG=PS,LRECL=172,RECFM=FB)                        PDS65208
//*                                                                     00006000
//SYSUDUMP DD  SYSOUT=*                                                 00006100
//*                                                                     00006200
//*******************************************************************   00006300
//*   THE GA WEEKLY POST TERM REPORT, CREATED IN STEP PWGW0520, IS      00006400
//*   PUT TO PAPER IN STEP JSCUP001.  IN STEP PWGW0525 IT IS PUT        00006700
//*   TO TAPE IN ORDER TO MAKE A FICHE.                                 00006800
//*******************************************************************   00007000
//*JSCUP001 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                      PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P10.PWGW0$05.WWGX1(+1),DISP=SHR,DCB=RECFM=FBA       PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=001,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGX1),DISP=SHR                           PM250973
//*                                                                     00007700
//*                                                                     187LOK90
//*---------------------------------------------------------------------112AMR93
//* VLI REPORT NO LONGER PRINTED.                                       112AMR93
//*---------------------------------------------------------------------112AMR93
//*                                                                     112AMR93
//*JSCUP002 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                      112AMR93
//*SYSPRINT DD  SYSOUT=*                                                112AMR93
//*INPUT    DD  DSN=P10.PWGW0$05.VCOX1(+1),DISP=SHR,DCB=RECFM=FBA       112AMR93
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=003,FCB=RPX1,                   112AMR93
//*             CHARS=(P15)                                             112AMR93
//*GTPLIB   DD  DSN=JH.GTPLIB(VCOX1),DISP=SHR                           112AMR93
//*                                                                     00009000
//*                                                                             
//**********************C090-MIGRATION*****************************             
//*PWGW0530 EXEC PGM=SCUP,REGION=512K,COND=(0,NE),PARM=SELECT           00009100
//PWGW0530 EXEC PGM=SORT,REGION=512K,COND=(0,NE)                                
//**********************C090-MIGRATION*****************************             
//SYSPRINT DD  SYSOUT=*                                                 00009200
//**********************C090-MIGRATION*****************************             
//*SYSUT1   DD  DSN=P10.PWGW0$05.VCOWG.T,DISP=(OLD,DELETE,KEEP)         00009300
//SORTIN   DD  DSN=P10.PWGW0$05.VCOWG.T,DISP=(OLD,DELETE,KEEP)                  
//**********************C090-MIGRATION*****************************             
//         DD  DSN=P10.PWGW0$05.VCOWF.T,DISP=(OLD,DELETE,KEEP)          00009400
//**********************C090-MIGRATION*****************************             
//*SYSUT2   DD  DSN=P10.PWGW0$05.VCOW(+1),DISP=(,CATLG,DELETE),         00009500
//SORTOUT   DD  DSN=P10.PWGW0$05.VCOW(+1),DISP=(,CATLG,DELETE),                 
//**********************C090-MIGRATION*****************************             
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     00009600
//             DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FBSA)             025MCF91
//**********************C090-MIGRATION*****************************             
//SYSIN    DD *                                                                 
     SORT FIELDS=COPY                                                           
/*                                                                              
//**********************C090-MIGRATION*****************************             
//*                                                                     PDS65208
//*Back-up the GPU GLEMIS file                                          PDS65208
//*                                                                     PDS65208
//**********************C090-MIGRATION*****************************             
//*GPUBACK  EXEC PGM=SCUP,REGION=512K,PARM=SELECT                       PDS65208
//GPUBACK  EXEC PGM=SORT,REGION=512K                                            
//**********************C090-MIGRATION*****************************             
//SYSPRINT DD  SYSOUT=*                                                 PDS65208
//**********************C090-MIGRATION*****************************             
//*SYSUT1   DD  DSN=P12.PWGW0$05.GPUGLEM(+1),                           PDS65208
//SORTIN   DD  DSN=P12.PWGW0$05.GPUGLEM(+1),                                    
//**********************C090-MIGRATION*****************************             
//             DISP=SHR                                                 PDS65208
//**********************C090-MIGRATION*****************************             
//*SYSUT2   DD  DSN=P12.PWGW0$05.GPUGLEM.BKUP(+1),                      PDS65208
//SORTOUT   DD  DSN=P12.PWGW0$05.GPUGLEM.BKUP(+1),                              
//**********************C090-MIGRATION*****************************             
//             DISP=(,CATLG,DELETE),                                    PDS65208
//             SPACE=(TRK,(40,10),RLSE),                                PDS65208
//             DCB=(DSORG=PS,LRECL=172,RECFM=FB)                        PDS65208
//**********************C090-MIGRATION*****************************             
//SYSIN    DD *                                                                 
      SORT FIELDS=COPY                                                          
/*                                                                              
//**********************C090-MIGRATION*****************************             
//*                                                                     PDS65208
//*Back-up the FPU GLEMIS file                                          PDS65208
//*                                                                     PDS65208
//**********************C090-MIGRATION*****************************             
//*FPUBACK  EXEC PGM=SCUP,REGION=512K,PARM=SELECT                       PDS65208
//FPUBACK  EXEC PGM=SORT,REGION=512K                                            
//**********************C090-MIGRATION*****************************             
//SYSPRINT DD  SYSOUT=*                                                 PDS65208
//**********************C090-MIGRATION*****************************             
//*SYSUT1   DD  DSN=P12.PWGW0$05.FPUGLEM(+1),                           PDS65208
//SORTIN   DD  DSN=P12.PWGW0$05.FPUGLEM(+1),                                    
//**********************C090-MIGRATION*****************************             
//             DISP=SHR                                                 PDS65208
//**********************C090-MIGRATION*****************************             
//*SYSUT2   DD  DSN=P12.PWGW0$05.FPUGLEM.BKUP(+1),                      PDS65208
//SORTOUT   DD  DSN=P12.PWGW0$05.FPUGLEM.BKUP(+1),                              
//**********************C090-MIGRATION*****************************             
//             DISP=(,CATLG,DELETE),                                    PDS65208
//             SPACE=(TRK,(40,10),RLSE),                                PDS65208
//             DCB=(DSORG=PS,LRECL=172,RECFM=FB)                        PDS65208
//**********************C090-MIGRATION*****************************             
//SYSIN    DD *                                                                 
       SORT FIELDS=COPY                                                         
/*                                                                              
//**********************C090-MIGRATION*****************************             
//*                                                                     00009800
//*JSCUP003 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                      PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P10.PWGW0$05.VCOW(+1),DISP=SHR,DCB=RECFM=FBSA       PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=004,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(VCOW),DISP=SHR                            PM250973
//*                                                                     00010500
//*                                                                     00010600
//PWGW0540 EXEC PGM=PNOWGS18,REGION=4096K,COND=(0,NE),                  00010700
//             PARM=1200008000                                          00010800
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00010900
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00010900
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00010900
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00011000
//*                                                                     00011100
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//*                                                                     98DL0423
//INSALV   DD  DSN=P10.PWGW0$01.WWG6D.T,DISP=SHR,                       00011200
//             LABEL=(,SUL)                                             00011300
//*                                                                     00011400
//SRTSALV  DD  DSN=P10.PWGW0$05.WWG6.T,DISP=(,CATLG,DELETE),            00011500
//             LABEL=(,SUL),                                            00011600
//             UNIT=SYSDA,SPACE=(CYL,(20,10),RLSE),                     00011700
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB)                        025MCF91
//*                                                                     00011900
//SYSOUT   DD  SYSOUT=*                                                 00012000
//*******************************************************************   00012100
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD          00012200
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM              00012300
//*   IN THE FORMAT                                                     00012400
//*         SORT2=XXYYYYYYYY                                            00012500
//*   XX         NUMBER OF SORTWORKS                                    00012600
//*   YYYYYYYY   ESTIMATED FILE SIZE                                    00012700
//*******************************************************************   00012800
//*   DEFAULTS  SORTWORKS 12 FILE-SIZE 00008000                         00012900
//*******************************************************************   00013000
//SYSUDUMP DD  SYSOUT=D                                                 00013100
//*                                                                     00013200
//PWGW0550 EXEC PGM=PNOWGW18,REGION=4M,COND=(0,NE)                      025MCF91
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00013400
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00013400
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00013400
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//* SALVAGE PROCESSING                                                  00013500
//SALVAGE  DD  DSN=P10.PWGW0$05.WWG6.T,DISP=(OLD,DELETE,KEEP),          00013600
//             LABEL=(,SUL)                                             00013700
//*                                                                     00013800
//AGTLST   DD  DUMMY,                                                   00013900
//             DCB=(MODELDCB,LRECL=133,BLKSIZE=12901,RECFM=FBSA)        00014000
//* THIS IS THE AGENT SALVAGE REPORT.                                   00014100
//*                                                                     00014200
//AGYTOTS  DD  DSN=P10.PWGW0$05.WWGX2(+1),DISP=(,CATLG,DELETE),         00014300
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     00014400
//*            DCB=(MODELDCB,DSORG=PS,LRECL=133,RECFM=FBSA)             CTS64939
//             DCB=(MODELDCB,DSORG=PS,LRECL=201,RECFM=FB)               RAINCODE
//* THIS IS THE AGENCY AND GRAND SALVAGE REPORT. MUST BE GTP'D.         00014600
//*                                                                     00014700
//AGTDTAIL DD  DSN=P11.PWGW0$05.WWGS(+1),DISP=(,CATLG,DELETE),          187LOK90
//             UNIT=SYSDA,SPACE=(TRK,(90,30),RLSE),                     00014900
//             DCB=(MODELDCB,DSORG=PS,LRECL=201,RECFM=FB)               RAINCODE
//* THIS IS THE AGENT POLICY NUMBER DETAIL LIST. GOES TO GTM.           00015100
//*                                                                     00015200
//AGTRPT   DD  DUMMY,                                                   00015300
//             DCB=(MODELDCB,RECFM=FBSA,LRECL=133,BLKSIZE=12901)        00015400
//* THIS IS THE EQUITY AGENT SALVAGE DETAIL LIST.                       00015500
//*                                                                     00015600
//AGYRPT   DD  DSN=P10.PWGW0$05.WWGX6(+1),DISP=(,CATLG,DELETE),         00015700
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     00015800
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=134)               025MCF91
//*  THIS IS THE EQUITY AGENCY SALVAGE DETAIL LIST.                     00016000
//*                                                                     00016100
//SYSOUT   DD  SYSOUT=*                                                 00016200
//SYSUDUMP DD  SYSOUT=D                                                 00016300
//*                                                                     00016400
//*---------------------------------------------------------------------187LOK90
//*    PRINT THE AGENCY AND GRAND SALVAGE REPORT ON MICROFICHE -        187LOK90
//*      P10.PWGW0$05.WWGX2(+1)                                         187LOK90
//*---------------------------------------------------------------------187LOK90
//*DXUTIL2  EXEC PGM=JHDXUTIL,REGION=512K,COND=(0,NE)          187LOK90 CQI52044
//*UTILIST  DD  SYSOUT=*                                       187LOK90 CQI52044
//*DXPARMS  DD  DSN=JH.DXUTIL.SETUPLIB(DXPARMS),               187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*PARMSIN  DD  DSN=JH.DXUTIL.SETUPLIB(WWGX2),                 187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*PRTFILE  DD  DSN=P10.PWGW0$05.WWGX2(+1),                    187LOK90 CQI52044
//*             DCB=(MODELDCB,LRECL=133,RECFM=FBSA),           00014500 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*COMOUT   DD  SYSOUT=G,                                      187LOK90 CQI52044
//*             DCB=(DSORG=PS,LRECL=133,RECFM=FBSA)            025MCF91 CQI52044
//*GTPLIB   DD  DSN=JH.COM.GTPLIB(WWGX2),                      187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*                                                                     00017100
//*---------------------------------------------------------------------187LOK90
//*    PRINT THE EQUITY AGENCY SALVAGE DETAIL LIST ON MICROFICHE -      187LOK90
//*      P10.PWGW0$05.WWGX6(+1)                                         187LOK90
//*---------------------------------------------------------------------187LOK90
//*DXUTIL3  EXEC PGM=JHDXUTIL,REGION=512K,COND=(0,NE)          187LOK90 CQI52044
//*UTILIST  DD  SYSOUT=*                                       187LOK90 CQI52044
//*DXPARMS  DD  DSN=JH.DXUTIL.SETUPLIB(DXPARMS2),              187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*PARMSIN  DD  DSN=JH.DXUTIL.SETUPLIB(WWGX6),                 187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*PRTFILE  DD  DSN=P10.PWGW0$05.WWGX6(+1),                    187LOK90 CQI52044
//*             DCB=(MODELDCB,RECFM=FBSA,LRECL=133),           00015900 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*COMOUT   DD  SYSOUT=G,                                      187LOK90 CQI52044
//*             DCB=(DSORG=PS,RECFM=FBSA,LRECL=133)            025MCF91 CQI52044
//*GTPLIB   DD  DSN=JH.COM.GTPLIB(WWGX6),                      187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*                                                                             
//*---------------------------------------------------------------------187LOK90
//*   PRINT THE AGENT POLICY NUMBER DETAIL LIST ON MICROFICHE -         187LOK90
//*     P11.PWGW0$05.WWGS(+1)                                           187LOK90
//*---------------------------------------------------------------------187LOK90
//*DXUTIL4  EXEC PGM=JHDXUTIL,REGION=512K,COND=(0,NE)          187LOK90 CQI52044
//*UTILIST  DD  SYSOUT=*                                       187LOK90 CQI52044
//*DXPARMS  DD  DSN=JH.DXUTIL.SETUPLIB(DXPARMS2),              187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*PARMSIN  DD  DSN=JH.DXUTIL.SETUPLIB(WWGS),                  187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*PRTFILE  DD  DSN=P11.PWGW0$05.WWGS(+1),                     187LOK90 CQI52044
//*             DCB=(MODELDCB,LRECL=133,RECFM=FBSA),           00015000 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*COMOUT   DD  SYSOUT=G,                                      187LOK90 CQI52044
//*             DCB=(DSORG=PS,LRECL=133,RECFM=FBSA)            025MCF91 CQI52044
//*GTPLIB   DD  DSN=JH.COM.GTPLIB(WWGS),                       187LOK90 CQI52044
//*             DISP=SHR                                       187LOK90 CQI52044
//*                                                                     00018500
//PWGW0570 EXEC PGM=PNOWGS19,REGION=4096K,COND=(0,NE),                  00018600
//             PARM=1200008000                                          00018700
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00018800
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00018800
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00018800
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00018900
//*                                                                     00019000
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK07 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK08 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//SORTWK09 DD  UNIT=SYSDA,SPACE=(TRK,(100,50),RLSE)                     98DL0423
//*                                                                     98DL0423
//INIPAGPU DD  DSN=P10.PWGW0$01.WWG7D.T,DISP=SHR,                       00019100
//             LABEL=(,SUL)                                             00019200
//*                                                                     00019300
//SRTIPAGP DD  DSN=P10.PWGW0$05.WWG7.T,DISP=(,CATLG,DELETE),            00019400
//             LABEL=(,SUL),                                            00019500
//             UNIT=SYSDA,SPACE=(TRK,(150,60),RLSE),                    00019600
//             DCB=(DSORG=PS,LRECL=679,RECFM=FB)                        025MCF91
//*                                                                     00019800
//SYSOUT   DD  SYSOUT=*                                                 00019900
//*******************************************************************   00020000
//*   THIS PROGRAM USES THE DYNAMIC SORTWORK ALLOCATION METHOD          00020100
//*   SHOULD MORE OR LESS SPACE BE REQUIRED INCLUDE A PARM              00020200
//*   IN THE FORMAT                                                     00020300
//*         SORT3=XXYYYYYYYY                                            00020400
//*   XX         NUMBER OF SORTWORKS                                    00020500
//*   YYYYYYYY   ESTIMATED FILE SIZE                                    00020600
//*******************************************************************   00020700
//*   DEFAULTS  SORTWORKS 12 FILE-SIZE 00008000                         00020800
//*******************************************************************   00020900
//SYSUDUMP DD  SYSOUT=D                                                 00021000
//*                                                                     00021100
//PWGW0580 EXEC PGM=PNOWGW19,REGION=4M,COND=(0,NE)                      00021200
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00021300
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00021300
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00021300
//* EC IPA-GPU                                                          00021400
//SYS001   DD  DSN=P10.PWGW0$05.WWG7.T,DISP=(OLD,DELETE,KEEP),          00021500
//             LABEL=(,SUL)                                             00021600
//*                                                                     00021700
//SYS002   DD  DSN=P10.PWGW0$05.WWGX4(+1),DISP=(,CATLG,DELETE),         00021800
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     00021900
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               025MCF91
//* THIS IS THE IPA/GPU PRIOR TO 7/73                                   00022100
//*                                                                     00022200
//SYS003   DD  DSN=P10.PWGW0$05.WWGX5(+1),DISP=(,CATLG,DELETE),         00022300
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     00022400
//             DCB=(MODELDCB,DSORG=PS,LRECL=134,RECFM=FB)               025MCF91
//* THIS IS THE IPA/GPU ON OR AFTER 7/73                                00022600
//*                                                                     00022700
//SYSUDUMP DD  SYSOUT=D                                                 00022800
//*                                                                     00022900
//*JSCUP004 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                      PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P10.PWGW0$05.WWGX4(+1),DISP=SHR,DCB=RECFM=FBA       PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=002,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGX4),DISP=SHR                           PM250973
//*                                                                     00023600
//*JSCUP005 EXEC PGM=JESSCUP,REGION=0K,COND=(0,NE)                      PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P10.PWGW0$05.WWGX5(+1),DISP=SHR,DCB=RECFM=FBA       PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=002,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGX5),DISP=SHR                           PM250973
//*                                                                     00025000
//GLMCOMM0 EXEC PGM=GLEMCOMM,REGION=4096K                               PDS65208
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PDS65208
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PDS65208
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PDS65208
//SYSOUT   DD  SYSOUT=*                                                 PDS65208
//SYSPRINT DD  SYSOUT=*                                                 PDS65208
//SYSUDUMP DD  SYSOUT=*                                                 PDS65208
//GLEMDATA DD  DISP=SHR,DSN=P12.PWGW0$05.GPUGLEM(+1)                    PDS65208
//GLEMRPTI DD  DISP=SHR,DSN=SYS2.COMM.CTCLIB(PWGW0502)                  PDS65208
//GLEMHTOT DD  DSN=P12.PWGW0$05.GPUHASH(+1),                            PDS65208
//             DISP=(NEW,CATLG,DELETE),                                 PDS65208
//             SPACE=(TRK,(30,30),RLSE),                                PDS65208
//             DCB=(MODELDCB,RECFM=FB,LRECL=80,DSORG=PS)                PDS65208
//GLEMMSG  DD  DSN=P12.PWGW0$05.GPUMESG(+1),                            PDS65208
//             DISP=(,CATLG,DELETE),                                    PDS65208
//             SPACE=(TRK,(40,10),RLSE),                                PDS65208
//             DCB=(DSORG=PS,LRECL=80,RECFM=FB)                         PDS65208
//*                                                                     PDS65208
//*                                                                     PDS65208
//*email step to email the gpu hash totals file.....                    PDS65208
//*                                                                     PDS65208
//GLMCOMM1 EXEC PGM=GLEMCOMM,REGION=4096K                               PDS65208
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PDS65208
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PDS65208
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PDS65208
//SYSOUT   DD  SYSOUT=*                                                 PDS65208
//SYSPRINT DD  SYSOUT=*                                                 PDS65208
//SYSUDUMP DD  SYSOUT=*                                                 PDS65208
//GLEMDATA DD  DISP=SHR,DSN=P12.PWGW0$05.FPUGLEM(+1)                    PDS65208
//GLEMRPTI DD  DISP=SHR,DSN=SYS2.COMM.CTCLIB(PWGW0503)                  PDS65208
//GLEMHTOT DD  DSN=P12.PWGW0$05.FPUHASH(+1),                            PDS65208
//             DISP=(NEW,CATLG,DELETE),                                 PDS65208
//             SPACE=(TRK,(30,30),RLSE),                                PDS65208
//             DCB=(MODELDCB,RECFM=FB,LRECL=80,DSORG=PS)                PDS65208
//GLEMMSG  DD  DSN=P12.PWGW0$05.FPUMESG(+1),                            PDS65208
//             DISP=(,CATLG,DELETE),                                    PDS65208
//             SPACE=(TRK,(40,10),RLSE),                                PDS65208
//             DCB=(DSORG=PS,LRECL=80,RECFM=FB)                         PDS65208
//**                                                                    PDS65208
//**email step to email the fpu hash totals file.....                   PDS65208
//**                                                                    PDS65208
//********************************************************************* 00010002
//**                       INFOPAC STEPS                              * 00020002
//**                                                                  * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//* RIS1L184(WWGX1) POST TERM REPORT                     **VDIRECT**  * 00500004
//*                                                                   * 00510002
//********************************************************************* 00060002
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWIP05',              
//         PFIX1='VDEB2.PWGW0$05',RUN='PWGWCD05',SYSOUT='*',                    
//         PFIX2='DE0.PWGW0$05'                                                 
//*                                                                             
//INFOPAC.INPAK11  DD  SYSOUT=(V,PWGW0$05),FREE=CLOSE                           
//INFOPAC.RIS1L184 DD  DSN=P10.PWGW0$05.WWGX1(+1),DISP=SHR                      
//INFOPAC.RIS1L779 DD  DSN=P10.PWGW0$05.VCOW(+1),DISP=SHR                       
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                     00570002
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *           00580002
//** OPERATOR FOR RCGEN1:                                               00590002
//** PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE        00600002
//** NOTIFY SWAT/OWNERS THAT PWGW0$05 ENCOUNTERED PROBLEMS              00610003
//** IN THE IDCAMS/INFOPAC STEPS.                                       00620002
//**                                                                            
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'                
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGW0$05.WWGX1(+1),                                  P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP1  EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'       P#454138
//**                                                                    P#454138
//**********************************************************************P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P10.PWGW0$05.VCOW(+1),                                   P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENIP2  EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'       P#454138
//*                                                                     P#454138
