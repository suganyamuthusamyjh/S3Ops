//**********************************************************************00RB0383
//*                                                                     00RB0383
//*   EFF/REV    PR.      CHGD                                          00RB0383
//*    DATE      NO.      BY                  REASON                    00RB0383
//*  --------  --------  -----------    ------------------------        00RB0383
//*  12/01/03  CQ4241    E BALL         PROC REWITTEN TO STOP                   
//*                                     WRITING RELATIVE INDEX                  
//*                                     VSAM FILES FROM THE IMS                 
//*                                     EXTRACT PROGRAMS. NOW BOTH              
//*                                     EXTRACTS ARE FLAT FILES AND             
//*                                     KSDS VSAM IS FILLED VIA REPRO.          
//*  04/22/03 CE483939   J. GUSHUE      UP'D SAPCE OF SIGNSLCT TO 800   02MK3880
//*  11/12/02  00-0383   M. KILROY      ADD SPACE TO SPACEIT2 STEP      02MK3880
//*  12/04/00  00-0383   R. BABU        PROFILE EXPANSION               00RB0383
//**********************************************************************        
//*  THIS STEP READS THE IMS DATA BASES AND LOADS THE APPLICABLE       *        
//*  DATA TO A FLAT FILE EXTRACT                                       *        
//*  DD INDATE MAY BE USED TO OVERRIDE THE NORMAL CYCLE DATE.          *        
//**********************************************************************        
//RUNIMS   EXEC PGM=DFSRRC00,REGION=4096K,                                      
//*             PARM='DBB,PNOWF002,PNOWRACT,,00'                                
//             PARM='DLI,PNOWF002,PNOWRACT,,00,,,,,,,,,IMS1,,,,,,,,'  
//STEPLIB  DD  DSN=P11.TRADDATE.LINKLIB,DISP=SHR                                
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=IMS1RES,DISP=SHR                                             
//DFSRESLB DD  DSN=IMS1RES,DISP=SHR                                             
//IMSACB   DD  DSN=IMS1.ACBLIB,DISP=SHR                                         
//GAACTDM1 DD  DSN=IMS1.GAACTDM1,DISP=OLD                                       
//GAACTDM2 DD  DSN=IMS1.GAACTDM2,DISP=OLD                                       
//GAACTNX1 DD  DSN=VIMS1.GAACTNX1,DISP=OLD                                      
//*FSVSAMP DD  DSN=IMS1.COPYLIB(VSPNOW00),DISP=SHR                      C090MIG 
//DFSVSAMP DD  DSN=SYS2.ESD.CTCLIB(VSPNOW00),DISP=SHR                   C090MIG 
//IEFRDER  DD  DUMMY,                                                           
//             DCB=(RECFM=VBS,LRECL=1400,BLKSIZE=1408)                          
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//INDATE  DD   DUMMY,DSN=P11.XXXXXXXX.OVRDTE,DISP=OLD,                          
//             DCB=(RECFM=F,LRECL=8,BLKSIZE=8)                                  
//*                                                                             
//OUTFILE  DD  DSN=P11.PPXD0$00.WD00(+1),                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(350,150),RLSE),                                      
//             DCB=(MODELDCB,LRECL=175,RECFM=F,DSORG=PS)                        
//*                                                                             
//SYSUT1   DD  SYSOUT=*                                                         
//SNAPSHOT DD  SYSOUT=*                                                         
//DFSSTAT  DD  SYSOUT=*                                                         
//*------------------------------------------------------------------*          
//*  STEP RCGEN2 IS CONDITIONAL AND WILL CAUSE JOB TO ABEND WHEN STEP  *        
//*  RUNIMS PRODUCES A RETURN CODE OTHER THAN 0.                       *        
//*------------------------------------------------------------------*          
//RCGEN1   EXEC PGM=RCGEN,PARM='U0111',COND=(0,EQ,RUNIMS)                       
//**********************************************************************        
//* THIS STEP WILL DELETE AND DEFINE VSAM FILE VISS2.PPXD$00.WD00D.Y2K *        
//*   TO A KEYED SEQUENCED DATA SET.                                   *        
//**********************************************************************        
//DEFWD001 EXEC PGM=IDCAMS,REGION=128K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VCWD00T2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VCWD00T2),DISP=SHR                   C090MIG 
//*------------------------------------------------------------------*          
//* THIS STEP IS CONDITIONAL AND WILL CAUSE JOB TO ABEND WHEN STEP   *          
//* DEFWD001 PRODUCES A RETURN CODE OTHER THAN 0.                    *          
//*------------------------------------------------------------------*          
//RCGEN2   EXEC PGM=RCGEN,PARM='U0222',COND=(0,EQ,DEFWD001)                     
//*                                                                             
//*------------------------------------------------------------------*          
//*  THIS STEP COPIES THE FLAT FILE TO THE VSAM.                     *          
//*------------------------------------------------------------------*          
//RPROWD03 EXEC PGM=IDCAMS,REGION=128K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//*                                                                             
//INDD     DD  DSN=P11.PPXD0$00.WD00(+1),DISP=SHR                               
//OUTDD    DD  DSN=VISS2.PPXD0$00.WD00D.Y2K,DISP=OLD                            
//*                                                                             
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWD00T2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWD00T2),DISP=SHR                   C090MIG 
//*------------------------------------------------------------------*          
//*   THIS STEP WILL RUN ONLY IF THE REPRO STEP ABENDS.                         
//*------------------------------------------------------------------*          
//RCGEN3   EXEC PGM=RCGEN,PARM='U0333',COND=(0,EQ,RPROWD03)                     
//**********************************************************************00RB0383
//*                                                                    *00RB0383
//*  THIS STEP READS THE IMS DATA BASES AND LOADS THE APPLICABLE       *        
//*  DATA TO A FLAT FILE EXTRACT.                                      *        
//*  DD INDATE MAY BE USED TO OVERRIDE THE NORMAL CYCLE DATE.          *        
//*                                                                    *00RB0383
//**********************************************************************00RB0383
//RUNIMS2  EXEC PGM=DFSRRC00,REGION=4096K,                              00RB0383
//*             PARM='DBB,PNOWPRF2,PNOWRACT,,00'                        00RB0383
//             PARM='DLI,PNOWPRF2,PNOWRACT,,00,,,,,,,,,IMS1,,,,,,,,'  
//*                                                                     00RB0383
//STEPLIB  DD  DSN=P11.TRADDATE.LINKLIB,DISP=SHR                        00RB0383
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00RB0383
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00RB0383
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00RB0383
//         DD  DSN=IMS1RES,DISP=SHR                                     00RB0383
//DFSRESLB DD  DSN=IMS1RES,DISP=SHR                                     00RB0383
//IMSACB   DD  DSN=IMS1.ACBLIB,DISP=SHR                                 00RB0383
//GAACTDM1 DD  DSN=IMS1.GAACTDM1,DISP=OLD                               00RB0383
//GAACTDM2 DD  DSN=IMS1.GAACTDM2,DISP=OLD                               00RB0383
//GAACTNX1 DD  DSN=VIMS1.GAACTNX1,DISP=OLD                              00RB0383
//*FSVSAMP DD  DSN=IMS1.COPYLIB(VSPNOW00),DISP=SHR                      C090MIG3
//DFSVSAMP DD  DSN=SYS2.ESD.CTCLIB(VSPNOW00),DISP=SHR                   C090MIG3
//IEFRDER  DD  DUMMY,                                                   00RB0383
//             DCB=(RECFM=VBS,LRECL=1400,BLKSIZE=1408)                  00RB0383
//SYSOUT   DD  SYSOUT=*                                                 00RB0383
//SYSUDUMP DD  SYSOUT=D                                                 00RB0383
//*                                                                     00RB0383
//INDATE  DD   DUMMY,DSN=P11.XXXXXXXX.OVRDTE,DISP=OLD,                  00RB0383
//             DCB=(RECFM=F,LRECL=8,BLKSIZE=8)                          00RB0383
//*                                                                     00RB0383
//OUTFILE  DD  DSN=P11.PPXD0$00.WD00.SIGNSLCT(+1),                      00RB0383
//             DISP=(,CATLG,DELETE),                                    00RB0383
//             SPACE=(CYL,(300,150),RLSE)                               04RJ4241
//*                                                                     00RB0383
//SYSUT1   DD  SYSOUT=*                                                 00RB0383
//SNAPSHOT DD  SYSOUT=*                                                 00RB0383
//DFSSTAT  DD  SYSOUT=*                                                 00RB0383
//*                                                                     00RB0383
//RCGEN4   EXEC PGM=RCGEN,PARM='U0444',COND=(0,EQ,RUNIMS2)              00RB0383
//**********************************************************************00RB0383
//* THIS STEP WILL DELETE AND DEFINE VSAM FILE                         *00005700
//* THE VISS2.PPXD$00.WD00D.Y2K.SIGNSLCT TO A KEYED SEQUENCED DATA SET *00RB0383
//**********************************************************************00RB0383
//DEFWD003 EXEC PGM=IDCAMS,REGION=128K                                  00RB0383
//SYSPRINT DD  SYSOUT=*                                                 00RB0383
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VCWD00T4),DISP=SHR                 C090MIG3
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VCWD00T4),DISP=SHR                   C090MIG3
//*------------------------------------------------------------------*          
//*   THIS STEP WILL RUN ONLY IF THE DELETE/DEFINE STEP ABENDS.                 
//*------------------------------------------------------------------*  00RB0383
//RCGEN5   EXEC PGM=RCGEN,PARM='U0555',COND=(0,EQ,DEFWD003)             00RB0383
//*------------------------------------------------------------------*  00RB0383
//*  THIS STEP COPIES THE FLAT FILE TO VSAM.                         *          
//*------------------------------------------------------------------*  00RB0383
//RPROWD06 EXEC PGM=IDCAMS,REGION=128K                                  00RB0383
//SYSPRINT DD  SYSOUT=*                                                 00RB0383
//*                                                                     00RB0383
//INDD     DD  DSN=P11.PPXD0$00.WD00.SIGNSLCT(+1),DISP=SHR              00RB0383
//OUTDD    DD  DSN=VISS2.PPXD0$00.WD00D.Y2K.SIGNSLCT,DISP=OLD           00RB0383
//*                                                                     00RB0383
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWD00T2),DISP=SHR                 C090MIG3
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWD00T2),DISP=SHR                   C090MIG3
//*------------------------------------------------------------------*  00RB0383
//RCGEN6   EXEC PGM=RCGEN,PARM='U0666',COND=(0,EQ,RPROWD06)             00RB0383
//*------------------------------------------------------------------*  00RB0383
//*                   END OF PPXD000 PROC                            *  00RB0383
//*------------------------------------------------------------------*  00RB0383
