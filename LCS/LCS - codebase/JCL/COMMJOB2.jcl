//******************************************************************    NOVE1525        
//*COMMJOB2 JOB                                                         NOVE1525         
//* CATALOG THE INBOUND FTP FILE                                   *    NOVE1525        
//******************************************************************    NOVE1525        
//*FTPLOAD    EXEC PGM=IEFBR14                                          NOVE1525 
//*FILEOUT DD DSN=P12.COMMXXXX.MFC.MGRPLCS(+1),                         NOVE1525 
//*             DISP=(NEW,CATLG,DELETE),                                NOVE1525 
//*             DCB=(RECFM=FB,LRECL=150,DSORG=PS),                      NOVE1525 
//*              PATH=('/app/filestorage/MFT_Landing/COMM               NOVE1525
//*             /P12.COMMXXXX.MFC.MGRPLCS(+1)',COPY)                    NOVE1525
//*CONDFTP2 IF (FTPLOAD.RC EQ 0 ) THEN                                  NOVE1525
//*FTPDELT  EXEC PGM=FTPDELTP,                                          NOVE1525
//*              PARM='COMM,P12.COMMXXXX.MFC.MGRPLCS(+1)'               NOVE1525
//*SYSOUT DD SYSOUT=*                                                     
