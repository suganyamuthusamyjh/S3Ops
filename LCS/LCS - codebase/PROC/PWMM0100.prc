//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWMM0100, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWMM0$01                                          *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS - MGROUP OVERRIDE REPORT (YTD)           *        
//*                                                                    *        
//*  WHEN RUN:  LAST FRIDAY OF MONTH                                   *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  CREATE MGROUP YEAR TO DATE OVERRIDE REPORT             *        
//*                                                                    *        
//*  NOTE: YEAR END PROCESSING ALERT!!!! THIS JOB NEEDS TO BE          *        
//*        CONSIDERED WHEN DECEMBER 31ST DOES NOT FALL ON A FRIDAY.    *        
//*                                                                    *        
//**********************************************************************        
//*--------------------------------------------------------------------         
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -------------  -----------------------------           
//*  10/22/19 PPM340710  CTS    :JH INS MANAGED FILE TRANSFER PROJECT   P#340710
//*  10/15/15  PM250973  SNEHA          CHANGE PRINT OPTION IN INFOPAC  PM250973
//*                                     SO SOME OF THE REPORTS NO LONGERPM250973
//*                                     AUTOMATICALLY PRINT.            PM250973
//*  10/17/11  64939     CTS            ADDED NEW STEPLIB               CTS64939
//*                                     SYSC090.COBRPTWR.PROD.TCX       CTS64939
//*                                     FOR COMPILER OPTION CHANGE      CTS64939
//*  03/29/10  09-57482  MUDIT N        REMOVED RCGEN CHECK FOR FTP01  *MN057482
//*                                     STEP.                          *MN057482
//*  11/26/09  09-56601  SHRISHANT      ADDED RCGEN STEP FOR THE       *SD056601
//*                                     FTP STEP.                      *SD056601
//*  06/14/07  CQ28963   K KELLEY       RUN PNOWGMDC TWICE              CQ028963
//*                                     (NON-VARIABLE AND VARIABLE)     CQ028963
//*  08/09/06  06-17810  MUDIT N          MODIFY RECORD LENGTH FOR      MN017810
//*                                       WWGMO FILE TO ACCOMODATE      MN017810
//*                                       PRODUCT NAME CHANGES.         MN017810
//*  05/25/05  06-17522  MUDIT N          MODIFY RECORD LENGTH FOR      MN017522
//*                                       MGROUP OVR REPORT FILE IN     MN017522
//*                                       STEP PWMM0120.                MN017522
//*  01/12/05  04-6248   HARSH .S       CHANGED THE FILE LENGTH OF      04HS6248
//*                                     WWGMF FILE FOR CQ # 6248        04HS6248
//*  10/25/02  02-2852   G VOGLER       ADDED NEW STEPS FOR THE         02GV2852
//*                                     EXECUTION OF THE MONTHLY        02GV2852
//*                                     CONTRACT REINSURANCE REPORT -   02GV2852
//*                                     NEW STEPS BEGIN WITH PWMM0140   02GV2852
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT            RAINCODE
//*                                     TO SUPPORT IN RAINCODE.         RAINCODE
//*                                                                             
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#454138
//*---------------------------------------------------------------------        
//*        UNCATALOG TEMPORARY DATASETS                                         
//*---------------------------------------------------------------------        
//*                                                                             
//PWMM0100 EXEC PGM=IDCAMS,REGION=768K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMM0101),DISP=SHR                          
//*                                                                             
//* SELECT ONE RECORD FROM THE CURRENT GENERATION OF MGROUP REPORT              
//* FILE. THE TRANSACTION DATE FROM THIS RECORD WILL BE USED IN THE             
//* HEADING OF THE REPORT.                                                      
//*                                                                             
//*SCUP1   EXEC PGM=SCUP,REGION=512K                                    RAINCODE
//*SYSUT1   DD  DSN=P11.PWGW0$03.WWGMF(0),DISP=SHR                      RAINCODE
//*SYSUT2   DD  DSN=P10.PWMM0$01.WWGMF1.T,                              RAINCODE
//SCUP1   EXEC PGM=SORT,REGION=512K                                     RAINCODE
//SORTIN   DD  DSN=P11.PWGW0$03.WWGMF(0),DISP=SHR                       RAINCODE
//SORTOUT   DD  DSN=P10.PWMM0$01.WWGMF1.T,                              RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(1,1),RLSE),                                          
//             DCB=(MODELDCB,RECFM=FB,LRECL=220,DSORG=PS)               04HS6248
//SYSPRINT DD  SYSOUT=*                                                         
//* SELECT STOPAFT=OUTPUT=1                                                     
//SYSIN    DD  *                                                                
 SORT FIELDS=COPY,STOPAFT=1                                                     
