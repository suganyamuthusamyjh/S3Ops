//PWMM0$03 JOB (D13171,0,AFS),'ï     DUE OUT = 1200',MSGLEVEL=(1,1),            
//*                                                                             
//*====================================================================*        
//*            -------- MONTHLY SUMMARY REPORT ---------                        
//* BEFORE EXECUTION, CHECK "PLAN-YEAR" PARM ON CTC MEMBER PWMM0301             
//*====================================================================*        
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWGW00                                                     
/*JOBPARM R=C03C                                                                
//*        EXEC OPRERUN                                                         
//PWMM0300 EXEC PWMM0300,                                                       
//            DB2NODE='DB21.',                                                  
//            STEPLIB1='SYS2.SHAR.LINKLIB',                                     
//            STEPLIB2='SYS2.COMM.LINKLIB',                                     
//            NODE1='P12.',                                                     
//            DATEFILE='P11.PWGW0$02.DATEPARM(0)',                              
//            CTCCARD1='P10.PWMY0$02.PWMM0301',                            
//            AGYFILE='VISS2.ISSGROUK'                                          
//*                                                                             
//*                                                                             
