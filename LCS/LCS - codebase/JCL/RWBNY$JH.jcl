//RWBNY$JH JOB (D73131,0,AFS),'R2K JHIM EXT',MSGLEVEL=(1,1), 
//         MSGCLASS=Z,CLASS=N,                               
//      USER=@RWGM00                                         
/*JOBPARM ROOM=C04A                                          
//*        EXEC OPRERUN                                      
//*---------------------------------------------------------------------
//*              U P D A T E    S U M M A R Y                          *
//*            - - - - - - - - - - - - - - - - -                       *
//*                                                                    *
//*   US #:    DATE:      BY:     REASON:                              *
//*   ****-    ********   **-     **************************************
//*           01/24/2024  CTS     INITIAL CODING, REPLICATING OCSDB$JH
//*                                                                    *
//*---------------------------------------------------------------------
//*  STEP TO COPY THE MFT FILE INTO GDG
//*---------------------------------------------------------------------
//FTPLOAD  EXEC PGM=IEFBR14
//FILEOUT  DD DSN=MK2.RWBNY$JH.OSIFLFB(+1),
//         DISP=(NEW,CATLG,DELETE),
//         DCB=(RECFM=FB,LRECL=366,BLKSIZE=27450),
//         PATH=('/app/filestorage/MFT_Landing/RIW
//               /RE1.OCSDB$SA.OSIFLFB.MFT',COPY)
//*---------------------------------------------------------------------
//*  STEP TO DELETE THE FILE FROM FTP LANDING FOLDER
//*---------------------------------------------------------------------
//FTPCOND  IF (FTPLOAD.RC EQ 0 ) THEN
//FTPDELT  EXEC PGM=FTPDELTP,
//              PARM='RIW,RE1.OCSDB$SA.OSIFLFB.MFT'
//SYSOUT   DD SYSOUT=*                                                  
//         ENDIF
//*---------------------------------------------------------------------
//*  STEP TO EXTRACT FULL CPE FILE FOR RECORD TYPE 000                  
//*---------------------------------------------------------------------
//R2K0000  EXEC PGM=SORT,REGION=512K,COND=(0,NE,FTPLOAD)
//SYSPRINT DD  SYSOUT=*                                                 
//SYSOUT   DD  SYSOUT=*                                                 
//SORTIN   DD  DSN=MK2.RWBNY$JH.OSIFLFB(+1),DISP=SHR                    
//SORTOF1  DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT000(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(SRTSA000),DISP=SHR                  
//*---------------------------------------------------------------------
//*  STEP TO EXTRACT FULL CPE FILE FOR RECORD TYPE 001                  
//*---------------------------------------------------------------------
//R2K0001  EXEC PGM=SORT,REGION=512K,COND=(0,NE,FTPLOAD)
//SYSPRINT DD  SYSOUT=*                                                 
//SYSOUT   DD  SYSOUT=*                                                 
//SORTIN   DD  DSN=MK2.RWBNY$JH.OSIFLFB(+1),DISP=SHR                    
//SORTOF1  DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT001(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(SRTSA001),DISP=SHR                  
//*---------------------------------------------------------------------
//*  STEP TO EXTRACT FULL CPE FILE FOR RECORD TYPE 100                  
//*---------------------------------------------------------------------
//R2K0100  EXEC PGM=SORT,REGION=512K,COND=(0,NE,FTPLOAD)
//SYSPRINT DD  SYSOUT=*                                                 
//SYSOUT   DD  SYSOUT=*                                                 
//SORTIN   DD  DSN=MK2.RWBNY$JH.OSIFLFB(+1),DISP=SHR                    
//SORTOF1  DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT100(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(SRTSA100),DISP=SHR                  
//*---------------------------------------------------------------------
//*  STEP TO EXTRACT FULL CPE FILE FOR RECORD TYPE 101                  
//*---------------------------------------------------------------------
//R2K0101  EXEC PGM=SORT,REGION=512K,COND=(0,NE,FTPLOAD)
//SYSPRINT DD  SYSOUT=*                                                 
//SYSOUT   DD  SYSOUT=*                                                 
//SORTIN   DD  DSN=MK2.RWBNY$JH.OSIFLFB(+1),DISP=SHR                    
//SORTOF1  DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT101(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(SRTSA101),DISP=SHR                  
//*---------------------------------------------------------------------
//*  STEP TO EXTRACT FULL CPE FILE FOR RECORD TYPE 200                  
//*---------------------------------------------------------------------
//R2K0200  EXEC PGM=SORT,REGION=512K,COND=(0,NE,FTPLOAD)
//SYSPRINT DD  SYSOUT=*                                                 
//SYSOUT   DD  SYSOUT=*                                                 
//SORTIN   DD  DSN=MK2.RWBNY$JH.OSIFLFB(+1),DISP=SHR                    
//SORTOF1  DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT200(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(SRTSA200),DISP=SHR                  
//*---------------------------------------------------------------------
//*  STEP TO ADD HEADER AND TRAILER                                       
//*---------------------------------------------------------------------
//EXTRACT1 EXEC PGM=R2KJHSRC,REGION=0M,COND=(0,NE)
//STEPLIB  DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                            
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                          
//INPUTFL1 DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT000(+1),DISP=SHR             
//INPUTFL2 DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT001(+1),DISP=SHR             
//INPUTFL3 DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT100(+1),DISP=SHR             
//INPUTFL4 DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT101(+1),DISP=SHR             
//INPUTFL5 DD  DSN=MK2.RWBNY$JH.OSIFLFB.EXT200(+1),DISP=SHR             
//OUTPTFL1 DD  DSN=MK2.RWBNY$JH.OSIFLFB.HDR000(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//OUTPTFL2 DD  DSN=MK2.RWBNY$JH.OSIFLFB.HDR001(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//OUTPTFL3 DD  DSN=MK2.RWBNY$JH.OSIFLFB.HDR100(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//OUTPTFL4 DD  DSN=MK2.RWBNY$JH.OSIFLFB.HDR101(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//OUTPTFL5 DD  DSN=MK2.RWBNY$JH.OSIFLFB.HDR200(+1),                     
//             DISP=(,CATLG,DELETE),                                    
//             SPACE=(TRK,(5000,10),RLSE),                              
//             DCB=(MODELDCB,RECFM=FB)                                  
//SYSPRINT DD  SYSOUT=*                                                 
//SYSUDUMP DD  SYSOUT=*                                                 
//SYSOUT   DD  SYSOUT=*                                                 
//*---------------------------------------------------------------------
//RCGENEXT EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,EXTRACT1)     
//*---------------------------------------------------------------------
//*  STEP TO FTP THE UNPACKED EXTRACTS TO MFT SERVER                    
//*---------------------------------------------------------------------
//FTPSJIM  EXEC FTPSMFTP,REGION=2048K,COND=(0,NE,EXTRACT1),
//         NETRC=MK2.RWXXXXXX.MFT.NETRC,                            
//         INPUT=SYS2.COMM.CTCLIB(SAAFTPJ)                              
//OUTPUT   DD  SYSOUT=*                                                 
//SYSUDUMP DD  SYSOUT=*                                                 
//SYSPRINT DD  SYSOUT=*                                                 
//*---------------------------------------------------------------------
//RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTPSJIM.MFTPROD)     
//*---------------------------------------------------------------------
