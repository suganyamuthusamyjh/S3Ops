//PWVD0100 PROC                                                                 
//*                                                                             
//**********************************************************************        
//*                                                                    *        
//*  PROC:           PWVD0100                                          *        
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
//* 19JUN,2023 C0-1124   JANHAVI   -     REMOVE EMAIL CARD PWVD0175             
//*                      (KULKAJA) -                                            
//*                      COGNIZANT                                              
//*---------------------------------------------------------------------        
//**********************************************************************        
//*     THIS STEP REMOVES THE TRAILER RECORD FROM THE INPUT1 FILE      *        
//**********************************************************************        
//*                                                                             
//PWVD110  EXEC PGM=SORT                                                        
//SYSPRINT DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//SORTIN   DD DISP=SHR,DSN=&INPUT1                                              
//SORTOUT  DD DISP=(NEW,CATLG,DELETE),                                          
//            DSN=&OUTPUT1..SORTED,                                             
//            SPACE=(TRK,(160,50),RLSE)                                         
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(&CARD1),DISP=SHR                             
//*                                                                             
//**********************************************************************        
//*      THIS STEP CHECKS IF THE SORTED FILE CREATED IN PREVIOUS       *        
//*   STEP IS EMPTY OR NOT. IF EMPTY, REST OF THE STEPS ARE SKIPPED.   *        
//**********************************************************************        
//*                                                                             
//PWVD120  EXEC PGM=IDCAMS,COND=(0,NE,PWVD110)                                  
//SYSPRINT DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//INP      DD DSN=&OUTPUT1..SORTED,DISP=SHR                                     
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0120),DISP=SHR                           
//*                                                                             
//*********************************************************************         
//*   IF THE SORTED FILE IS NOT EMPTY, THEN TODAY'S FILE IS COMPARED  *         
//*  AGAINST THE PREVIOUS DAY'S FILE TO CHECK IF ANY DUPLICATE POLICY *         
//*               IS PRESENT IN TODAY'S FILE OR NOT.                  *         
//*********************************************************************         
//*                                                                             
//PWVD130 EXEC PGM=SORT,COND=(0,NE,PWVD120)                                     
//SYSPRINT DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//SORTJNF1 DD DSN=&OUTPUT1..SORTED,DISP=SHR                                     
//SORTJNF2 DD DSN=&INPUT2,DISP=SHR                                              
//MATCH    DD DISP=(NEW,CATLG,DELETE),                                          
//            DSN=&OUTPUT1..MATCH,                                              
//            SPACE=(TRK,(160,50),RLSE)                                         
//MISMATCH DD DISP=(NEW,CATLG,DELETE),                                          
//            DSN=&OUTPUT1..MISMATCH,                                           
//            SPACE=(TRK,(160,50),RLSE)                                         
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(&CARD2),DISP=SHR                             
//*                                                                             
//**********************************************************************        
//*     THIS STEP CHECKS IF THE MISMATCH FILE CREATED IN PREVIOUS      *        
//*  STEP IS EMPTY OR NOT. AN EMPTY MISMATCH FILE MEANS THAT ALL THE   *        
//*  RECORDS IN TODAY'S FILE ARE DUPLICATED FROM PREVIOUS DAY'S FILE.  *        
//*  ABEND IS THROWN IN SUCH CASE IN THE NEXT STEP (RCGENC1).          *        
//**********************************************************************        
//*                                                                             
//PWVD140 EXEC PGM=IDCAMS,COND=((0,NE,PWVD120),(0,NE,PWVD130))                  
//SYSPRINT DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//INP      DD DSN=&OUTPUT1..MISMATCH,DISP=SHR                                   
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0120),DISP=SHR                           
//*                                                                             
//**********************************************************************        
//* IN CASE ALL THE RECORDS ARE DUPLICATED (I.E. RECEIVING SAME FILE   *        
//* IN 2 CONSECUTIVE DAYS) MAIL IS SENT TO SUPPORT GROUP & THEN ABENDED*        
//**********************************************************************        
//*PWVD141  EXEC PGM=IKJEFT1B,COND=((0,EQ,PWVD140),(4,EQ,PWVD120))      RAINCODE
//PWVD141  EXEC PGM=XMITIP,COND=((0,EQ,PWVD140),(4,EQ,PWVD120))         RAINCODE
//SYSIN    DD  DUMMY                                                            
//*YSEXEC  DD  DSN=TSO.SSS.REXXLIB,DISP=SHR                             C090MIG 
//SYSEXEC  DD  DSN=SYS2.ESD.CTCLIB,DISP=SHR                             C090MIG 
//SYSPRINT DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//CONTENT  DD  DSN=SYS2.COMM.CTCLIB(PWVD0141),DISP=SHR                          
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(&CARD5),DISP=SHR                            
//*                                                                             
//**********************************************************************        
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP PWVD140 IS NOT = 0.  *        
//**********************************************************************        
//*                                                                             
//RCGENC1 EXEC PGM=RCGEN,COND=((0,EQ,PWVD140),(4,EQ,PWVD120)),                  
//           PARM='U999'                                                        
//*                                                                             
//**********************************************************************        
//*     THIS STEP CHECKS IF THE MATCH FILE CREATED IN PWVD130 STEP     *        
//*   HAS AT LEAST 10 RECORDS OR NOT. IF RECORD COUNT IS >= 10, THIS   *        
//*    STEP RETURNS RC=0, ELSE RC=4. IN CASE THERE ARE 10 OR MORE      *        
//*      DUPLICATE POLICIES IN TODAY'S FILE (RC=0) ABEND IS THROWN     *        
//*     IN RCGENC2 STEP AFTER SENDING THE DUPLICATE POLICY LIST        *        
//*     TO SUPOPORT GROUP VIA MAIL.                                    *        
//**********************************************************************        
//*                                                                             
//PWVD150 EXEC PGM=IDCAMS,COND=((0,NE,PWVD140),(4,EQ,PWVD120))                  
//SYSPRINT DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//INP      DD DSN=&OUTPUT1..MATCH,DISP=SHR                                      
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWVD0150),DISP=SHR                           
//*                                                                             
//**********************************************************************        
//*         THIS STEP CREATES THE LIST OF DUPLICATE POLICIES           *        
//**********************************************************************        
//*                                                                             
//PWVD160 EXEC PGM=SORT,COND=((4,EQ,PWVD150),(4,EQ,PWVD120))                    
//SYSPRINT DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//SORTIN   DD DSN=&OUTPUT1..MATCH,DISP=SHR                                      
//SORTOUT  DD DSN=&OUTPUT1..DUPLICT.POL,                                        
//            DISP=(NEW,CATLG,DELETE),DCB=(RECFM=FBA,LRECL=35),                 
//            SPACE=(TRK,(5,5),RLSE)                                            
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(&CARD3),DISP=SHR                             
//*                                                                             
//**********************************************************************        
//*  THIS STEP SENDS MAIL TO SUPPORT GROUP WITH DUPLICATE POLICY LIST  *        
//**********************************************************************        
//*                                                                             
//*PWVD170 EXEC PGM=IKJEFT1B,COND=((4,EQ,PWVD150),(4,EQ,PWVD120))       RAINCODE
//*SYSIN    DD DUMMY                                                    RAINCODE
//**YSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                             RAINCODE
//*SYSEXEC  DD DSN=SYS2.ESD.CTCLIB,DISP=SHR                             RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSTSPRT DD SYSOUT=*                                                 RAINCODE
//*SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(&CARD4),DISP=SHR                    RAINCODE
//*TXT      DD DSN=&OUTPUT1..DUPLICT.POL,DISP=SHR                       RAINCODE
//*CONTENT  DD DSN=SYS2.COMM.CTCLIB(PWVD0170),DISP=SHR                  RAINCODE
//**                                                                    RAINCODE
//**********************************************************************        
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP PWVD150 IS NOT = 4.  *        
//**********************************************************************        
//*                                                                             
//RCGENC2 EXEC PGM=RCGEN,COND=((4,EQ,PWVD150),(4,EQ,PWVD120)),                  
//           PARM='U999'                                                        
//*                                                                             
//PWVD0100 PEND                                                                 
