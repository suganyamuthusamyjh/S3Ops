//**********************************************************************        
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  06/18/08  CQ42651   SHRISHANT      STOP SYSDAING THE REPORT        SD042651
//*                                     P10.PWCW0$03.WW0P2.             SD042651
//*  04/21/00  MG990176  IMR            MA ELIMINATION PROJECT          MG990176
//*  05/17/99  98-1158   J. MACDONALD   CHANGES FOR THE BDAM TO VSAM    JM981158
//*                                     PROJECT CHANGE (PART OF Y2K)    JM981158
//*  06/04/98  RPRC0549  G. REILLY      INCRASE SPACE WDIFEXP3.OUTFILE          
//*  08/01/90   PR 155   R. OPHIR       ADD RCGEN STEP                          
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS               
//*                                                                             
//**********************************************************************        
//*********************************************************************         
//*                                                                             
//UNCATLG  EXEC PGM=IDCAMS,REGION=256K                                          
//SYSSYSDA DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWCW003C),DISP=SHR                          
//*                                                                             
//*-------------------------------------------------------------------  MG990176
//* THE PWCW* SEREIS IS RETAINED ONLY TO OBTAIN THE PERMIS INFORMATION. MG990176
//* THE STEPS THAT ARE NOT RELEVANT TO PERMIS ARE DELETED. ALSO,        MG990176
//* NON-PERMIS INPUT FEEDS ARE DUMMIED OUT.                             MG990176
//*-------------------------------------------------------------------  MG990176
//* THE FOLLOWING STEPS WERE DELETED :                                  MG990176
//* STEP NAME         DESCRIPTION                                       MG990176
//* ~~~~~~~~~~        ~~~~~~~~~~~                                       MG990176
//* WDIFEXP3          Y2K EXPANSION OF DAIFMSTR(DE1.DDCPO$40.DAIFMSTR)  MG990176
//* SORTMAST          SORT STEP FOR DAIFMSTR (DE1.DDCPO$40.DAIFMSTR)    MG990176
//*-------------------------------------------------------------------  MG990176
//*                                                                             
//*---------------------------------------------------------------------        
//*    THE  NEXT  STEP  REQUIRES  A    P A R M                                  
//*---------------------------------------------------------------------        
//*                                                                             
//DO602    EXEC PGM=PNOWD602,REGION=4096K,PARM='&DATE'                          
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*DEBAGT   DD  DSN=P10.PWCW0$01.WW03D.T,DISP=SHR                       MG990176
//*DAIFTBL  DD  DSN=DE1.DDAIFT$1.DEBB,DISP=SHR                          MG990176
//*DAIFMAST DD  DSN=P10.PWCW0$03.WWMSD.T,DISP=SHR                       MG990176
//DEBAGT   DD  DUMMY                                                    MG990176
//PERMIS   DD  DSN=P11.PWCW0$02.WW05D(0),DISP=SHR                       MG990176
//DAIFTBL  DD  DUMMY                                                    MG990176
//DAIFMAST DD  DUMMY                                                    MG990176
//COMBOUT  DD  DSN=P11.PWCW0$03.WW08D(+1),DISP=(,CATLG,DELETE),                 
//             UNIT=SYSDA,SPACE=(TRK,(50,25),RLSE),                             
//             DCB=(MODELDCB,LRECL=164,RECFM=FB,DSORG=PS)                       
//ERROUT   DD  DSN=P10.PWCW0$03.WW0P2(+1),DISP=(,CATLG,DELETE),                 
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                             
//             DCB=(MODELDCB,LRECL=134,RECFM=FB,DSORG=PS)                     
//DATEFILE DD  DSN=P11.XXXXXXXX.WA00D.Y2K,DISP=SHR                              
//*                                                                             
//*JSCUP002 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    SD042651
//*SYSSYSDA DD  SYSOUT=*                                                SD042651
//*INPUT    DD  DSN=P10.PWCW0$03.WW0P2(+1),DISP=OLD,DCB=RECFM=FBA       SD042651
//*                                                                     SD042651
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,CHARS=(P15)          SD042651
//*GTPLIB   DD  DSN=JH.GTPLIB(WW0P2),DISP=SHR                           SD042651
//*                                                                             
//RCGEN    EXEC PGM=RCGEN,PARM='U999',                                          
//             COND=(0,EQ,DO602)                                                
//*                                                                             
