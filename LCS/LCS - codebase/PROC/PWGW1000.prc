//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWGW1000, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWGW0$10                                          *        
//*                                                                    *        
//*  APPLICATION: WEEKLY COMMISSIONS - M DEFERRED                      *        
//*                                                                    *        
//*  WHEN RUN:  WEEKLY, ON FRIDAY                                      *        
//*                                                                    *        
//*  PROJECT LEADER:  GUITY PENSZYNSKI                                 *        
//*                                                                    *        
//*  FUNCTION:  UPDATE M DEFERRED COMMISSION DATABASE                  *        
//*                                                                    *        
//**********************************************************************        
//************************MODIFICATION LOG *****************************        
//* PR#       DATE        MODIFIED BY             COMMENTS             *        
//*====================================================================*        
//* PM458803  03/12/2021  COGNIZANT -      PROJECT: @LAST CONVERSION   *AS458803
//*                       ANKANA SAHA      INTEGRATION(#458803)        *AS458803
//*                       (SAHAANK)      - LCS CHANGES TO INCLUDE PMAC *AS458803
//*                                        MDEFFERED FILE              *AS458803
//* 02-01304 12/01/2003   S. JOHNSON         INSTALL                   *        
//* PM250973 10/15/2015   SNEHA              CHANGED THE COND CODE     PM250973 
//*                                          IN RCGEN STEP FOR INFOPAC PM250973 
//**********************************************************************        
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//* RAINCODE 08/09/2023 INFOSYS        AS PART OF RAINCODE MIGRATION,   RAINCODE
//*                                    REPLACED SCUP WITH SORT AND IMAGERAINCODE
//*                                    COPY STEOP WITH POWERSHELL SCRIPTRAINCODE
//*                                    AND REMOVED REORG STEPS AS IT IS RAINCODE
//*                                    BUILT INSIDE SQLMI               RAINCODE
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//*                                                                             
//**********************************************************************        
//*****      MAKE IMAGE COPY OF THE 'COMMHIST' TABLE                            
//**********************************************************************        
//*****                                                                         
//*HISTIMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=CMSAP106,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(DCOMI106)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(DCOMI1M6)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP106.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(2500,300),RLSE),DCB=(MODELDCB)    RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP106.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=1,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN)                                                   RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE STEP WITH NEW POWERSHELL SCRIPT                      RAINCODE
//**********************************************************************RAINCODE
//BKUPSTE1 EXEC PGM=BKUPDB,PARM='CMS.TDCOM_COMMHIST'                    RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                     RAINCODE
//*                                                                     RAINCODE
//**********************************************************************        
//*****      MAKE IMAGE COPY OF THE 'DEFAGENT' TABLE                            
//**********************************************************************        
//*****                                                                         
//*AGNTIMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=CMSAP107,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(DCOMI107)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(DCOMI1M7)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP107.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(250,75),RLSE),DCB=(MODELDCB)      RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP107.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=2,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN,REF=*.HISTIMG.DSNUPROC.RECCOPY)                    RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE STEP WITH NEW POWERSHELL SCRIPT                      RAINCODE
//**********************************************************************RAINCODE
//BKUPSTE2 EXEC PGM=BKUPDB,PARM='CMS.TDCOM_DEFAGENT'                    RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                             
//**********************************************************************        
//*****      MAKE IMAGE COPY OF THE 'DEFERAMT' TABLE                            
//**********************************************************************        
//*****                                                                         
//*DEFRIMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=CMSAP108,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(DCOMI108)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(DCOMI1M8)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP108.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(750,75),RLSE),DCB=(MODELDCB)      RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP108.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=3,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN,REF=*.AGNTIMG.DSNUPROC.RECCOPY)                    RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE STEP WITH NEW POWERSHELL SCRIPT                      RAINCODE
//**********************************************************************RAINCODE
//BKUPSTE3 EXEC PGM=BKUPDB,PARM='CMS.TDCOM_DEFERAMT'                    RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                             
//**********************************************************************        
//*****      MAKE IMAGE COPY OF THE 'DEFTOTAL' TABLE                            
//**********************************************************************        
//*****                                                                         
//*TOTSIMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=CMSAP109,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(DCOMI109)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(DCOMI1M9)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP109.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(750,75),RLSE),DCB=(MODELDCB)      RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP109.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=4,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN,REF=*.DEFRIMG.DSNUPROC.RECCOPY)                    RAINCODE
//**********************************************************************RAINCODE
//* REPLACED ABOVE STEP WITH NEW POWERSHELL SCRIPT                      RAINCODE
//**********************************************************************RAINCODE
//BKUPSTE4 EXEC PGM=BKUPDB,PARM='CMS.TDCOM_DEFTOTAL'                    RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//*                                                                             
//**********************************************************************        
//*****      MAKE IMAGE COPY OF THE 'DEFERCAP' TABLE                            
//**********************************************************************        
//*****                                                                         
//*CAPSIMG  EXEC DB2JPCP2,                                              RAINCODE
//*             SYSTEM=DB21,                                            RAINCODE
//*             UID=CMSAP110,                                           RAINCODE
//*             SYSIN='SYS2.COMM.CTCLIB(DCOMI110)',                     RAINCODE
//*             MSYSIN='SYS2.COMM.CTCLIB(DCOMI1MA)'                     RAINCODE
//*DSNUPROC.SYSCOPY DD DSN=DB21.CMSDBP10.CMSAP110.FIC(+1),              RAINCODE
//*         DISP=(,CATLG),SPACE=(TRK,(750,75),RLSE),DCB=(MODELDCB)      RAINCODE
//*DSNUPROC.RECCOPY DD DSN=DB21.CMSDBP10.CMSAP110.FIC.CPY(+1),          RAINCODE
//*     DISP=(,CATLG),UNIT=TAPEA,LABEL=5,DCB=(MODELDCB),                RAINCODE
//*     VOL=(,RETAIN,REF=*.TOTSIMG.DSNUPROC.RECCOPY)                    RAINCODE
//*****                                                                         
//*                                                                             
//**********************************************************************RAINCODE
//* REPLACED ABOVE STEP WITH NEW POWERSHELL SCRIPT                      RAINCODE
//**********************************************************************RAINCODE
//BKUPSTE5 EXEC PGM=BKUPDB,PARM='CMS.TDCOM_DEFERCAP'                    RAINCODE
//SYSOUT DD SYSOUT=*                                                    RAINCODE
//**********************************************************************        
//*****                                                                         
//*****  CLEANUP DATASET                                                        
//*****                                                                         
//CLEANUP1 EXEC PGM=IDCAMS,REGION=512K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW1001),DISP=SHR                          
//*                                                                             
//******************************************************************    RAINCODE
//* CATALOG THE INBOUND FTP FILE                                   *    RAINCODE
//******************************************************************    RAINCODE
//FTPINBND  EXEC FTPINBND,                                              RAINCODE
//          FTPFILEI=P12.PWGW0$10.PMACMDEF.WMSTT2(+1),                  RAINCODE
//          APP=COMM,                                                   RAINCODE
//          FTPFILEO=P12.PWGW0$10.PMACMDEF.WMSTT2(+1),                  RAINCODE
//          RECFM=FB,                                                   RAINCODE
//          LRECL=183                                                   RAINCODE
//*                                                                     RAINCODE
//**********************************************************************AS458803
//* BACKUP P12.PWGW0$10.PMACMDEF.WMSTT2 TO P12.PWGW0$10.BKUPMDEF.WMSTT2 AS458803
//**********************************************************************AS458803
//SCUPBKP  EXEC PGM=SORT,REGION=64K                                     AS458803
//SORTIN   DD DSN=P12.PWGW0$10.PMACMDEF.WMSTT2(0),DISP=SHR              AS458803
//SORTOUT  DD DSN=P12.PWGW0$10.BKUPMDEF.WMSTT2(+1),                     AS458803
//             DISP=(,CATLG,CATLG),                                     AS458803
//             SPACE=(TRK,(50,50),RLSE),                                AS458803
//             DCB=(LRECL=183,DSORG=PS,RECFM=FB)                        AS458803
//SYSPRINT DD  SYSOUT=*                                                 AS458803
//SYSOUT   DD  SYSOUT=*                                                         
//SYSIN    DD *                                                                 
   SORT FIELDS=COPY                                                             
