//PWGW0$02 JOB (D13171,0,AFS),'ÔGA-WEEKLY-OUTPUTS',MSGLEVEL=(1,1),      P       
//*                                                                             
//             MSGCLASS=Z,CLASS=N,                                              
//             USER=@PWGW00                                             P       
/*JOBPARM R=C03C                                                                
//*        EXEC OPRERUN                                                         
//*  
//*------------------------------------------------------------------*/
//* As part of C090 Raincode Migration dataset CATALOG steps has     */
//* been added to catalog all the Inbound datasets to the LCS jobs   */
//*------------------------------------------------------------------*/
//* 
//CATLG01   EXEC FTPINBND,                                                      
//          FTPFILEI=P12.PWGW0$02.PMAC(+1),                                    
//          APP=COMM,                                                           
//          FTPFILEO=P12.PWGW0$02.PMAC(+1),                                    
//          RECFM=FB,                                                           
//          LRECL=44                                                           
//*             
//PWGW0200 EXEC PWGW0200,                                                       
//* DATE=%ESPSYEAR%ESPSMM%ESPSDD                                        RAINCODE
// DATE=%%ESPSYEAR.%%ESPSMM.%%ESPSDD                                    RAINCODE
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
