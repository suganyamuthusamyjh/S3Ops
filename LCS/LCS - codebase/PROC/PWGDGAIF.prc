//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGDGAIF                                                   *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGDG$01                                          *        
//*                                                                    *        
//*  APPLICATION: GAIF UPDATE                                          *        
//*                                                                    *        
//*  WHEN RUN:  DAILY JOB                                              *        
//*                                                                    *        
//*  PROJECT MANAGER: NADINE LEBRANTI                                  *        
//*                                                                    *        
//*  FUNCTION:  UPDATE GAIF FILE                                       *        
//*                                                                    *        
//*---------------------------------------------------------------------        
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY                  REASON                            
//*  --------  --------  -----------    ------------------------                
//*  07/15/19   P#340710 RABINDRA       MFT SET UP CHANGE FOR MFT       P#340710
//*                                     PROJECT FOR FTP STEP FTPGET     P#340710
//*                                                                    *        
//*  07/13/18   340710   MOHAPAB        MFT CHANGES                     P#340710
//*                                                                     P#340710
//*  11/26/09   09-56601 SHRISHANT      ADDED RCGEN STEP FOR THE       *SD056601
//*                                     FTP STEP.                      *SD056601
//*                                                                     RAINCODE
//* 08/10/23   RAINCODE  INFOSYS       REPLACED SCUP WITH SORT AND IMAGERAINCODE
//*                                    COPY WITH POWERSHELL SCRIPT      RAINCODE
//********************************************************************  P#454138
//*11/02/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  PRATEEK    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (SRIVPRA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//******************************************************************    RAINCODE
//* CATALOG THE INBOUND FTP FILE                                   *    RAINCODE
//******************************************************************    RAINCODE
//FTPINBND  EXEC FTPINBND,                                              RAINCODE
//          FTPFILEI=P12.PWGDG$01.INPUT.DATA(+1),                       RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=P12.PWGDG$01.INPUT.DATA(+1),                       RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECL=80                                                    RAINCODE
//*                                                                     RAINCODE
//********************************************************************  P#144719
//*                                                                             
//*SCUP1   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                        P#340710
//*SYSPRINT DD SYSOUT=*                                                 P#340710
//*SYSUT1   DD DUMMY                                                    P#340710
//*SYSUT2   DD DSN=P12.PWGDG$01.INPUT.DATA(+1),                         P#340710
//*            DISP=(NEW,CATLG,DELETE),                                 P#340710
//*            SPACE=(TRK,(1,1),RLSE),                                  P#340710
//*            DCB=(MODELDCB,DSORG=PS,LRECL=80,RECFM=FB)                P#340710
//*                                                                             
//*********************************************************************         
//* FTP STEP TO GET THE FILE AUTO_GAIF_UPDATE.CSV  FROM THE FELIX     *         
//* THIS FILE CONTAINS DETAIL TO UPDATE GAIF FILE                     *         
//*********************************************************************         
//*FTPGET   EXEC PGM=FTP,REGION=2048K,PARM='FELIX  (EXIT'               P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=P12.PWMD0$01.MFCP.NETRC,DISP=SHR                    P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(PWGDG011),DISP=SHR                 P#340710
//*                                                                             
//FTPPUT   EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWGDG011)                             P#340710
//*                                                                     P#340710
//*RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,FTPGET),PARM='U999'                P#340710
//RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,FTPPUT.MFTPROD),PARM='U999'         P#340710
//*********************************************************************         
//* BACK UP OF THE CHANNEL FILE                                                 
//*********************************************************************         
//IDCAMS3  EXEC PGM=IDCAMS,REGION=2048K                                         
//SYSPRINT DD  SYSOUT=*                                                         
//DD1      DD  DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                                
//DD2      DD  DSN=P12.PWGDG$01.CHANNEL.LOOKUP.BKUP(+1),                        
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(RECFM=FB,LRECL=100),                                        
//             SPACE=(CYL,(25,2),RLSE)                                          
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGDG013),DISP=SHR                           
//*******************************************************************           
//*                                                                             
//PWGW0165 EXEC PGM=PWGAIFPG,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*INPUT    DD  DSN=P12.PWGDG$01.INPUT.DATA(+1),DISP=SHR                P#340710
//*INPUT    DD  DSN=P12.PWGDG$01.INPUT.DATA(0),DISP=SHR                 RAINCODE
//INPUT    DD  DSN=P12.PWGDG$01.INPUT.DATA(+1),DISP=SHR                 RAINCODE
//OUTPUT   DD  DSN=P12.PWGDG$01.WRGF(+1),                                       
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE)                                         
//ERRRPT   DD  DSN=P12.PWGDG$01.INVALID.REC(+1),                                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(30,30),RLSE)                                         
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                            
//CHANNEL  DD  DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                                
//*                                                                             
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*---------------------------------------------------------------------        
//*VERIFY  STEP FOR THE VSAM CLUSTER GAIF FILE                                  
//*---------------------------------------------------------------------        
//VERWR001 EXEC PGM=IDCAMS,REGION=320K                                          
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG 
//*---------------------------------------------------------------------        
//*VERIFY  STEP FOR THE VSAM CLUSTER CHANNEL FILE                               
//*---------------------------------------------------------------------        
//VERCHANL EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(PWGDCHNL),DISP=SHR                           
//*                                                                             
//**********************************************************************        
//PNOWGFIN EXEC PGM=PNOWGFIN,PARM='N',REGION=4096K                              
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//INGAIF   DD  DSN=P12.PWGDG$01.WRGF(+1),DISP=SHR                               
//OUTGAIF  DD  DSN=P12.PWGDG$01.WRUC.T,DISP=(,CATLG,DELETE),                    
//*            UNIT=DISK,                                               RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(8,8),RLSE),                                          
//             DCB=(RECFM=FBS,LRECL=84,DSORG=PS)                                
//*                                                                             
//SYSPRINT DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//**********************************************************************        
//GAIFSRT  EXEC PGM=SORT,REGION=2432K                                           
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SORTIN   DD  DSN=P12.PWGDG$01.WRUC.T,DISP=(OLD,DELETE,KEEP)                   
//SORTOUT  DD  DSN=P12.PWGDG$01.WR0C(+1),DISP=(,CATLG,DELETE),                  
//             SPACE=(TRK,(35,35),RLSE),                                        
//             DCB=(MODELDCB,RECFM=FBS,LRECL=84,DSORG=PS)                       
//*SORTWK01 DD  UNIT=DISK,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//*SORTWK02 DD  UNIT=DISK,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//*SORTWK03 DD  UNIT=DISK,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//*SORTWK04 DD  UNIT=DISK,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//*SORTWK05 DD  UNIT=DISK,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//*SORTWK06 DD  UNIT=DISK,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//*---------------------------------------------------------------------RAINCODE
//* REPLACED UNIT=DISK WITH UNIT=SYSDA                                  RAINCODE
//*---------------------------------------------------------------------RAINCODE
//SORTWK01 DD  UNIT=SYSDA,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//SORTWK02 DD  UNIT=SYSDA,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//SORTWK03 DD  UNIT=SYSDA,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//SORTWK04 DD  UNIT=SYSDA,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//SORTWK05 DD  UNIT=SYSDA,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//SORTWK06 DD  UNIT=SYSDA,SPACE=(TRK,(034),,CONTIG)                     RAINCODE
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(GAIFSORT),DISP=SHR                          
//*******************************************************************           
//***                                                                           
//*******************************************************************           
//PWFRG0A  EXEC PGM=PNOWF004,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=(OLD,KEEP)                     
//UPDATE   DD  DSN=P12.PWGDG$01.WR0C(+1),DISP=OLD                               
//OUTLIST  DD  DSN=P12.PWGDG$01.WRGL1(+1),DISP=(,CATLG,DELETE),                 
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                      RAINCODE
//*             DCB=(MODELDCB,RECFM=FBS,LRECL=133,DSORG=PS)              RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=134,DSORG=PS)                RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//*DELETE/DEFINE STEP FOR VISS2.PWFRG$00.WR00D.Y2K -- ONLY IF ABEND             
//*---------------------------------------------------------------------        
//DEFWR001 EXEC PGM=IDCAMS,REGION=128K,COND=ONLY                                
//SYSPRINT DD  SYSOUT=*                                                         
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VCWR00T2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VCWR00T2),DISP=SHR                   C090MIG 
//*---------------------------------------------------------------------        
//*REPRO  STEP FOR THE VSAM CLUSTER  -- ONLY IF ABEND OCCURS                    
//*---------------------------------------------------------------------        
//REPWR001 EXEC PGM=IDCAMS,REGION=128K,COND=ONLY                                
//SYSPRINT DD  SYSOUT=*                                                         
//INDD    DD  DSN=P11.PWFRG$00.WR00(0),DISP=OLD                                 
//OUTDD   DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=OLD                             
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWR00T2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWR00T2),DISP=SHR                   C090MIG 
//*---------------------------------------------------------------------        
//*VERIFY  STEP FOR THE VSAM CLUSTER                                            
//*---------------------------------------------------------------------        
//VERWR002 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG 
//*-------------------------------------------------------------------          
//PWFRG0B  EXEC PGM=PNOWG006,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=OLD                            
//*UNSORTED DD  DSN=P12.PWGDG$01.GAIF.T,UNIT=DISK,                      RAINCODE
//UNSORTED DD  DSN=P12.PWGDG$01.GAIF.T,UNIT=SYSDA,                      RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(5,5),RLSE),DCB=BLKSIZE=0                             
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*---------------------------------------------------------------------        
//*VERIFY  STEP FOR THE VSAM CLUSTER -- ONLY IF ABEND                           
//*---------------------------------------------------------------------        
//VERWR002 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG 
//*---------------------------------------------------------------------        
//*  DELETE DSN P12.PWGDG$01.GAIF                                               
//*---------------------------------------------------------------------        
//PWFRBCS1 EXEC PGM=IDCAMS,REGION=256K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGDG012),DISP=SHR                          
//*---------------------------------------------------------------------        
//*  SCUP P12.PWGDG$01.GAIF.T TO P12.PWGDG$01.GAIF                              
//*---------------------------------------------------------------------        
//*PWFRBCS2 EXEC PGM=SCUP,PARM='SELECT',REGION=320K                     RAINCODE
//*SYSUT1   DD  DSN=P12.PWGDG$01.GAIF.T,DISP=SHR                        RAINCODE
//*SYSUT2   DD  DSN=P12.PWGDG$01.GAIF,                                  RAINCODE
//*             DISP=(,CATLG,DELETE),                                   RAINCODE
//*             LABEL=(,SUL),                                           RAINCODE
//*             DCB=(LRECL=46,RECFM=FB),                                RAINCODE
//*             SPACE=(TRK,(5,5),RLSE)                                  RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUDUMP DD  SYSOUT=D                                                RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE SCUP WITH SORT                                       RAINCODE
//**********************************************************************RAINCODE
//PWFRBCS2 EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=P12.PWGDG$01.GAIF.T,DISP=SHR                         RAINCODE
//SORTOUT  DD  DSN=P12.PWGDG$01.GAIF,                                   RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             LABEL=(,SUL),                                            RAINCODE
//             DCB=(LRECL=46,RECFM=FB),                                 RAINCODE
//             SPACE=(TRK,(5,5),RLSE)                                   RAINCODE
//SYSIN  DD *                                                           RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//*                                                                             
//*---------------------------------------------------------------------P#340710
//*  FTP P12.PWGDG$01.GAIF TO SYSA VIA MFT                              P#340710
//*---------------------------------------------------------------------P#340710
//*                                                                     P#340710
//FTP01   EXEC FTPSMFTP,REGION=2048K,COND=(0,NE,PWGDG$01.PWFRBCS2),     P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(PWGDG014)                             P#340710
//*                                                                     P#340710
//*---------------------------------------------------------------------        
//* LOAD GAIF DATA TO DB2 TABLE (COMM_GAIF)                                     
//*---------------------------------------------------------------------        
//LOAD1 EXEC DB2JPLOA,SIZE=4096K,SYSTEM='DB21',                                 
//          UID='ACCTLOAD',                                                     
//          SYSREC='P12.PWGDG$01.GAIF.T',                                       
//          SYSERR='P12.PWGDG$01.GAIF.SYSERR.T',                                
//          SYSMAP='P12.PWGDG$01.GAIF.SYSMAP.T',                                
//          SYSDISC='P12.PWGDG$01.GAIF.SYSDISC.T',                              
//          SYSUT1='P12.PWGDG$01.GAIF.SYSUT1.T',                                
//          SORTOUT='P12.PWGDG$01.GAIF.SORTOUT.T'                               
//DSNUPROC.SYSIN DD  DSN=SYS2.COMM.CTCLIB(GAIFPNCH),DISP=SHR                    
//*                                                                             
//*---------------------------------------------------------------------        
//*---------------------------------------------------------------------        
//**********************************************************************        
//*  IMAGE COPY OF COMM_GAIF                                                    
//**********************************************************************        
//*GAIFIMG1 EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=GAIFIMG,                                            RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(CMSCI104)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(CMSCI1M4)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP103.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(800,100),RLSE),DCB=(MODELDCB)     RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP103.FIC.CPY(+1),          RAINCODE
//**    DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,DCB=(MODELDCB),                        RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//**********************************************************************RAINCODE
//* REPLACED IMAGE COPY ABOVE WITH POWERSHELL SCRIPT                    RAINCODE
//**********************************************************************RAINCODE
//GAIFIMG1 EXEC PGM=BKUPDB,PARM='CMS.COMM_GAIF'                         RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//PWFRG0C  EXEC PGM=PNOWG007,REGION=4096K,COND=(4,LT)                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTED   DD  DSN=P12.PWGDG$01.GAIF.T,DISP=(OLD,DELETE,KEEP)                   
//OUTLIST  DD  DSN=P12.PWGDG$01.WRGL2(+1),DISP=(,CATLG,DELETE),                 
//*            UNIT=PRINT,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FBS,LRECL=134,DSORG=PS)              RAINCODE
//*                                                                             
//*---------------------------------------------------------------------        
//* BACKUP THE VSAM/GAIF DATABASE TO TAPE                                       
//*---------------------------------------------------------------------        
//REPWR002 EXEC PGM=IDCAMS,REGION=128K,COND=(4,LT)                              
//SYSPRINT DD  SYSOUT=*                                                         
//INDD    DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                             
//OUTDD   DD  DSN=P11.PWFRG$00.WR00(+1),DISP=(,CATLG,DELETE),                   
//             UNIT=TAPEA,                                                      
//             DCB=(MODELDCB,RECFM=F,LRECL=8602)                                
//*YSIN    DD  DSN=SYS2.VSAM.COPYLIB(VRWR00T2),DISP=SHR                 C090MIG 
//SYSIN    DD  DSN=SYS2.ESD.CTCLIB(VRWR00T2),DISP=SHR                   C090MIG 
//********************************************************************          
//*                                                                             
//PWGW0165 EXEC PGM=PWGAIFER,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//INPUT    DD  DSN=P12.PWGDG$01.INVALID.REC(+1),DISP=SHR                        
//         DD  DSN=P12.PWGDG$01.WRGL1(+1),DISP=SHR                              
//OUTPUT   DD  DSN=P12.PWGDG$01.ERROR.REPORT(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//*            UNIT=PRINT,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE)                      RAINCODE
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*                                                                             
//*                                                                             
//********************************************************************          
//*                                                                             
//EOJCHECK EXEC PGM=RCGEN,COND=(4,GE),PARM='U0999'                              
//*                                                                             
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*********************************************************************         
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGDIP01',              
//         PFIX1='VDEB2.PWGDG$01',RUN='PWGDCD01',SYSOUT='*',                    
//         PFIX2='P12.PWGDG$01'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGDG$01),FREE=CLOSE                           
//*                                                                             
//**********************************************************************        
//* RIS1L291(WRGL2) GA AGENT'S INFORMATION JOURNAL (GAIF)              *        
//**********************************************************************        
//INFOPAC.RIS1L923  DD  DSN=P12.PWGDG$01.ERROR.REPORT(+1),DISP=SHR              
//INFOPAC.RIS1L924  DD  DSN=P12.PWGDG$01.WRGL2(+1),DISP=SHR                     
//*                                                                             
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *                   
//* OPERATOR FOR RCGEN1:                                                        
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE                 
//* NOTIFY SWAT/OWNERS THAT PWGDG$01 ENCOUNTERED PROBLEMS                       
//* IN THE IDCAMS/INFOPAC STEPS.                                                
//*                                                                             
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'                
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGDG$01.ERROR.REPORT(+1),                           P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//**********************************************************************P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGDG$01.WRGL2(+1),                                  P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENIP2 EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//*=====================================================================        
