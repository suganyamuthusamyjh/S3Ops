//COMMJOB1 JOB                                                                  
//******************************************************************            
//* CATALOG THE INBOUND FTP FILE                                   *            
//******************************************************************            
//FTPLOAD    EXEC PGM=IEFBR14                                           RAINCODE
//FILEOUT DD DSN=P12.COMMXXXX.MFC.PROTLCS(+1),                          RAINCODE
//             DISP=(NEW,CATLG,DELETE),                                 RAINCODE
//             DCB=(RECFM=FB,LRECL=120,DSORG=PS),                       RAINCODE
//              PATH=('/app/filestorage/MFT_Landing/COMM                RAINCODE
//             /P12.COMMXXXX.MFC.PROTLCS(+1)',COPY)                     RAINCODE
//CONDFTP2 IF (FTPLOAD.RC EQ 0 ) THEN                                   RAINCODE
//FTPDELT  EXEC PGM=FTPDELTP,
//              PARM='COMM,P12.COMMXXXX.MFC.PROTLCS(+1)'                RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE