//FRL1C$10 JOB (D1A614,0,ORD),'RLTC LP TO LCS COMM ',MSGLEVEL=(1,1),            
//*                                                                             
//    MSGCLASS=Z,CLASS=N,                                                       
//      USER=@FRLTC0                                                            
/*XEQ BOSTON                                                                    
/*JOBPARM R=B04T                                                                
//*                                                                             
//*        EXEC OPRERUN                                                         
//*
//FTPINBND  EXEC FTPINBND,                                              RAINCODE
//          FTPFILEI=P11.FRLTC10.LCS.LP.UPLOAD.MFT,                     RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=P11.FRLTC10.LCS.LP.UPLOAD.MFT,                     RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECL=1923 
//*
//FRLTC$10 EXEC FRLTC$10,CYCLEDT='%%ESPSYEAR.%%ESPSMM.%%ESPSDD'                      
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
