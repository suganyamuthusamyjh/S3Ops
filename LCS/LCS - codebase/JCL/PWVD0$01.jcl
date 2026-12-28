//PWVD0$01 JOB (D13171,0,AFS),'ïCOMMISSION.SUB.SYS',MSGLEVEL=(1,1),             
//*                                                                             
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@VCOMD0                                                     
/*JOBPARM R=C03C                                                                
//*                                                                             
//*        EXEC OPRERUN                                                         
//*                                                                             
//**********************************************************************        
//*                                                                    *        
//*  PRODUCTION JOB: PWVD0$01                                          *        
//*                                                                    *        
//*  APPLICATION:    LIFE COMMISSIONS                                  *        
//*                                                                    *        
//*  WHEN RUN:       DAILY                                             *        
//*                                                                    *        
//*  AUTHOR :        SOMASHIS CHATTERJEE                               *        
//*                                                                    *        
//*  APPLICATION: VALIDATION FOR: ESTATE PROTECTION (EPCM) - DATALIFE  *        
//*                               MGROUP COLI       (CLCM) - DATALIFE  *        
//*                               VEP               (VSCM) - DATALIFE  *        
//*                               UEP               (ULCM) - DATALIFE  *        
//*                               MVL2              (CONV) - POLICYLINK*        
//*                               PERF-UL           (CONV) - POLICYLINK*        
//*                                                                    *        
//*  FUNCTION:  1) VALIDATES & CONFIRMS FILES RECEIVED FROM DATALIFE   *        
//*                AND POLICYLINK ARE NOT PROCESSED IN CASE THERE ARE  *        
//*                DUPLICATE POLICIES, FOR TWO CONSECUTIVE DAYS.       *        
//*                THIS SELDOM OCCURS DUE TO ISSUE IN WMA END.         *        
//*                                                                    *        
//*             2) OTHER DATA VALIDATION AND AUDIT FOR THE ABOVE FEEDS *        
//*                ARE DONE HERE.                                      *        
//*                EARLIER, PWMD0$01 AND VCOMDR$1 USED TO TAKE CARE    *        
//*                OF THIS PROCESS. CURRENTLY THOSE STEPS ARE MOVED    *        
//*                FROM THOSE JOBS.                                    *        
//*                                                                    *        
//**********************************************************************        
//*                      MAINTENANCE LOG                               *        
//**********************************************************************        
//*---------------------------------------------------------------------        
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*                                                                             
//* 15JAN,2018 PM400627  SOMASHIS  -     INITIAL DEVELOPMENT.                   
//*                      (CHATSOM) -                                            
//*                      COGNIZANT                                              
//*                                                                             
//* 19MAR,2018 PM433727  CHANDAN   -     AUTOMATION TO REMOVE MANUAL            
//*                      (MAITICH) -     INTERVENTION FOR WMA FEED              
//*                      COGNIZANT       DELAY                          
//* 22JUN,2023 C0-1124   DASSUMD   -     REMOVE EMAIL CARDS PWVD0171            
//*                      (DASSUMD) -     PWVD0172 PWVD0173 PWVD0174             
//*                      COGNIZANT       PWVD0175                               
//*  08/11/23   RAINCODE INFOSYS        AS PART OF RAINCODE MIGRATION,  RAINCODE
//*                                     REPLACED SCUP WITH SORT AS SCUP RAINCODE
//*                                     IS NOT SUPPORTED IN RAINCODE    RAINCODE
//*---------------------------------------------------------------------        
//*                                                                             
//**********************************************************************        
//* DELETE THE STATIC FILES CREATED IN THIS JOB DURING PREVIOUS RUN.            
//**********************************************************************        
//SCRATCH1 EXEC PGM=IDCAMS                                                      
//SYSPRINT DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0001),DISP=SHR                           
//*                                                                             
//**********************************************************************        
//* DUPLICATE CHECKING STEP FOR DATALIFE MGROUP-COLI RECORDS                    
//**********************************************************************        
//CHKCLCM  EXEC PROC=PWVD0100,                                                  
//             CARD1=PWVD0110,                                                  
//             CARD2=PWVD0130,                                                  
//             CARD3=PWVD0161,                                                  
//*             CARD4=PWVD0171,                                        RAINCODE                                                  
//             CARD5=PWVD0142,                                                  
//             INPUT1=P11.UCOLI$D1.CLCM,                                        
//             INPUT2=P11.PWMD0$01.PDBCO(0),                                    
//             OUTPUT1=P11.PWVD0$01.CLCM                                        
//*                                                                             
//********************************************************************* PM433727
//* CHECK WHETHER CURRENT DAY'S FEED FILE IS AVAILABLE FOR PROCESSING   PM433727
//* FILE - P11.UCOLI$D1.CLCM.G0002V00                                   PM433727
//* BASED ON THE CHECK, THE FOLLOWING WILL BE THE RETURN CODE:          PM433727
//*                                                                     PM433727
//*       RETURN CODE 0 -> CURRENT DAY FILE IS AVAILABLE                PM433727
//*       RETURN CODE 4 -> CURRENT DAY FILE IS NOT AVAILABLE            PM433727
//*                                                                     PM433727
//* IF RETURN CODE = 0, AUDIT & VALIDITY PROGRAM WILL RUN AS USUAL      PM433727
//* IF RETURN CODE = 4. ONLY VALIDITY STEP WILL RUN WITH EMPTY          PM433727
//*                     G0001V00 OF THE FILE.                           PM433727
//********************************************************************* PM433727
//CHECK01  EXEC PGM=IDCAMS                                              PM433727
//SYSPRINT DD SYSOUT=*                                                  PM433727
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0180),DISP=SHR                   PM433727
//*                                                                     PM433727
//  IF (CHECK01.RC=0) THEN                                              PM433727
//*********************************************************************         
//* RUN AUDIT STEP FOR DATALIFE MGROUP-COLI RECORDS                             
//*********************************************************************         
//AUDCLCM  EXEC PGM=PNOWCLCM,REGION=4096K,COND=(4,LT)                           
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//MCCMIN   DD  DSN=P11.UCOLI$D1.CLCM,DISP=SHR                                   
//OLDDATE  DD  DSN=P11.PWVD0$01.CLCM.DATEFILE(0),DISP=SHR                       
//NEWDATE  DD  DSN=P11.PWVD0$01.CLCM.DATEFILE(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(5,1),RLSE)                                           
//OUTPUT   DD  DSN=P11.PWVD0$01.CLCM.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,1),RLSE)                                          
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*********************************************************************         
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDCLCM IS NOT EQUAL          
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH              
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF DATALIFE INPUT                
//*********************************************************************         
//RCGENC3 EXEC PGM=RCGEN,COND=(0,EQ,AUDCLCM),PARM='U999'                        
//*                                                                             
//*********************************************************************         
//*       MGROUP COLI VALIDITY AND CONSISTENCY (DATALIFE)                       
//*********************************************************************         
//VALIDT1 EXEC PGM=PNOTDS3V,REGION=4096K,COND=(0,NE,AUDCLCM)                    
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,                                           
//             DISP=SHR                                                         
//          DD DSN=SYS2.COMM.LINKLIB,                                           
//             DISP=SHR                                                         
//*                                                                             
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//*OLINPUT  DD DSN=P11.UCOLI$D1.CLCM,                  **BASE**                 
//COLINPUT  DD DSN=P11.PWVD0$01.CLCM.T,                                         
//             DISP=SHR                                                         
//*                                                                             
//VALIDREC  DD DSN=P10.PWVD0$01.PDVCO.T,               *VALID MCOLI*            
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=381,DSORG=PS)                                
//*                                                                             
//OUTERROR  DD DSN=P10.PWVD0$01.PDRCO.T,               *ERRORS MCOLI*           
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=151,DSORG=PS)                                
//*                                                                             
//  ELSE                                                                PM433727
//*********************************************************************         
//*       MGROUP COLI VALIDITY AND CONSISTENCY (DATALIFE)                       
//*********************************************************************         
//VALIDT1 EXEC PGM=PNOTDS3V,REGION=4096K                                        
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,                                           
//             DISP=SHR                                                         
//          DD DSN=SYS2.COMM.LINKLIB,                                           
//             DISP=SHR                                                         
//*                                                                             
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//COLINPUT  DD DSN=P11.UCOLI$D1.CLCM.G0001V00,                                  
//             DISP=SHR                                                         
//*                                                                             
//VALIDREC  DD DSN=P10.PWVD0$01.PDVCO.T,               *VALID MCOLI*            
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=381,DSORG=PS)                                
//*                                                                             
//OUTERROR  DD DSN=P10.PWVD0$01.PDRCO.T,               *ERRORS MCOLI*           
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=151,DSORG=PS)                                
//*                                                                             
//  ENDIF                                                               PM433727
//**********************************************************************        
//* DUPLICATE CHECKING STEP FOR DATALIFE EP RECORDS                             
//**********************************************************************        
//CHKEPCM  EXEC PROC=PWVD0100,                                                  
//             CARD1=PWVD0110,                                                  
//             CARD2=PWVD0131,                                                  
//             CARD3=PWVD0162,                                                  
//*             CARD4=PWVD0172,                                        RAINCODE                                                  
//             CARD5=PWVD0143,                                                  
//             INPUT1=P11.UESTP$D1.EPCM,                                        
//             INPUT2=P11.PWMD0$01.PDBC(0),                                     
//             OUTPUT1=P11.PWVD0$01.EPCM                                        
//*                                                                             
//********************************************************************* PM433727
//* CHECK WHETHER CURRENT DAY'S FEED FILE IS AVAILABLE FOR PROCESSING   PM433727
//* FILE - P11.UESTP$D1.EPCM.G0002V00                                   PM433727
//* BASED ON THE CHECK, THE FOLLOWING WILL BE THE RETURN CODE:          PM433727
//*                                                                     PM433727
//*       RETURN CODE 0 -> CURRENT DAY FILE IS AVAILABLE                PM433727
//*       RETURN CODE 4 -> CURRENT DAY FILE IS NOT AVAILABLE            PM433727
//*                                                                     PM433727
//* IF RETURN CODE = 0, AUDIT & VALIDITY PROGRAM WILL RUN AS USUAL      PM433727
//* IF RETURN CODE = 4. ONLY VALIDITY STEP WILL RUN WITH EMPTY          PM433727
//*                     G0001V00 OF THE FILE.                           PM433727
//********************************************************************* PM433727
//CHECK02  EXEC PGM=IDCAMS                                              PM433727
//SYSPRINT DD SYSOUT=*                                                  PM433727
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0181),DISP=SHR                   PM433727
//*                                                                     PM433727
//  IF (CHECK02.RC=0) THEN                                              PM433727
//*********************************************************************         
//* RUN AUDIT STEP FOR DATALIFE EP RECORDS                                      
//*********************************************************************         
//AUDEPCM  EXEC PGM=PNOWEPCM,REGION=4096K,COND=(4,LT)                           
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//MCCMIN   DD  DSN=P11.UESTP$D1.EPCM,DISP=SHR                                   
//OLDDATE  DD  DSN=P11.PWVD0$01.EPCM.DATEFILE(0),DISP=SHR                       
//NEWDATE  DD  DSN=P11.PWVD0$01.EPCM.DATEFILE(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(5,1),RLSE)                                           
//OUTPUT   DD  DSN=P11.PWVD0$01.EPCM.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,1),RLSE)                                          
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*********************************************************************         
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDEPCM IS NOT EQUAL          
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH              
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF DATALIFE INPUT                
//*********************************************************************         
//RCGENC4 EXEC PGM=RCGEN,COND=(0,EQ,AUDEPCM),PARM='U999'                        
//*                                                                             
//*********************************************************************         
//*        EP VALIDITY AND CONSISTENCY (DATALIFE)                               
//*********************************************************************         
//VALIDT2 EXEC  PGM=PNOTDS1V,REGION=4096K,COND=(0,NE,AUDEPCM)                   
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,                                           
//             DISP=SHR                                                         
//          DD DSN=SYS2.COMM.LINKLIB,                                           
//             DISP=SHR                                                         
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//*LIFEFYV  DD DSN=P11.UESTP$D1.EPCM,            **BASE**                       
//DLIFEFYV  DD DSN=P11.PWVD0$01.EPCM.T,                                         
//             DISP=SHR                                                         
//*                                                                             
//DLIFEFYL  DD DSN=P10.PWVD0$01.PDVC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=601,DSORG=PS)                                
//*                                                                             
//DLIFEFYE  DD DSN=P11.PWVD0$01.PDNC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,LRECL=601,DSORG=PS)                       
//*                                                                             
//DLIFEFYR  DD DSN=P10.PWVD0$01.PDRC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=132,DSORG=PS)                                
//*                                                                             
//  ELSE                                                                PM433727
//*********************************************************************         
//*        EP VALIDITY AND CONSISTENCY (DATALIFE)                               
//*********************************************************************         
//VALIDT2 EXEC  PGM=PNOTDS1V,REGION=4096K                                       
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,                                           
//             DISP=SHR                                                         
//          DD DSN=SYS2.COMM.LINKLIB,                                           
//             DISP=SHR                                                         
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//DLIFEFYV  DD DSN=P11.UESTP$D1.EPCM.G0001V00,                                  
//             DISP=SHR                                                         
//*                                                                             
//DLIFEFYL  DD DSN=P10.PWVD0$01.PDVC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=601,DSORG=PS)                                
//*                                                                             
//DLIFEFYE  DD DSN=P11.PWVD0$01.PDNC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,LRECL=601,DSORG=PS)                       
//*                                                                             
//DLIFEFYR  DD DSN=P10.PWVD0$01.PDRC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(RECFM=FB,LRECL=132,DSORG=PS)                                
//*                                                                             
//  ENDIF                                                               PM433727
//**********************************************************************        
//* DUPLICATE CHECKING STEP FOR DATALIFE UEP RECORDS                            
//**********************************************************************        
//CHKULCM  EXEC PROC=PWVD0100,                                                  
//             CARD1=PWVD0110,                                                  
//             CARD2=PWVD0132,                                                  
//             CARD3=PWVD0163,                                                  
//*             CARD4=PWVD0173,                                         RAINCODE                                                  
//             CARD5=PWVD0144,                                                  
//             INPUT1=P11.UULEP$D1.ULCM,                                        
//             INPUT2=VL1.VCOMDR$1.UEPBKUP(0),                                  
//             OUTPUT1=P11.PWVD0$01.ULCM                                        
//*                                                                             
//********************************************************************* PM433727
//* CHECK WHETHER CURRENT DAY'S FEED FILE IS AVAILABLE FOR PROCESSING   PM433727
//* FILE - P11.UULEP$D1.ULCM.G0002V00                                   PM433727
//* BASED ON THE CHECK, THE FOLLOWING WILL BE THE RETURN CODE:          PM433727
//*                                                                     PM433727
//*       RETURN CODE 0 -> CURRENT DAY FILE IS AVAILABLE                PM433727
//*       RETURN CODE 4 -> CURRENT DAY FILE IS NOT AVAILABLE            PM433727
//*                                                                     PM433727
//* IF RETURN CODE = 0, AUDIT & VALIDITY PROGRAM WILL RUN AS USUAL      PM433727
//* IF RETURN CODE = 4. ONLY VALIDITY STEP WILL RUN WITH EMPTY          PM433727
//*                     G0001V00 OF THE FILE.                           PM433727
//********************************************************************* PM433727
//CHECK03  EXEC PGM=IDCAMS                                              PM433727
//SYSPRINT DD SYSOUT=*                                                  PM433727
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0182),DISP=SHR                   PM433727
//*                                                                     PM433727
//  IF (CHECK03.RC=0) THEN                                              PM433727
//*********************************************************************         
//* RUN AUDIT STEP FOR DATALIFE UEP RECORDS                                     
//*********************************************************************         
//AUDULCM  EXEC PGM=PNOWDLCM,REGION=4096K,COND=(4,LT)                           
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//MCCMIN   DD  DSN=P11.UULEP$D1.ULCM,DISP=SHR                                   
//OLDDATE  DD  DSN=VL2.PWVD0$01.ULCM.DATEFILE(0),DISP=SHR                       
//NEWDATE  DD  DSN=VL2.PWVD0$01.ULCM.DATEFILE(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(5,1),RLSE)                                           
//OUTPUT   DD  DSN=VL2.PWVD0$01.ULCM.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,1),RLSE)                                          
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*********************************************************************         
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDULCM IS NOT EQUAL          
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH              
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF DATALIFE INPUT                
//*********************************************************************         
//RCGENC5 EXEC PGM=RCGEN,COND=(0,EQ,AUDULCM),PARM='U999'                        
//*                                                                             
//*********************************************************************         
//*  VALIDATE DATALIFE UEP FILE FOR COMMISSION SYSTEM                           
//*  VL1.PWVD0$01.UEPVALID.T - VALID RECORDS                                    
//*  VL1.PWVD0$01.UEPINVAL.T - ERROR REPORT                                     
//*********************************************************************         
//VALIDT3 EXEC PGM=PNOWUDLV,REGION=4096K,COND=(0,NE,AUDULCM)                    
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//*EPIN     DD DSN=P11.UULEP$D1.ULCM,                                           
//UEPIN     DD DSN=VL2.PWVD0$01.ULCM.T,                                         
//             DISP=SHR                                                         
//*                                                                             
//UEPVLD    DD DSN=VL1.PWVD0$01.UEPVALID.T,                                     
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,30),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                                 
//*                                                                             
//UEPERR    DD DSN=VL1.PWVD0$01.UEPINVAL(+1),                                   
//             UNIT=SYSDA,                                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,LRECL=152,DSORG=PS)                       
//*                                                                             
//  ELSE                                                                PM433727
//*********************************************************************         
//VALIDT3 EXEC PGM=PNOWUDLV,REGION=4096K                                        
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//UEPIN     DD DSN=P11.UULEP$D1.ULCM.G0001V00,                                  
//             DISP=SHR                                                         
//*                                                                             
//UEPVLD    DD DSN=VL1.PWVD0$01.UEPVALID.T,                                     
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,30),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                                 
//*                                                                             
//UEPERR    DD DSN=VL1.PWVD0$01.UEPINVAL(+1),                                   
//             UNIT=SYSDA,                                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,LRECL=152,DSORG=PS)                       
//*                                                                             
//  ENDIF                                                               PM433727
//**********************************************************************        
//* DUPLICATE CHECKING STEP FOR DATALIFE VEP RECORDS                            
//**********************************************************************        
//CHKVSCM  EXEC PROC=PWVD0100,                                                  
//             CARD1=PWVD0110,                                                  
//             CARD2=PWVD0132,                                                  
//             CARD3=PWVD0164,                                                  
//*             CARD4=PWVD0174,                                        RAINCODE                                                 
//             CARD5=PWVD0145,                                                  
//             INPUT1=P11.UVSUR$D1.VSCM,                                        
//             INPUT2=VL1.VCOMDR$1.VDBC(0),                                     
//             OUTPUT1=P11.PWVD0$01.VSCM                                        
//*                                                                             
//********************************************************************* PM433727
//* CHECK WHETHER CURRENT DAY'S FEED FILE IS AVAILABLE FOR PROCESSING   PM433727
//* FILE - P11.UVSUR$D1.VSCM.G0002V00                                   PM433727
//* BASED ON THE CHECK, THE FOLLOWING WILL BE THE RETURN CODE:          PM433727
//*                                                                     PM433727
//*       RETURN CODE 0 -> CURRENT DAY FILE IS AVAILABLE                PM433727
//*       RETURN CODE 4 -> CURRENT DAY FILE IS NOT AVAILABLE            PM433727
//*                                                                     PM433727
//* IF RETURN CODE = 0, AUDIT & VALIDITY PROGRAM WILL RUN AS USUAL      PM433727
//* IF RETURN CODE = 4. ONLY VALIDITY STEP WILL RUN WITH EMPTY          PM433727
//*                     G0001V00 OF THE FILE.                           PM433727
//********************************************************************* PM433727
//CHECK04  EXEC PGM=IDCAMS                                              PM433727
//SYSPRINT DD SYSOUT=*                                                  PM433727
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0183),DISP=SHR                   PM433727
//*                                                                     PM433727
//  IF (CHECK04.RC=0) THEN                                              PM433727
//*********************************************************************         
//* RUN AUDIT STEP FOR DATALIFE VEP RECORDS                            *        
//*********************************************************************         
//AUDVSCM  EXEC PGM=PNOWDLCM,REGION=4096K,COND=(4,LT)                           
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//MCCMIN   DD  DSN=P11.UVSUR$D1.VSCM,DISP=SHR                                   
//OLDDATE  DD  DSN=VL2.PWVD0$01.VSCM.DATEFILE(0),DISP=SHR                       
//NEWDATE  DD  DSN=VL2.PWVD0$01.VSCM.DATEFILE(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(5,1),RLSE)                                           
//OUTPUT   DD  DSN=VL2.PWVD0$01.VSCM.T,                                         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,1),RLSE)                                          
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*********************************************************************         
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDVSCM IS NOT EQUAL          
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH              
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF DATALIFE INPUT                
//*********************************************************************         
//RCGENC6 EXEC PGM=RCGEN,COND=(0,EQ,AUDVSCM),PARM='U999'                        
//*                                                                             
//*********************************************************************         
//*  VEP VALIDITY AND CONSISTENCY (DATALIFE)                                    
//*********************************************************************         
//*  VALIDATE DATALIFE VEP FILE FOR COMMISSIONS SYSTEM                          
//*  VL0.PWVD0$01.VDVC.T - VALID RECORDS                                        
//*  VL0.PWVD0$01.VDRC.T - ERROR REPORT                                         
//*********************************************************************         
//VALIDT4 EXEC PGM=PNOWVDLV,REGION=4096K,COND=(0,NE,AUDVSCM)                    
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//*DLFEFYV  DD DSN=P11.UVSUR$D1.VSCM,                                           
//VDLFEFYV  DD DSN=VL2.PWVD0$01.VSCM.T,                                         
//             DISP=SHR                                                         
//*                                                                             
//VDLFEFYL  DD DSN=VL0.PWVD0$01.VDVC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,20),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                                 
//*                                                                             
//VDLFEFYR  DD DSN=VL0.PWVD0$01.VDRC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,LRECL=152,DSORG=PS)                       
//*                                                                             
//  ELSE                                                                PM433727
//*********************************************************************         
//VALIDT4 EXEC PGM=PNOWVDLV,REGION=4096K                                        
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//VDLFEFYV  DD DSN=P11.UVSUR$D1.VSCM.G0001V00,                                  
//             DISP=SHR                                                         
//*                                                                             
//VDLFEFYL  DD DSN=VL0.PWVD0$01.VDVC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,20),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,DSORG=PS)                                 
//*                                                                             
//VDLFEFYR  DD DSN=VL0.PWVD0$01.VDRC.T,                                         
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(60,10),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FB,LRECL=152,DSORG=PS)                       
//*                                                                             
//  ENDIF                                                               PM433727
//**********************************************************************        
//* DUPLICATE CHECKING STEP FOR DATALIFE VEP RECORDS                            
//**********************************************************************        
//CHKCONV  EXEC PROC=PWVD0100,                                                  
//             CARD1=PWVD0111,                                                  
//             CARD2=PWVD0133,                                                  
//             CARD3=PWVD0165,                                                  
//*             CARD4=PWVD0175,                                         RAINCODE                                                 
//             CARD5=PWVD0146,                                                  
//             INPUT1=RE1.PLNKD$00.COMM.CONV,                                   
//             INPUT2=VL1.VCOMDR$1.MVL2BKUP(0),                                 
//             OUTPUT1=P11.PWVD0$01.CONV                                        
//*                                                                             
//********************************************************************* PM433727
//* CHECK WHETHER CURRENT DAY'S FEED FILE IS AVAILABLE FOR PROCESSING   PM433727
//* FILE - RE1.PLNKD$00.COMM.CONV.G0002V00                              PM433727
//* BASED ON THE CHECK, THE FOLLOWING WILL BE THE RETURN CODE:          PM433727
//*                                                                     PM433727
//*       RETURN CODE 0 -> CURRENT DAY FILE IS AVAILABLE                PM433727
//*       RETURN CODE 4 -> CURRENT DAY FILE IS NOT AVAILABLE            PM433727
//*                                                                     PM433727
//* IF RETURN CODE = 0, AUDIT & VALIDITY PROGRAM WILL RUN AS USUAL      PM433727
//* IF RETURN CODE = 4. ONLY VALIDITY STEP WILL RUN WITH EMPTY          PM433727
//*                     G0001V00 OF THE FILE.                           PM433727
//********************************************************************* PM433727
//CHECK05  EXEC PGM=IDCAMS                                              PM433727
//SYSPRINT DD SYSOUT=*                                                  PM433727
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0184),DISP=SHR                   PM433727
//*                                                                     PM433727
//  IF (CHECK05.RC=0) THEN                                              PM433727
//**********************************************************************        
//*                      ATTENTION !!!!!                                        
//*                   ---------------------                                     
//*  IF PWVD0$01 IS HELD JUST BECAUSE OF THIS FEED (JOB PLNKD$00),              
//*  PLEASE GO WITHOUT THIS FEED  - THANKS.                                     
//*********************************************************************         
//* THE FOLLOWING STEP IS FOR AUDIT PURPOSES TO BALANCE               *         
//* THE RECORD COUNT AND AMOUNT TOTAL FOR POLICYLINK INTERFACE FILE.  *         
//*********************************************************************         
//BALANCE EXEC PGM=PNOWPLBL,REGION=4096K,COND=(4,LT)                            
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSUDUMP  DD SYSOUT=*                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//PLNKIN    DD DSN=RE1.PLNKD$00.COMM.CONV,DISP=SHR                              
//*                                                                             
//CYCLDT    DD DSN=VL2.PWVD0$01.DATE(0),DISP=SHR                                
//*                                                                             
//OTCYCL    DD  DSN=VL2.PWVD0$01.DATE(+1),                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(25,10),RLSE)                                         
//*                                                                             
//*********************************************************************         
//* BYPASS TRANSACTION 501 AND 502 FROM THE ORIGINAL FEED BEFORE      *         
//* PASSING IT TO THE VALIDITY PROGRAM. SINCE WE MIGHT NEED TO REFER  *         
//* THESE 501 AND 502 RECORDS IN FUTURE THE BACKUP IS TAKEN FROM THE  *         
//* ORIGINAL FEED WHICH WILL INCLUDE THESE TRANSACTIONS.              *         
//*********************************************************************         
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE          
//*SCUPDA1  EXEC PGM=SCUP,REGION=256K,COND=(0,NE,BALANCE)               RAINCODE          
//*SYSUT1   DD  DSN=RE1.PLNKD$00.COMM.CONV,DISP=SHR                     RAINCODE          
//*SYSUT2   DD  DSN=VL0.PWVD0$01.PLNKCOMM.WOTRAIL.T,                    RAINCODE          
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE          
//*             SPACE=(CYL,(40,5),RLSE),                                RAINCODE          
//*             UNIT=SYSDA                                              RAINCODE          
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRSC),DISP=SHR                 RAINCODE          
//**                                                                    RAINCODE          
//*  ELSE                                                               PM433727
//*-------------------------------------------------------------------- RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*-------------------------------------------------------------------- RAINCODE
//SCUPDA1  EXEC PGM=SORT,REGION=256K,COND=(0,NE,BALANCE)                RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE         
//SORTIN   DD  DSN=RE1.PLNKD$00.COMM.CONV,DISP=SHR                      RAINCODE         
//SORTOUT  DD  DSN=VL0.PWVD0$01.PLNKCOMM.WOTRAIL.T,                     RAINCODE         
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE         
//             SPACE=(CYL,(40,5),RLSE),                                 RAINCODE         
//             UNIT=SYSDA                                               RAINCODE         
//*       Control Card changes made as part of Raincode Project         RAINCODE
//*       PURGE VALUE=(E,:501C:,7,2,E,'93',99,2,NE,'PRFD01',500,6),     RAINCODE
//*                   (E,:502C:,7,2,E,'93',99,2,NE,'PRFD01',500,6)      RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRSC),DISP=SHR                  RAINCODE         
//*                                                                     RAINCODE
//  ELSE                                                                PM433727
//*********************************************************************         
//*SCUPDA1  EXEC PGM=SCUP,REGION=256K                                   RAINCODE          
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE          
//*SYSUT1   DD  DSN=RE1.PLNKD$00.COMM.CONV.G0001V00,DISP=SHR            RAINCODE          
//*SYSUT2   DD  DSN=VL0.PWVD0$01.PLNKCOMM.WOTRAIL.T,                    RAINCODE          
//*             DISP=(NEW,CATLG,DELETE),                                RAINCODE          
//*             SPACE=(CYL,(40,5),RLSE),                                RAINCODE          
//*             UNIT=SYSDA                                               RAINCODE          
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRSC),DISP=SHR                 RAINCODE          
//**                                                                    RAINCODE          
//*  ENDIF                                                              PM433727
//*-------------------------------------------------------------------- RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//*-------------------------------------------------------------------- RAINCODE
//SCUPDA1  EXEC PGM=SORT,REGION=256K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=RE1.PLNKD$00.COMM.CONV.G0001V00,DISP=SHR             RAINCODE
//SORTOUT  DD  DSN=VL0.PWVD0$01.PLNKCOMM.WOTRAIL.T,                     RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             SPACE=(CYL,(40,5),RLSE),                                 RAINCODE
//             UNIT=SYSDA                                                RAINCODE
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRSC),DISP=SHR                  RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*                                                                     RAINCODE
//  ENDIF                                                               PM433727
//* ADDED NEW SORT STEP TO SEPARATE LOB 4 AND 5                                 
//* JOHN FILLION 03/01/2002                                                     
//*                                                                             
//SORT1    EXEC PGM=SORT,REGION=2548K,COND=(0,NE,SCUPDA1)                       
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=VL0.PWVD0$01.PLNKCOMM.WOTRAIL.T,DISP=SHR                     
//SORTOF1  DD  DSN=VL1.PWVD0$01.PLNKCOMM.LOB4.T,                                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(1,5),RLSE)                                           
//SORTOF2  DD  DSN=VL1.PWVD0$01.PLNKCOMM.LOB5.T,                                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(1,5),RLSE)                                           
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRSD),DISP=SHR                          
//*                                                                             
//*********************************************************************         
//*  MVL2 VALIDITY AND CONSISTENCY (POLICY LINK)                                
//*********************************************************************         
//*  VALIDATE POLICY LINK MVL2 FILE FOR COMMISSIONS SYSTEM                      
//*  VL1.PWVD0$01.MVL2.VALID.T - VALID RECORDS                                  
//*  VL1.PWVD0$01.MVL2.INVALID - ERROR REPORT                                   
//*********************************************************************         
//VALIDL1 EXEC PGM=PNOWM2LV,REGION=4096K,COND=(0,NE,SORT1)                      
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//*EV2IN    DD DSN=VL0.VCOMDR$1.PLNKCOMM.WOTRAIL.T,                             
//MEV2IN    DD DSN=VL1.PWVD0$01.PLNKCOMM.LOB4.T,                                
//             DISP=SHR                                                         
//*                                                                             
//MEV2VALD  DD DSN=VL1.PWVD0$01.MVL2.VALID.T,                                   
//             UNIT=SYSDA,                                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(160,50),RLSE),                                       
//             DCB=(MODELDCB,RECFM=FB,LRECL=589,DSORG=PS)                       
//*                                                                             
//MEV2ERR   DD DSN=VL1.PWVD0$01.MVL2.INVALID(+1),                               
//             UNIT=SYSDA,                                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(160,50),RLSE),                                       
//             DCB=(MODELDCB,RECFM=FB,LRECL=151,DSORG=PS)                       
//*                                                                             
//MEV2ERCD  DD DSN=VL2.PWVD0$01.MVL2.INVALID.CD(+1),                            
//             UNIT=SYSDA,                                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(160,50),RLSE),                                       
//             DCB=(MODELDCB,RECFM=FB,LRECL=111,DSORG=PS)                       
//*                                                                             
//*********************************************************************         
//*  ULI  VALIDITY AND CONSISTENCY (POLICY LINK)                                
//*********************************************************************         
//*  VALIDATE POLICY LINK PERF-UL FILE FOR COMMISSIONS SYSTEM                   
//*  VL1.PWVD0$01.UPF.VALID.T - VALID RECORDS                                   
//*  VL1.PWVD0$01.UPF.INVALID - ERROR REPORT                                    
//*********************************************************************         
//VALIDL2  EXEC PGM=PNOWUPFV,REGION=4096K,COND=(0,NE,SORT1)                     
//STEPLIB   DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//          DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//*                                                                             
//PFULIN    DD DSN=VL1.PWVD0$01.PLNKCOMM.LOB5.T,                                
//             DISP=SHR                                                         
//*                                                                             
//PFULVALD   DD DSN=VL1.PWVD0$01.UPF.VALID.T,                                   
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(160,50),RLSE),                                       
//             DCB=(MODELDCB,RECFM=FB,LRECL=589,DSORG=PS)                       
//*                                                                             
//PFULERR   DD DSN=VL1.PWVD0$01.UPF.INVALID(+1),                                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(160,50),RLSE),                                       
//             DCB=(MODELDCB,RECFM=FB,LRECL=151,DSORG=PS)                       
//*                                                                             
