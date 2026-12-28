//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWMM0200, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWMM0$02                                          *        
//*                                                                    *        
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  FTP FILE CREATED IN PWMM0$01 TO FTP SERVER             *        
//*                                                                    *        
//**********************************************************************02RJ3521
//* PR#       DATE        MODIFIED BY             COMMENTS             *02RJ3521
//*====================================================================*02RJ3521
//*PM263949  11/25/15     VINIT      DISCONTINUING SOME OF THE MGROUP   VK263949
//*                       KUMAR      FILES THAT WE FTP                  VK263949
//*11-66781  01/18/11     RAJIB      CHANGE ANY FTP SERVER REFERENCE    RA066781
//*                       AHMED      FROM EIDER TO LNXFTPP01            RA066781
//*09-56601  11/26/2009   SHRISHANT  ADDED RCGEN STEP FOR THE           SD056601
//*                                  FTP STEP.                          SD056601
//*02RJ3521  90/20/2002   R. JEROME  SPLIT OUT FTP INTO ALL DELETE AND  02RJ3521
//*                                  ALL COPY.  SOLVES PROBLEMS WITH    02RJ3521
//*                                  MISSING FILES WHERE OVERWRITE NOT  02RJ3521
//*                                  ALLOWED DUE TO SECURITY CONCERNS.  02RJ3521
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT            RAINCODE
//*                                     TO SUPPORT IN RAINCODE.         RAINCODE
//*****                                                                         
//*****  CLEANUP DATASETS CREATED FOR FTP STEP                                  
//*****                                                                         
//CLEANUP1 EXEC PGM=IDCAMS,REGION=512K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMM0201),DISP=SHR                          
//*****                                                                         
//*****  SCUP CURRENT GENERATION OF YEAR TO DATE OVERRIDE                       
//*****  REPORT CREATED IN PWMM0$01                                             
//*****                                                                         
//*SCUP1    EXEC PGM=SCUP,REGION=2048K,PARM=SELECT                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWMM0$01.WWGMI2Y(0),DISP=SHR                    RAINCODE
//*SYSUT2   DD  DSN=P11.PWMM0$02.WWGMI2Y,DISP=(,CATLG,DELETE),          RAINCODE
//SCUP1    EXEC PGM=SORT,REGION=2048K                                   RAINCODE
//SORTIN   DD  DSN=P11.PWMM0$01.WWGMI2Y(0),DISP=SHR                     RAINCODE
//SORTOUT   DD  DSN=P11.PWMM0$02.WWGMI2Y,DISP=(,CATLG,DELETE),          RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,30),RLSE)                              
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSIN     DD  *                                                       RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*****                                                                         
//********************************************************************  02RJ3521
//*     FTP DELETE OF FILES - NO EXIT PARAMETER - SUPPRESSES RETURN     02RJ3521
//*   CODES AND ALLOWS FTP TO CONTINUE IF FILES ARE MISSING             02RJ3521
//*   IF PROBLEM ENCOUNTERED, CAN LOOK IN IOF TO SEE WHAT 'DIR'         02RJ3521
//*   COMMAND SHOWED AT START OF PROCESS                                02RJ3521
//*   ALL COMMANDS ARE ALSO LISTED BELOW IN JCL                         02RJ3521
//********************************************************************  02RJ3521
//*FTP1     EXEC PGM=FTP,REGION=2048K,PARM='EIDER.JHANCOCK.COM',        RA066781
//*FTP1     EXEC PGM=FTP,REGION=2048K,PARM='LNXFTPP01.JHANCOCK.COM',    VK263949
//*         COND=(0,NE)                                                 VK263949
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        VK263949
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            VK263949
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            VK263949
//*NETRC    DD  DSN=IS2.COMMMGRP.NETRC,DISP=SHR                         VK263949
//*SYSUDUMP DD  SYSOUT=*                                                VK263949
//*SYSPRINT DD  SYSOUT=*                                                VK263949
//*OUTPUT   DD  SYSOUT=*                                                VK263949
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMM0202),DISP=SHR                 VK263949
//*                                                                     VK263949
//*RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,FTP1),PARM='U999'                  VK263949
//*                                                                     VK263949
//*** DIR                                                               VK263949
//*** CD /MFINANCIAL/         >> REMOVED FROM THE CONTROL CARD PWMM0202 VK263949
//*** DIR                     >> REMOVED FROM THE CONTROL CARD PWMM0202 VK263949
//*** DELETE OVRYTD.TXT                                                 VK263949
//*** DIR                                                               VK263949
//*** QUIT                                                              VK263949
//***                                                                           
//*FTP1A    EXEC PGM=FTP,REGION=2048K,PARM='EIDER.JHANCOCK.COM  (EXIT', RA066781
//*FTP1A EXEC PGM=FTP,REGION=2048K,PARM='LNXFTPP01.JHANCOCK.COM  (EXIT',VK263949
//*         COND=(0,NE)                                                 VK263949
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        VK263949
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            VK263949
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            VK263949
//*NETRC    DD  DSN=IS2.COMMMGRP.NETRC,DISP=SHR                         VK263949
//*SYSUDUMP DD  SYSOUT=*                                                VK263949
//*SYSPRINT DD  SYSOUT=*                                                VK263949
//*OUTPUT   DD  SYSOUT=*                                                VK263949
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWMM0203),DISP=SHR                 VK263949
//*** DIR                                                               VK263949
//*** CD /MFINANCIAL/         >> REMOVED FROM THE CONTROL CARD PWMM0203 VK263949
//*** DIR                     >> REMOVED FROM THE CONTROL CARD PWMM0203 VK263949
//*** PUT 'P11.PWMM0$02.WWGMI2Y' OVRYTD.TXT                             VK263949
//*** QUIT                                                              VK263949
//*                                                                     VK263949
//*RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP1A)              VK263949
//*                                                                     VK263949