/*                                                                              
//*                                                                     AS458803
//********************************************************************* AS458803
//* FORMAT THE COMMA DELIMITED PMAC MDEFERRED  FILE RECEIVED VIA MFT    AS458803
//* FROM PMAC SYSTEM TO DESIRED FORMAT IN LCS SYSTEM.                   AS458803
//**********************************************************************AS458803
//FORMTUR1 EXEC PGM=FORMMDEF,REGION=4M,COND=(4,LT)                      AS458803
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AS458803
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AS458803
//SYSPRINT DD  SYSOUT=*                                                 AS458803
//INMDEF   DD  DSN=P12.PWGW0$10.PMACMDEF.WMSTT2(+0),DISP=SHR            AS458803
//OUTMDEF  DD  DSN=P12.PWGW0$10.PMACMDEF.OUT.WMSTT2(+1),                AS458803
//             DISP=(,CATLG,DELETE),                                    AS458803
//*             UNIT=PROD1,SPACE=(TRK,(50,50),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(50,50),RLSE),                     RAINCODE
//             DCB=(MODELDCB,RECFM=FB,LRECL=155,DSORG=PS)               AS458803
//SYSOUT   DD  SYSOUT=*                                                 AS458803
//*                                                                     AS458803
//******************************************************************    AS458803
//**********************************************************************        
//* SORT COMMISSION RECORDS                                                     
//* (BY AGENCY, TRANS DATE, PREM DUE DATE, COMM AMT)                            
//**********************************************************************        
//*                                                                             
//SORTCOMM EXEC PGM=SORT,REGION=2048K                                           
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SORTIN   DD  DSN=P11.PWGW0$02.WMSTT2(0),DISP=SHR                              
//         DD  DSN=P12.PWGW0$10.PMACMDEF.OUT.WMSTT2(+1),DISP=SHR        AS458803
//SORTOF1  DD  DSN=P12.PWGW0$10.COMMSRT.T,                                      
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE)                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTMESG DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(MGRPSORT),DISP=SHR                          
//*                                                                             
//**********************************************************************        
//* UPDATE M DEFERRED DATABASE WITH COMMISSION INFO                             
//**********************************************************************        
//*                                                                             
//MGRPHIST EXEC PGM=IKJEFT1B,DYNAMNBR=20,REGION=0M,TIME=60,                     
//             COND=(0,NE,SORTCOMM)                                             
//STEPLIB  DD DSN=DB21.DBDC.DSNEXIT,DISP=SHR                                    
//         DD DSN=DB21.DBDC.DSNLOAD,DISP=SHR                                    
//         DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                  
//         DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                    
//         DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                                    
//INCOMM   DD DSN=P12.PWGW0$10.COMMSRT.T,DISP=SHR                               
//OUTERR   DD DSN=P12.PWGW0$10.OUTERR(+1),                                      
//            DISP=(,CATLG,DELETE),                                             
//            SPACE=(TRK,(10,5),RLSE),                                          
//            DCB=(RECFM=FB,LRECL=159,DSORG=PS,BUFNO=1)                         
//SYSTSPRT DD SYSOUT=*                                                          
//SYSUDUMP DD SYSOUT=*                                                          
//SYSOUT   DD SYSOUT=*                                                          
//*SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(MGRPC001),DISP=SHR                          
//SYSTSIN  DD DSN=P10.PWMY0$02.MGRPC001,DISP=SHR                                
//*                                                                             
//*********************************************************                     
//STOPRUN  EXEC  PGM=RCGEN,PARM='U999',COND=(5,GT,MGRPHIST)                     
//*********************************************************                     
//*                                                                             
//********************************************************************* AS458803
//PWGW1002 EXEC PGM=IDCAMS,REGION=256K                                  AS458803
//SYSPRINT DD  SYSOUT=*                                                 AS458803
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGW1002),DISP=SHR                  AS458803
//*                                                                     AS458803
//********************************************************************* AS458803
//*RECREATE EMPTY GEN1 AFTER CLEANED UP                                 AS458803
//********************************************************************* AS458803
//*SCUPMPT2 EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        AS458803
//SCUPMPT2 EXEC PGM=SORT,REGION=64K                                             
//SORTIN   DD  DUMMY                                                    AS458803
//SORTOUT  DD  DSN=P12.PWGW0$10.PMACMDEF.WMSTT2.G0001V00,               AS458803
//             DISP=(,CATLG,DELETE),                                    AS458803
//             SPACE=(TRK,(1,1),RLSE),                                  AS458803
//             DCB=(LRECL=183,DSORG=PS,RECFM=FB)                        AS458803
//SYSPRINT DD  SYSOUT=*                                                 AS458803
//SYSOUT   DD  SYSOUT=*                                                         
//SYSIN    DD *                                                                 
   SORT FIELDS=COPY                                                             
/*                                                                              
//*                                                                     AS458803
//**********************************************************************AS458803
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*********************************************************************         
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWGWIP10',              
//         PFIX1='VDEB2.PWGW0$10',RUN='PWGWCD10',SYSOUT='*',                    
//         PFIX2='P12.PWGW0$10'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWGW0$10),FREE=CLOSE                           
//*                                                                             
//**********************************************************************        
//* RIS1L771(ERROUT)  ERROR FILE                                                
//**********************************************************************        
//INFOPAC.RIS1L771 DD  DSN=P12.PWGW0$10.OUTERR(+1),DISP=SHR,                    
//       DCB=RECFM=FBA                                                          
//*                                                                             
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *                   
//* OPERATOR FOR RCGEN1:                                                        
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE                 
//* NOTIFY SWAT/OWNERS THAT PWGW0$10 ENCOUNTERED PROBLEMS                       
//* IN THE IDCAMS/INFOPAC STEPS.                                                
//*                                                                             
//**************************************************************                
//*                                                                             
//*RCGEN1  EXEC PGM=RCGEN,COND=(0,EQ,IPAC01.INFOPAC),PARM='U999'                
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'                
//*                                                                             
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWGW0$10.OUTERR(+1),                                 P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//*                                                                             
//**********************************************************************        
//*                    PWGW0$10 ENDS HERE                              *        
//**********************************************************************        
