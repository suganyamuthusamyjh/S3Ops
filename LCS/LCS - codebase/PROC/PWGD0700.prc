//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGD0700, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGD0$07                                          *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS                                          *        
//*                                                                    *        
//*  WHEN RUN:  DAILY                                                  *        
//*                                                                    *        
//*  FUNCTION:  FTP FILES CREATED IN PWGD0$06 TO UNIX SERVER           *        
//*                                                                    *        
//*!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!*        
//* IF FTP FAILS IN ANY STEP, CAN BE RESUBMITTED FROM TOP.             *        
//*!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!*        
//*                                                                    *        
//**********************************************************************        
//************************MODIFICATION LOG *****************************        
//* PR#       DATE       MODIFIED BY             COMMENTS              *        
//*====================================================================*        
//*12-81476  03/28/2012   RAJIB AHMED        OPEN MULTIPLE GENS OF GDG *RA081476
//*                                          FILES FOR ABR (DR) BACKUP *RA081476
//*                                          JOBS                      *RA081476
//*07-36500  12/21/2007   MUDIT NAMJOSHI     CHANGE SERVER ADDRESS FOR *MN036500
//*                                          LIVELINK TO SHARE POINT   *MN036500
//*                                          CONVERSION.               *MN036500
//*06-36500  12/10/2007   M JHA              LIVELINK TO SHAREPOINT    *MJ036500
//*                                          CHANGES.                  *MJ036500
//*06-21255  09/15/2006   M JHA              SERVER NAME CHANGE - B4   *MJ021255
//*03-4638   09/15/2003   INDHU ANEDATH      CHANGE SERVER NAME TO THE *03IA4638
//*                                          CLUSTER SERVER NAME.      *03IA4638
//*03-4638   09/10/2003   INDHU ANEDATH      FTP STEPS FOR LIVELINK -  *03IA4638
//*                                          ADD FTP STEPS FOR THE NEW *03IA4638
//*                                          MTD, YTD FILES FOR MGRP & *03IA4638
//*                                          NON-MGRP AND BCS FILES.   *03IA4638
//**********************************************************************        
//* FTP STEP FOR THE DATE FILE.                                                 
//**********************************************************************        
//*FTPDATE  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             MN036500
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR                    
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR                    
//*NETRC    DD  DSN=P12.COMMXXXX.LLNKPROD.NETRC,DISP=SHR                        
//*OUTPUT   DD  SYSOUT=*                                                        
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGD0701),DISP=SHR                         
//*SYSPRINT DD  SYSOUT=*                                                        
//*SYSMDUMP DD  SYSOUT=*                                                        
//*                                                                             
//*RCGENFT1 EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTPDATE)                    
//*                                                                             
//**********************************************************************        
//* FTP STEP FOR THE NON MGRP MTD & YTD FILE, MGRP MTD & YTD FILE,              
//* BCS DAILY,MTD & YTD FILE.                                                   
//**********************************************************************        
//*FTPALL   EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             MN036500
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR                    
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR                    
//*NETRC    DD  DSN=P12.COMMXXXX.LLNKPROD.NETRC,DISP=SHR                        
//*OUTPUT   DD  SYSOUT=*                                                        
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGD0702),DISP=SHR                         
//*SYSPRINT DD  SYSOUT=*                                                        
//*SYSMDUMP DD  SYSOUT=*                                                        
//*                                                                             
//*RCGENFT2 EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTPALL)                     
//*                                                                             
//**********************************************************************RA081476
//* OPEN ALL GDG DATASETS SO THAT THEY WILL BE BACKED UP DAILY BY ABR  *RA081476
//**********************************************************************RA081476
//*                                                                     RA081476
//STEP01  EXEC PGM=IKJEFT01,                                            RA081476
//             PARM='GDGOPEN P11.PWMD0$01.WD01 99'                      RA081476
//*YSPROC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                             C090MIG6
//SYSPROC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                             C090MIG6
//SYSIN    DD  DUMMY                                                    RA081476
//SYSTSIN  DD  DUMMY                                                    RA081476
//SYSTSPRT DD  SYSOUT=*                                                 RA081476
//SYSPRINT DD  SYSOUT=*                                                 RA081476
//REPORT   DD  SYSOUT=*                                                 RA081476
//*                                                                     RA081476
//STEP02  EXEC PGM=IKJEFT01,                                            RA081476
//             PARM='GDGOPEN VL1.XXXXXXXX.VCO1 99'                      RA081476
//*YSPROC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                             C090MIG6
//SYSPROC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                             C090MIG6
//SYSIN    DD  DUMMY                                                    RA081476
//SYSTSIN  DD  DUMMY                                                    RA081476
//SYSTSPRT DD  SYSOUT=*                                                 RA081476
//SYSPRINT DD  SYSOUT=*                                                 RA081476
//REPORT   DD  SYSOUT=*                                                 RA081476
//*                                                                     RA081476
