//**********************************************************************        
//*                                                                             
//*   EFF/REV    PR.      CHGD                                                  
//*    DATE      NO.      BY               REASON                               
//*  --------  --------  -----------    --------------                          
//*  10/06/06  22751     M JHA          INCREASE SPACE OF REPORT FILE   MJ022751
//*  09/02/04  6513      M JHA          REMOVED THE STEP TO DELETE      05MJ6513
//*                                     THE MFC FILE                    05MJ6513
//*                                     ELIMINATE JCL WARNINGS          04EB4241
//*  02/09/04  03EB4241  E BALL         CHANGED VSAM DISP TO SHR        04EB4241
//*                                     ELIMINATE JCL WARNINGS          04EB4241
//*  03/31/03  CE477813 J. GUSHUE       INCREASED SPACE OF WW15                 
//*  12/12/01           J. GILBLIAR     REMOVED FICHE STEP FOR WW15             
//*  08/13/01           A. MOSCATO      INCREASED SPACE FOR REPORT FILE         
//*                                     P11.PPXW0W00.WW15                       
//*  05/17/99   981158  D. CATERINO     BDAM2VSAM                               
//*  01/23/97   960045  M. FELIZARDO    CONVERT LICSEN FILE TO VSAM             
//*  11/15/96   961301  M. FELIZARDO    COMMENT OUT WGAF FILE CREATION          
//*  10/24/96   M647    C. POLITO       UPDATE NEW 5.2 VERION OF                
//*                                     INFOPAC                                 
//*                                                                             
//******************************************************************            
//*   3/08/95   M220     A. CAMPBELL    ADD WW15 TO VDIRECT/ADD                 
//*                                     INFOPAC STEP.                           
//*    9/93     PR 130   A. ROISMAN     ADD STEPS TO CREATE A NEW GA            
//*                                     DOWNLOADABLE FILE                       
//*    9/90     PR 187   L. KNAPP       ADAPT THE FOLLOWING DATA SET            
//*                                     AND PRINT ON ANACOMP MICRO-             
//*                                     MICROFICHE EQUIPMENT:                   
//*                                     P11.PPXW0$00.WW15(+1)                   
//*                                                                             
//*                                     STEP REMOVED:  DOGTM                    
//*                                                                             
//*                                     RCGEN STEP ADDED                        
//**********************************************************************        
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//*--------------------------------------------------------------------*        
//*   THIS STEP IS BASICALLY DEFUNCT ... IT PASSES A R/C OF ZERO.      *        
//*   IT HAS BEEN LEFT IN FOR FUTURE USE OR TO AID WITH PRODUCTION     *        
//*   PROBLEMS.                                                        *        
//*--------------------------------------------------------------------*        
//IDCAMS   EXEC PGM=IDCAMS,REGION=256K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PPXW001),DISP=SHR                           
//*                                                                             
//*--------------------------------------------------------------------*        
//*   CREATE THE AGENT PROFILE EXTRACT USING PROGRAM PNOWF003.         *        
//*--------------------------------------------------------------------*        
//RUNEDIT  EXEC PGM=PNOWF003,PARM='&DATE',COND=(0,NE),                          
//             REGION=4096K                                                     
//*THIS STEP EDITS THE PROFILE EXTRACT INTO A LISTING                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//RECIO    DD  DSN=P11.PPXD0$00.WD00(0),DISP=SHR                                
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                                      
//*                                                                             
//REPORT   DD  DSN=P11.PPXW0$00.WW15(+1),DISP=(,CATLG,DELETE),                  
//             SPACE=(TRK,(3000,20),RLSE),                              MJ022751
//             DCB=(MODELDCB,RECFM=FB,LRECL=151,BLKSIZE=0)              04EB4241
//SYSUDUMP DD  SYSOUT=D                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*                                                                             
//*                                                                             
//*  THIS IS A VERIFY STEP FOR THE VSAM LICENSE FILE IN CASE OF ABEND           
//VERIFY   EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWAGTV),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PNOWAGTV),DISP=SHR                    C090MIG 
//*                                                                             
//RCGEN    EXEC PGM=RCGEN,PARM='U999',COND=(0,EQ,RUNEDIT)                       
//*                                                                             
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*********************************************************************         
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PPXWIP00',      P#454138
//         PFIX1='VDEB2.PPXW0$00',RUN='PPXWCD00',SYSOUT='*',            P#454138
//         PFIX2='DE0.PPXW0$00'                                         P#454138
//INFOPAC.INPAK11  DD  SYSOUT=(V,PPXW0$00),FREE=CLOSE                   P#454138
//*                                                                     P#454138
//**********************************************************************        
//* RIS1L188(WW15) GA PROFILE                            **VDIRECT**   *        
//**********************************************************************        
//INFOPAC.RIS1L188 DD  DSN=P11.PPXW0$00.WW15(+1),DISP=SHR               P#454138
//*                                                                             
//*                                                                             
//*                                                                             
//*                                                                             
//* * * * * * * * * * * * * * * * * * * * * * * * * * * * * *                   
//* OPERATOR FOR RCGEN1:                                                        
//* PROC RAN TO COMPLETION- SUCCESSORS CAN BE RELEASED.  PLEASE                 
//* NOTIFY SWAT/OWNERS THAT PPXW0$00 ENCOUNTERED PROBLEMS                       
//* IN THE IDCAMS/INFOPAC STEPS.                                                
//*                                                                             
//RCGEN1  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'                
//*=====================================================================P#454138
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P11.PPXW0$00.WW15(+1),                                   P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//RCGENIP  EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'        P#454138
//*                                                                     P#454138
