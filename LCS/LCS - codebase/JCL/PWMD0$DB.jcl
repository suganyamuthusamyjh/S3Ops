//PWMD0$DB JOB (D13171,0,AFS),'ïCOMMISSION.SUB.SYS',MSGLEVEL=(1,1),     P       
//*                                                                             
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWMD00                                             P       
/*JOBPARM S=C090,R=C03C                                                         
//*        EXEC OPRERUN     
//CLEAN1  EXEC PGM=IDCAMS
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
   DEL 'P12.PWMD0$01.SEQDEL.REPORT.TEST' PURGE
   DEL 'P11.PWMD0$01.WD04D.TEST' PURGE
   DEL 'P10.PWMD0$01.WD03D.T.TEST' PURGE
   DEL 'P11.PWMD0$01.WDLUP.TEST' PURGE
   DEL 'P11.PWMD0$01.WDLLP.TEST' PURGE
   DEL 'P11.PWMD0$01.WD05D.TEST' PURGE
   DEL 'P11.PWMD0$01.WD06D.TEST' PURGE
   DEL 'P11.PWMD0$01.WD02.TEST' PURGE
   DEL 'P11.PWMD0$01.WD09D.TEST' PURGE
   DEL 'P11.XXXXXXXX.WDEA.Y2K.TEST' PURGE
   DEL 'P12.PWMD0$01.ER06D.TEST' PURGE
   DEL 'P10.PWMD0$01.WD01.T.TEST' PURGE
   SET MAXCC=0
//*                                              
//PWMD0120 EXEC PGM=PNOW00DB,REGION=4M,PARM='NO'                                       
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//**   BEFORE RE-STARTING THIS STEP PLEASE SEE IMPORTANT NOTE ABOVE  **         
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//*                                                                             
//*   P N O 2   D A I L Y   C O M M I S S I O N   P R O C E S S I N G           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//*MASTDD   DD  DSN=P11.XXXXXXXX.PDPW.Y2K.T,DISP=SHR,                   AS458803
//*             LABEL=(,SUL),                                           AS458803
//*             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                  AS458803
//*MASTDD   DD  DSN=P12.PWMD0$01.PNOVLI.LABEL(+1),DISP=SHR,             AS458803
//MASTDD   DD  DSN=VL2.VCOMDR$A.PVUL.LABEL,DISP=SHR,                    UV458803
//             LABEL=(,SUL),                                            AS458803
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   AS458803
//         DD  DSN=P11.PWMD0$01.PDLC.T,DISP=SHR,                                
//             LABEL=(,SUL),                                                    
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//         DD  DSN=P11.PWMD0$01.PDLCO.T,DISP=SHR,                               
//             LABEL=(,SUL),                                                    
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//         DD  DSN=P10.PWMD0$01.PDVLP.T,DISP=SHR,                       01OF0668
//             LABEL=(,SUL),                                            01OF0668
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   01OF0668
//*                                                                             
//MDODAIF  DD  DUMMY,                                                           
//             DCB=(MODELDCB,RECFM=FB,LRECL=74,BLKSIZE=12950)                   
//*                                                                             
//*        GA COMMISSION FILE - GOES TO PWGW0$01                        DP990921
//*-----------------------------------------------------------------    DP990921
//*--- LTC LIMITED PAY: THE WD01 FILE IS CHANGED TO '.T' FILE, WHICH    DP990921
//*--- WILL BE USED IN SUBSEQUENT STEPS. AFTER PROCESSING, THE FINAL    DP990921
//*--- OUTPUT FILE WILL HAVE THE ORIGINAL NAME, P11.PWMD0$01.WD01.      DP990921
//*--- THE UNIT=TAPEA IS CHANGED TO UNIT=SYSDA                          DP990921
//COMMDD   DD  DSN=P10.PWMD0$01.WD01.T.TEST,DISP=(,CATLG,DELETE),            DP990921
//***          UNIT=SYSDA,LABEL=(,SUL),SPACE=(TRK,(1500,50),RLSE),      DP990921
//             UNIT=SYSDA,LABEL=(,SUL),SPACE=(TRK,(2500,50),RLSE),      01JL1529
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               DP990921
//*-----------------------------------------------------------------    DP990921
//*                                                                     SD032415
//*        PNO\LTC SEQUENCE DELETE REPORT                               SD032415
//SEQDEL   DD  DSN=P12.PWMD0$01.SEQDEL.REPORT.TEST,                     SD032415
//             DISP=(,CATLG,DELETE),                                    SD032415
//             SPACE=(TRK,(2500,50),RLSE),                              SD032415
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=81)                SD032415
//*                                                                     SD032415
//*        AGY PREMIUM TOTALS - GOES TO PWGW0$03                                
//TOTSDD   DD  DSN=P11.PWMD0$01.WD04D.TEST,UNIT=SYSDA,                           
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,RECFM=FB,LRECL=4800,DSORG=PS),                     
//             SPACE=(TRK,(15,1),RLSE)                                          
//*                                                                             
//*        IDP UPDATES - GOES TO PNMD0$01                                       
//IDPDD    DD  DSN=P10.PWMD0$01.WD03D.T.TEST,                           RL991164
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         RL991164
//             LABEL=(,SUL),                                                    
//             DCB=(MODELDCB,RECFM=VB,LRECL=111,DSORG=PS),                      
//             SPACE=(TRK,(25,17),RLSE)                                         
//*                                                                             
//*DATALIFE EARNED MARK UPDATE                                                  
//DLUPDAT  DD  DSN=P11.PWMD0$01.WDLUP.TEST,                                      
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                                 
//             SPACE=(TRK,(25,17),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)                      
//*                                                                             
//*EARNED MARK FILE FOR LIFEPRO                                         01OF0668
//LIFEPRO  DD  DSN=P11.PWMD0$01.WDLLP.TEST,                              01OF0668
//             UNIT=SYSDA,DISP=(,CATLG,DELETE),                         01OF0668
//*            SPACE=(TRK,(25,17),RLSE),                                CQI69517
//             SPACE=(TRK,(600,15),RLSE),                               CQI69517
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              01OF0668
//*                                                                             
//*        DA ERROR FILE - GOES TO PWDW0$07                                     
//ERRDA    DD  DSN=P11.PWMD0$01.WD05D.TEST,UNIT=SYSDA,                           
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS),                      
//             SPACE=(TRK,(30,15),RLSE)                                         
//*                                                                             
//*        GA ERROR FILE - GOES TO PWGW0$01                                     
//ERRGA    DD  DSN=P11.PWMD0$01.WD06D.TEST,UNIT=SYSDA,                           
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS),                      
//             SPACE=(TRK,(30,15),RLSE)                                         
//*                                                                             
//*        DA FRACTURED RECORD FILE - GOES TO PWDW0$01                          
//FRACTURE DD  DUMMY,DSN=P11.PWMD0$01.WD02.TEST,UNIT=SYSDA,              MG990176
//             DISP=(,CATLG,DELETE),SPACE=(TRK,(900,450),RLSE),                 
//             DCB=(MODELDCB,RECFM=VB,LRECL=4757,DSORG=PS),                     
//             LABEL=(,SUL)                                                     
//*                                                                             
//*       HIGHLIGHT OF SPECIAL TRANSACTIONS..510,511 - GOES TO PWMD0$02         
//HILITE   DD  DSN=P11.PWMD0$01.WD09D.TEST,DISP=(,CATLG,DELETE),                 
//             LABEL=(,SUL),                                                    
//             UNIT=SYSDA,SPACE=(TRK,(30,2),RLSE),                              
//             DCB=(MODELDCB,RECFM=FBS,LRECL=24,DSORG=PS)                       
//*                                                                             
//* ERISAS RECORDS - GOES TO OERISP$1                                           
//ERISAS   DD  DSN=P11.XXXXXXXX.WDEA.Y2K.TEST,DISP=(,CATLG,DELETE),              
//             LABEL=(,SUL),                                                    
//             UNIT=SYSDA,SPACE=(TRK,(32,16),RLSE),                             
//             DCB=(MODELDCB,RECFM=FB,LRECL=64,DSORG=PS)                        
//*                                                                             
//NWERRGA  DD  DSN=P12.PWMD0$01.ER06D.TEST,                              AA041361
//             DISP=(,CATLG,DELETE),                                    AA041361
//             SPACE=(TRK,(50,50),RLSE),                                AA041361
//             LABEL=(,SUL),                                            AA041361
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=175)               AA041361
//*                                                                     AA041361
//*                                                                             
//*     P N O W S N A P    J C L                                                
//*                                                                             
//RECDES00 DD  DUMMY                                                            
//*                                                                             
//OUTDES00 DD  DUMMY                                                            
//*                                                                             
//SYSOUT00 DD  SYSOUT=*,DCB=(RECFM=FBA,LRECL=148,BLKSIZE=2960)                  
//SYSOUT01 DD  SYSOUT=*,                                                        
//             DCB=(RECFM=FBA,LRECL=148,BLKSIZE=2960)                           
//*                                                                             
//RANGECDS DD  DDNAME=SYSIN1                                                    
//*                                                                             
//SYSIN1   DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                          
//*                                                                             
//*    I / O    A C C E S S   M O D    J C L                                    
//*                                                                             
//*    PROFILE EXTRACT                                                  DS981158
//*RECIOG   DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,DISP=SHR                   DS981158
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            MG990176
//*                                                                     DS981158
//*    GAIF  PROFILE                                                    DS981158
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                    DS981158
//*                                                                     DS981158
//*    GARB  FILE                                                       DS064930
//*GARBFILE DD DSN=VISS2.COMMXXXX.GARB,DISP=SHR                         PM122708
//CVS1FILE DD  DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                     PM122708
//*                                                                     DS064930
//* THE FOLLOWING IS THE TOP AGENTS FILE. THE AGENTS ON THIS FILE ARE           
//* EXEMPT FROM EARNED CHARGE BACKS ON TRADITIONAL PRODUCTS.                    
//*                                                                             
//*AS OF FEBRUARY 2008 THE TOP AGENT PROGRAM IS BEING DISCONTINUED SO   MN038323
//*THAT NO AGENT IS NOW EXEMPT FROM EARNED CHARGE-BACKS.                MN038323
//*                                                                     MN038323
//TOPAGT   DD  DUMMY,DISP=SHR                                           MN038323
//*OPAGT   DD  DSN=P18.PWMD0$01.PWTAF(0),DISP=SHR                       MN038323
//*                                                                             
//*   RECORD TOTALS COUNT FILE                                                  
//PNOMIVD  DD  DSN=VISS2.XXXXXXXX.VDAP,DISP=OLD                         DS981158
//*                                                                             
//*    WORK  504 FILE                                                           
//WORK504  DD  DSN=P10.PWMD0$01.WD07.T,DISP=(OLD,DELETE,KEEP),                  
//             DCB=(OPTCD=R,DSORG=PS)                                           
//*                                                                             
//*    DA TOTAL CHK FILE                                                        
//*    DUMMIED OUT TCHKFILE DUE TO ELIMINATION OF PNOWF014 FROM COMM    DS000173
//TCHKFILE DD  DUMMY,DSN=P11.XXXXXXXX.WD08D(+0),DISP=SHR,               DS000173
//*            DCB=(OPTCD=R,BLKSIZE=240)                                        
//             DCB=(BLKSIZE=240)                                                
//*                                                                             
//*    GA TOTAL CHK FILE                                                        
//GATOTFIL DD  DSN=P11.XXXXXXXX.WD08G(+0),DISP=SHR,                             
//             DCB=(BLKSIZE=240)                                        DS981158
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*    LICENSE FILE                                                             
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                                      
//*                                                                             
//*    VSAM AGENT-SERVICE-FEE FILE                                              
//VSAMSFEE  DD DSN=VDUS2.SAGTFEEK,DISP=SHR                                      
//*                                                                             
//*    VSAM CHANNEL-INFO FILE                                           MN012819
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         MN012819
//*                                                                     MN012819
//*    VSAM MGROUP ENTITY FILE                                                  
//VSAMGRUP  DD DSN=VISS2.ISSGROUK,DISP=SHR                                      
//*                                                                             
//*    PPARS FACTOR FILE                                                        
//PPRMFCTK  DD DSN=VISS2.PPRMFCTK,DISP=SHR                                      
//*                                                                             
//*                                                                             
//* FILE CONTAINING THE AS-OF-DATE (ISSUE-START-DATE) FOR THE MA AGENTS DP000175
//MAASOFDT  DD DSN=VDUS2.MAAGENTS.ASOFDT,DISP=SHR                       DP000175
//*                                                                             
