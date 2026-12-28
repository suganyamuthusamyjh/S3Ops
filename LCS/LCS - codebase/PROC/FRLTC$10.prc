//FRLTC$10 PROC P11Q='P11',                                                     
//             P12Q='P12',                                                      
//             CTCQ='SYS2.COMM.CTCLIB'                                          
//*                                                                             
//*#####################################################################        
//*# JOHN HANKCOCK LONG TERM CARE - MILWAUKEE                                   
//*#                                                                            
//*# LIFEPRO TO LCS COMMISSION INTERFACE                                        
//*#                                                                            
//*#####################################################################        
//*                                                                             
//**********************************************************************        
//*  042004 lpm increased record length of datasets from 1709 to1729            
//*             (project 04-00223 comp&comm)                                    
//*                                                                             
//* 06/11/2009                                                                  
//*  WR RLTC9152 LCS -Trailer 109-GPO Inflation Option                          
//*  record length of datasets changed from 1729 to 1923                        
//*                                                                     P#340710
//*P#340710  09/14/18    SARKSAB     MFT CHANGES FOR INTERNAL FILE      P#340710
//**********************************************************************        
//*                                                                             
//**********************************************************************        
//* FILE TRANSFER - SERVER TO MAINFRAME                                         
//**********************************************************************        
//*FTP01     EXEC  PGM=FTP,REGION=4096K,                                P#340710
//*          PARM='mjhpfelix (EXIT'                                     P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=&P12Q..FRLTCXXX.NETRC,DISP=SHR                      P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*SYSUDUMP DD  SYSOUT=D                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=&CTCQ(FRLTC101),DISP=SHR                            P#340710
//**********************************************************************        
//* FILE TRANSFER - FAILURE CHECK                                               
//**********************************************************************        
//*                                                                             
//*        IF FTP01.RC > 0 THEN                                         P#340710
//*                                                                             
//*--------------------------------------------------------------------         
//*  ABEND JOB                                                                  
//*--------------------------------------------------------------------         
//*FTP01F   EXEC PGM=RCGEN,PARM='U0001'                                 P#340710
//*                                                                             
//*         ENDIF                                                       P#340710
//*                                                                             
//**********************************************************************P#340710
//FLCOPY   EXEC PGM=SORT,REGION=1024K                                   P#340710
//SYSPRINT DD  SYSOUT=*                                                 P#340710
//SYSOUT DD SYSOUT=*
//SORTIN   DD  DSN=P11.FRLTC10.LCS.LP.UPLOAD.MFT,DISP=SHR               P#340710
//SORTOUT   DD  DSN=P11.FRLTC$10.LCS.LP.UPLOAD(+1),                     P#340710
//             DISP=(,CATLG,DELETE),                                    P#340710
//             DCB=(RECFM=FB,LRECL=1923,BLKSIZE=0),                     P#340710
//             SPACE=(TRK,(6000,300),RLSE)                              P#340710
//*                                                                     P#340710
//SYSIN DD *
  SORT FIELDS=COPY