/*                                                                              
//*                                                                             
//*---------------------------------------------------------------------        
//*  COPY THIS MONTH'S WEEKLY FILES TO NEW YTD GENERATION                       
//*---------------------------------------------------------------------        
//*SCUP2   EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//SCUP2   EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                                      
//*SYSUT1    DD DSN=P11.PWGW0$03.WWGMF,                                 RAINCODE
//SORTIN    DD DSN=P11.PWGW0$03.WWGMF,                                  RAINCODE
//             DISP=SHR                                                         
//*SYSUT2    DD DSN=P11.PWMM0$01.WWGMF(+1),                             RAINCODE
//SORTOUT    DD DSN=P11.PWMM0$01.WWGMF(+1),                             RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                             
//             SPACE=(TRK,(60,10),RLSE)                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                 RAINCODE
//SYSIN     DD  *                                                       RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//SORT1  EXEC PGM=SORT,REGION=2048K,COND=(0,NE)                                 
//SORTIN   DD  DSN=P11.PWMM0$01.WWGMF,DISP=SHR                                  
//SORTOF1  DD  DSN=P10.PWMM0$01.WWGMFS.T,                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(200,200),RLSE),                                      
//             DCB=(MODELDCB,LRECL=220,DSORG=PS,RECFM=FB)               04HS6248
//SORTOF2  DD  DSN=P12.PWMM0$01.WWGMFS.V,                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(200,200),RLSE),                                      
//             DCB=(LRECL=220,DSORG=PS,RECFM=FB)                        04HS6248
//SORTWK01  DD  UNIT=SYSDA,SPACE=(CYL,(5,5),RLSE)                               
//SORTWK02  DD  UNIT=SYSDA,SPACE=(CYL,(5,5),RLSE)                               
//SORTWK03  DD  UNIT=SYSDA,SPACE=(CYL,(5,5),RLSE)                               
//SORTWK04  DD  UNIT=SYSDA,SPACE=(CYL,(5,5),RLSE)                               
//SYSOUT   DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW0305),DISP=SHR                          
//*                                                                             
//*                                                                             
//**  THIS STEP PRODUCES A NEW YEAR TO DATE MGROUP OVERRIDE REPORT.             
//**  THIS REPORT IS ALSO PRODUCED WEEKLY. A FILE IS USED AS A PARM             
//**  TO TELL PROGRAM WHETHER THIS IS THE WEEKLY OR YEAR TO DATE.               
//*                                                                             
//PWMM0120 EXEC PGM=PNOWGMDC,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//* FIRST FILE HAS ONE RECORD WHICH IS ONLY USED TO DETERMINE DATE              
//* FOR REPORT HEADING.                                                         
//INPUTOVR DD  DSN=P10.PWMM0$01.WWGMF1.T,DISP=SHR                               
//         DD  DSN=P10.PWMM0$01.WWGMFS.T,DISP=SHR                               
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//FREQNCY  DD  DSN=SYS2.COMM.CTCLIB(PNOMGFQY),DISP=SHR                          
//MREPORT2 DD  DSN=P11.PWMM0$01.WWGMI2Y(+1),                                    
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(4500,250),RLSE),                                     
//             DCB=(MODELDCB,LRECL=151,DSORG=PS,RECFM=FB)                       
//OUTOVER  DD  DUMMY,                                                           
//             DCB=(MODELDCB,LRECL=292,DSORG=PS,RECFM=FB)               MN017810
//*                                                                             
//PWMM0125 EXEC PGM=PNOWGMDC,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//* FIRST FILE HAS ONE RECORD WHICH IS ONLY USED TO DETERMINE DATE              
//* FOR REPORT HEADING.                                                         
//INPUTOVR DD  DSN=P10.PWMM0$01.WWGMF1.T,DISP=SHR                               
//         DD  DSN=P12.PWMM0$01.WWGMFS.V,DISP=SHR                               
//PRODLST  DD  DSN=SYS2.COMM.CTCLIB(PWGWPLST),DISP=SHR                  MN017810
//FREQNCY  DD  DSN=SYS2.COMM.CTCLIB(PNOMGFQY),DISP=SHR                          
//MREPORT2 DD  DSN=P12.PWMM0$01.WWGMIVY(+1),                                    
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(4500,250),RLSE),                                     
//             DCB=(MODELDCB,LRECL=151,DSORG=PS,RECFM=FB)                       
//*                                                                             
//OUTOVER  DD  DUMMY,                                                           
//             DCB=(MODELDCB,LRECL=292,DSORG=PS,RECFM=FB)               MN017810
//*                                                                             
//*JSCUP001 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P11.PWMM0$01.WWGMI2Y(+1),DISP=SHR,DCB=RECFM=FB      PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=004,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGMI2Y),DISP=SHR                         PM250973
//*                                                                             
//*JSCUP002 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    PM250973
//*SYSPRINT DD  SYSOUT=*                                                PM250973
//*INPUT    DD  DSN=P12.PWMM0$01.WWGMIVY(+1),DISP=SHR,DCB=RECFM=FB      PM250973
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=004,FCB=RPX1,                   PM250973
//*             CHARS=(P15)                                             PM250973
//*GTPLIB   DD  DSN=JH.GTPLIB(WWGMIVY),DISP=SHR                         PM250973
//*                                                                             
//* CLEANUP GDG'S FROM WEEKLY JOB                                               
//*                                                                             
//PWMM0130 EXEC PGM=IDCAMS,REGION=768K,COND=(0,NE)                              
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMM0103),DISP=SHR                          
//*                                                                             
//**************************************************************        02GV2852
//*  EXECUTION OF THE MONTHLY CONTRACT REINSURANCE REPORT.     *        02GV2852
//*  INPUT FILES  PWGW0$01.WWG8MQ GDG'S.                       *        02GV2852
//**************************************************************        02GV2852
//*                                                                     02GV2852
//PWMM0140 EXEC PGM=PWMMREIN,REGION=1024K                               02GV2852
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           02GV2852
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           02GV2852
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         02GV2852
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//*                                                                     02GV2852
//SYSOUT   DD  SYSOUT=*                                                 02GV2852
//SYSUDUMP DD  SYSOUT=D                                                 02GV2852
//*                                                                     02GV2852
//INCOMM   DD  DSN=P11.PWGW0$01.WWG8MQ,                                 02GV2852
//             DISP=SHR                                                 02GV2852
//INGADG   DD  DSN=DE1.DGAPC$00.GADG.Y2K(0),                                    
//             DISP=SHR                                                 02GV2852
//OUTCOMM  DD  DSN=P11.PWMM0$01.REINSUR.RPT(+1),                        02GV2852
//             DISP=(,CATLG,DELETE),                                    02GV2852
//             SPACE=(TRK,(20,5),RLSE)                                  02GV2852
//SYSPRINT DD  SYSOUT=*                                                 02GV2852
//*                                                                     02GV2852
//*************************************************************                 
//* THE REPORT FILE CREATED IN THE PREVIOUS STEP IS FTP'D TO                    
//* THE FELIX NT SERVER  -  STEP FTP01 CHECKS FOR THE EXISTENCE                 
//* OF AN OLD .TXT FILE AND DELETES IT AND SHOULD ALWAYS HAVE                   
//* A RC=0.  STEP FTP02 PUTS THE NEW FILE ONTO FELIX.                           
//* EACH FTP STEP HAS A COND CODE DEPENDENT UPON THE SUCCESSFUL                 
//* RUN OF STEP PWMM0140.  THE REPORT FILE IS CREATED IN  EITHER                
//* MONTHLY OR QUARTERLY FORMAT.  IF A QUARTERLY FORMAT IS CALLED               
//* FOR, THE PWMM0140 STEP WILL END WITH A RC=04.  THE FTP PROCESS              
//* SHOULD NOT OCCUR AND RCGEN1         CHECKS FOR EITHER A NO-RUN              
//* CONDITION FOR PWMM0140 OR A FTP ERROR SHOULD THAT PORTION                   
//* OF THE PROCESS RUN.                                                         
//***************************************************************               
//*                                                                             
//*FTP01    EXEC PGM=FTP,REGION=2048K,COND=(0,NE,PWMM0140),             P#340710
//*           PARM='FELIX'                                              P#340710
//*STEPLIB  DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         P#340710
//*SYSTCPD  DD DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR             P#340710
//*SYSFTPD  DD DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR             P#340710
//*                                                                             
//*NETRC    DD DSN=P12.PWMM0$01.NETRC,DISP=SHR                          P#340710
//*OUTPUT   DD SYSOUT=*                                                 P#340710
//*INPUT    DD DSN=SYS2.COMM.CTCLIB(PWMM0104),DISP=SHR                  P#340710
//*SYSMDUMP DD SYSOUT=D                                                 P#340710
//*SYSPRINT DD SYSOUT=*                                                 P#340710
//*                                                                             
//*FTP02    EXEC PGM=FTP,REGION=2048K,COND=(0,NE,PWMM0140),             P#340710
//*           PARM='FELIX (EXIT'                                        P#340710
//*STEPLIB  DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         P#340710
//*SYSTCPD  DD DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR             P#340710
//*SYSFTPD  DD DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR             P#340710
//*                                                                             
//*NETRC    DD DSN=P12.PWMM0$01.NETRC,DISP=SHR                          P#340710
//*OUTPUT   DD SYSOUT=*                                                 P#340710
//*INPUT    DD DSN=SYS2.COMM.CTCLIB(PWMM0105),DISP=SHR                  P#340710
//*SYSMDUMP DD SYSOUT=D                                                 P#340710
//*SYSPRINT DD SYSOUT=*                                                 P#340710
//*                                                                     02GV2852
//FTP02   EXEC FTPSMFTP,REGION=2048K,                                   P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWMM0105)                             P#340710
//*                                                                     02GV2852
//*RCGEN1   EXEC PGM=RCGEN,COND=((0,EQ,FTP02),(0,NE,PWMM0140)),         02GVBB  
//RCGEN1 EXEC PGM=RCGEN,COND=((0,EQ,FTP02.MFTPROD),(0,NE,PWMM0140)),    P#340710
//         PARM='U012'                                                  P#340710
//*                                                                             
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*********************************************************************         
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWMMIP01',              
//         PFIX1='VDEB2.PWMM0$01',RUN='PWMMIP02',SYSOUT='*',                    
//         PFIX2='DE0.PWMM0$01'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(V,PWMM0$01),FREE=CLOSE                           
//*                                                                             
//*********************************************************************         
//* RIS1L354(WWGMI2Y)  MGROUP YTD OVERRIDE REPORT                     *         
//* RIS1L970(WWGMIVY)  MGROUP YTD VAR OVERRIDE REPORT                 *         
//*********************************************************************         
//INFOPAC.RIS1L354 DD  DSN=P11.PWMM0$01.WWGMI2Y(+1),DISP=SHR                    
//INFOPAC.RIS1L970 DD  DSN=P12.PWMM0$01.WWGMIVY(+1),DISP=SHR                    
//*                                                                             
//RCGEN2  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'                
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWMM0$01.WWGMI2Y(+1),                                P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMM0$01.WWGMIVY(+1),                                P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENIP2 EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
