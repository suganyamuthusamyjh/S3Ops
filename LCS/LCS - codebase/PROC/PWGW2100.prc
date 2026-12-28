//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGW2100  ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGW0$21                                          *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS                                          *        
//*                                                                    *        
//*  WHEN RUN:  EVERY OTHER WEEK                                       *        
//*                                                                    *        
//*  FUNCTION:  LEVELIZED EXTRACT                                      *        
//*                                                                    *        
//*---------------------------------------------------------------------        
//*                                                                    *        
//*   EFF/REV    PR.      CHGD                                         *        
//*    DATE      NO.      BY                  REASON                   *        
//*  --------  --------  -----------    ------------------------       *        
//*  07AUG2006 CQIM16663 K. KELLEY      NEW LEVELIZED EXTRACT          *03JC3248
//*  09JUL2019 US102431  DURBA          COMMENTED OUT RCGENE1          *03JC3248
//*                      (CTS)          AND EMAIL1 STEP                *        
//*  26JUL2023 RAINCODE INFOSYS         REPLACED SCUP WITH SORT AS SCUP*        
//*                                     IS NOT SUPPORTED IN RAINCODE   *        
//*====================================================================*        
//PWGW0$21 PROC                                                                 
//*====================================================================*        
//*   DELETE/DEFINE TEMPORARY DATA SETS                                         
//*====================================================================*        
//CLEAN    EXEC PGM=IDCAMS,REGION=512K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW21I1),DISP=SHR                          
//*                                                                             
//*====================================================================*        
//* STEP001 - PNOWLVP1 - CREATES LEVELIZED EXTRACTS                    *        
//*====================================================================*        
//STEP001  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,TIME=60                   
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//*                                                                             
//DATEFILE DD  DSN=P12.PWGW0$21.DATEFILE(+0),        * INPUT DATE FILE          
//             DISP=SHR                                                         
//DAT2FILE DD  DSN=P12.PWGW0$21.DATEFILE(+1),        * OUTPUT DATE FILE         
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(1,1),RLSE),                                          
//             DCB=(LRECL=80)                                                   
//EXTRFILE DD  DSN=P12.PWGW0$21.EXTRACT.LESS5.T,   * REPORT FILE                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,10),RLSE),                                        
//             DCB=(LRECL=400)                                                  
//EXT5FILE DD  DSN=P12.PWGW0$21.EXTRACT.MORE5.T,   * REPORT FILE                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,10),RLSE),                                        
//             DCB=(LRECL=400)                                                  
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  DSN=SYS2.COMM.CTCLIB(PNOWLVP1),DISP=SHR                          
//*                                                                             
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,STEP001),EVEN),PARM='U999'                 
//*                                                                             
//*====================================================================*        
//* COPY TO GDG                                                                 
//*====================================================================*        
//*COPY1   EXEC PGM=SCUP,REGION=768K,COND=(0,NE),PARM=SELECT            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$21.EXTRACT.LESS5.T,DISP=SHR               RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$21.EXTRACT.LESS5(+1),                     RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(50,10),RLSE),                               RAINCODE
//*             DCB=(LRECL=400)                                         RAINCODE
//*                                                                     RAINCODE
//COPY1   EXEC PGM=SORT,REGION=768K,COND=(0,NE)                         RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD *                                                         RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$21.EXTRACT.LESS5.T,DISP=SHR                RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$21.EXTRACT.LESS5(+1),                      RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(50,10),RLSE),                                RAINCODE
//             DCB=(LRECL=400)                                          RAINCODE
//*                                                                     RAINCODE
//*COPY2   EXEC PGM=SCUP,REGION=768K,COND=(0,NE),PARM=SELECT            RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=P12.PWGW0$21.EXTRACT.MORE5.T,DISP=SHR               RAINCODE
//*SYSUT2   DD  DSN=P12.PWGW0$21.EXTRACT.MORE5(+1),                     RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             SPACE=(TRK,(50,10),RLSE),                               RAINCODE
//*             DCB=(LRECL=400)                                         RAINCODE
//*                                                                     RAINCODE
//COPY2   EXEC PGM=SORT,REGION=768K,COND=(0,NE)                         RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD *                                                         RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//SORTIN   DD  DSN=P12.PWGW0$21.EXTRACT.MORE5.T,DISP=SHR                RAINCODE
//SORTOUT  DD  DSN=P12.PWGW0$21.EXTRACT.MORE5(+1),                      RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(TRK,(50,10),RLSE),                                RAINCODE
//             DCB=(LRECL=400)                                          RAINCODE
//*                                                                     RAINCODE
//*====================================================================*        
//* EMAIL THE EXTRACTS                                                          
//*====================================================================*        
//*EMAIL1  EXEC PGM=IKJEFT1B,COND=(0,NE)                                US102431
//*SYSIN    DD DUMMY                                                    US102431
//*SYSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                             US102431
//*SYSPRINT DD SYSOUT=*                                                 US102431
//*SYSTSPRT DD SYSOUT=*                                                 US102431
//*SYSUDUMP DD SYSOUT=D                                                 US102431
//*SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(PWGW21H1),DISP=SHR                  US102431
//*CONTENT  DD DSN=SYS2.COMM.CTCLIB(PWGW21C1),DISP=SHR                  US102431
//*                                                                     US102431
//*====================================================================*        
//* RCGENE1- RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//*RCGENE1 EXEC  PGM=RCGEN,PARM='U981',COND=(5,GT,EMAIL1)               US102431
//*                                                                             
