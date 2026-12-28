//**********************************************************************        
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------   ------------------------                 
//*  06/18/08  CQ42651   SHRISHANT     STOP PRINTING THE REPORT         SD042651
//*                                    P10.PWCW0$02.WW0P1.              SD042651
//*  04/21/00  MG990176  IMR            MA ELIMINATION PROJECT          MG990176
//*                           NOTE : THE PWCW* SERIES IS RETAINED EVEN  MG990176
//*                                  AFTER MA-TO-GA PROJECT, SO AS TO   MG990176
//*                                  OBTAIN THE PERMIS INFORMATION.     MG990176
//*                                  (THE PERMIS AGENTS WERE NOT        MG990176
//*                                  INCLUDED IN GA DATABASES, AS PART  MG990176
//*                                  OF MA-TO-GA)                       MG990176
//*  05/17/99  98-1158   J. MACDONALD   CHANGES FOR THE BDAM TO VSAM    JM981158
//*                                     PROJECT CHANGE (PART OF Y2K)    JM981158
//*  08/01/90   PR 155   R. OPHIR      ADD RCGEN STEP                           
//*  01/02/90   PR 253   R. OPHIR      INCREASE SYNCSORT REGIONS                
//*  04/22/91   PR 708   C. CONNOLLY   CHANGE DSN NAME TO DU8 PREFIX            
//*                                    FROM P11 FOR DD SORTIN IN SORTCRD        
//*  08/28/98   COMM42   G. DICHIARA   REMOVE Y2K BRIDGE                        
//*********************************************************************         
//**********************************************************************        
//*   OPERATIONS NOTE:  IF RJE JOB PWCW0$00 HAS NOT RUN BY 5:00 PM,             
//*     IT CAN BE CONSIDERED ENDED AND THIS JOB MAY BE RELEASED.                
//*     NO OVERRIDES ARE NECESSARY, AS THERE IS A DUMMY G0001V00                
//*     OF DU8.PWCW0$00.WCRD.                                                   
//**********************************************************************        
//**********************************************************************        
//*SORTCRD  EXEC PGM=IERRCO00,PARM='MSG=AP',REGION=2432K                RAINCODE
//SORTCRD  EXEC PGM=SORT,REGION=2432K                         			RAINCODE
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=DU8.PWCW0$00.WCRD(0),DISP=(OLD,KEEP)                         
//SORTOUT  DD  DSN=P10.T.PWCW0$01.PERMIS.T,DISP=(,PASS,DELETE),                 
//             UNIT=SYSDA,SPACE=(TRK,(6,3),RLSE),                               
//             DCB=(RECFM=FB,DSORG=PS,LRECL=84)                                 
//SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(2,1),,CONTIG)                              
//SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(2,1),,CONTIG)                              
//SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(2,1),,CONTIG)                              
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWCW003A),DISP=SHR                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
 SORT FIELDS=(3,5,ZD,A)                                                 RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//*    THE  NEXT  STEP  REQUIRES  A    P A R M                                  
//*---------------------------------------------------------------------        
//*                                                                             
//DO601    EXEC PGM=PNOWD601,PARM='&DATE',REGION=4096K,COND=(0,NE)              
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//PERMIN   DD  DSN=P11.PWCW0$02.WW05D(0),DISP=SHR                               
//PERMUP   DD  DSN=P10.T.PWCW0$01.PERMIS.T,DISP=(OLD,DELETE,KEEP)               
//PERMOUT  DD  DSN=P11.PWCW0$02.WW05D(+1),DISP=(,CATLG,DELETE),                 
//             UNIT=SYSDA,SPACE=(TRK,(4,2),RLSE),                               
//             DCB=(MODELDCB,LRECL=57,RECFM=FB,DSORG=PS)                        
//ERREF    DD  DSN=P10.PWCW0$02.WW0P1(+1),DISP=(,CATLG,DELETE),                 
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                             
//             DCB=(MODELDCB,LRECL=133,RECFM=FB,DSORG=PS)               RAINCODE
//DATEFILE DD  DSN=P11.XXXXXXXX.WA00D.Y2K,DISP=SHR                              
//*                                                                             
//*JSCUP001 EXEC PGM=JESSCUP,REGION=512K,COND=(0,NE)                    SD042651
//*SYSPRINT DD  SYSOUT=*                                                SD042651
//*INPUT    DD  DSN=P10.PWCW0$02.WW0P1(+1),DISP=OLD,DCB=RECFM=FBA       SD042651
//*SYSUT2   DD  SYSOUT=(7,,1185),COPIES=1,FCB=RPX1,CHARS=(P15)          SD042651
//*GTPLIB   DD  DSN=JH.GTPLIB(WW0P1),DISP=SHR                           SD042651
//*                                                                             
//*                                                                             
//RCGEN    EXEC PGM=RCGEN,PARM='U999',                                          
//             COND=(0,EQ,DO601)                                                
//*                                                                             
