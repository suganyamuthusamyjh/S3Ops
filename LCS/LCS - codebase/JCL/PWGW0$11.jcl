//PWGW0$11 JOB (D13171,0,AFS),'ï     DUE OUT = 1200',MSGLEVEL=(1,1),            
//*                                                                             
//*====================================================================*        
//*            -------- WEEKLY SUMMARY REPORT ---------                         
//* BEFORE EXECUTION, CHECK "PLAN-YEAR" PARM ON CTC MEMBER PWGW1101             
//*====================================================================*        
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWGW00                                                     
/*JOBPARM R=C03C                                                                
//*        EXEC OPRERUN                                                         
//PWGW1100 EXEC PWGW1100,                                                       
//            DB2NODE='DB21.',                                                  
//            STEPLIB1='SYS2.SHAR.LINKLIB',                                     
//            STEPLIB2='SYS2.COMM.LINKLIB',                                     
//            NODE1='P12.',                                                     
//            DATEFILE='P11.PWGW0$02.DATEPARM(0)',                              
//            CTCCARD1='P10.PWMY0$02.PWGW1101',                            
//            AGYFILE='VISS2.ISSGROUK'                                          
//*                                                                             
//*                                                                             
