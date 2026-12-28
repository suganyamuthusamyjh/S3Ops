//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGW0900, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGW0$09                                          *        
//*                                                                    *        
//*  APPLICATION: GA WEEKLY COMMISSIONS                                *        
//*                                                                    *        
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  FTP FILES CREATED IN PWGW0$03 TO FTP SERVER            *        
//*                                                                    *        
//**********************************************************************        
//************************MODIFICATION LOG *****************************        
//* PR#       DATE        MODIFIED BY             COMMENTS             *        
//*====================================================================*        
//*P340710   11/12/2018   RABINDRA   MFT CHANGES                        P#340710
//*                                                                     P#340710
//*PM263949  11/25/15     VINIT      DISCONTINUING SOME OF THE MGROUP  *VK263949
//*                       KUMAR      FILES THAT WE FTP                 *VK263949
//*CQ66781   01/18/11     RAJIB      CHANGE ANY FTP SERVER REFERENCE   *RA066781
//*                       AHMED      FROM EIDER TO LNXFTPP01           *RA066781
//*CQ56601   11/26/09     SHRISHANT  ADDED RCGEN STEP FOR THE          *SD056601
//*                                  FTP STEP.                         *SD056601
//*CQ28963    6/14/2007   K KELLEY   RUN PNOWGMDC TWICE                *CQ028963
//*                                  (NON-VARIABLE AND VARIABLE)       *CQ028963
//*01OF0783  11/9/2001    CGI                ADD FTP STEP FOR THE      *01OF0783
//*                                          P11.PWGW0$01.SQLSERVR FILE*01OF0783
//*02RJ3521  09/20/2002   R. JEROME  SPLIT OUT FTP INTO ALL DELETE AND *02RJ3521
//*                                  ALL COPY.  SOLVES PROBLEMS WITH   *02RJ3521
//*                                  MISSING FILES WHERE OVERWRITE NOT *02RJ3521
//*                                  ALLOWED DUE TO SECURITY CONCERNS. *02RJ3521
//*03RJ5191  12/05/2003   R. JEROME  CHANGE SERVER FOR SQLRECON FILES  *03RJ5191
//*MJ021255  09/07/2006   M JHA      B4 MOVE CHANGE FOR DBOSSQL56      *MJ021255
//*PM270547  06/15/2016   CHANDAN    SECURE FILE TRANSFER CHANGES FOR  *PM270547
//*                                  M-GROUP FILES                     *PM270547
//*RAINCODE  08/10/2023   INFOSYS    REPLACED SCUP WITH SORT AS SCUP IS*RAINCODE
//*                                  NOT SUPPORTED IN RAINCODE         *RAINCODE
//**********************************************************************        
//*****                                                                         
//*****  CLEANUP DATASETS CREATED FOR FTP STEP                                  
//*****                                                                         
//CLEANUP1 EXEC PGM=IDCAMS,REGION=512K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0901),DISP=SHR                          
//*****                                                                 PR990574
//*****  SCUP CURRENT GENERATION OF SEMICOLON DELIMITED MGRP FILE       PR990574
//*****  CREATED IN PWGW0$02                                            PR990574
//*****                                                                 PR990574
//*SCUPMGRP EXEC PGM=SCUP,REGION=2048K,PARM=SELECT                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$02.MGRP(0),DISP=SHR                       RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$09.MGRP,DISP=(,CATLG,DELETE),             RAINCODE
//*             SPACE=(TRK,(100,25),RLSE)                               RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                      *RAINCODE
//**********************************************************************RAINCODE
//SCUPMGRP EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$02.MGRP(0),DISP=SHR                        RAINCODE
//SORTOUT   DD  DSN=P11.PWGW0$09.MGRP,DISP=(,CATLG,DELETE),             RAINCODE
//              SPACE=(TRK,(100,25),RLSE)                               RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*****                                                                         
//*****  SCUP CURRENT GENERATION OF SEMICOLON DELIMITED FILE                    
//*****  CREATED IN PWGW0$03                                                    
//*****                                                                         
//*SCUPGMO  EXEC PGM=SCUP,REGION=2048K,PARM=SELECT                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$03.WWGMO(0),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$09.WWGMO,DISP=(,CATLG,DELETE),            RAINCODE
//*             SPACE=(TRK,(50,30),RLSE)                                RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                      *RAINCODE
//**********************************************************************RAINCODE
//SCUPGMO EXEC PGM=SORT                                                 RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$03.WWGMO(0),DISP=SHR                       RAINCODE
//SORTOUT   DD  DSN=P11.PWGW0$09.WWGMO,DISP=(,CATLG,DELETE),            RAINCODE
//              SPACE=(TRK,(50,30),RLSE)                                RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*****                                                                         
//*****  SCUP CURRENT GENERATION OF OVERRIDE REPORT CREATED                     
//*****  IN PWGW0$03                                                            
//*****                                                                         
//*SCUPGMI2 EXEC PGM=SCUP,REGION=2048K,PARM=SELECT                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$03.WWGMI2(0),DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$09.WWGMI2,DISP=(,CATLG,DELETE),           RAINCODE
//*             SPACE=(TRK,(50,30),RLSE)                                RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                      *RAINCODE
//**********************************************************************RAINCODE
//SCUPGMI2 EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$03.WWGMI2(0),DISP=SHR                      RAINCODE
//SORTOUT   DD  DSN=P11.PWGW0$09.WWGMI2,DISP=(,CATLG,DELETE),           RAINCODE
//              SPACE=(TRK,(50,30),RLSE)                                RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*****                                                                         
//*****                                                                 01OF0783
//*****  SCUP CURRENT GENERATION OF P11.PWGW0$01.SQLSERVR FILE          01OF0783
//*****  CREATED IN PWGW0$01                                            01OF0783
//*****                                                                 01OF0783
//*SCUPSQLS EXEC PGM=SCUP,REGION=2048K,PARM=SELECT                      RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$01.SQLSERVR(0),DISP=SHR                   RAINCODE
//*SYSUT2   DD  DSN=P11.PWGW0$09.SQLSERVR,DISP=(,CATLG,DELETE),         RAINCODE
//*             SPACE=(TRK,(2000,200),RLSE)                             RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                      *RAINCODE
//**********************************************************************RAINCODE
//SCUPSQLS EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$01.SQLSERVR(0),DISP=SHR                    RAINCODE
//SORTOUT   DD  DSN=P11.PWGW0$09.SQLSERVR,DISP=(,CATLG,DELETE),         RAINCODE
//              SPACE=(TRK,(2000,200),RLSE)                             RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*****                                                                         
//*****                                                                         
//*****  SCUP CURRENT GENERATION OF SEMICOLON DELIMITED FILE                    
//*****  CREATED IN PWGW0$03                                                    
//*****                                                                         
//*SCUPGMO4 EXEC PGM=SCUP,REGION=2048K,PARM=SELECT                      RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$03.WWGMOV(0),DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$09.WWGMOV,DISP=(,CATLG,DELETE),           RAINCODE
//*             SPACE=(TRK,(50,30),RLSE)                                RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                      *RAINCODE
//**********************************************************************RAINCODE
//SCUPGMO4 EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$03.WWGMOV(0),DISP=SHR                      RAINCODE
//SORTOUT   DD  DSN=P12.PWGW0$09.WWGMOV,DISP=(,CATLG,DELETE),           RAINCODE
//              SPACE=(TRK,(50,30),RLSE)                                RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*****                                                                         
//*****  SCUP CURRENT GENERATION OF OVERRIDE REPORT CREATED                     
//*****  IN PWGW0$03                                                            
//*****                                                                         
//*SCUPGMI4 EXEC PGM=SCUP,REGION=2048K,PARM=SELECT                      RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$03.WWGMIV(0),DISP=SHR                     RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$09.WWGMIV,DISP=(,CATLG,DELETE),           RAINCODE
//*             SPACE=(TRK,(50,30),RLSE)                                RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                      *RAINCODE
//**********************************************************************RAINCODE
//SCUPGMI4 EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$03.WWGMIV(0),DISP=SHR                      RAINCODE
//SORTOUT   DD  DSN=P12.PWGW0$09.WWGMIV,DISP=(,CATLG,DELETE),           RAINCODE
//              SPACE=(TRK,(50,30),RLSE)                                RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN DD *                                                            RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************  02RJ3521
//*    FTP DELETE OF FILES - NO EXIT PARAMETER - SUPPRESSES RETURN      02RJ3521
//*   CODES AND ALLOWS FTP TO CONTINUE IF FILES ARE MISSING             02RJ3521
//*   IF PROBLEM ENCOUNTERED, CAN LOOK IN IOF TO SEE WHAT 'DIR'         02RJ3521
//*   COMMAND SHOWED AT START OF PROCESS                                02RJ3521
//*   ALL COMMANDS ARE ALSO LISTED BELOW IN JCL                         02RJ3521
//********************************************************************  02RJ3521
//*FTP1     EXEC PGM=FTP,REGION=2048K,PARM='EIDER.JHANCOCK.COM',        RA066781
//*FTP1     EXEC PGM=FTP,REGION=2048K,PARM='LNXFTPP01.JHANCOCK.COM',    PM270547
//*         COND=(0,NE)                                                 PM270547
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        PM270547
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            PM270547
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            PM270547
//*NETRC    DD  DSN=IS2.COMMMGRP.NETRC,DISP=SHR                         PM270547
//*SYSUDUMP DD  SYSOUT=D                                                PM270547
//*SYSPRINT DD  SYSOUT=*                                                PM270547
//*OUTPUT   DD  SYSOUT=*                                                PM270547
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0902),DISP=SHR                 PM270547
//*                                                                             
//*RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,FTP1),PARM='U999'                  PM270547
//*** DIR                                                               02RJ3521
//*** CD /MFINANCIAL/         >> REMOVED FROM THE CONTROL CARD PWGW0902 RA066781
//*** DIR                     >> REMOVED FROM THE CONTROL CARD PWGW0902 RA066781
//*** DELETE MGRPFILE.TXT                                               02RJ3521
//*** DELETE OVRFILE.TXT                                                02RJ3521
//*** DELETE OVRREPT.TXT      >> REMOVED FROM THE CONTROL CARD PWGW0902 VK263949
//*** DIR                                                               02RJ3521
//*** QUIT                                                              02RJ3521
//***                                                                   02RJ3521
//***                                                                   02RJ3521
//*FTP1A    EXEC PGM=FTP,REGION=2048K,PARM='EIDER.JHANCOCK.COM  (EXIT', RA066781
//*FTP1A EXEC PGM=FTP,REGION=2048K,PARM='LNXFTPP01.JHANCOCK.COM  (EXIT',PM270547
//*         COND=(0,NE)                                                 PM270547
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        PM270547
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            PM270547
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            PM270547
//*NETRC    DD  DSN=IS2.COMMMGRP.NETRC,DISP=SHR                         PM270547
//*SYSUDUMP DD  SYSOUT=D                                                PM270547
//*SYSPRINT DD  SYSOUT=*                                                PM270547
//*OUTPUT   DD  SYSOUT=*                                                PM270547
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0904),DISP=SHR                 PM270547
//FTP1A EXEC FTPSMFTP,                                                  SEP2026
//         NETRC=IS2.COMMMGRP.NETRC,                                    SEP2026
//         INPUT=SYS2.COMM.CTCLIB(PWGW0904),                            SEP2026
//         COND.MFTPROD=(0,NE)                                          SEP2026
//*** DIR                                                               02RJ3521
//*** CD /MFINANCIAL/         >> REMOVED FROM THE CONTROL CARD PWGW0904 RA066781
//*** DIR                     >> REMOVED FROM THE CONTROL CARD PWGW0904 RA066781
//*** PUT 'P11.PWGW0$09.MGRP' MGRPFILE.TXT                              02RJ3521
//*** PUT 'P11.PWGW0$09.WWGMO' OVRFILE.TXT                              02RJ3521
//*** PUT 'P11.PWGW0$09.WWGMI2' OVRREPT.TXT >> REMOVED FROM CTLCARD     VK263949
//*** DIR                                                               02RJ3521
//*** QUIT                                                              02RJ3521
//*                                                                     02RJ3521
//RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP1A.MFTPROD)       SEP2026
//*                                                                             
//*****                                                                         
//*FTP2     EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=D                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW0903),DISP=SHR                 P#340710
//*** CD COMMHIST                                                       03RJ5191
//*** DIR                                                               03RJ5191
//*** PUT 'P11.PWGW0$09.SQLSERVR' COMMHIST.TXT                          01OF0783
//*** PUT 'P12.PWGW0$01.SQLTRAIL(0)' COMMTRAIL.TXT                      03RJ5191
//*** QUIT                                                              01OF0783
//FTP2     EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWGW0903)                             P#340710
//*                                                                     01OF0783
//*RCGENFT2 EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP2)               P#340710
//RCGENFT2 EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP2.MFTPROD)        P#340710
//*                                                                     01OF0783
