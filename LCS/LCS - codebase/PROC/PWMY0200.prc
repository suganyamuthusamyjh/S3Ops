//PWMY0200 PROC                                                                 
//**********************************************************************        
//*                                                                    *        
//*         PROC: PWMY0200 ON SYS2.RETAIL.PROCLIB                      *        
//*                                                                    *        
//*          JOB: PWMY0$02                                             *        
//*                                                                    *        
//*  APPLICATION: COMMISSIONS (LCS)                                    *        
//*                                                                    *        
//*     EFF DATE: JANUARY 6, 2017        PPM#309070                    *        
//*                                                                    *        
//*           BY: SOMASHIS CHATTERJEE                                  *        
//*                                                                    *        
//*     WHEN RUN:  THIS JOB RUNS ON THE FIRST FRIDAY OF EVERY YEAR     *        
//*                                                                    *        
//*     FUNCTION:  UPDATES FEW CONTROL CARDS AS PART OF                *        
//*                LCS YEAR-END TASK.                                  *        
//*                                                                    *        
//**********************************************************************        
//*                     MAINTENANCE LOG                                *        
//**********************************************************************        
//*  DATE       PPM#     PROGRAMMER     COMMENTS                       *        
//*  -------    -------- -------------- ------------------------------ *        
//**********************************************************************        
//**********************************************************************        
//SORT01   EXEC PGM=SORT,REGION=2048K                                           
//*                                                                             
//SORTIN   DD DISP=SHR,DSN=P10.PWMY0$02.MGRPC001                                
//*                                                                             
//SYSOUT   DD SYSOUT=*                                                          
//SORTOUT  DD DISP=OLD,DSN=P10.PWMY0$02.MGRPC001                                
//*                                                                             
//SYSIN    DD DISP=SHR,DSN=SYS2.COMM.CTCLIB(PWMY0201)                           
//*                                                                             
//*  OPTION COPY                                                                
//*  INREC IFTHEN=(WHEN=(5,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(11:&DATE2+1,15:C''')')),                            
//*        IFTHEN=(WHEN=(6,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(12:&DATE2+1,16:C''')'))                             
//**********************************************************************        
//SORT02   EXEC PGM=SORT,REGION=2048K                                           
//*                                                                             
//SORTIN   DD DISP=SHR,DSN=P10.PWMY0$02.PWGW1101                                
//*                                                                             
//SYSOUT   DD SYSOUT=*                                                          
//SORTOUT  DD DISP=OLD,DSN=P10.PWMY0$02.PWGW1101                                
//*                                                                             
//SYSIN    DD DISP=SHR,DSN=SYS2.COMM.CTCLIB(PWMY0201)                           
//*                                                                             
//*  OPTION COPY                                                                
//*  INREC IFTHEN=(WHEN=(5,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(11:&DATE2+1,15:C''')')),                            
//*        IFTHEN=(WHEN=(6,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(12:&DATE2+1,16:C''')'))                             
//**********************************************************************        
//SORT03   EXEC PGM=SORT,REGION=2048K                                           
//*                                                                             
//SORTIN   DD DISP=SHR,DSN=P10.PWMY0$02.PWMM0301                                
//*                                                                             
//SYSOUT   DD SYSOUT=*                                                          
//SORTOUT  DD DISP=OLD,DSN=P10.PWMY0$02.PWMM0301                                
//*                                                                             
//SYSIN    DD DISP=SHR,DSN=SYS2.COMM.CTCLIB(PWMY0201)                           
//*                                                                             
//*  OPTION COPY                                                                
//*  INREC IFTHEN=(WHEN=(5,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(11:&DATE2+1,15:C''')')),                            
//*        IFTHEN=(WHEN=(6,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(12:&DATE2+1,16:C''')'))                             
//**********************************************************************        
//SORT04   EXEC PGM=SORT,REGION=2048K                                           
//*                                                                             
//SORTIN   DD DISP=SHR,DSN=P10.PWMY0$02.PWMM0401                                
//*                                                                             
//SYSOUT   DD SYSOUT=*                                                          
//SORTOUT  DD DISP=OLD,DSN=P10.PWMY0$02.PWMM0401                                
//*                                                                             
//SYSIN    DD DISP=SHR,DSN=SYS2.COMM.CTCLIB(PWMY0201)                           
//*                                                                             
//*  OPTION COPY                                                                
//*  INREC IFTHEN=(WHEN=(5,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(11:&DATE2+1,15:C''')')),                            
//*        IFTHEN=(WHEN=(6,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(12:&DATE2+1,16:C''')'))                             
//**********************************************************************        
//SORT05   EXEC PGM=SORT,REGION=2048K                                           
//*                                                                             
//SORTIN   DD DISP=SHR,DSN=P10.PWMY0$02.PWMM0501                                
//*                                                                             
//SYSOUT   DD SYSOUT=*                                                          
//SORTOUT  DD DISP=OLD,DSN=P10.PWMY0$02.PWMM0501                                
//*                                                                             
//SYSIN    DD DISP=SHR,DSN=SYS2.COMM.CTCLIB(PWMY0201)                           
//**                                                                            
//*  OPTION COPY                                                                
//*  INREC IFTHEN=(WHEN=(5,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(11:&DATE2+1,15:C''')')),                            
//*        IFTHEN=(WHEN=(6,4,CH,EQ,C'PARM'),                                    
//*                OVERLAY=(12:&DATE2+1,16:C''')'))                             
