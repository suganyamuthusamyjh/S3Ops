//COMMJOB4 JOB                                                                  
//******************************************************************            
//* CATALOG THE INBOUND FTP FILE                                   *            
//******************************************************************            
//FTPINBND1  EXEC FTPINBND,                                                     
//          FTPFILEI=P12.PWMD0$01.MGRP.TABLE(+1),                              
//          APP=COMM,                                                           
//          FTPFILEO=P12.PWMD0$01.MGRP.TABLE(+1),                              
//          RECFM=FB,                                                           
//          LRECL=250                                                           
//*                                                                             
