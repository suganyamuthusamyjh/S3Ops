//**********************************************************************        
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  12/01/03  CQ4241    E BALL         PROC REWITTEN TO STOP                   
//*                                     WRITING RELATIVE INDEX                  
//*                                     VSAM FILES FROM THE IMS                 
//*                                     EXTRACT PROGRAMS. NOW BOTH              
//*                                     EXTRACTS ARE FLAT FILES AND             
//*                                     KSDS VSAM IS FILLED VIA REPRO.          
//**********************************************************************        
//* THIS JOB DELETES/DEFINES VSAM PERMIS FILE VISS2.PCWC0$05.WW13D.Y2K  MG990176
//* AND VISS2.PWC0$05.WD00D.Y2K.COMBINE, DEFINING BOTH FILES AS KEYED-  MG990176
//* SEQUENCED INDEXED FILES. THIS JOB ALSO COPIES THE PERMIS            MG990176
//* INFORMATION FROM FILE P11.PWCW0$03.WW08D INTO VISS2.PCWC0$05.WW13D. MG990176
//* Y2K. THE COMBINE FILE WILL CONTAIN PERMIS AND SIGNATURE SELECT      MG990176
//* RECORDS.                                                            MG990176
//*---------------------------------------------------------------------        
//*   THIS STEP DOES A DELETE/DEFINE FOR VISS2.PWCW0$05.WW13D.Y2K               
//*---------------------------------------------------------------------        
//DEFWW131 EXEC PGM=IDCAMS,REGION=320K,COND=(0,NE)                              
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VCWW13T1),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VCWW13T1),DISP=SHR                   C090MIG 
//*------------------------------------------------------------------           
//RCGEN1   EXEC PGM=RCGEN,PARM='U0111',COND=(0,EQ,DEFWW131)                     
//*------------------------------------------------------------------           
//*  REPRO FILE P11.PWCW0$03.WW08D TO VISS2.PWCW0$05.WW13D.Y2K                  
//*------------------------------------------------------------------           
//RPROWD03  EXEC PGM=IDCAMS,REGION=1024K                                        
//SYSPRINT  DD  SYSOUT=*                                                        
//*                                                                             
//INDD    DD  DSN=P11.PWCW0$03.WW08D(0),DISP=SHR                                
//OUTDD   DD  DSN=VISS2.PWCW0$05.WW13D.Y2K,DISP=OLD                             
//*                                                                             
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWD00T2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWD00T2),DISP=SHR                   C090MIG 
//*------------------------------------------------------------------           
//RCGEN2   EXEC PGM=RCGEN,PARM='U0222',COND=(0,EQ,RPROWD03)                     
//*------------------------------------------------------------------           
//*********************************************************************         
//*  CREATE THE FILE THAT COMBINES THE SIGNATURE SELECT AND WW13D FILES.        
//*********************************************************************         
//ADDPREM  EXEC PGM=PNOWF0AP,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//RECFILE  DD  DSN=P11.PPXD0$00.WD00.SIGNSLCT(0),DISP=SHR               00RB0383
//COMB     DD  DSN=P11.PWCW0$03.WW08D(0),DISP=SHR                               
//OUTFILE  DD  DSN=P12.PWCW0$05.WD00D.Y2K.COMBINE(+1),                          
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(300,150),RLSE)                               04RJ4241
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                             
//RCGEN3   EXEC PGM=RCGEN,PARM='U0333',COND=(0,EQ,ADDPREM)                      
//*                                                                             
//*------------------------------------------------------------------           
//* DELETE/DEFINE VSAM FILE VISS2.PWCW0$05.WD00D.Y2K.COMBINE TO A               
//* KEYED-SEQUENCED DATA SET.                                                   
//*------------------------------------------------------------------           
//DEFWD001 EXEC PGM=IDCAMS,REGION=128K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VCWD00T3),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VCWD00T3),DISP=SHR                   C090MIG 
//*                                                                             
//RCGEN4   EXEC PGM=RCGEN,PARM='U0444',COND=(0,EQ,DEFWD001)                     
//*------------------------------------------------------------------           
//*  REPRO FILE P12.PWCW0$05.WD00D.Y2K.COMBINE                                  
//*        TO VISS2.PWCW0$05.WD00D.Y2K.COMBINE                                  
//*------------------------------------------------------------------           
//RPROWD04  EXEC PGM=IDCAMS,REGION=1024K                                        
//SYSPRINT  DD  SYSOUT=*                                                        
//*                                                                             
//INDD    DD  DSN=P12.PWCW0$05.WD00D.Y2K.COMBINE(+1),DISP=SHR                   
//OUTDD   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=OLD                     
//*                                                                             
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWD00T2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWD00T2),DISP=SHR                   C090MIG 
//*                                                                             
//RCGEN5   EXEC PGM=RCGEN,PARM='U0555',COND=(0,EQ,RPROWD04)                     
