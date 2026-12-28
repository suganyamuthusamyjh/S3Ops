//PWMM0$05 JOB (D13171,0,AFS),'ï     DUE OUT = 1200',MSGLEVEL=(1,1),            
//*                                                                             
//*====================================================================*        
//*          -------- DEFERRED ELECTIONS REPORT ---------                       
//* BEFORE EXECUTION, CHECK "PLAN-YEAR" PARM ON CTC MEMBER PWMM0501             
//*====================================================================*        
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWGW00                                                     
/*JOBPARM R=C03C                                                                
//*        EXEC OPRERUN                                                         
//PWMM0500 EXEC PWMM0500,                                                       
//            DB2NODE='DB21.',                                                  
//            STEPLIB1='SYS2.SHAR.LINKLIB',                                     
//            STEPLIB2='SYS2.COMM.LINKLIB',                                     
//            NODE1='P12.',                                                     
//            DATEFILE='P11.PWGW0$02.DATEPARM(0)',                              
//            CTCCARD1='P10.PWMY0$02.PWMM0501',                            
//            AGYFILE='VISS2.ISSGROUK'                                          
//*                                                                             
//*                                                                             
