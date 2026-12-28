//**********************************************************************00010016
//*   EFF/REV    PR.      CHGD                                          00020015
//*    DATE      NO.      BY                  REASON                    00030015
//*  --------  --------  -----------    ------------------------        00040015
//*  04/21/00  MG990176  IMR            MA ELIMINATION PROJECT          MG990176
//*                                NOTE : THE PWCW* SERIES ARE RETAINED MG990176
//*                                       TO OBTAIN PERMIS INFORMATION. MG990176
//*  05/17/99  98-1158   J. MACDONALD   CHANGES FOR THE BDAM TO VSAM    JM981158
//*                                                                     JM981158
//*  01/23/97   960045  M. FELIZARDO    CONVERT LICSEN FILE TO VSAM     96MF0045
//*  11/20/96   M698     K. CRONIN      FIX JCL ERROR PER IMGT 604704   96MF1301
//*  11/15/96  961301    M. FELIZARDO   COMMENT OUT WDAF FILE CREATION  96MF1301
//*   10/24/96           C. POLITO      UPDATE NEW 5.2 VERSION OF       130AMR93
//*   M647                              INFOPAC.                        130AMR93
//********************************************************************* 130AMR93
//*   03/14/95  M228     D. CATERINO    TWO STEPS NAMED IDCAMS - CHG'D  130AMR93
//*                                     FIRST OCCURANCE TO CLEANUP.     130AMR93
//*   03/08/95  M220     A. CAMPBELL    ADD VDIRECT/REMOVE DXUTIL STEPS 130AMR93
//*                                     FOR WW0P3 AND WW0P4.            130AMR93
//*    9/93     PR 130   A. ROISMAN     ADD STEPS TO CREATE A NEW DA    130AMR93
//*                                     DOWNLOADABLE FILE               130AMR93
//*    9/90     PR 187   L. KNAPP       ADAPT THE FOLLOWING DATA SETS   187LOK90
//*                                     AND PRINT ON ANACOMP MICROFICHE 187LOK90
//*                                     EQUIPMENT:                      187LOK90
//*                                     P11.PWCW0$04.WW0P4(+1)          187LOK90
//*                                     P11.PWCW0$04.WW0P3(+1)          187LOK90
//*                                                                     00100015
//*                                     FOLLOWING STEPS WERE REMOVED:   187LOK90
//*                                     UNCATLG, DO603B, DO603C,DO603D  187LOK90
//*                                                                     187LOK90
//*  08/01/90   PR 155   R. OPHIR       ADD RCGEN STEP                  00110015
//*  01/02/90   PR 253   R. OPHIR       INCREASE SYNCSORT REGIONS       00120015
//*                                                                     00130015
//**********************************************************************00140015
//********************************************************************  P#454138
//*11/02/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  PRATEEK    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (SRIVPRA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//*                                                                     130AMR93
//CLEANUP  EXEC PGM=IDCAMS,REGION=256K                                  130AMR93
//SYSPRINT DD  SYSOUT=*                                                 130AMR93
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWCW004A),DISP=SHR                  130AMR93
//*                                                                     130AMR93
//*---------------------------------------------------------------------00160015
//*    THE  NEXT  STEP  REQUIRES  A    P A R M                          00170015
//*---------------------------------------------------------------------00180015
//*                                                                     00190015
//DO603A   EXEC PGM=PNOWD603,REGION=4096K,PARM='&DATE'                  00200015
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           00210015
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         00210015
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                00220015
//COMBIN   DD  DSN=P11.PWCW0$03.WW08D(0),DISP=SHR                       00230015
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                              96MF0045
//*                                                                     96MF0045
//COMBED1  DD  DSN=P11.PWCW0$04.WW0P4(+1),DISP=(,CATLG,DELETE),         00260015
//             UNIT=PRINT,SPACE=(TRK,(120,30),RLSE),                    00270015
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS)               187LOK90
//COMBED2  DD  DSN=P11.PWCW0$04.WW0P3(+1),DISP=(,CATLG,DELETE),         00290015
//             UNIT=PRINT,SPACE=(TRK,(120,30),RLSE),                    00300015
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS)               187LOK90
//SORTWK01 DD  UNIT=DISK,SPACE=(CYL,(2,2),,CONTIG)                      00320015
//SORTWK02 DD  UNIT=DISK,SPACE=(CYL,(2,2),,CONTIG)                      00330015
//SORTWK03 DD  UNIT=DISK,SPACE=(CYL,(2,2),,CONTIG)                      00340015
//SORTWK04 DD  UNIT=DISK,SPACE=(CYL,(2,2),,CONTIG)                      00350015
//SORTWK05 DD  UNIT=DISK,SPACE=(CYL,(2,2),,CONTIG)                      00360015
//SORTWK06 DD  UNIT=DISK,SPACE=(CYL,(2,2),,CONTIG)                      00370015
//SYSOUT   DD  SYSOUT=*                                                 00380015
//SYSUDUMP DD  SYSOUT=D                                                 00390015
//DATEFILE DD  DSN=P11.XXXXXXXX.WA00D.Y2K,DISP=SHR                      00400015
//*                                                                     00420015
//*  THIS IS A VERIFY STEP FOR THE VSAM LICENSE FILE IN CASE OF ABEND   96MF0045
//VERIFY   EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                        96MF0045
//SYSPRINT DD SYSOUT=*                                                  96MF0045
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWAGTV),DISP=SHR                  C090MIG5
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PNOWAGTV),DISP=SHR                    C090MIG5
//*                                                                     96MF0045
//RCGEN    EXEC PGM=RCGEN,PARM='U999',COND=(0,EQ,DO603A)                96MF1301
//*                                                                             
//********************************************************************* 00010002
//*                       INFOPAC STEPS                               * 00020002
//*                                                                   * 00030002
//*                    1) INFOPAC STEP  2) RCGEN STEP                 * 00040002
//*                                                                   * 00050002
//********************************************************************* 00060002
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWCWIP04',              
//         PFIX1='VDEB2.PWCW0$04',RUN='PWCWCD04',SYSOUT='*',                    
//         PFIX2='DE0.PWCW0$04'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(V,PWCW0$04),FREE=CLOSE                           
//*                                                                             
//**********************************************************************        
//* RIS1L186(WW0P3) WEEKLY DA COMMISSION AGENTS ELIG.    **VDIRECT**   *        
//* RIS1L187(WW0P4) WEEKLY DA COMMISSION AGENTS ELIG.    **VDIRECT**   *        
//**********************************************************************        
//INFOPAC.RIS1L186 DD  DSN=P11.PWCW0$04.WW0P3(+1),DISP=SHR                      
//INFOPAC.RIS1L187 DD  DSN=P11.PWCW0$04.WW0P4(+1),DISP=SHR                      
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *                   
//* OPERATOR FOR RCGEN1:                                                        
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE                 
//* NOTIFY SWAT/OWNERS THAT PWCW0$04 ENCOUNTERED PROBLEMS                       
//* IN THE IDCAMS/INFOPAC STEPS.                                                
//*                                                                             
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'                
//**********************************************************************        
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWCW0$04.WW0P3(+1),                                  P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP1 EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//**********************************************************************        
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PWCW0$04.WW0P4(+1),                                  P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//RCGENIP2 EXEC PGM=RCGEN,COND=(0,EQ,CAVW02.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
//*=====================================================================00650002