/*
//*********************************************************************         
//* DELETE COMBINED DATASET FOR LCS LIFEPRO UPLOAD FILES                        
//*********************************************************************         
//P010     EXEC PGM=IDCAMS                                                      
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=&CTCQ(FRLTC102),DISP=SHR                                     
//*********************************************************************         
//* GENER ALL LCS LIFEPRO UPLOAD FILES                                          
//* INTO A SINGLE COMBINED DATASET                                              
//*********************************************************************         
//*                                                                             
//         IF P010.RC <= 8 THEN                                                 
//*                                                                             
//P020     EXEC PGM=IEBGENER                                                    
//*SYSUT1 IS A GDG BASE                                                         
//SYSUT1   DD  DSN=&P11Q..FRLTC$10.LCS.LP.UPLOAD,                               
//             DISP=SHR                                                         
//SYSUT2   DD  DSN=&P11Q..FRLTC$10.LCS.LP.CMB.FILE,                     1JAN26             
//             DISP=(NEW,CATLG,DELETE),                                         
//             SPACE=(TRK,(500,50),RLSE),                                       
//*            DCB=(RECFM=FB,LRECL=1709,BLKSIZE=0)                              
//*            DCB=(RECFM=FB,LRECL=1729,BLKSIZE=0)                              
//             DCB=(RECFM=FB,LRECL=1923,BLKSIZE=0)                              
//SYSIN    DD  DUMMY                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//* 
//STEP01   EXEC PGM=SORT                                                1JAN26
//SORTIN   DD DSN=&P11Q..FRLTC$10.LCS.LP.CMB.FILE,                      1JAN26
//         DISP=SHR                                                     1JAN26
//SORTOUT  DD DSN=&P11Q..FRLTC$10.LCS.LP.CMB,                           1JAN26
//         DISP=(NEW,CATLG,DELETE),                                     1JAN26
//         DCB=(*.SORTIN)                                               1JAN26
//SYSPRINT DD SYSOUT=*                                                  1JAN26
//SYSOUT DD SYSOUT=*                                                    1JAN26
//SYSIN DD *                                                            1JAN26
  OMIT COND=(03,09,CH,EQ,C'009125140')                                  1JAN26
  SORT FIELDS=COPY                                                      1JAN26                                                     
//*                                                                     1JAN26 
//STEP02   EXEC PGM=SORT                                                1JAN26
//SORTIN   DD DSN=&P11Q..FRLTC$10.LCS.LP.CMB.FILE,                      1JAN26
//         DISP=SHR                                                     1JAN26
//SORTOUT  DD DSN=&P11Q..FRLTC$10.LCS.LP.CMB.POLICY,                    1JAN26
//         DISP=(NEW,CATLG,DELETE),                                     1JAN26
//         DCB=(*.SORTIN)                                               1JAN26
//SYSPRINT DD SYSOUT=*                                                  1JAN26
//SYSOUT DD SYSOUT=*                                                    1JAN26
//SYSIN DD *                                                            1JAN26
  INCLUDE COND=(03,09,CH,EQ,C'009125140')                               1JAN26
  SORT FIELDS=COPY                                                      1JAN26         
//*                                                                     1JAN26            
//STEP03     EXEC PGM=IDCAMS                                            1JAN26        
//INDD   DD  DSN=&P11Q..FRLTC$10.LCS.LP.CMB.POLICY,                     1JAN26             
//             DISP=SHR                                                 1JAN26        
//*                                                                     1JAN26      
//SYSIN DD *                                                            1JAN26
  PRINT INFILE(INDD) COUNT(1)                                           1JAN26   
/*                                                                      1JAN26
//         IF STEP03.RC = 0 THEN                                        1JAN26   
//EMAIL    EXEC PGM=XMITIP                                              1JAN26             
//*SYSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                             1JAN26                                    
//SYSIN    DD DUMMY                                                     1JAN26        
//SYSPRINT DD SYSOUT=*                                                  1JAN26        
//SYSTSPRT DD SYSOUT=*                                                  1JAN26        
//SYSTSIN  DD *                                                         1JAN26
  %XMITIP ("AY SUPPORT"<usdev_ay_lcs@jhancock.com>   -                  1JAN26
         "SUMON,DAS" <Suman_S_Das@jhancock.com>   -                     1JAN26 
         "NANDHINI,SAMPATH" <Nandhini_Sampath@jhancock.com> -  		    1JAN26     
         "MITALI,DOSHI"<Mitali_Doshi@jhancock.com>)  -                  1JAN26
        FROM ( "SUPPORT"<usdev_ay_lcs@jhancock.com> ) -                 1JAN26
        MSGDD MSGTXT -                                                  1JAN26
        SUBJECT "FRLTC$10 POLICY 009125140 REMOVED"                     1JAN26                                                              
/*                                                                      1JAN26
//MSGTXT   DD *                                                         1JAN26
 Issue policy 009125140 is removed from file P11.FRLTC$10.LCS.LP.CMB.   1JAN26               
/*                                                                      1JAN26
//         ENDIF                                                        1JAN26
//         ENDIF                                                                
//*                                                                             
//*********************************************************************         
//* CHECK TO SEE LCS LIFEPRO UPLOAD COMBINED DATASET IS EMPTY                   
//*********************************************************************         
//*                                                                             
//         IF P020.RC = 0 THEN                                                  
//*                                                                             
//P030     EXEC PGM=IDCAMS                                                    
//INDD   DD  DSN=&P11Q..FRLTC$10.LCS.LP.CMB,                                  
//             DISP=SHR                                                         
//*  
//SYSIN DD *
  PRINT INFILE(INDD) COUNT(1)
/*
//         ENDIF                                                                
//*                                                                             
//*********************************************************************         
//* EXECUTE LIFEPRO TO LCS INTERFACE                                            
//* IF LCS LIFEPRO UPLOAD COMBINED DATASET IS NOT EMPTY                         
//*********************************************************************         
//*                                                                             
//         IF (P030.RC = 0) THEN                  
//*                                                                             
//P040     EXEC PGM=LT00008C,PARM='&CYCLEDT'                                    
//*STEPLIB  DD  DSN=SYS2.RLTC.LINKLIB,                                          
//*             DISP=SHR                                                        
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,                                           
//             DISP=SHR                                                         
//         DD  DSN=SYS2.COMM.LINKLIB,                                           
//             DISP=SHR                                                         
//         DD  DSN=SYSPROD.CEE.SCEERUN,                                         
//             DISP=SHR                                                         
//IN01     DD  DSN=&P11Q..FRLTC$10.LCS.LP.CMB,                                  
//             DISP=SHR                                                         
//OUT01    DD  DSN=&P11Q..FRLTC$10.LPTOLCS.UNJAMMED(+1),                        
//             DISP=(NEW,CATLG,DELETE),                                         
//             SPACE=(TRK,(15000,100),RLSE),                                    
//             DCB=(MODELDCB,RECFM=FB,LRECL=13892,BLKSIZE=0)                    
//OUT02    DD  DSN=&P12Q..FRLTC$10.LPTOLCS.CONTROL(+1),                         
//             DISP=(NEW,CATLG,DELETE),                                         
//             SPACE=(TRK,(1,1),RLSE),                                          
//             DCB=(MODELDCB,RECFM=FB,LRECL=80,BLKSIZE=0)                       
//MASTOUTS DD  DSN=&&TEMP,                                 
//             DISP=(NEW,CATLG,DELETE),                                         
//             SPACE=(TRK,(900,90),RLSE),                                       
//             DCB=(LRECL=4249,RECFM=VB,BLKSIZE=0)                              
//SYSOUT   DD  SYSOUT=*                                                         
//SYSABOUT DD  SYSOUT=*                                                         
//SYSDBOUT DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*   
//SORT     EXEC PGM=SORT
//SORTIN   DD  DSN=&&TEMP,DISP=(OLD,DELETE,KEEP)
//SORTOUT  DD  DSN=&P11Q..FRLTC$10.LPTOLCS(+1),
//             DISP=(,CATLG,DELETE),
//             SPACE=(CYL,(60,25),RLSE),
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)
//SYSOUT   DD  SYSOUT=*
//SYSPRINT DD  SYSOUT=*
//SYSIN    DD  *
      SORT FIELDS=COPY,SKIPREC=1
//*
//         ENDIF                                                                
//*                                                                             
//*********************************************************************         
//* DELETE ALL GENERATIONS IN GDG BASE                                          
//* OF LCS LIFEPRO UPLOAD DATASETS                                              
//*********************************************************************         
//P050     EXEC PGM=IDCAMS                                                      
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=&CTCQ(FRLTC103),DISP=SHR                                     
//*********************************************************************         
//* CREATE A NULL GENERATION 1 IN GDG BASE                                      
//* OF LCS LIFEPRO UPLOAD DATASET                                               
//*********************************************************************         
//P060     EXEC PGM=IEBGENER                                                    
//*042004 start                                                                 
//*YSUT1   DD  DUMMY,DCB=(MODELDCB,RECFM=FB,LRECL=1709,DSORG=PS)                
//*YSUT1   DD  DUMMY,DCB=(MODELDCB,RECFM=FB,LRECL=1729,DSORG=PS)                
//SYSUT1   DD  DUMMY,DCB=(MODELDCB,RECFM=FB,LRECL=1923,DSORG=PS)                
//*042004 end                                                                   
//SYSUT2   DD  DSN=&P11Q..FRLTC$10.LCS.LP.UPLOAD(+1),                           
//             DISP=(NEW,CATLG,DELETE),                                         
//             SPACE=(TRK,(500,50),RLSE),                                       
//*            DCB=(MODELDCB,RECFM=FB,LRECL=1709,BLKSIZE=0)                     
//*            DCB=(MODELDCB,RECFM=FB,LRECL=1729,BLKSIZE=0)                     
//             DCB=(MODELDCB,RECFM=FB,LRECL=1923,BLKSIZE=0)                     
//SYSIN    DD  DUMMY                                                            
//SYSPRINT DD  SYSOUT=*                                                         
//*********************************************************************         
//* BACKUP INPUT DATASET TO LCS INTERFACE                                       
//*********************************************************************         
//P070     EXEC PGM=IEBGENER                                                    
//SYSPRINT DD SYSOUT=*                                                          
//SYSIN    DD DUMMY,DCB=BLKSIZE=80                                              
//SYSUT1   DD DSN=&P11Q..FRLTC$10.LCS.LP.CMB,                                   
//            DISP=(OLD,DELETE,KEEP)                                            
//SYSUT2   DD DSN=&P11Q..FRLTC$10.LCS.LP.CMB.BKUP(+1),                          
//            DISP=(NEW,CATLG,DELETE),                                          
//            SPACE=(TRK,(500,50),RLSE),                                        
//*           DCB=(MODELDCB,RECFM=FB,LRECL=1709,BLKSIZE=0)                      
//*           DCB=(MODELDCB,RECFM=FB,LRECL=1729,BLKSIZE=0)                      
//            DCB=(MODELDCB,RECFM=FB,LRECL=1923,BLKSIZE=0)                      
//**********************************************************************        
//* FILE TRANSFER - MAINFRAME TO SERVER                                         
//**********************************************************************        
//*FTP02    EXEC  PGM=FTP,REGION=4096K,                                 P#340710
//*         PARM='mjhpfelix (EXIT'                                      P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P12.FRLTCXXX.NETRC,DISP=SHR                         P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*SYSUDUMP DD  SYSOUT=D                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.RLTC.CTCLIB(FRLTC104),DISP=SHR                 P#340710
//**********************************************************************        
//* FILE TRANSFER - FAILURE CHECK                                               
//**********************************************************************        
//*                                                                             
//*        IF FTP02.RC > 0 THEN                                         P#340710
//*                                                                             
//*--------------------------------------------------------------------         
//* ABEND JOB                                                                   
//*--------------------------------------------------------------------         
//*FTP02F   EXEC PGM=RCGEN,PARM='U0001'                                 P#340710
//*                                                                             
//*         ENDIF                                                       P#340710
//*                                                                             
//**********************************************************************P#340710
//**         DELETE THE FTP FILE P11.FRLTC10.LCS.LP.UPLOAD.MFT          P#340710
//**********************************************************************P#340710
//DELETE1  EXEC PGM=IEFBR14                                             P#340710
//SYSPRINT DD SYSOUT=*                                                  P#340710
//SYSUT1   DD DSN=P11.FRLTC10.LCS.LP.UPLOAD.MFT,                        P#340710
//         DISP=(OLD,DELETE,KEEP),                                      P#340710
//         SPACE=(TRK,(1,1),RLSE)                                       P#340710
//**********************************************************************P#340710
//* FILE Delete   - FAILURE CHECK                                       P#340710
//**********************************************************************P#340710
//*                                                                     P#340710
//         IF DELETE1.RC > 0 THEN                                       P#340710
//*                                                                     P#340710
//*-------------------------------------------------------------------- P#340710
//* ABEND JOB                                                           P#340710
//*-------------------------------------------------------------------- P#340710
//DELETE1F EXEC PGM=RCGEN,PARM='U0001'                                  P#340710
//*                                                                     P#340710
//         ENDIF                                                        P#340710
//*                                                                     P#340710
//*********************************************************************         
//* E-MAIL STATUS OF JOB - SUCCESS                                              
//*********************************************************************         
//EMAIL    EXEC PGM=XMITIP                                                   
//*SYSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                                     
//SYSIN    DD DUMMY                                                             
//SYSPRINT DD SYSOUT=*                                                          
//SYSTSPRT DD SYSOUT=*                                                          
//SYSTSIN  DD DSN=&CTCQ(FRLTC10Y),                                              
//         DISP=SHR                                                             
//MSGTXT   DD DSN=&CTCQ(FRLTC10Z),                                              
//         DISP=SHR                                                             
