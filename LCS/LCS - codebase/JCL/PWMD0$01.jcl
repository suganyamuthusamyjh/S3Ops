//PWMD0$01 JOB (D13171,0,AFS),'ïCOMMISSION.SUB.SYS',MSGLEVEL=(1,1),     P       
//*                                                                             
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWMD00                                             P       
/*JOBPARM S=C090,R=C03C                                                         
//*        EXEC OPRERUN                                                         
//PWMD0000 EXEC PWMD0000,CYCLEDT='%%ESPSYEAR.%%ESPSMM.%%ESPSDD'                      
//***************************************************************               
//* ADDED E.S.P. EVENT DATE SYMBOLIC FOR CQ 03-4038   R. JEROME *               
//* ON 05/30/2003 (CYCLEDT)                                     *               
//***************************************************************               
//*                                                                             
//PWMD0100 EXEC PWMD0100,DPRTY=(15,9)                                        
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
