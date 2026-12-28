//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGW1100  ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGW0$11                                          *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS - M DEFERRED                             *        
//*                                                                    *        
//*  WHEN RUN:  WEEKLY / ON REQUEST                                    *        
//*                                                                    *        
//*  PROJECT MANAGER: GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  WEEKLY SUMMARY REPORT                                  *        
//*                                                                             
//*---------------------------------------------------------------------        
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  11/12/18  P#340710  SARKSAB        MFT CHANGES                     P#340710
//*  07/29/13  13-146200 MOHANA ROY     CREATION OF COMMA DELIMITED    *MR146200
//*                                     FILE FOR P12.PWGW0$11.WKLYRPT  *MR146200
//*  10/31/03  03-3248   J. COLON       NEW WEEKLY SUMMARY REPORT       03JC3248
//*  10/15/15  PM250973  SNEHA           CHANGED THE COND CODE         *PM250973
//*                                      IN RCGEN STEP FOR INFOPAC     *PM250973
//*====================================================================*        
//********************************************************************  P#454138
//*11/02/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  PRATEEK    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (SRIVPRA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//PWGW1100 PROC DB2NODE='DB21.',                                                
//         STEPLIB1='SYS2.SHAR.LINKLIB',                                        
//         STEPLIB2='SYS2.COMM.LINKLIB',                                        
//         NODE1='P12.',                                                        
//         DATEFILE='P11.PWGW0$02.DATEPARM(0)',                                 
//*        CTCCARD1='SYS2.COMM.CTCLIB(PWGW1101)',                               
//         CTCCARD1='P10.PWMY0$02.PWGW1101',                                    
//         AGYFILE='VISS2.ISSGROUK'                                             
//*====================================================================*        
//* STEP01 - PWMDWR01 - CREATES WEEKLY SUMMARY REPORT                           
//*====================================================================*        
//STEP01   EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=&DB2NODE.DBDC.DSNEXIT,DISP=SHR                               
//         DD  DSN=&DB2NODE.DBDC.DSNLOAD,DISP=SHR                               
//         DD  DSN=&STEPLIB1,DISP=SHR                                           
//         DD  DSN=&STEPLIB2,DISP=SHR                                           
//*                                                                             
//AGENCY   DD  DSN=&AGYFILE,DISP=SHR                 * INPUT VSAM FILE          
//*                                                  * AGENCIES FILE            
//*                                                                             
//DATEFL   DD  DSN=&DATEFILE,                        * INPUT DATE FILE          
//             DISP=SHR                              * CYCLE-DATE PARM          
//*                                                                             
//PRINTFL  DD  DSN=&NODE1.PWGW0$11.WKLYRPT(+1),      * REPORT FILE              
//             DISP=(NEW,CATLG,DELETE),                                         
//             SPACE=(TRK,(200,20),RLSE)                                        
//*                                                                             
//CPRINTFL DD  DSN=&NODE1.PWGW0$11.COMADEL.WKLYRPT(+1), *COMMA DELIMITEDMR146200
//             DISP=(NEW,CATLG,DELETE),                 *REPORT FILE    MR146200
//             SPACE=(TRK,(200,20),RLSE)                                MR146200
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=&CTCCARD1,DISP=SHR                                           
//*                                                                             
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,STEP01),EVEN),PARM='U999'                  
//*                                                                             
//**********************************************************************MR146200
//*  FTP SEMI-COLON DELIMITED FILE OF P12.PWGW0$11.WKLYRPT         *    MR146200
//**********************************************************************MR146200
//*FTPSTEP  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGW1102),DISP=SHR                 P#340710
//*** CD MGROUP_COMPENSATION                                            MR146200
//*** DIR                                                               MR146200
//*** PUT 'P12.PWGW0$11.COMADEL.WKLYRPT(0)' Mdefer_Comdel_Weekly.txt    MR146200
//*** QUIT                                                              MR146200
//*                                                                     MR146200
//*                                                                     P#340710
//FTPSTEP  EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWGW1102)                             P#340710
//*                                                                     P#340710
//*RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPSTEP)            P#340710
//RCGENST  EXEC  PGM=RCGEN,PARM='U0020',COND=(0,EQ,FTPSTEP.MFTPROD)     P#340710
//*====================================================================*        
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*====================================================================*        
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWIP11',              
//         PFIX1='VDEB2.PWGW0$11',RUN='PWGWCD11',SYSOUT='*',                    
//         PFIX2='P12.PWGW0$11'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGW0$11),FREE=CLOSE                           
//*                                                                             
//*--------------------------------------------------------------------*        
//* RIS1L767 - WEEKLY SUMMARY REPORT                                            
//*--------------------------------------------------------------------*        
//INFOPAC.RIS1L767 DD  DSN=&NODE1.PWGW0$11.WKLYRPT(+1),DISP=SHR                 
//*                                                                             
//*====================================================================*        
//* RCGEN2 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//*RCGEN2  EXEC PGM=RCGEN,COND=((0,EQ,IPAC01.INFOPAC),EVEN),PARM='U900' PM250973
//RCGEN2  EXEC PGM=RCGEN,COND=((12,GE,IPAC01.INFOPAC),EVEN),PARM='U900' PM250973
//*                                                                             
//********************************************************************* P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=&NODE1.PWGW0$11.WKLYRPT(+1),                             P#454138
//       INFRM=FRM1                                                     P#454138
//RCGENIP  EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U888'        P#454138
