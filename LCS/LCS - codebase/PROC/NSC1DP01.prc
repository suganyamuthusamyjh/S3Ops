//NSC1DP01 PROC FTPQ='P12',                                             P#340710
//*       FTPPARM='MJHPFELIX (EXIT',                                    P#340710
//        CTCLIB='SYS2.COMM.CTCLIB'                                     P#340710
//*
//*--------------------------------------------------------------------
//*
//* SYSTEM:    NSC1
//* JOB NAME:  NSC1D$01
//* PROC NAME: NSC1DP01
//* PURPOSE: DUMMY FTP JOB TO SEND FILE TO ESP-D REGION WHICH TRIGGERS
//*           NSCCD$02 IN ESP-D REGION
//*
//*--------------------------------------------------------------------*
//*   PR     DATE     RESOURCE     CHANGE/REASON
//*  ----  --------   -----------  ------------------------------------
//*        06/25/2013 COGNIZANT    PRODUCTION IMPLEMENTATION
//*
//*P340710 12/20/2018 RABINDRA     MFT SET UP CHANGE FOR MFT PROJECT    P#340710
//*01/10/2024 COGNIZANT Changed Library from NSCC to COMM
//*--------------------------------------------------------------------
//*********************************************************************
//*    CREATE EMPTY FILE FOR FILE TRIGGER
//**********************************************************************
//*COPY01  EXEC PGM=IEFBR14,                                            P#340710
//*         REGION=4096K                                                P#340710
//*DD1      DD DSN=P12.NSCCD$02.LTCMFR.FILETRGR,                        P#340710
//*            DISP=(NEW,CATLG,DELETE),                                 P#340710
//*            DCB=(RECFM=FB,LRECL=80,DSORG=PS),                        P#340710
//*            SPACE=(TRK,(1,1),RLSE)                                   P#340710
//*
//*
//****************************************************************
//* FILE TRANSFER - SERVER TO MAINFRAME
//****************************************************************
//*---------------------------------------------------------------
//*---------------------------------------------------------------
//*FTP01    EXEC PGM=FTP,PARM='&FTPPARM'                                P#340710
//*STEPLIB  DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         P#340710
//*SYSTCPD  DD DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR             P#340710
//*SYSFTPD  DD DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR             P#340710
//*NETRC    DD DSN=&FTPQ..NSCCXXXX.NETRC,DISP=SHR                       P#340710
//*SYSPRINT DD SYSOUT=*                                                 P#340710
//*SYSUDUMP DD SYSOUT=D                                                 P#340710
//*OUTPUT   DD SYSOUT=*                                                 P#340710
//*INPUT    DD DSN=&CTCLIB(NSC1D01A),DISP=SHR                           P#340710
//*
//*****************************************************************
//*RCGEN1  EXEC PGM=RCGEN,COND=(0,EQ,FTP01),PARM='U990'                 P#340710
//*****************************************************************
//MFTFTP1  EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=&FTPQ..NSCCXXXX.NETRC.MFT,                             P#340710
//         INPUT=&CTCLIB(NSC1D01B)                                      P#340710
//*                                                                     P#340710
//RCGEN1  EXEC PGM=RCGEN,PARM='U990',COND=(0,EQ,MFTFTP1.MFTPROD)        P#340710
//**********************************************************************P#340710
//MFTFTP2  EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=&FTPQ..NSCCXXXX.NETRC.MFT,                             P#340710
//         INPUT=&CTCLIB(NSC1D01A)                                      P#340710
//*                                                                     P#340710
//RCGEN2  EXEC PGM=RCGEN,PARM='U990',COND=(0,EQ,MFTFTP2.MFTPROD)        P#340710
//**********************************************************************
//SORT01   EXEC PGM=SORT                                                
//SYSOUT   DD SYSOUT=*                                                  
//SORTIN   DD DSN=&FTPQ..NSCCD$01.ERROR(0),                             
//            DISP=SHR                                                  
//SORTOUT  DD DSN=&FTPQ..NSCCD$01.ERROR.NONEMPTY.T,                     
//            DISP=(NEW,CATLG,DELETE),
//            SPACE=(CYL,(20,5),RLSE),
//            DCB=(RECFM=FBA,LRECL=133,BLKSIZE=0)
//SYSIN    DD *                                                         
  SORT FIELDS=COPY                                                      
  INCLUDE COND=(47,31,CH,EQ,C'NO COMMISSION ERRORS THIS CYCLE')
/*                                                                      
//*********************************************************************
//MTCHECK EXEC PGM=IDCAMS,REGION=128K                                  
//SYSUT1   DD  DSN=&FTPQ..NSCCD$01.ERROR.NONEMPTY.T,DISP=SHR           
//SYSIN    DD  *                                                       
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                              
/*                                                                     
//*====================================================================
// IF MTCHECK.RC = 4 THEN                                              
//*====================================================================
//** SEND ERROR FILE TO NSCC IF THERE IS ANY ERROR RECORD             *
//*====================================================================
//MFTFTP3  EXEC FTPSMFTP,REGION=2048K,                                 
//         NETRC=&FTPQ..NSCCXXXX.NETRC.MFT,                            
//         INPUT=&CTCLIB(NSC1D01E)                                     
//*                                                                    
//RCGEN3  EXEC PGM=RCGEN,PARM='U990',COND=(0,EQ,MFTFTP3.MFTPROD)       
//*====================================================================
// ENDIF                                                               
//*********************************************************************
//* DELETE DUMMY FILE                                                  
//*********************************************************************
//DEL01   EXEC PGM=IEFBR14,                                            
//         REGION=4096K                                                
//DD1      DD DSN=&FTPQ..NSCCD$01.ERROR.NONEMPTY.T,                    
//            DISP=(OLD,DELETE,DELETE)                                 
//********************************************************************* CQIM5699
//*DEL01   EXEC PGM=IEFBR14,                                            P#340710
//*         REGION=4096K                                                P#340710
//*DD1      DD DSN=P12.NSCCD$02.LTCMFR.FILETRGR,                        P#340710
//*            DISP=(OLD,DELETE,DELETE)                                 P#340710
//*
//*
