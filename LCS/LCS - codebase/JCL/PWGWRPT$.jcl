//PWGWRPT$ JOB (D13171,0,AFS),'ï     DUE OUT = 1200',MSGLEVEL=(1,1),            
//*                                                                             
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWGW00                                                     
/*JOBPARM S=C090,R=C03C                                                         
//*        EXEC OPRERUN                                                         
//*                                                                    *        
//*--------------------------------------------------------------------*
//*  PROC:  PWGWRP01  ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGWRPT$					       *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS                                          *        
//*                                                                    *        
//*  WHEN RUN:  WEEKLY - EVERY MONDAY                                  *        
//*                                                                    *        
//*                                                                    *        
//*  FUNCTION: CREATES COMMISSION PAYOUT WEEKLY REPORT                 *        
//*                                                                    *        
//*--------------------------------------------------------------------*        
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  09/02/24            NANDHINI S      NEW JOB / PROC                          
//*  02/20/26            NANDHINI S      ADD MGPR FILE TRANSMISSION    FEB2026
//*====================================================================*        
//*   DELETE TEMPORARY DATA SETS                                         
//*====================================================================*        
//CLEAN    EXEC PGM=IDCAMS,REGION=512K,COND=(0,NE)                                         
//SYSPRINT DD  SYSOUT=*                                                         
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGWR103),DISP=SHR                                                        
//SYSIN    DD  * 
   DEL   'P12.PWGWRPT.LGCYEXT' PURGE                                  
   DEL   'P12.PWGWRPT.LTCCEXT' PURGE 
   DEL   'P12.PWGWRPT.DATEPARM' PURGE 
   DEL   'P12.PWGWRPT.LGCYEXT.FTPLOG01'  PURGE
   DEL   'P12.PWGWRPT.LTCCEXT.FTPLOG01'  PURGE
   DEL   'P12.PWGWRPT.MGRPFILE.FTPLOG01' PURGE                          FEB2026                                         
    SET MAXCC=0                         
//*                                                                                                          
//*====================================================================*        
//* THIS STEP CREATES A DATEPARM FILE BASED ON THE SYSTEM DATE                  
//*====================================================================*        
//STEP0000 EXEC PGM=PNOWGW24,REGION=4096K,PARM='20250101'                       
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//OUTFILE  DD  DSN=P12.PWGWRPT.DATEPARM,                                   
//             DISP=(,CATLG,CATLG),                                             
//             SPACE=(TRK,(20,10),RLSE)                              
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//* 
//*====================================================================*        
//* THIS STEP CREATES A DATEFILE WITH PREVIOUS WEEK MONDAY'S DATE                  
//*====================================================================*                                                                               
//STEP0001 EXEC PGM=SORT,COND=(0,NE)
//SORTIN  DD DSN=P12.PWGWRPT.DATEPARM,DISP=SHR
//SORTOUT DD DSN=P12.PWGWRPT.DATEFILE(+1),
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,10),RLSE),                                        
//             DCB=(LRECL=80)  
//SYSOUT  DD SYSOUT=*
//SYSIN   DD *
  SORT FIELDS=COPY
  OUTREC FIELDS=(1:&DATE1(-)-7,11:70X)
//*
/*====================================================================*        
//* STEP0002 - PNOWLVP2 - CREATES LEVELIZED EXTRACTS                    *        
//*====================================================================*        
//STEP0002  EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=4096K,COND=(0,NE)                  
//STEPLIB  DD  DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                   
//         DD  DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//*                                                                             
//DATEFILE DD  DSN=P12.PWGWRPT.DATEFILE(+1),         * INPUT DATE FILE          
//             DISP=SHR                                                                   
//LGCYFILE DD  DSN=P12.PWGWRPT.LGCYEXT,              * REPORT FILE                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,10),RLSE),                                        
//             DCB=(LRECL=400)                                                  
//LTCCFILE DD  DSN=P12.PWGWRPT.LTCCEXT,              * REPORT FILE                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,10),RLSE),                                        
//             DCB=(LRECL=400)                                                  
//SYSOUT   DD  SYSOUT=*                                                         
//SYSTSPRT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSTSIN  DD  * 
  DSN SYSTEM(DB21) RETRY(0) TEST(0)                                             
  RUN PROGRAM(PNOWLVP2) PLAN(PNOWERA)                                          
  END                        
//* 
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,STEP0002),EVEN),PARM='U999'                 
//*   
//*====================================================================*        
//* COPY TO GDG  - LGCYEXT FILE                                                            
//*====================================================================* 
//COPY1   EXEC PGM=SORT,REGION=768K                         
//SYSPRINT DD  SYSOUT=*                                                 
//SORTIN   DD  DSN=P12.PWGWRPT.LGCYEXT,DISP=SHR                         
//SORTOUT  DD  DSN=P12.PWGWRPT.LGCYEXT.BKUP(+1),                        
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(50,10),RLSE),                                
//             DCB=(LRECL=400)                                          
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(SORTCPY),DISP=SHR
//*                                                                      
//*====================================================================*        
//* COPY TO GDG  - LTCCEXT FILE                                                               
//*====================================================================* 
//COPY2   EXEC PGM=SORT,REGION=768K,COND=(0,NE)                         
//SYSPRINT DD  SYSOUT=*                                                 
//SORTIN   DD  DSN=P12.PWGWRPT.LTCCEXT,DISP=SHR                         
//SORTOUT  DD  DSN=P12.PWGWRPT.LTCCEXT.BKUP(+1),                        
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(50,10),RLSE),                                
//             DCB=(LRECL=400)                                          
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(SORTCPY),DISP=SHR                                                                                                            
//*  
//************************************************************
//*    SORT STEP TO CREATE FTL CARD
//************************************************************
//STEP003  EXEC PGM=SORT,COND=(0,NE)
//SORTIN   DD DSN=P12.PWGWRPT.LGCYEXT.FTPTRAN,DISP=SHR
//SORTOUT  DD DSN=P12.PWGWRPT.LGCYEXT.FTPLOG01,
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(200,100),RLSE),
//            DCB=(LRECL=80)
//SYSOUT   DD SYSOUT=*
//SYSIN    DD *
     SORT FIELDS=COPY
     INREC IFTHEN=(WHEN=(01,03,CH,EQ,C'PUT'),
               OVERLAY=(47:DATE1,55:C'.csv'))   
/*                                                                    
//************************************************************
//*    SORT STEP TO CREATE FTL CARD
//************************************************************
//STEP004  EXEC PGM=SORT,COND=(0,NE)
//SORTIN   DD DSN=P12.PWGWRPT.LTCCEXT.FTPTRAN,DISP=SHR
//SORTOUT  DD DSN=P12.PWGWRPT.LTCCEXT.FTPLOG01,
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(200,100),RLSE),
//            DCB=(LRECL=80)
//SYSOUT   DD SYSOUT=*
//SYSIN    DD *
     SORT FIELDS=COPY
     INREC IFTHEN=(WHEN=(01,03,CH,EQ,C'PUT'),
               OVERLAY=(47:DATE1,55:C'.csv'))   
/* 
//************************************************************FEB2026
//*    SORT STEP TO CREATE FTL CARD                           FEB2026
//************************************************************FEB2026
//STEP005  EXEC PGM=SORT,COND=(0,NE)                          
//SORTIN   DD DSN=P12.PWGWRPT.MGRPFILE.FTPTRAN,DISP=SHR
//SORTOUT  DD DSN=P12.PWGWRPT.MGRPFILE.FTPLOG01,
//            DISP=(,CATLG,DELETE),
//            SPACE=(TRK,(200,100),RLSE),
//            DCB=(LRECL=80)
//SYSOUT   DD SYSOUT=*
//SYSIN    DD *
     SORT FIELDS=COPY
      INREC IFTHEN=(WHEN=(01,03,CH,EQ,C'PUT'),
               OVERLAY=(34:C'_',35:DATE1,43:C'.txt'))    
/*
//************************************************************
//*    FTP STEP TO TRASMIT THE FILES
//************************************************************                                                                   
//FTPSEND  EXEC FTPSMFTP,REGION=4M,
//         NETRC=IS2.COMMMGRP.NETRC,
//         INPUT=P12.PWGWRPT.LGCYEXT.FTPLOG01                              
//FTPSEND  EXEC FTPSMFTP,REGION=4M,
//         NETRC=IS2.COMMMGRP.NETRC,
//         INPUT=P12.PWGWRPT.LTCCEXT.FTPLOG01 
//FTPSEND  EXEC FTPSMFTP,REGION=4M,                                      SEP2026
//         NETRC=IS2.COMMMGRP.NETRC,                                     SEP2026 
//         INPUT=P12.PWGWRPT.MGRPFILE.FTPLOG01                           SEP2026
//*                                                   