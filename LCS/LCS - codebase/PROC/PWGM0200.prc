//*                                                                    *        
//*  PROC:  PWGM0200  ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGM0$02                                          *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS                                          *        
//*                                                                    *        
//*  WHEN RUN:  MONTHLY - FIRST FRIDAY OF THE MONTH / ON REQUEST       *        
//*                                                                    *        
//*  PROJECT LEADER:  ROSS C. VROOM                                    *        
//*                                                                    *        
//*  FUNCTION: CREATES MONTHLY REPORT OF AGENTS WITH ANNUALIZED        *        
//*            COMMISSIONS FOR OVER $25,000.00 FOR THAT MONTH          *        
//*                                                                    *        
//*--------------------------------------------------------------------*        
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  10/26/04  04-6160   JORGE COLON    NEW JOB / PROC                          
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
//*====================================================================*        
//* DELETES TEMPORARY FILE FOR RE-USE IN CASE OF A SAME-DAY-RE-RUN              
//*====================================================================*        
//STEPDELE EXEC PGM=IDCAMS,REGION=128K                                          
//SYSPRINT DD SYSOUT=*                                                          
//*                                                                             
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGM0203),DISP=SHR                          
//*                                                                             
//*====================================================================*        
//* THIS STEP CREATES A DATEPARM FILE BASED ON THE SYSTEM DATE                  
//*====================================================================*        
//STEP0000 EXEC PGM=PNOWGW24,REGION=4096K,PARM='&CYCLEDT'                       
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//OUTFILE  DD  DSN=P12.PWGM0$02.DATEPARM(+1),                                   
//             DISP=(,CATLG,CATLG),                                             
//             UNIT=PROD1,SPACE=(TRK,(20,10),RLSE)                              
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                             
//*====================================================================*        
//* PNOWGW33 - CREATES AN EXTRACT FILE OUT OF THE COMMISSIONS HISTORY           
//*            DB2 TABLE TCOMM_TRANS_FILE FOR POLICIES THAT HAVE BEEN           
//*            ANNUALIZED BASED ON THE FOLLOWING CRITERIA:                      
//*       . CTDRD    - INCLUDED IN DATE RANGE COMPUTED BY GOING BACK ONE        
//*                    MONTH FROM THE ONE IN THE DATEPARM FILE:                 
//*                    I.E.                                                     
//*                         DATEPARM = 20040908                                 
//*                         RANGE    = DATE-FROM = 20040801                     
//*                         RANGE    = DATE-TO   = 20040831                     
//*       . CACMRATE - NOT =   0; COMMISSION RATE NOT ZERO                      
//*       . CACMAMT  - NOT =   0; COMMISSION AMOUNT NOT ZERO                    
//*       . CACMEL   - EQUALS  1; ONLY AGENTS COMMISSIONS / NO GA'S             
//*       . CACMAE   - EQUALS  0; ANNUALIZED POLICY INDICATOR                   
//*       . CACMANUN - EQUALS 12; ANNUALIZED POLICY INDICATOR                   
//*====================================================================*        
//STEP0001 EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//*                                                                             
//DATEFILE DD  DSN=P12.PWGM0$02.DATEPARM(+1),                                   
//             DISP=SHR                                                         
//*                                                                             
//EXTRFILE DD  DSN=P12.PWGM0$02.EXTRFILE.T,                                     
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(5,5),RLSE)                                           
//*                                                                             
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                             
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PWGM0201),DISP=SHR                          
//*                                                                             
//*====================================================================*        
//* STEP0002 - SORT PROGRAM - SORTS BY CAAGT - AGENT NUMBER                     
//*====================================================================*        
//STEP0002 EXEC PGM=SORT,REGION=2048K,COND=(0,NE)                               
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//*                                                                             
//SORTIN   DD  DSN=P12.PWGM0$02.EXTRFILE.T,                                     
//             DISP=SHR                                                         
//*                                                                             
//SORTOUT  DD  DSN=P12.PWGM0$02.EXTRSRTD(+1),                                   
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(5,5),RLSE)                                           
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//*                                                                             
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGM0202),DISP=SHR                          
//*                                                                             
//*   SORT FIELDS=(1,4,PD,A) - AGENT NUMBER (CAAGT)                             
//*                                                                             
//*====================================================================*        
//* PNOWGW34 - CREATES AGENTS REPORT FOR AGENTS WITH MORE THAN 25K IN           
//*            CACMAMT (COMMISSIONS) ACCUMULATED; USES SYSTEM DATE              
//*            TO DISPLAY ON THE TOP OF THE REPORT THE MONTH BEING              
//*            PROCESSED WHICH IS THE ONE PRIOR TO THE ONE STATED BY            
//*            THE SYSTEM DATE.                                                 
//*====================================================================*        
//STEP0003 EXEC PGM=PNOWGW34,REGION=4096K,PARM='&CYCLEDT'                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//EXTRFILE DD  DSN=P12.PWGM0$02.EXTRSRTD(+1),                                   
//             DISP=SHR                                                         
//*                                                                             
//PRINTFL  DD  DSN=P12.PWGM0$02.AGENTRPT(+1),                                   
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(5,5),RLSE)                                           
//*                                                                             
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//*                                                                             
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,STEP0003),EVEN),PARM='U999'                
//*                                                                             
//*====================================================================*        
//*                       INFOPAC STEPS                                *        
//*                                                                    *        
//*                    1) INFOPAC STEP  2) RCGEN STEP                  *        
//*                                                                    *        
//*====================================================================*        
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGMIP02',              
//         PFIX1='VDEB2.PWGM0$02',RUN='PWGMCD02',SYSOUT='*',                    
//         PFIX2='P12.PWGM0$02'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGM0$02),FREE=CLOSE                           
//*                                                                             
//*--------------------------------------------------------------------*        
//* RIS1L848 - MONTHLY REPORT AGENTS WITH ANNUALIZED POLICIES > 25K             
//*--------------------------------------------------------------------*        
//INFOPAC.RIS1L848 DD  DSN=P12.PWGM0$02.AGENTRPT(+1),DISP=SHR                   
//*                                                                             
//*====================================================================*        
//* RCGEN2 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN2  EXEC PGM=RCGEN,COND=((0,EQ,IPAC01.INFOPAC),EVEN),PARM='U900'          
//*                                                                             
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGM0$02.AGENTRPT(+1),                               P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP  EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
