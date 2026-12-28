//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWMM0500  ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWMM0$05                                          *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS - M DEFERRED                             *        
//*                                                                    *        
//*  WHEN RUN:  MONTHLY / ON REQUEST                                   *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION: DEFERRED ELECTIONS REPORT                               *        
//*                                                                    *        
//*---------------------------------------------------------------------        
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------------          
//*  11/10/03  03-3248   J. COLON       NEW DEFERRED ELECTIONS REPORT   03JC3248
//*                                                                    *        
//*====================================================================*        
//********************************************************************  P#454138
//*11/02/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#144719
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//PWMM0500 PROC DB2NODE='DB21.',                                                
//         STEPLIB1='SYS2.SHAR.LINKLIB',                                        
//         STEPLIB2='SYS2.COMM.LINKLIB',                                        
//         NODE1='P12.',                                                        
//         DATEFILE='P11.PWGW0$02.DATEPARM(0)',                                 
//*        CTCCARD1='SYS2.COMM.CTCLIB(PWMM0501)',                               
//         CTCCARD1='P10.PWMY0$02.PWMM0501',                                    
//         AGYFILE='VISS2.ISSGROUK'                                             
//*====================================================================*        
//* STEP01 - PWMDDE01 - CREATES DEFERRED ELECTIONS REPORT                       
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
//PRINTFL  DD  DSN=&NODE1.PWMM0$05.DERRPT(+1),       * REPORT FILE              
//             DISP=(NEW,CATLG,DELETE),                                         
//             SPACE=(TRK,(5,5),RLSE)                                           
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
//*====================================================================*        
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*====================================================================*        
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWMMIP05',              
//         PFIX1='VDEB2.PWMM0$05',RUN='PWMMCD05',SYSOUT='*',                    
//         PFIX2='P12.PWMM0$05'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWMM0$05),FREE=CLOSE                           
//*                                                                             
//*--------------------------------------------------------------------*        
//* RIS1L770 - MDEFERRED ELECTIONS REPORT                                       
//*--------------------------------------------------------------------*        
//INFOPAC.RIS1L770 DD  DSN=&NODE1.PWMM0$05.DERRPT(+1),DISP=SHR                  
//*                                                                             
//*====================================================================*        
//* RCGEN2 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN2  EXEC PGM=RCGEN,COND=((0,EQ,IPAC01.INFOPAC),EVEN),PARM='U900'          
//************************************************                              
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=&NODE1.PWMM0$05.DERRPT(+1),                              P#454138
//       INFRM=FRM1                                                     P#454138
//RCGENI1  EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U900'        P#454138
