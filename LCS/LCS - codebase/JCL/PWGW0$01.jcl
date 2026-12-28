//PWGW0$01 JOB (D13171,0,AFS),'ï     DUE OUT = 1200',MSGLEVEL=(1,1),    P       
//*                                                                             
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWGW00                                             P       
/*JOBPARM S=C090,R=C03C                                                         
//*        EXEC OPRERUN                                                         
//PWGW0100 EXEC PWGW0100,                                                       
//             CYCLEDT='%%ESPSYEAR.%%ESPSMM.%%ESPSDD',                               
//             RMMDDYY='%%ESPSMM.%%ESPSDD.%%ESPSYY'                                  
//*********************************************************************         
//*     EFF DATE: NOVEMBER 28, 2003      PR # 03RJ5191                *         
//*           BY: ROBERT JEROME                                       *         
//*       REASON: ADD ESP CYCLE DATE IN TWO FORMATS TO PASS TO PRGS   *         
//*               ONE PROGRAM GETS YYYYMMDD, ANOTHER GETS MMDDYY      *         
//*********************************************************************         
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
