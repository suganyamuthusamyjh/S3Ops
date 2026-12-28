//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWMY0100 ON SYS2.RETAIL.PROCLIB                            *        
//*                                                                    *        
//*  PRODUCTION JOB: PWMY0$01                                          *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS - MGROUP OVERRIDE REPORT (YTD)           *        
//*                                                                    *        
//*  WHEN RUN:  FIRST FRIDAY OF YEAR                                   *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  BACKUP/CLEANUP YEAR TO DATE FILES                      *        
//*                                                                    *        
//*  NOTE: YEAR END PROCESSING ALERT!!!! THIS JOB NEEDS TO BE          *        
//*        CONSIDERED WHEN DECEMBER 31ST DOES NOT FALL ON A FRIDAY.    *        
//*                                                                    *        
//**********************************************************************        
//* DATE         CHGD                                                           
//* UPDATED      BY            STEP(S), REASON, ETC.                            
//* --------  ------------  ------------------------------------                
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT            RAINCODE
//*                                     TO SUPPORT IN RAINCODE.         RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//*  BACKUP YEAR TO DATE FILES                                                  
//*---------------------------------------------------------------------        
//*COPY1   EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY1   EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                                      
//*SYSUT1    DD DSN=P11.PWMM0$01.WWGMF,                                 RAINCODE
//SORTIN    DD DSN=P11.PWMM0$01.WWGMF,                                  RAINCODE
//             DISP=SHR                                                         
//*SYSUT2    DD DSN=P11.PWMY0$01.WWGMF.BKUP.X(+1),                      RAINCODE
//SORTOUT    DD DSN=P11.PWMY0$01.WWGMF.BKUP.X(+1),                      RAINCODE
//             UNIT=SYSDA,                                                      
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                             
//             SPACE=(TRK,(200,50),RLSE)                                        
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                 RAINCODE
//SYSIN      DD *                                                       RAINCODE
  SORT FIELDS=COPY                                                      RAINCODE
/*                                                                      RAINCODE
//*---------------------------------------------------------------------        
//* CLEANUP GDG'S FROM YTD JOB                                                  
//*---------------------------------------------------------------------        
//PWMY0100 EXEC PGM=IDCAMS,REGION=768K,COND=(0,NE)                              
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWMY0101),DISP=SHR                          
//*                                                                             
