//**********************************************************************        
//*                                                                    *        
//*  PROC:  VCOMDRSA, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: VCOMDR$A - MONDAY TO FRIDAY CYCLE                 *        
//*  APPLICATION: DAILY COMMISSIONS                                    *        
//*                                                                    *        
//*  WHEN RUN:  DAILY                                                  *        
//*                                                                    *        
//*  FUNCTION:  PVUL PROCESSING AND CREATION OF CRR FILE.              *        
//*                                                                    *        
//**********************************************************************        
//*  DATE       PR #        PROGRAMMER     COMMENTS                    *        
//*  --------  -----------  ----------  ------------------------------ *        
//********************************************************************  P#454138
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT, IKJEFT1B  RAINCODE
//*                                     TO XMITIP, EMAIL STEPS REMOVED, RAINCODE
//*                                     MODIFIED SORT AND ADDED SORT SO RAINCODE
//*                                     THAT ITS SUPPORTED IN RAINCODE  RAINCODE
//* 06/19/23  CO-1124       COGNIZANT-  REMOVE EMAIL STEPS-EMAIL1 AND*  SA553036
//*                         RAVEENDRA   EMAIL2                       *  SA553036
//*                         (KUMMIRA)                                *  SA553036
//* 11/11/22  CO-982        COGNIZANT-  INCREASE 1 BYTE IN  PLAN-CODE*  SA553036
//*                         SUMON DAS   FOR INTERNATIONAL REPORT     *  SA553036
//*                         (DASSUMD)                                *  SA553036
//* 09/26/22  SA553036      COGNIZANT-  ADD VL2.VCOMDR$A.PSIUL.DEFREC.T*SA553036
//*                         SAI HYNDAVI FOR PSIUL22 & PSUL22.          *SA553036
//*                         (LUMBUSA)                                  *SA553036
//* 07/20/22  SA520372      COGNIZANT-  ADD COMM RATE SCHEDULE       *  SA520372
//*                         SAI HYNDAVI FOR TIER-3 INTL-AGENTS.      *  SA520372
//*                         (LUMBUSA)                                *  SA520372
//* 07/20/20  US168570      COGNIZANT-  ADD CVE RATE SCHEDULE        *  US168570
//*                         ANKANA SAHA FOR AGENTS WITH NO LINE      *  US168570
//*                         (SAHAANK)   OF CREDIT.                   *  US168570
//* 04/12/19  US89053       DURBA K     INCREASE SPACE PARAMETER     *  P#340710
//*                         -COGNIZANT  FOR CRR FILES                *          
//*                         (KANJIDU)                                *          
//* 02/18/19  P#340710      SARKSAB     MFT CHANGES                     P#340710
//*                                                                             
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//********************************************************************          
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *          
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *          
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *          
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *          
//********************************************************************          
//*  11/12/18  P#340710     SARKSAB     MFT CHANGES                     P#340710
//*  05/29/18  414381       COGNIZANT-  AIUL18 MAIUL18 MAUL18.         *AS414381
//*                         ANKANA SAHA COMMENTED OUT SRTAIUL STEP TO  *AS414381
//*                         (SAHAANK)   INCLUDE MAUL AND MAIUL PRODUCTS*AS414381
//*                                     AIUL MODULE REUSED FOR MAIUL   *AS414381
//*                                     AND MAUL PRODUCTS.             *AS414381
//*  02/05/18  384573       COGNIZANT-  PUL18 WITH HER RIDER.          *AS384573
//*                         ANKANA SAHA ADDED COMMENTS ONLY IN PROC TO *AS384573
//*                         (SAHAANK)   REUSE AIUL MODULES FOR PUL18.  *AS384573
//*  02/02/15  216302       BASU        NEW INTERNATONAL AGENT FILE ADD*AB216302
//*  05/26/14  134620       PRIYANKA    MONTHLY CRR REPORT CREATION.   *PM134620
//*  07/31/14  193252       PRIYANKA    ADDED MAIL STEP TO SEND        *PS193252
//*                                     INTERNATIONAL REPORT TO WANDA  *PS193252
//*                                     AND PEDRO.                     *PS193252
//*  07/14/14  178834       BASU        CHANGES FOR MGA14.             *AB178834
//*  05/12/14  177410       KANAI       IMPLEMENTATION OF MCIUL13.     *PM177410
//*  03/24/14  PPMRP171199  PRIYANKA    MCCAMISH SIVUL14.              *PS171199
//*  03/24/14  PPMRP166474  PRIYANKA    MCCAMISH AVUL14.               *PS166474
//*  01/27/14  PPMRP155025  ESTRELLITA  MCCAMISH AIUL14                *EP155025
//*  08/12/13  149212       KANAI DUTTA ADD GAL VSAM FILE TO DETERMINE  PM149212
//*                                     ACTIVE CONTRACT CODE.           PM149212
//*  07/29/13  PPMPR132479  ESTRELLITA  MCCAMISH PSIUL13                EP132479
//*  05/02/13  PM122708     SAGAR       CHANGES DUE TO DECOMMISSION OF *PM122708
//*                                     GARB FILE                      *PM122708
//*  04/29/13  PM130958     SAGAR       EXCESS COMPENSATION PROJECT:   *PM130958
//*                                     LENGTH OF AGTL FILE INCREASED  *PM130958
//*                                     TO ACCOMODATE TRUE ISSUE DATE. *PM130958
//*  03/22/13  PPMPR108903B ESTRELLITA  CPIUL13                         E108903B
//*  01/14/13  PPMPR108903  ESTRELLITA  MCCAMISH PIUL13                 EP108903
//*  10/29/12  118142       KANAI DUTTA LCS:INTERNATIONAL FILE          KD118142
//*                                     REQUIRES SPECIFIC               KD118142
//*                                     PLAN CODE,RATING,DURATION       KD118142
//*                                     AND TARGET PREMIUM              KD118142
//*                                     NOT ONE FROM 1ST PTE.           KD118142
//*  10/15/12  102617       ESTRELLITA  MCCAMISH MGIUL 2012             EP102617
//*  07/16/12  82744     ESTRELLITA     MCCAMISH MPIUL 2012             EP082744
//*  01/16/12  78598     ESTRELLITA     MCCAMISH MVULX 2012 :           EP078598
//*                                     ADD VL2.VCOMDR$A.MULX.DEFREC.T  EP078598
//*  10/27/11  64939     CTS            CHANGED LRECL OF FEW FILES      CTS64939
//*                                     FOR COMPILER OPTION CHANGE.     CTS64939
//*  10/17/11  64939     CTS            ADDED NEW STEPLIB FOR           CTS64939
//*                                     COMPILER OPTION CHANGE.         CTS64939
//*  09/19/11  11-75046  ESTRELLITA     MCCAMISH IUL 2011              *EP075046
//*  11/09/10  10-64930  D.SAHA         ADD GARB FILE TO PNOWUV00 STEP *DS064930
//*  02/24/10  10-59145  R LUNDIN       CREATE/FTP COMMA DELIMITED FILE*RL059145
//*                                     FROM COMBINED INVALID ERR RPT  *RL059145
//*  05/18/09  09-48410  ESTRELLITA     NEW MCCAMISH PRODUCTS          *EP048410
//*                                     MULX AND PVUL09.               *EP048410
//*  01/12/09  09-45288  ESTRELLITA     NEW PRODUCT MVCOLIX.           *EP045288
//*  09/15/08  08-40161  NILESH J       ADDED AUDIT STEPS FOR PVCM,    *NJ040161
//*                                     CVCM AND MPCM FILES            *NJ040161
//*  08/20/08  08-44697  MUDIT          ADD RCGEN STEP FOR FTP01 TO    *MN044697
//*  07/28/08  08-40639  ESTRELLITA     NEW MCCAMISH PRODUCT MVULX     *EP040639
//*  05/12/08  08-38822  ESTRELLITA     NEW MCCAMISH PRODUCT MSVULX    *EP038822
//*  03/24/08  08-36045  ESTRELLITA     NEW MCCAMISH PRODUCTS          *EP036045
//*                                         BOLI08/BOLI09              *EP036045
//*  02/11/08  08-38323  MUDIT N        DUMMY OUT TOP AGENT FILE.      *MN038323
//*  11/28/07  07-16169  MUDIT N        CHANGES TO HANDLE CARRYOVER FOR*MN016169
//*                                     MF JHUSA MPVUL AND MPUL CASES  *MN016169
//*  11/05/07  07-32905  ESTRELLITA     NEW PRODUCT MSULX              *EP032905
//*  10/01/07  07-34600   M JHA         PROC CHANGES TO REMOVE THE     *MJ034600
//*                                     LABEL=SUL FOR SEQDEL FILE.     *MJ034600
//*  08/24/07   07-32415 SHRISHANT      PROC CHANGES TO ADD SEQUENCE   *SD032415
//*                                     DELETE REPORT FOR PNO\LTC.     *SD032415
//*  07/30/07   07-29783 M JHA          NEW PRODUCT SVUL07- ADD THE    *EP029783
//*                                     SVUL FILE TO STEP PG1STEP      *EP029783
//*  07/30/07   07-29783 ESTRELLITA     NEW PRODUCT SVUL07- PROC CHANGE*EP029783
//*  07/30/07   07-29783 ESTRELLITA     NEW PRODUCT SVUL07             *EP029783
//*  06/25/07   28381    NOEL JOSEPH    MODIFIED FOR REFORMATTING      *NJ028381
//*                                     VALIDATION REPORT              *NJ028381
//*  06/20/07   07-29871 M JHA          CHANGE TO INCLUDE CHANNEL FILE *MJ029871
//*                                     TO CORRECT ANNUALIZATION CALC  *MJ029871
//*                                     IN CRR PROCESSING.             *MJ029871
//*  04/12/07   07-28721 NILESH J       MCCAMISH JHUSA/JHNY POLICIES   *NJ028721
//*                                     WITH SAME AGENT DATA REPEATED  *NJ028721
//*                                     TWICE CAUSING ABEND            *NJ028721
//*  03/21/07   06-00198  AY            Add new dsn out for CVUL05     *AW019749
//*             CQIM#26157               ECV CHBK Rpt (to infopac too) *AW019749
//*  11/21/06   06-19749  AWB           CHANGES FOR THE REPLACEMENT    *AW019749
//*                                     PROJECT                        *AW019749
//*  09/18/06   06-18108 M JHA          COMBINE VALIDATION ERROR RPTS. *MJ018108
//*  07/31/06   06-18841 MUDIT N        CHANGES FOR NEW PRODUCT MPUL.  *MN018841
//*  03/01/06   06-14019 AMITESH K      CHANGES FOR NEW PRODUCT MPVUL. *AK014019
//*  01/25/06   06-8939  KISHOR         NEW PRODUCT AVUL               *06KM8939
//*  11/12/05   05-1753  KISHOR         NEW PRODUCT CVUL               *05KM1753
//*                                                                             
//**********************************************************************        
//CLEAN1   EXEC PGM=IDCAMS                                                      
//SYSPRINT DD   SYSOUT=*                                                        
//SYSIN    DD   DSN=SYS2.COMM.CTCLIB(VCOMDRX1),DISP=SHR                         
//********************************************************************* NJ040161
//* RUN AUDIT STEP FOR MC-CAMISH PVCM FILE                            * NJ040161
//********************************************************************* NJ040161
//AUDPVCM  EXEC PGM=PNOWMCBL,REGION=4096K                               NJ040161
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ040161
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ040161
//MCCMIN   DD  DSN=P12.USVUL$22.PVCM,DISP=SHR                           NJ040161
//OLDDATE  DD  DSN=VL2.VCOMDR$A.PVCM.DATEFILE(0),DISP=SHR               NJ040161
//NEWDATE  DD  DSN=VL2.VCOMDR$A.PVCM.DATEFILE(+1),                      NJ040161
//             DISP=(,CATLG,DELETE),                                    NJ040161
//             SPACE=(TRK,(2,1),RLSE)                                   NJ040161
//SYSOUT   DD  SYSOUT=*                                                 NJ040161
//SYSUDUMP DD  SYSOUT=D                                                 NJ040161
//********************************************************************* NJ040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDPVCM IS NOT EQUAL  NJ040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      NJ040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH PVCM INPUT  NJ040161
//********************************************************************* NJ040161
//*                                                                     NJ040161
//RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,AUDPVCM),PARM='U999'                NJ040161
//*                                                                     NJ040161
//**********************************************************************NJ040161
//********************************************************************* NJ040161
//* RUN AUDIT STEP FOR MC-CAMISH CVCM FILE                            * NJ040161
//********************************************************************* NJ040161
//AUDCVCM EXEC PGM=PNOWMCBL,REGION=4096K                                NJ040161
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ040161
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ040161
//MCCMIN   DD  DSN=P12.USVUL$22.CVCM,DISP=SHR                           NJ040161
//OLDDATE  DD  DSN=VL2.VCOMDR$A.CVCM.DATEFILE(0),DISP=SHR               NJ040161
//NEWDATE  DD  DSN=VL2.VCOMDR$A.CVCM.DATEFILE(+1),                      NJ040161
//             DISP=(,CATLG,DELETE),                                    NJ040161
//             SPACE=(TRK,(2,1),RLSE)                                   NJ040161
//SYSOUT   DD  SYSOUT=*                                                 NJ040161
//SYSUDUMP DD  SYSOUT=D                                                 NJ040161
//********************************************************************* NJ040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDCVCM IS NOT EQUAL  NJ040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      NJ040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH CVCM INPUT  NJ040161
//********************************************************************* NJ040161
//*                                                                     NJ040161
//RCGENC2 EXEC PGM=RCGEN,COND=(0,EQ,AUDCVCM),PARM='U999'                NJ040161
//*                                                                     NJ040161
//********************************************************************* NJ040161
//* RUN AUDIT STEP FOR MC-CAMISH MPCM FILE                            * NJ040161
//********************************************************************* NJ040161
//AUDMPCM EXEC PGM=PNOWMCBL,REGION=4096K                                NJ040161
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ040161
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ040161
//MCCMIN   DD  DSN=P12.USVUL$22.MPCM,DISP=SHR                           NJ040161
//OLDDATE  DD  DSN=VL2.VCOMDR$A.MPCM.DATEFILE(0),DISP=SHR               NJ040161
//NEWDATE  DD  DSN=VL2.VCOMDR$A.MPCM.DATEFILE(+1),                      NJ040161
//             DISP=(,CATLG,DELETE),                                    NJ040161
//             SPACE=(TRK,(2,1),RLSE)                                   NJ040161
//SYSOUT   DD  SYSOUT=*                                                 NJ040161
//SYSUDUMP DD  SYSOUT=D                                                 NJ040161
//********************************************************************* NJ040161
//* FORCE AN ABEND IF THE RETURN CODE OF THE STEP AUDMPCM IS NOT EQUAL  NJ040161
//* TO ZERO. RETURN CODE OF 12 IN THAT STEP INDICATES THE MISMATCH      NJ040161
//* IN THE COUNTS/TOTALS IN THE TRAILOR RECORD OF MC-CAMISH MPCM INPUT  NJ040161
//********************************************************************* NJ040161
//*                                                                     NJ040161
//RCGENC3 EXEC PGM=RCGEN,COND=(0,EQ,AUDMPCM),PARM='U999'                NJ040161
//*                                                                     NJ040161
//********************************************************************* NJ040161
//**********************************************************************06KM8939
//*    SORT INPUT FILE FROM MCCAMISH TO SEPARATE PVUL                   06KM8939
//*    AVUL AND MPVUL RECORDS                                           AK014019
//*    AND  SVUL RECORDS                                                EP029783
//*    AND  MSVULX RECORDS                                              EP038822
//*    AND  MVULX  RECORDS                                              EP040639
//*    AND  SIVUL14  RECORDS                                            PS171199
//**********************************************************************06KM8939
//SORTPA   EXEC PGM=SORT,REGION=2548K                                   06KM8939
//SYSOUT   DD  SYSOUT=*                                                 06KM8939
//SORTIN   DD  DSN=P12.USVUL$22.PVCM,DISP=SHR                           06KM8939
//SORTOF1  DD  DSN=VL2.VCOMDR$A.PVUL.T,                                 06KM8939
//             DISP=(,CATLG,DELETE),                                    06KM8939
//             SPACE=(TRK,(50,50),RLSE)                                 06KM8939
//SORTOF2  DD  DSN=VL2.VCOMDR$A.AVUL.T,                                 06KM8939
//             DISP=(,CATLG,DELETE),                                    06KM8939
//             SPACE=(TRK,(50,50),RLSE)                                 06KM8939
//SORTOF3  DD  DSN=VL2.VCOMDR$A.MPVUL.T,                                AK014019
//             DISP=(,CATLG,DELETE),                                    AK014019
//             SPACE=(TRK,(50,50),RLSE)                                 AK014019
//SORTOF4  DD  DSN=VL2.VCOMDR$A.SVUL.T,                                 EP029783
//             DISP=(,CATLG,DELETE),                                    EP029783
//             SPACE=(TRK,(50,50),RLSE)                                 EP029783
//SORTOF5  DD  DSN=VL2.VCOMDR$A.MSVUL.T,                                EP038822
//             DISP=(,CATLG,DELETE),                                    EP038822
//             SPACE=(TRK,(50,50),RLSE)                                 EP038822
//SORTOF6  DD  DSN=VL2.VCOMDR$A.MVULX.T,                                EP040639
//             DISP=(,CATLG,DELETE),                                    EP040639
//             SPACE=(TRK,(50,50),RLSE)                                 EP040639
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXJ),DISP=SHR                  06KM8939
//**********************************************************************        
//*    PVUL SECTION                                                             
//*******************************************************************           
//*    SORT INPUT FILE FROM MCCAMISH FOR PVUL PRODUCT                           
//*    ON TRANSACTION AND POLICY NUMBER                                         
//*******************************************************************           
//*                                                                             
//SORT1    EXEC PGM=SORT,REGION=2548K                                   06KM8939
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.T,DISP=SHR                         06KM8939
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.SORTOUT.T,                                 
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE)                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                          
//*                                                                             
//*******************************************************************           
//*  ADD SEQUENCE NUMBER TO THE PVUL INPUT RECORD                               
//*******************************************************************           
//PVULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//INFILE   DD  DSN=VL2.VCOMDR$A.PVUL.SORTOUT.T,                                 
//             DISP=SHR                                                         
//OUTFILE  DD  DSN=VL2.VCOMDR$A.PVUL.SEQNO(+1),                                 
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE)                                         
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//*                                                                             
//*******************************************************************           
//* VALIDATE PVUL RECORDS FROM MCCAMISH.                                        
//*    P12.VCOMDR$A.PXUL.VALID.T     - VALID RECORDS                            
//*    P12.VCOMDR$A.PXUL.INVALID(+1) - ERROR REPORT                             
//*******************************************************************           
//VALPVUL  EXEC PGM=PWMFCVLV,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//PVULIN   DD  DSN=VL2.VCOMDR$A.PVUL.SEQNO(+1),DISP=SHR                         
//PVULVALD DD  DSN=VL2.VCOMDR$A.PVUL.VALID.T,                                   
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE)                                         
//PVULERR  DD  DSN=VL2.VCOMDR$A.PVUL.INVALID.T,                         NJ028381
//             DISP=(,CATLG,DELETE),                                            
//*             UNIT=PRINT,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=MODELDCB                                                     
//SYSOUT   DD  SYSOUT=*                                                         
//SYSABOUT DD  SYSOUT=D                                                         
//SYSDBOUT DD  SYSOUT=D                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//SRTPVUL EXEC PGM=SORT,REGION=2548K                                    NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.INVALID.T,                         NJ028381
//             DISP=SHR                                                 NJ028381
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.INVALID.SORTED.T,                  NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//             SPACE=(CYL,(50,50),RLSE)                                 NJ028381
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  NJ028381
//*                                                                     NJ028381
//PVULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    NJ028381
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         NJ028381
//VALIDATA DD  DSN=VL2.VCOMDR$A.PVUL.INVALID.SORTED.T,                  NJ028381
//             DISP=SHR                                                 NJ028381
//VALIRPT DD   DSN=VL2.VCOMDR$A.PVUL.INVALID(+1),                       NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                NJ028381
//             DCB=MODELDCB                                             NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SYSABOUT DD  SYSOUT=*                                                 NJ028381
//SYSDBOUT DD  SYSOUT=*                                                 NJ028381
//SYSUDUMP DD  SYSOUT=*                                                 NJ028381
//*                                                                     NJ028381
//*******************************************************************           
//* CONVERT VALID PVUL RECORDS INTO MASTERS                                     
//*******************************************************************           
//CNVPVUL  EXEC PGM=PWMFCVLC,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//PVULREC  DD  DSN=VL2.VCOMDR$A.PVUL.VALID.T,                                   
//             DISP=SHR                                                         
//MASTOUTS DD  DSN=VL2.VCOMDR$A.PVULMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             SPACE=(CYL,(60,25),RLSE),                                        
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                         
//SYSABOUT DD  SYSOUT=D                                                         
//SYSDBOUT DD  SYSOUT=D                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//********************************************************************          
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************          
//*  BACKUP MCCAMISH PVUL FILES                                                 
//*********************************************************************         
//*COPY1A  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY1A  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                                      
//*SYSUT1    DD DSN=P12.USVUL$22.PVCM,                                  RAINCODE
//SORTIN    DD DSN=P12.USVUL$22.PVCM,                                   RAINCODE
//             DISP=SHR                                                         
//*SYSUT2    DD DSN=VL2.VCOMDR$A.PVULBKUP(+1),                          RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.PVULBKUP(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                             
//             SPACE=(TRK,(60,10),RLSE)                                         
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*********************************************************************         
//*  SCRATCH MCCAMISH PVUL DATASET                                              
//*  DELETE ALL GENERATIONS OF INPUT FILES                                      
//*********************************************************************         
//SCRTCH1  EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE)                              
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXC),DISP=SHR                          
//*                                                                             
//*********************************************************************         
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                               
//*  MTCOMM1 -  VEP COMMISSION FILE                                             
//*********************************************************************         
//*CREMTY1  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//CREMTY1  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//               COND=(0,NE)                                            RAINCODE
//*                                                                             
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//*                                                                             
//*SYSUT2   DD  DSN=P12.USVUL$22.PVCM.G0001V00,                         RAINCODE
//SORTOUT   DD  DSN=P12.USVUL$22.PVCM.G0001V00,                         RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(1,1),RLSE),                                          
//             DCB=(MODELDCB,RECFM=FB,LRECL=600,DSORG=PS)                       
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//*********************************************************************         
//*  BACKUP MCCAMISH PVUL FILES                                                 
//*********************************************************************         
//*COPY2A  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY2A  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                                      
//*SYSUT1    DD DSN=VL2.VCOMDR$A.PVULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.PVULMSTR.T,                             RAINCODE
//             DISP=SHR                                                         
//*SYSUT2    DD DSN=VL2.VCOMDR$A.PVULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.PVULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                             
//             SPACE=(TRK,(60,10),RLSE)                                         
//SYSUDUMP  DD SYSOUT=D                                                         
//SYSPRINT  DD SYSOUT=*                                                         
//SYSOUT    DD SYSOUT=*                                                         
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//**********************************************************************05KM1753
//*    SORT INPUT FILE FROM MCCAMISH TO SEPARATE CVUL, BOLI             EP036045
//*    AND  MVCOLIX RECORDS                                             EP045288
//**********************************************************************05KM1753
//SORTAA   EXEC PGM=SORT,REGION=2548K                                   EP036045
//SYSOUT   DD  SYSOUT=*                                                 EP036045
//SORTIN   DD  DSN=P12.USVUL$22.CVCM,DISP=SHR                           EP036045
//SORTOF1  DD  DSN=VL2.VCOMDR$A.CVUL.T,                                 EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             SPACE=(TRK,(50,50),RLSE)                                 EP036045
//SORTOF2  DD  DSN=VL2.VCOMDR$A.BOLI.T,                                 EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             SPACE=(TRK,(50,50),RLSE)                                 EP036045
//SORTOF3  DD  DSN=VL2.VCOMDR$A.MVCOLIX.T,                              EP045288
//             DISP=(,CATLG,DELETE),                                    EP045288
//             SPACE=(TRK,(50,50),RLSE)                                 EP045288
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXL),DISP=SHR                  EP036045
//**********************************************************************EP036045
//*    CVUL SECTION                                                     EP036045
//**********************************************************************05KM1753
//*    SORT INPUT FILE FROM MCCAMISH FOR CVUL PRODUCT                   05KM1753
//*    ON TRANSACTION AND POLICY NUMBER                                 05KM1753
//**********************************************************************05KM1753
//SORT1A   EXEC PGM=SORT,REGION=2548K                                   05KM1753
//SYSOUT   DD  SYSOUT=*                                                 05KM1753
//SORTIN   DD  DSN=VL2.VCOMDR$A.CVUL.T,DISP=SHR                         05KM1753
//SORTOUT  DD  DSN=VL2.VCOMDR$A.CVUL.SORTOUT.T,                         05KM1753
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             SPACE=(TRK,(50,50),RLSE)                                 05KM1753
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  05KM1753
//*******************************************************************   05KM1753
//*  ADD SEQUENCE NUMBER TO THE CVUL INPUT RECORD                       05KM1753
//*******************************************************************   05KM1753
//CVULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   05KM1753
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05KM1753
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05KM1753
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05KM1753
//INFILE   DD  DSN=VL2.VCOMDR$A.CVUL.SORTOUT.T,                         05KM1753
//             DISP=SHR                                                 05KM1753
//OUTFILE  DD  DSN=VL2.VCOMDR$A.CVUL.SEQNO(+1),                         05KM1753
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             SPACE=(TRK,(50,50),RLSE)                                 05KM1753
//SYSUDUMP DD  SYSOUT=*                                                 05KM1753
//SYSOUT   DD  SYSOUT=*                                                 05KM1753
//*******************************************************************   05KM1753
//* VALIDATE CVUL RECORDS FROM MCCAMISH.                                05KM1753
//*******************************************************************   05KM1753
//VALCVUL  EXEC PGM=PWMFCCVV,REGION=4096K,COND=(0,NE)                   05KM1753
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05KM1753
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05KM1753
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05KM1753
//CVULIN   DD  DSN=VL2.VCOMDR$A.CVUL.SEQNO(+1),DISP=SHR                 05KM1753
//CVULVALD DD  DSN=VL2.VCOMDR$A.CVUL.VALID.T,                           05KM1753
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             SPACE=(TRK,(50,50),RLSE)                                 05KM1753
//CVULEVCB DD  DSN=VL2.VCOMDR$A.CVUL.ECVCHBK(+1),                       AY26157 
//             DISP=(,CATLG,DELETE),                                    AY26157 
//             SPACE=(TRK,(10,10),RLSE),                                AY26157 
//             DCB=MODELDCB                                             AY26157 
//CVULERR  DD  DSN=VL2.VCOMDR$A.CVUL.INVALID.T,                         NJ028381
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             SPACE=(TRK,(50,50),RLSE),                                05KM1753
//             DCB=MODELDCB                                             05KM1753
//SYSOUT   DD  SYSOUT=*                                                 05KM1753
//SYSABOUT DD  SYSOUT=D                                                 05KM1753
//SYSDBOUT DD  SYSOUT=D                                                 05KM1753
//SYSUDUMP DD  SYSOUT=D                                                 05KM1753
//*                                                                     NJ028381
//SRTCVUL EXEC PGM=SORT,REGION=2548K                                    NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SORTIN   DD  DSN=VL2.VCOMDR$A.CVUL.INVALID.T,                         NJ028381
//             DISP=SHR                                                 NJ028381
//SORTOUT  DD  DSN=VL2.VCOMDR$A.CVUL.INVALID.SORTED.T,                  NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//             SPACE=(CYL,(50,50),RLSE)                                 NJ028381
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  NJ028381
//*                                                                     NJ028381
//CVULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    NJ028381
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         NJ028381
//VALIDATA DD  DSN=VL2.VCOMDR$A.CVUL.INVALID.SORTED.T,                  NJ028381
//             DISP=SHR                                                 NJ028381
//VALIRPT DD   DSN=VL2.VCOMDR$A.CVUL.INVALID(+1),                       NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                NJ028381
//             DCB=MODELDCB                                             NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SYSABOUT DD  SYSOUT=*                                                 NJ028381
//SYSDBOUT DD  SYSOUT=*                                                 NJ028381
//SYSUDUMP DD  SYSOUT=*                                                 NJ028381
//*                                                                     NJ028381
//*******************************************************************   05KM1753
//* CONVERT VALID CVUL RECORDS INTO MASTERS                             05KM1753
//*******************************************************************   05KM1753
//CNVCVUL  EXEC PGM=PWMFCCVC,REGION=4096K,COND=(0,NE)                   05KM1753
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05KM1753
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05KM1753
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05KM1753
//CVULREC  DD  DSN=VL2.VCOMDR$A.CVUL.VALID.T,                           05KM1753
//             DISP=SHR                                                 05KM1753
//MASTOUTS DD  DSN=VL2.VCOMDR$A.CVULMSTR.T1,                            05KM1753
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             LABEL=(,SUL),                                            05KM1753
//             SPACE=(CYL,(60,25),RLSE),                                05KM1753
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 05KM1753
//SYSABOUT DD  SYSOUT=D                                                 05KM1753
//SYSDBOUT DD  SYSOUT=D                                                 05KM1753
//SYSUDUMP DD  SYSOUT=D                                                 05KM1753
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.CVULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.CVULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************* 05KM1753
//*  BACKUP MCCAMISH CVUL FILES                                         05KM1753
//********************************************************************* 05KM1753
//*COPY3A  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY3A  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              05KM1753
//*SYSUT1    DD DSN=P12.USVUL$22.CVCM,                                  RAINCODE
//SORTIN    DD DSN=P12.USVUL$22.CVCM,                                   RAINCODE
//             DISP=SHR                                                 05KM1753
//*SYSUT2    DD DSN=VL2.VCOMDR$A.CVULBKUP(+1),                          RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.CVULBKUP(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     05KM1753
//             SPACE=(TRK,(60,10),RLSE)                                 05KM1753
//SYSUDUMP  DD SYSOUT=D                                                 05KM1753
//SYSPRINT  DD SYSOUT=*                                                 05KM1753
//SYSOUT    DD SYSOUT=*                                                 05KM1753
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************* 05KM1753
//*  SCRATCH MCCAMISH CVUL DATASET                                      05KM1753
//*  DELETE ALL GENERATIONS OF INPUT FILES                              05KM1753
//********************************************************************* 05KM1753
//SCRTCH2  EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE)                      05KM1753
//SYSPRINT DD  SYSOUT=*                                                 05KM1753
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXH),DISP=SHR                  05KM1753
//********************************************************************* 05KM1753
//*  CREATE EMPTY GENERATION 1 OF THE CVUL INPUT FILE                   05KM1753
//********************************************************************* 05KM1753
//*CREMTY2  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=P12.USVUL$22.CVCM.G0001V00,                         RAINCODE
//CREMTY2  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//                       COND=(0,NE)                                    RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT   DD  DSN=P12.USVUL$22.CVCM.G0001V00,                         RAINCODE
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             SPACE=(TRK,(1,1),RLSE),                                  05KM1753
//             DCB=(MODELDCB,RECFM=FB,LRECL=600,DSORG=PS)               05KM1753
//SYSPRINT DD  SYSOUT=*                                                 05KM1753
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************* 05KM1753
//*  BACKUP MCCAMISH CVUL MASTER FILES                                  05KM1753
//********************************************************************* 05KM1753
//*COPY4A  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY4A  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              05KM1753
//*SYSUT1    DD DSN=VL2.VCOMDR$A.CVULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.CVULMSTR.T,                             RAINCODE
//             DISP=SHR                                                 05KM1753
//*SYSUT2    DD DSN=VL2.VCOMDR$A.CVULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.CVULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     05KM1753
//             SPACE=(TRK,(60,10),RLSE)                                 05KM1753
//SYSUDUMP  DD SYSOUT=D                                                 05KM1753
//SYSPRINT  DD SYSOUT=*                                                 05KM1753
//SYSOUT    DD SYSOUT=*                                                 05KM1753
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//**********************************************************************EP036045
//*  BOLI SECTION                                                       EP036045
//**********************************************************************EP036045
//*******************************************************************   EP036045
//*    SORT INPUT FILE FROM MCCAMISH FOR BOLI PRODUCT                   EP036045
//*    ON TRANSACTION AND POLICY NUMBER                                 EP036045
//*******************************************************************   EP036045
//*                                                                     EP036045
//SORTBA   EXEC PGM=SORT,REGION=2548K                                   EP036045
//SYSOUT   DD  SYSOUT=*                                                 EP036045
//SORTIN   DD  DSN=VL2.VCOMDR$A.BOLI.T,DISP=SHR                         EP036045
//SORTOUT  DD  DSN=VL2.VCOMDR$A.BOLI.SORTOUT.T,                         EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             SPACE=(TRK,(50,50),RLSE)                                 EP036045
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP036045
//*******************************************************************   EP036045
//*  ADD SEQUENCE NUMBER TO THE BOLI INPUT RECORD                       EP036045
//*******************************************************************   EP036045
//BOLISEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP036045
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP036045
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP036045
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP036045
//INFILE   DD  DSN=VL2.VCOMDR$A.BOLI.SORTOUT.T,                         EP036045
//             DISP=SHR                                                 EP036045
//OUTFILE  DD  DSN=VL2.VCOMDR$A.BOLI.SEQNO(+1),                         EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             SPACE=(TRK,(50,50),RLSE)                                 EP036045
//SYSUDUMP DD  SYSOUT=*                                                 EP036045
//SYSOUT   DD  SYSOUT=*                                                 EP036045
//*******************************************************************   EP036045
//* THIS IS THE MAIN PROCESSING FOR BOLI RECORDS:                       EP036045
//*  - VALIDATE MCCAMISH BOLI FILE                                      EP036045
//*  - CREATE BOLI COMMISSION FILE                                      EP036045
//*  - CREATE BOLI CRRFILE                                              EP036045
//*******************************************************************   EP036045
//VALBOLI  EXEC PGM=PWMFCBOL,REGION=4096K,COND=(0,NE)                   EP036045
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP036045
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP036045
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP036045
//BOLIIN   DD  DSN=VL2.VCOMDR$A.BOLI.SEQNO(+1),DISP=SHR                 EP036045
//BOLICOMM DD  DSN=VL2.VCOMDR$A.BOLI.COMM(+1),                          EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             LABEL=(,SUL),                                            EP036045
//             SPACE=(TRK,(900,450),RLSE),                              EP036045
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               EP036045
//BOLIVALD DD  DSN=VL2.VCOMDR$A.BOLI.VALID.T,                           EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             SPACE=(TRK,(50,50),RLSE)                                 EP036045
//BOLIERR  DD  DSN=VL2.VCOMDR$A.BOLI.INVALID.T,                         EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             SPACE=(TRK,(50,50),RLSE),                                EP036045
//             DCB=MODELDCB                                             EP036045
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                    RAINCODE
//*                                                                     EP036045
//*    PROFILE EXTRACT                                                  EP036045
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR            EP036045
//*                                                                     EP036045
//*    VSAM CHANNEL-INFO FILE                                           EP036045
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         EP036045
//*                                                                     EP036045
//*    VSAM MGROUP ENTITY FILE                                          EP036045
//VSAMGRUP  DD DSN=VISS2.ISSGROUK,DISP=SHR                              EP036045
//*                                                                     EP036045
//SYSOUT   DD  SYSOUT=*                                                 EP036045
//SYSABOUT DD  SYSOUT=D                                                 EP036045
//SYSDBOUT DD  SYSOUT=D                                                 EP036045
//SYSUDUMP DD  SYSOUT=D                                                 EP036045
//*                                                                     EP036045
//*****************************************************************     EP036045
//*  SORT BOLI INVALID FILE                                       *     EP036045
//*****************************************************************     EP036045
//SRTBOLI EXEC PGM=SORT,REGION=2548K                                    EP036045
//SYSOUT   DD  SYSOUT=*                                                 EP036045
//SORTIN   DD  DSN=VL2.VCOMDR$A.BOLI.INVALID.T,                         EP036045
//             DISP=SHR                                                 EP036045
//SORTOUT  DD  DSN=VL2.VCOMDR$A.BOLI.INVALID.SORTED.T,                  EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             SPACE=(CYL,(50,50),RLSE)                                 EP036045
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP036045
//*                                                                     EP036045
//*******************************************************************   EP036045
//*    REFORMATS BOLI INVALID FILE TO REPORT FORMAT                     EP036045
//*******************************************************************   EP036045
//BOLIRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    EP036045
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP036045
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP036045
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP036045
//VALIDATA DD  DSN=VL2.VCOMDR$A.BOLI.INVALID.SORTED.T,                  EP036045
//             DISP=SHR                                                 EP036045
//VALIRPT DD   DSN=VL2.VCOMDR$A.BOLI.INVALID(+1),                       EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP036045
//             DCB=MODELDCB                                             EP036045
//SYSOUT   DD  SYSOUT=*                                                 EP036045
//SYSABOUT DD  SYSOUT=*                                                 EP036045
//SYSDBOUT DD  SYSOUT=*                                                 EP036045
//SYSUDUMP DD  SYSOUT=*                                                 EP036045
//*                                                                     EP036045
//********************************************************************* EP045288
//*    MVCOLIX SECTION                                                  EP045288
//**********************************************************************EP045288
//*    SORT INPUT FILE FROM MCCAMISH FOR MVCOLIX PRODUCT                EP045288
//*    ON TRANSACTION AND POLICY NUMBER                                 EP045288
//**********************************************************************EP045288
//SORTMVC  EXEC PGM=SORT,REGION=2548K                                   EP045288
//SYSOUT   DD  SYSOUT=*                                                 EP045288
//SORTIN   DD  DSN=VL2.VCOMDR$A.MVCOLIX.T,DISP=SHR                      EP045288
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MVCOLIX.SORTOUT.T,                      EP045288
//             DISP=(,CATLG,DELETE),                                    EP045288
//             SPACE=(TRK,(50,50),RLSE)                                 EP045288
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP045288
//*******************************************************************   EP045288
//*  ADD SEQUENCE NUMBER TO THE MVCOLIX INPUT RECORD                    EP045288
//*******************************************************************   EP045288
//MVCOSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP045288
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP045288
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP045288
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP045288
//INFILE   DD  DSN=VL2.VCOMDR$A.MVCOLIX.SORTOUT.T,                      EP045288
//             DISP=SHR                                                 EP045288
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MVCOLIX.SEQNO(+1),                      EP045288
//             DISP=(,CATLG,DELETE),                                    EP045288
//             SPACE=(TRK,(50,50),RLSE)                                 EP045288
//SYSUDUMP DD  SYSOUT=*                                                 EP045288
//SYSOUT   DD  SYSOUT=*                                                 EP045288
//*******************************************************************   EP045288
//* VALIDATE MVCOLIX RECORDS FROM MCCAMISH.                             EP045288
//*******************************************************************   EP045288
//VALMVCO  EXEC PGM=PWMFMVCV,REGION=4096K,COND=(0,NE)                   EP045288
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP045288
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP045288
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP045288
//FILEIN   DD  DSN=VL2.VCOMDR$A.MVCOLIX.SEQNO(+1),DISP=SHR              EP045288
//FILEVAL  DD  DSN=VL2.VCOMDR$A.MVCOLIX.VALID.T,                        EP045288
//             DISP=(,CATLG,DELETE),                                    EP045288
//             SPACE=(TRK,(50,50),RLSE)                                 EP045288
//FILEERR  DD  DSN=VL2.VCOMDR$A.MVCOLIX.INVALID.T,                      EP045288
//             DISP=(,CATLG,DELETE),                                    EP045288
//             SPACE=(TRK,(50,50),RLSE),                                EP045288
//             DCB=MODELDCB                                             EP045288
//SYSOUT   DD  SYSOUT=*                                                 EP045288
//SYSABOUT DD  SYSOUT=D                                                 EP045288
//SYSDBOUT DD  SYSOUT=D                                                 EP045288
//SYSUDUMP DD  SYSOUT=D                                                 EP045288
//*                                                                     EP045288
//*******************************************************************   EP045288
//* SORT INVALID MVCOLIX RECORDS.                                       EP045288
//*******************************************************************   EP045288
//SRTMVCO EXEC PGM=SORT,REGION=2548K                                    EP045288
//SYSOUT   DD  SYSOUT=*                                                 EP045288
//SORTIN   DD  DSN=VL2.VCOMDR$A.MVCOLIX.INVALID.T,                      EP045288
//             DISP=SHR                                                 EP045288
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MVCOLIX.INVALID.SORTED.T,               EP045288
//             DISP=(,CATLG,DELETE),                                    EP045288
//             SPACE=(CYL,(50,50),RLSE)                                 EP045288
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP045288
//*                                                                     EP045288
//*******************************************************************   EP045288
//* PRINT MVCOLIX INVALID REPORT.                                       EP045288
//*******************************************************************   EP045288
//MVCORPT  EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                   EP045288
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP045288
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP045288
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP045288
//VALIDATA DD  DSN=VL2.VCOMDR$A.MVCOLIX.INVALID.SORTED.T,               EP045288
//             DISP=SHR                                                 EP045288
//VALIRPT DD   DSN=VL2.VCOMDR$A.MVCOLIX.INVALID(+1),                    EP045288
//             DISP=(,CATLG,DELETE),                                    EP045288
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP045288
//             DCB=MODELDCB                                             EP045288
//SYSOUT   DD  SYSOUT=*                                                 EP045288
//SYSABOUT DD  SYSOUT=*                                                 EP045288
//SYSDBOUT DD  SYSOUT=*                                                 EP045288
//SYSUDUMP DD  SYSOUT=*                                                 EP045288
//*                                                                     EP045288
//*******************************************************************   EP045288
//* CONVERT VALID MVCOLIX RECORDS INTO MASTERS                          EP045288
//*******************************************************************   EP045288
//CNVMVCL  EXEC PGM=PWMFMVCC,REGION=4096K,COND=(0,NE)                   EP045288
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP045288
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP045288
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP045288
//VALREC   DD  DSN=VL2.VCOMDR$A.MVCOLIX.VALID.T,                        EP045288
//             DISP=SHR                                                 EP045288
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MVCOLIXM.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP045288
//             LABEL=(,SUL),                                            EP045288
//             SPACE=(CYL,(60,25),RLSE),                                EP045288
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 EP045288
//SYSABOUT DD  SYSOUT=D                                                 EP045288
//SYSDBOUT DD  SYSOUT=D                                                 EP045288
//SYSUDUMP DD  SYSOUT=D                                                 EP045288
//*                                                                     EP045288
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MVCOLIXM.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MVCOLIXM.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************* EP045288
//*  BACKUP MCCAMISH MVCOLIX MASTER FILES                               EP045288
//********************************************************************* EP045288
//*COPYMVC EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYMVC EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP045288
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MVCOLIXM.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MVCOLIXM.T,                             RAINCODE
//             DISP=SHR                                                 EP045288
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MVCOLIXM.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MVCOLIXM.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP045288
//             SPACE=(TRK,(60,10),RLSE)                                 EP045288
//SYSUDUMP  DD SYSOUT=D                                                 EP045288
//SYSPRINT  DD SYSOUT=*                                                 EP045288
//SYSOUT    DD SYSOUT=*                                                 EP045288
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************* 05KM1753
//*    AVUL SECTION                                                     06KM8939
//**********************************************************************06KM8939
//*    SORT INPUT FILE FROM MCCAMISH FOR AVUL PRODUCT                   06KM8939
//*    ON TRANSACTION AND POLICY NUMBER                                 06KM8939
//**********************************************************************06KM8939
//SORT1B   EXEC PGM=SORT,REGION=2548K                                   06KM8939
//SYSOUT   DD  SYSOUT=*                                                 06KM8939
//SORTIN   DD  DSN=VL2.VCOMDR$A.AVUL.T,DISP=SHR                         06KM8939
//SORTOUT  DD  DSN=VL2.VCOMDR$A.AVUL.SORTOUT.T,                         06KM8939
//             DISP=(,CATLG,DELETE),                                    06KM8939
//             SPACE=(TRK,(50,50),RLSE)                                 06KM8939
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  06KM8939
//*******************************************************************   06KM8939
//*  ADD SEQUENCE NUMBER TO THE AVUL INPUT RECORD                       06KM8939
//*******************************************************************   06KM8939
//AVULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   06KM8939
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           06KM8939
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           06KM8939
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         06KM8939
//INFILE   DD  DSN=VL2.VCOMDR$A.AVUL.SORTOUT.T,                         06KM8939
//             DISP=SHR                                                 06KM8939
//OUTFILE  DD  DSN=VL2.VCOMDR$A.AVUL.SEQNO(+1),                         06KM8939
//             DISP=(,CATLG,DELETE),                                    06KM8939
//             SPACE=(TRK,(50,50),RLSE)                                 06KM8939
//SYSUDUMP DD  SYSOUT=*                                                 06KM8939
//SYSOUT   DD  SYSOUT=*                                                 06KM8939
//*******************************************************************   06KM8939
//* VALIDATE AVUL RECORDS FROM MCCAMISH.                                06KM8939
//*******************************************************************   06KM8939
//VALAVUL  EXEC PGM=PWMFCAVV,REGION=4096K,COND=(0,NE)                   06KM8939
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           06KM8939
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           06KM8939
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         06KM8939
//AVULIN   DD  DSN=VL2.VCOMDR$A.AVUL.SEQNO(+1),DISP=SHR                 06KM8939
//AVULVALD DD  DSN=VL2.VCOMDR$A.AVUL.VALID.T,                           06KM8939
//             DISP=(,CATLG,DELETE),                                    06KM8939
//             SPACE=(TRK,(50,50),RLSE)                                 06KM8939
//AVULERR  DD  DSN=VL2.VCOMDR$A.AVUL.INVALID.T,                         NJ028381
//             DISP=(,CATLG,DELETE),                                    06KM8939
//             SPACE=(TRK,(50,50),RLSE),                                06KM8939
//             DCB=MODELDCB                                             06KM8939
//SYSOUT   DD  SYSOUT=*                                                 06KM8939
//SYSABOUT DD  SYSOUT=D                                                 06KM8939
//SYSDBOUT DD  SYSOUT=D                                                 06KM8939
//SYSUDUMP DD  SYSOUT=D                                                 06KM8939
//*                                                                     NJ028381
//SRTAVUL EXEC PGM=SORT,REGION=2548K                                    NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SORTIN   DD  DSN=VL2.VCOMDR$A.AVUL.INVALID.T,                         NJ028381
//             DISP=SHR                                                 NJ028381
//SORTOUT  DD  DSN=VL2.VCOMDR$A.AVUL.INVALID.SORTED.T,                  NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//             SPACE=(CYL,(50,50),RLSE)                                 NJ028381
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  NJ028381
//*                                                                     NJ028381
//AVULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    NJ028381
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         NJ028381
//VALIDATA DD  DSN=VL2.VCOMDR$A.AVUL.INVALID.SORTED.T,                  NJ028381
//             DISP=SHR                                                 NJ028381
//VALIRPT DD   DSN=VL2.VCOMDR$A.AVUL.INVALID(+1),                       NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                NJ028381
//             DCB=MODELDCB                                             NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SYSABOUT DD  SYSOUT=*                                                 NJ028381
//SYSDBOUT DD  SYSOUT=*                                                 NJ028381
//SYSUDUMP DD  SYSOUT=*                                                 NJ028381
//*                                                                     NJ028381
//*******************************************************************   06KM8939
//* CONVERT VALID AVUL RECORDS INTO MASTERS                             06KM8939
//*******************************************************************   06KM8939
//CNVAVUL  EXEC PGM=PWMFCAVC,REGION=4096K,COND=(0,NE)                   06KM8939
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           06KM8939
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           06KM8939
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         06KM8939
//AVULREC  DD  DSN=VL2.VCOMDR$A.AVUL.VALID.T,                           06KM8939
//             DISP=SHR                                                 06KM8939
//MASTOUTS DD  DSN=VL2.VCOMDR$A.AVULMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    06KM8939
//             LABEL=(,SUL),                                            06KM8939
//             SPACE=(CYL,(60,25),RLSE),                                06KM8939
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.AVUL.DEFREC.T,                          EP155025
//             DISP=(,CATLG,DELETE),                                    EP155025
//             LABEL=(,SUL),                                            EP155025
//             SPACE=(CYL,(60,25),RLSE)                                 EP155025
//SYSOUT   DD  SYSOUT=*                                                 06KM8939
//SYSABOUT DD  SYSOUT=D                                                 06KM8939
//SYSDBOUT DD  SYSOUT=D                                                 06KM8939
//SYSUDUMP DD  SYSOUT=D                                                 06KM8939
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.AVULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.AVULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************* 06KM8939
//*  BACKUP MCCAMISH AVUL MASTER FILES                                  06KM8939
//********************************************************************* 06KM8939
//*COPY4B  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY4B  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              06KM8939
//*SYSUT1    DD DSN=VL2.VCOMDR$A.AVULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.AVULMSTR.T,                             RAINCODE
//             DISP=SHR                                                 06KM8939
//*SYSUT2    DD DSN=VL2.VCOMDR$A.AVULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.AVULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     06KM8939
//             SPACE=(TRK,(60,10),RLSE)                                 06KM8939
//SYSUDUMP  DD SYSOUT=D                                                 06KM8939
//SYSPRINT  DD SYSOUT=*                                                 06KM8939
//SYSOUT    DD SYSOUT=*                                                 06KM8939
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************* AK014019
//*    MPVUL SECTION                                                    AK014019
//**********************************************************************AK014019
//*    SORT INPUT FILE FROM MCCAMISH FOR MPVUL PRODUCT                  AK014019
//*    ON TRANSACTION AND POLICY NUMBER                                 AK014019
//**********************************************************************AK014019
//SORT1C   EXEC PGM=SORT,REGION=2548K                                   AK014019
//SYSOUT   DD  SYSOUT=*                                                 AK014019
//SORTIN   DD  DSN=VL2.VCOMDR$A.MPVUL.T,DISP=SHR                        AK014019
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MPVUL.SORTOUT.T,                        AK014019
//             DISP=(,CATLG,DELETE),                                    AK014019
//             SPACE=(TRK,(50,50),RLSE)                                 AK014019
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  AK014019
//*******************************************************************   AK014019
//*  ADD SEQUENCE NUMBER TO THE MPVUL INPUT RECORD                      AK014019
//*******************************************************************   AK014019
//MPVULSEQ EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   AK014019
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AK014019
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AK014019
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AK014019
//INFILE   DD  DSN=VL2.VCOMDR$A.MPVUL.SORTOUT.T,                        AK014019
//             DISP=SHR                                                 AK014019
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MPVUL.SEQNO(+1),                        AK014019
//             DISP=(,CATLG,DELETE),                                    AK014019
//             SPACE=(TRK,(50,50),RLSE)                                 AK014019
//SYSUDUMP DD  SYSOUT=*                                                 AK014019
//SYSOUT   DD  SYSOUT=*                                                 AK014019
//*******************************************************************   AK014019
//* VALIDATE MPVUL RECORDS FROM MCCAMISH.                               AK014019
//*******************************************************************   AK014019
//VALMPVUL EXEC PGM=PWMFCMVV,REGION=4096K,COND=(0,NE)                   AK014019
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AK014019
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AK014019
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AK014019
//MPVULIN  DD  DSN=VL2.VCOMDR$A.MPVUL.SEQNO(+1),DISP=SHR                AK014019
//MPVULVLD DD  DSN=VL2.VCOMDR$A.MPVUL.VALID.T,                          AK014019
//             DISP=(,CATLG,DELETE),                                    AK014019
//             SPACE=(TRK,(50,50),RLSE)                                 AK014019
//MPVULERR DD  DSN=VL2.VCOMDR$A.MPVUL.INVALID.T,                        RAINCODE
//             DISP=(,CATLG,DELETE),                                    AK014019
//             SPACE=(TRK,(50,50),RLSE),                                AK014019
//             DCB=MODELDCB                                             AK014019
//SYSOUT   DD  SYSOUT=*                                                 AK014019
//SYSABOUT DD  SYSOUT=D                                                 AK014019
//SYSDBOUT DD  SYSOUT=D                                                 AK014019
//SYSUDUMP DD  SYSOUT=D                                                 AK014019
//*                                                                     NJ028381
//SRTMPVUL EXEC PGM=SORT,REGION=2548K                                   NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SORTIN   DD  DSN=VL2.VCOMDR$A.MPVUL.INVALID.T,                        NJ028381
//             DISP=SHR                                                 NJ028381
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MPVUL.INVALID.SORTED.T,                 NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//             SPACE=(CYL,(50,50),RLSE)                                 NJ028381
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  NJ028381
//*                                                                     NJ028381
//MPVULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                   NJ028381
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         NJ028381
//VALIDATA DD  DSN=VL2.VCOMDR$A.MPVUL.INVALID.SORTED.T,                 NJ028381
//             DISP=SHR                                                 NJ028381
//VALIRPT DD   DSN=VL2.VCOMDR$A.MPVUL.INVALID(+1),                      NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                NJ028381
//             DCB=MODELDCB                                             NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SYSABOUT DD  SYSOUT=*                                                 NJ028381
//SYSDBOUT DD  SYSOUT=*                                                 NJ028381
//SYSUDUMP DD  SYSOUT=*                                                 NJ028381
//*                                                                     NJ028381
//*******************************************************************   AK014019
//* CONVERT VALID MPVUL RECORDS INTO MASTERS                            AK014019
//*******************************************************************   AK014019
//CNVMPVUL EXEC PGM=PWMFCMVC,REGION=4096K,COND=(0,NE)                   AK014019
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AK014019
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AK014019
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AK014019
//MPVULREC DD  DSN=VL2.VCOMDR$A.MPVUL.VALID.T,                          AK014019
//             DISP=SHR                                                 AK014019
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MPVULMST.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    AK014019
//             LABEL=(,SUL),                                            AK014019
//             SPACE=(CYL,(60,25),RLSE),                                AK014019
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//MPVULOUT DD  DSN=VL2.VCOMDR$A.MPVUL.DEFREC.T,                         MN016169
//             DISP=(,CATLG,DELETE),                                    MN016169
//             LABEL=(,SUL),                                            MN016169
//             SPACE=(CYL,(60,25),RLSE)                                 MN016169
//SYSOUT   DD  SYSOUT=*                                                 AK014019
//SYSABOUT DD  SYSOUT=D                                                 AK014019
//SYSDBOUT DD  SYSOUT=D                                                 AK014019
//SYSUDUMP DD  SYSOUT=D                                                 AK014019
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MPVULMST.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MPVULMST.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************* AK014019
//*  BACKUP MCCAMISH MPVUL MASTER FILES                                 AK014019
//********************************************************************* AK014019
//*MPVULBK EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//MPVULBK EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              AK014019
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MPVULMST.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MPVULMST.T,                             RAINCODE
//             DISP=SHR                                                 AK014019
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MPVULMST.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MPVULMST.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     AK014019
//             SPACE=(TRK,(60,10),RLSE)                                 AK014019
//SYSUDUMP  DD SYSOUT=D                                                 AK014019
//SYSPRINT  DD SYSOUT=*                                                 AK014019
//SYSOUT    DD SYSOUT=*                                                 AK014019
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     EP029783
//********************************************************************* EP029783
//*    SVUL SECTION                                                     EP029783
//**********************************************************************EP029783
//*    SORT INPUT FILE FROM MCCAMISH FOR SVUL PRODUCT                   EP029783
//*    ON TRANSACTION AND POLICY NUMBER                                 EP029783
//**********************************************************************EP029783
//SORT1E   EXEC PGM=SORT,REGION=2548K                                   EP029783
//SYSOUT   DD  SYSOUT=*                                                 EP029783
//SORTIN   DD  DSN=VL2.VCOMDR$A.SVUL.T,DISP=SHR                         EP029783
//SORTOUT  DD  DSN=VL2.VCOMDR$A.SVUL.SORTOUT.T,                         EP029783
//             DISP=(,CATLG,DELETE),                                    EP029783
//             SPACE=(TRK,(50,50),RLSE)                                 EP029783
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP029783
//*******************************************************************   EP029783
//*  ADD SEQUENCE NUMBER TO THE SVUL INPUT RECORD                       EP029783
//*******************************************************************   EP029783
//SVULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP029783
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP029783
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP029783
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP029783
//INFILE   DD  DSN=VL2.VCOMDR$A.SVUL.SORTOUT.T,                         EP029783
//             DISP=SHR                                                 EP029783
//OUTFILE  DD  DSN=VL2.VCOMDR$A.SVUL.SEQNO(+1),                         EP029783
//             DISP=(,CATLG,DELETE),                                    EP029783
//             SPACE=(TRK,(50,50),RLSE)                                 EP029783
//SYSUDUMP DD  SYSOUT=*                                                 EP029783
//SYSOUT   DD  SYSOUT=*                                                 EP029783
//*******************************************************************   EP029783
//* VALIDATE SVUL RECORDS FROM MCCAMISH.                                EP029783
//*******************************************************************   EP029783
//VALSVUL  EXEC PGM=PWMFCSVV,REGION=4096K,COND=(0,NE)                   EP029783
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP029783
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP029783
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP029783
//SVULIN   DD  DSN=VL2.VCOMDR$A.SVUL.SEQNO(+1),DISP=SHR                 EP029783
//SVULVLD  DD  DSN=VL2.VCOMDR$A.SVUL.VALID.T,                           EP029783
//             DISP=(,CATLG,DELETE),                                    EP029783
//             SPACE=(TRK,(50,50),RLSE)                                 EP029783
//SVULERR  DD  DSN=VL2.VCOMDR$A.SVUL.INVALID.T,                         EP029783
//             DISP=(,CATLG,DELETE),                                    EP029783
//             SPACE=(TRK,(50,50),RLSE),                                EP029783
//             DCB=MODELDCB                                             EP029783
//SYSOUT   DD  SYSOUT=*                                                 EP029783
//SYSABOUT DD  SYSOUT=D                                                 EP029783
//SYSDBOUT DD  SYSOUT=D                                                 EP029783
//SYSUDUMP DD  SYSOUT=D                                                 EP029783
//*                                                                     EP029783
//*******************************************************************   EP029783
//* SORT INVALID SVUL RECORDS.                                          EP029783
//*******************************************************************   EP029783
//SRTSVUL EXEC PGM=SORT,REGION=2548K                                    EP029783
//SYSOUT   DD  SYSOUT=*                                                 EP029783
//SORTIN   DD  DSN=VL2.VCOMDR$A.SVUL.INVALID.T,                         EP029783
//             DISP=SHR                                                 EP029783
//SORTOUT  DD  DSN=VL2.VCOMDR$A.SVUL.INVALID.SORTED.T,                  EP029783
//             DISP=(,CATLG,DELETE),                                    EP029783
//             SPACE=(CYL,(50,50),RLSE)                                 EP029783
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP029783
//*                                                                     EP029783
//*******************************************************************   EP029783
//* PRINT SVUL INVALID REPORT.                                          EP029783
//*******************************************************************   EP029783
//SVULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    EP029783
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP029783
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP029783
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP029783
//VALIDATA DD  DSN=VL2.VCOMDR$A.SVUL.INVALID.SORTED.T,                  EP029783
//             DISP=SHR                                                 EP029783
//VALIRPT DD   DSN=VL2.VCOMDR$A.SVUL.INVALID(+1),                       EP029783
//             DISP=(,CATLG,DELETE),                                    EP029783
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP029783
//             DCB=MODELDCB                                             EP029783
//SYSOUT   DD  SYSOUT=*                                                 EP029783
//SYSABOUT DD  SYSOUT=*                                                 EP029783
//SYSDBOUT DD  SYSOUT=*                                                 EP029783
//SYSUDUMP DD  SYSOUT=*                                                 EP029783
//*                                                                     EP029783
//*******************************************************************   EP029783
//* CONVERT VALID SVUL RECORDS INTO MASTERS                             EP029783
//*******************************************************************   EP029783
//CNVSVUL  EXEC PGM=PWMFCSVC,REGION=4096K,COND=(0,NE)                   EP029783
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP029783
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP029783
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP029783
//SVULREC  DD  DSN=VL2.VCOMDR$A.SVUL.VALID.T,                           EP029783
//             DISP=SHR                                                 EP029783
//MASTOUTS DD  DSN=VL2.VCOMDR$A.SVULMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP029783
//             LABEL=(,SUL),                                            EP029783
//             SPACE=(CYL,(60,25),RLSE),                                EP029783
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 EP029783
//SYSABOUT DD  SYSOUT=D                                                 EP029783
//SYSDBOUT DD  SYSOUT=D                                                 EP029783
//SYSUDUMP DD  SYSOUT=D                                                 EP029783
//*                                                                     EP029783
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.SVULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.SVULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP029783
//*  BACKUP MCCAMISH SVUL MASTER FILES                                  EP029783
//********************************************************************* EP029783
//*COPYSVU EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYSVU EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP029783
//*SYSUT1    DD DSN=VL2.VCOMDR$A.SVULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.SVULMSTR.T,                             RAINCODE
//             DISP=SHR                                                 EP029783
//*SYSUT2    DD DSN=VL2.VCOMDR$A.SVULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.SVULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP029783
//             SPACE=(TRK,(60,10),RLSE)                                 EP029783
//SYSUDUMP  DD SYSOUT=D                                                 EP029783
//SYSPRINT  DD SYSOUT=*                                                 EP029783
//SYSOUT    DD SYSOUT=*                                                 EP029783
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     AK014019
//********************************************************************* EP038822
//*    MSVUL SECTION                                                    EP038822
//**********************************************************************EP038822
//*    SORT INPUT FILE FROM MCCAMISH FOR MSVUL PRODUCT                  EP038822
//*    ON TRANSACTION AND POLICY NUMBER                                 EP038822
//**********************************************************************EP038822
//SORTMSV  EXEC PGM=SORT,REGION=2548K                                   EP038822
//SYSOUT   DD  SYSOUT=*                                                 EP038822
//SORTIN   DD  DSN=VL2.VCOMDR$A.MSVUL.T,DISP=SHR                        EP038822
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MSVUL.SORTOUT.T,                        EP038822
//             DISP=(,CATLG,DELETE),                                    EP038822
//             SPACE=(TRK,(50,50),RLSE)                                 EP038822
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP038822
//*******************************************************************   EP038822
//*  ADD SEQUENCE NUMBER TO THE MSVUL INPUT RECORD                      EP038822
//*******************************************************************   EP038822
//MSVLSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP038822
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP038822
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP038822
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP038822
//INFILE   DD  DSN=VL2.VCOMDR$A.MSVUL.SORTOUT.T,                        EP038822
//             DISP=SHR                                                 EP038822
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MSVUL.SEQNO(+1),                        EP038822
//             DISP=(,CATLG,DELETE),                                    EP038822
//             SPACE=(TRK,(50,50),RLSE)                                 EP038822
//SYSUDUMP DD  SYSOUT=*                                                 EP038822
//SYSOUT   DD  SYSOUT=*                                                 EP038822
//*******************************************************************   EP038822
//* VALIDATE MSVULX RECORDS FROM MCCAMISH.                              EP038822
//*******************************************************************   EP038822
//VALMSVL  EXEC PGM=PWMFMSVV,REGION=4096K,COND=(0,NE)                   EP038822
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP038822
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP038822
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP038822
//MSVULIN  DD  DSN=VL2.VCOMDR$A.MSVUL.SEQNO(+1),DISP=SHR                EP038822
//MSVULVAL DD DSN=VL2.VCOMDR$A.MSVUL.VALID.T,                           EP038822
//             DISP=(,CATLG,DELETE),                                    EP038822
//             SPACE=(TRK,(50,50),RLSE)                                 EP038822
//MSVULERR DD  DSN=VL2.VCOMDR$A.MSVUL.INVALID.T,                        EP038822
//             DISP=(,CATLG,DELETE),                                    EP038822
//             SPACE=(TRK,(50,50),RLSE),                                EP038822
//             DCB=MODELDCB                                             EP038822
//SYSOUT   DD  SYSOUT=*                                                 EP038822
//SYSABOUT DD  SYSOUT=D                                                 EP038822
//SYSDBOUT DD  SYSOUT=D                                                 EP038822
//SYSUDUMP DD  SYSOUT=D                                                 EP038822
//*                                                                     EP038822
//*******************************************************************   EP038822
//* SORT INVALID MSVUL RECORDS.                                         EP038822
//*******************************************************************   EP038822
//SRTMSVL EXEC PGM=SORT,REGION=2548K                                    EP038822
//SYSOUT   DD  SYSOUT=*                                                 EP038822
//SORTIN   DD  DSN=VL2.VCOMDR$A.MSVUL.INVALID.T,                        EP038822
//             DISP=SHR                                                 EP038822
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MSVUL.INVALID.SORTED.T,                 EP038822
//             DISP=(,CATLG,DELETE),                                    EP038822
//             SPACE=(CYL,(50,50),RLSE)                                 EP038822
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP038822
//*                                                                     EP038822
//*******************************************************************   EP038822
//* PRINT MSVULX INVALID REPORT.                                        EP038822
//*******************************************************************   EP038822
//MSVLRPT  EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                   EP038822
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP038822
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP038822
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP038822
//VALIDATA DD  DSN=VL2.VCOMDR$A.MSVUL.INVALID.SORTED.T,                 EP038822
//             DISP=SHR                                                 EP038822
//VALIRPT DD   DSN=VL2.VCOMDR$A.MSVUL.INVALID(+1),                      EP038822
//             DISP=(,CATLG,DELETE),                                    EP038822
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP038822
//             DCB=MODELDCB                                             EP038822
//SYSOUT   DD  SYSOUT=*                                                 EP038822
//SYSABOUT DD  SYSOUT=*                                                 EP038822
//SYSDBOUT DD  SYSOUT=*                                                 EP038822
//SYSUDUMP DD  SYSOUT=*                                                 EP038822
//*                                                                     EP038822
//*******************************************************************   EP038822
//* CONVERT VALID MSVULX RECORDS INTO MASTERS                           EP038822
//*******************************************************************   EP038822
//CNVMSVL  EXEC PGM=PWMFMSVC,REGION=4096K,COND=(0,NE)                   EP038822
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP038822
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP038822
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP038822
//MSVULREC DD  DSN=VL2.VCOMDR$A.MSVUL.VALID.T,                          EP038822
//             DISP=SHR                                                 EP038822
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MSVULMST.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP038822
//             LABEL=(,SUL),                                            EP038822
//             SPACE=(CYL,(60,25),RLSE),                                EP038822
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//MSVULOUT DD  DSN=VL2.VCOMDR$A.MSVUL.DEFREC.T,                         EP038822
//             DISP=(,CATLG,DELETE),                                    EP038822
//             LABEL=(,SUL),                                            EP038822
//             SPACE=(CYL,(60,25),RLSE)                                 EP038822
//SYSOUT   DD  SYSOUT=*                                                 EP038822
//SYSABOUT DD  SYSOUT=D                                                 EP038822
//SYSDBOUT DD  SYSOUT=D                                                 EP038822
//SYSUDUMP DD  SYSOUT=D                                                 EP038822
//*                                                                     EP038822
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MSVULMST.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MSVULMST.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP038822
//*  BACKUP MCCAMISH MSVULX MASTER FILES                                EP038822
//********************************************************************* EP038822
//*COPYMSV EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYMSV EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP038822
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MSVULMST.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MSVULMST.T,                             RAINCODE
//             DISP=SHR                                                 EP038822
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MSVULMST.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MSVULMST.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP038822
//             SPACE=(TRK,(60,10),RLSE)                                 EP038822
//SYSUDUMP  DD SYSOUT=D                                                 EP038822
//SYSPRINT  DD SYSOUT=*                                                 EP038822
//SYSOUT    DD SYSOUT=*                                                 EP038822
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************* EP040639
//*    MVULX SECTION                                                    EP040639
//**********************************************************************EP040639
//*    SORT INPUT FILE FROM MCCAMISH FOR MVULX PRODUCT                  EP040639
//*    ON TRANSACTION AND POLICY NUMBER                                 EP040639
//**********************************************************************EP040639
//SORTMVU  EXEC PGM=SORT,REGION=2548K                                   EP040639
//SYSOUT   DD  SYSOUT=*                                                 EP040639
//SORTIN   DD  DSN=VL2.VCOMDR$A.MVULX.T,DISP=SHR                        EP040639
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MVULX.SORTOUT.T,                        EP040639
//             DISP=(,CATLG,DELETE),                                    EP040639
//             SPACE=(TRK,(50,50),RLSE)                                 EP040639
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP040639
//*******************************************************************   EP040639
//*  ADD SEQUENCE NUMBER TO THE MVULX INPUT RECORD                      EP040639
//*******************************************************************   EP040639
//MVULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP040639
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP040639
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP040639
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP040639
//INFILE   DD  DSN=VL2.VCOMDR$A.MVULX.SORTOUT.T,                        EP040639
//             DISP=SHR                                                 EP040639
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MVULX.SEQNO(+1),                        EP040639
//             DISP=(,CATLG,DELETE),                                    EP040639
//             SPACE=(TRK,(50,50),RLSE)                                 EP040639
//SYSUDUMP DD  SYSOUT=*                                                 EP040639
//SYSOUT   DD  SYSOUT=*                                                 EP040639
//*******************************************************************   EP040639
//* VALIDATE MVULX RECORDS FROM MCCAMISH.                               EP040639
//*******************************************************************   EP040639
//VALMVUL  EXEC PGM=PWMFMVUV,REGION=4096K,COND=(0,NE)                   EP040639
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP040639
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP040639
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP040639
//FILEIN   DD  DSN=VL2.VCOMDR$A.MVULX.SEQNO(+1),DISP=SHR                EP040639
//FILEVAL  DD DSN=VL2.VCOMDR$A.MVULX.VALID.T,                           EP040639
//             DISP=(,CATLG,DELETE),                                    EP040639
//             SPACE=(TRK,(50,50),RLSE)                                 EP040639
//FILEERR  DD  DSN=VL2.VCOMDR$A.MVULX.INVALID.T,                        EP040639
//             DISP=(,CATLG,DELETE),                                    EP040639
//             SPACE=(TRK,(50,50),RLSE),                                EP040639
//             DCB=MODELDCB                                             EP040639
//SYSOUT   DD  SYSOUT=*                                                 EP040639
//SYSABOUT DD  SYSOUT=D                                                 EP040639
//SYSDBOUT DD  SYSOUT=D                                                 EP040639
//SYSUDUMP DD  SYSOUT=D                                                 EP040639
//*                                                                     EP040639
//*******************************************************************   EP040639
//* SORT INVALID MVULX RECORDS.                                         EP040639
//*******************************************************************   EP040639
//SRTMVUL EXEC PGM=SORT,REGION=2548K                                    EP040639
//SYSOUT   DD  SYSOUT=*                                                 EP040639
//SORTIN   DD  DSN=VL2.VCOMDR$A.MVULX.INVALID.T,                        EP040632
//             DISP=SHR                                                 EP040639
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MVULX.INVALID.SORTED.T,                 EP040639
//             DISP=(,CATLG,DELETE),                                    EP040639
//             SPACE=(CYL,(50,50),RLSE)                                 EP040639
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP040639
//*                                                                     EP040639
//*******************************************************************   EP040639
//* PRINT MVULX INVALID REPORT.                                         EP040639
//*******************************************************************   EP040639
//MVULRPT  EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                   EP040639
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP040639
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP040639
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP040639
//VALIDATA DD  DSN=VL2.VCOMDR$A.MVULX.INVALID.SORTED.T,                 EP040639
//             DISP=SHR                                                 EP040639
//VALIRPT DD   DSN=VL2.VCOMDR$A.MVULX.INVALID(+1),                      EP040639
//             DISP=(,CATLG,DELETE),                                    EP040639
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP040639
//             DCB=MODELDCB                                             EP040639
//SYSOUT   DD  SYSOUT=*                                                 EP040639
//SYSABOUT DD  SYSOUT=*                                                 EP040639
//SYSDBOUT DD  SYSOUT=*                                                 EP040639
//SYSUDUMP DD  SYSOUT=*                                                 EP040639
//*                                                                     EP040639
//*******************************************************************   EP040639
//* CONVERT VALID MVULX RECORDS INTO MASTERS                            EP040639
//*******************************************************************   EP040639
//CNVMVUL  EXEC PGM=PWMFMVUC,REGION=4096K,COND=(0,NE)                   EP040639
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP040639
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP040639
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP040639
//VALREC   DD  DSN=VL2.VCOMDR$A.MVULX.VALID.T,                          EP040639
//             DISP=SHR                                                 EP040639
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MVULXMST.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP040639
//             LABEL=(,SUL),                                            EP040639
//             SPACE=(CYL,(60,25),RLSE),                                EP040632
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.MVULX.DEFREC.T,                         EP078598
//             DISP=(,CATLG,DELETE),                                    EP078598
//             LABEL=(,SUL),                                            EP078598
//             SPACE=(CYL,(60,25),RLSE)                                 EP078598
//SYSOUT   DD  SYSOUT=*                                                 EP048410
//SYSABOUT DD  SYSOUT=D                                                 EP048410
//SYSDBOUT DD  SYSOUT=D                                                 EP048410
//SYSUDUMP DD  SYSOUT=D                                                 EP048410
//SYSOUT   DD  SYSOUT=*                                                 EP040639
//SYSABOUT DD  SYSOUT=D                                                 EP040639
//SYSDBOUT DD  SYSOUT=D                                                 EP040639
//SYSUDUMP DD  SYSOUT=D                                                 EP040639
//*                                                                     EP040639
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MVULXMST.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MVULXMST.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP040639
//*  BACKUP MCCAMISH MVULX MASTER FILES                                 EP040639
//********************************************************************* EP040639
//*COPYMVU EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYMVU EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP040639
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MVULXMST.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MVULXMST.T,                             RAINCODE
//             DISP=SHR                                                 EP040639
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MVULXMST.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MVULXMST.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP040639
//             SPACE=(TRK,(60,10),RLSE)                                 EP040639
//SYSUDUMP  DD SYSOUT=D                                                 EP040639
//SYSPRINT  DD SYSOUT=*                                                 EP040639
//SYSOUT    DD SYSOUT=*                                                 EP040639
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//**********************************************************************EP032905
//*    SORT INPUT FILE FROM MCCAMISH TO SEPARATE RECORDS INTO :         EP032905
//*               MPUL, MSULX, MULX, IUL, MPIUL12, MGIUL12, MGA14       AB178834
//*                                                                     AB178834
//*PM384573 - PUL18 WITH HER RIDER.                                     AS384573
//* VALIDATION AND CONVERSION MODULES OF AIUL PRODUCT ARE REUSED FOR    AS384573
//* NEW MCCAMISH PRODUCT PUL18. FROM THE FILE P12.USVUL$22.MPCM         AS384573
//* THE PUL18 PRODUCTS WITH GPB 129 WILL GO TO VL2.VCOMDR$A.AIUL.T FILE.AS384573
//*PM414381 - VALIDATION MODULE OF AIUL IS REUSED FOR MAIUL AND MAUL    AS414381
//**********************************************************************EP032905
//SORTPB   EXEC PGM=SORT,REGION=2548K                                   EP032905
//SYSOUT   DD  SYSOUT=*                                                 EP032905
//SORTIN   DD  DSN=P12.USVUL$22.MPCM,DISP=SHR                           EP032905
//SORTOF1  DD  DSN=VL2.VCOMDR$A.MPUL.T,                                 EP032905
//             DISP=(,CATLG,DELETE),                                    EP032905
//             SPACE=(TRK,(50,50),RLSE)                                 EP032905
//SORTOF2  DD  DSN=VL2.VCOMDR$A.MSUL.T,                                 EP032905
//             DISP=(,CATLG,DELETE),                                    EP032905
//             SPACE=(TRK,(50,50),RLSE)                                 EP032905
//SORTOF3  DD  DSN=VL2.VCOMDR$A.MULX.T,                                 EP048410
//             DISP=(,CATLG,DELETE),                                    EP048410
//             SPACE=(TRK,(50,50),RLSE)                                 EP048410
//SORTOF4  DD  DSN=VL2.VCOMDR$A.IUL.T,                                  EP075046
//             DISP=(,CATLG,DELETE),                                    EP075046
//             SPACE=(TRK,(50,50),RLSE)                                 EP075046
//SORTOF5  DD  DSN=VL2.VCOMDR$A.MPIUL.T,                                EP082744
//             DISP=(,CATLG,DELETE),                                    EP082744
//             SPACE=(TRK,(50,50),RLSE)                                 EP082744
//SORTOF6  DD  DSN=VL2.VCOMDR$A.MGIUL.T,                                EP102617
//             DISP=(,CATLG,DELETE),                                    EP102617
//             SPACE=(TRK,(50,50),RLSE)                                 EP102617
//SORTOF7  DD  DSN=VL2.VCOMDR$A.PIUL.T,                                 EP108903
//             DISP=(,CATLG,DELETE),                                    EP108903
//             SPACE=(TRK,(50,50),RLSE)                                 EP108903
//SORTOF8  DD  DSN=VL2.VCOMDR$A.CPIUL.T,                                E108903B
//             DISP=(,CATLG,DELETE),                                    E108903B
//             SPACE=(TRK,(50,50),RLSE)                                 E108903B
//SORTOF9  DD  DSN=VL2.VCOMDR$A.PSIUL.T,                                EP132479
//             DISP=(,CATLG,DELETE),                                    EP132479
//             SPACE=(TRK,(50,50),RLSE)                                 EP132479
//SORTOF10 DD  DSN=VL2.VCOMDR$A.AIUL.T,                                 EP155025
//             DISP=(,CATLG,DELETE),                                    EP132479
//             SPACE=(TRK,(50,50),RLSE)                                 EP132479
//SORTOF11 DD  DSN=VL2.VCOMDR$A.MCIUL.T,                                PM177410
//             DISP=(,CATLG,DELETE),                                    PM177410
//             SPACE=(TRK,(50,50),RLSE)                                 PM177410
//SORTOF12 DD  DSN=VL2.VCOMDR$A.MGA14.T,                                AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//             SPACE=(TRK,(50,50),RLSE)                                 AB178834
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXK),DISP=SHR                  EP032905
//*                                                                     EP032905
//********************************************************************* AK014019
//*    MPUL SECTION                                                     MN018841
//*******************************************************************   MN018841
//*    SORT INPUT FILE FROM MCCAMISH FOR MPUL PRODUCT                   MN018841
//*    ON TRANSACTION AND POLICY NUMBER                                 MN018841
//*******************************************************************   MN018841
//*                                                                     MN018841
//SORT1D   EXEC PGM=SORT,REGION=2548K                                   MN018841
//SYSOUT   DD  SYSOUT=*                                                 MN018841
//SORTIN   DD  DSN=VL2.VCOMDR$A.MPUL.T,DISP=SHR                         EP032905
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MPUL.SORTOUT.T,                         MN018841
//             DISP=(,CATLG,DELETE),                                    MN018841
//             SPACE=(TRK,(50,50),RLSE)                                 MN018841
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  MN018841
//*                                                                     MN018841
//*******************************************************************   MN018841
//*  ADD SEQUENCE NUMBER TO THE MPUL INPUT RECORD                       MN018841
//*******************************************************************   MN018841
//MPULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   MN018841
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MN018841
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MN018841
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MN018841
//*                                                                     MN018841
//INFILE   DD  DSN=VL2.VCOMDR$A.MPUL.SORTOUT.T,                         MN018841
//             DISP=SHR                                                 MN018841
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MPUL.SEQNO(+1),                         MN018841
//             DISP=(,CATLG,DELETE),                                    MN018841
//             SPACE=(TRK,(50,50),RLSE)                                 MN018841
//SYSUDUMP DD  SYSOUT=*                                                 MN018841
//SYSOUT   DD  SYSOUT=*                                                 MN018841
//*                                                                     MN018841
//*******************************************************************   MN018841
//* VALIDATE MPUL RECORDS FROM MCCAMISH.                                MN018841
//*    VL2.VCOMDR$A.MPUL.VALID.T     - VALID RECORDS                    MN018841
//*    VL2.VCOMDR$A.MPUL.INVALID(+1) - ERROR REPORT                     MN018841
//*******************************************************************   MN018841
//VALMPUL  EXEC PGM=PWMFMPUV,REGION=4096K,COND=(0,NE)                   MN018841
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MN018841
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MN018841
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MN018841
//MPULIN   DD  DSN=VL2.VCOMDR$A.MPUL.SEQNO(+1),DISP=SHR                 MN018841
//MPULVALD DD  DSN=VL2.VCOMDR$A.MPUL.VALID.T,                           MN018841
//             DISP=(,CATLG,DELETE),                                    MN018841
//             SPACE=(TRK,(50,50),RLSE)                                 MN018841
//MPULERR  DD  DSN=VL2.VCOMDR$A.MPUL.INVALID.T,                         NJ028381
//             DISP=(,CATLG,DELETE),                                    MN018841
//             SPACE=(TRK,(50,50),RLSE),                                MN018841
//             DCB=MODELDCB                                             MN018841
//SYSOUT   DD  SYSOUT=*                                                 MN018841
//SYSABOUT DD  SYSOUT=D                                                 MN018841
//SYSDBOUT DD  SYSOUT=D                                                 MN018841
//SYSUDUMP DD  SYSOUT=D                                                 MN018841
//*                                                                     MN018841
//SRTMPUL EXEC PGM=SORT,REGION=2548K                                    NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SORTIN   DD  DSN=VL2.VCOMDR$A.MPUL.INVALID.T,                         NJ028381
//             DISP=SHR                                                 NJ028381
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MPUL.INVALID.SORTED.T,                  NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//             SPACE=(CYL,(50,50),RLSE)                                 NJ028381
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  NJ028381
//*                                                                     NJ028381
//MPULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    NJ028381
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           NJ028381
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         NJ028381
//VALIDATA DD  DSN=VL2.VCOMDR$A.MPUL.INVALID.SORTED.T,                  NJ028381
//             DISP=SHR                                                 NJ028381
//VALIRPT DD   DSN=VL2.VCOMDR$A.MPUL.INVALID(+1),                       NJ028381
//             DISP=(,CATLG,DELETE),                                    NJ028381
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                NJ028381
//             DCB=MODELDCB                                             NJ028381
//SYSOUT   DD  SYSOUT=*                                                 NJ028381
//SYSABOUT DD  SYSOUT=*                                                 NJ028381
//SYSDBOUT DD  SYSOUT=*                                                 NJ028381
//SYSUDUMP DD  SYSOUT=*                                                 NJ028381
//*                                                                     NJ028381
//*******************************************************************   MN018841
//* CONVERT VALID MPUL RECORDS INTO MASTERS                             MN018841
//*******************************************************************   MN018841
//CNVMPUL  EXEC PGM=PWMFMPUC,REGION=4096K,COND=(0,NE)                   MN018841
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MN018841
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MN018841
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         MN018841
//MPULREC  DD  DSN=VL2.VCOMDR$A.MPUL.VALID.T,                           MN018841
//             DISP=SHR                                                 MN018841
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MPULMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    MN018841
//             LABEL=(,SUL),                                            MN018841
//             SPACE=(CYL,(60,25),RLSE),                                MN018841
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//MPULOUT  DD  DSN=VL2.VCOMDR$A.MPUL.DEFREC.T,                          MN016169
//             DISP=(,CATLG,DELETE),                                    MN016169
//             LABEL=(,SUL),                                            MN016169
//             SPACE=(CYL,(60,25),RLSE)                                 MN016169
//SYSOUT   DD  SYSOUT=*                                                 MN018841
//SYSABOUT DD  SYSOUT=D                                                 MN018841
//SYSDBOUT DD  SYSOUT=D                                                 MN018841
//SYSUDUMP DD  SYSOUT=D                                                 MN018841
//*                                                                     MN018841
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MPULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MPULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* MN018841
//*  BACKUP MCCAMISH MPUL FILES                                         MN018841
//********************************************************************* MN018841
//*COPY1B  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY1B  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              MN018841
//*SYSUT1    DD DSN=P12.USVUL$22.MPCM,                                  RAINCODE
//SORTIN    DD DSN=P12.USVUL$22.MPCM,                                   RAINCODE
//             DISP=SHR                                                 MN018841
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MPULBKUP(+1),                          RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MPULBKUP(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     MN018841
//             SPACE=(TRK,(60,10),RLSE)                                 MN018841
//SYSUDUMP  DD SYSOUT=D                                                 MN018841
//SYSPRINT  DD SYSOUT=*                                                 MN018841
//SYSOUT    DD SYSOUT=*                                                 MN018841
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     MN018841
//********************************************************************* MN018841
//*  SCRATCH MCCAMISH MPUL DATASET                                      MN018841
//*  DELETE ALL GENERATIONS OF INPUT FILES                              MN018841
//********************************************************************* MN018841
//SCRTCH3  EXEC PGM=IDCAMS,REGION=256K,COND=(0,NE)                      MN018841
//SYSPRINT DD  SYSOUT=*                                                 MN018841
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXM),DISP=SHR                  MN018841
//*                                                                     MN018841
//********************************************************************* MN018841
//*  CREATE EMPTY GENERATION 1 OF THE INPUT FILES                       MN018841
//*  MTCOMM1 -  VEP COMMISSION FILE                                     MN018841
//********************************************************************* MN018841
//*CREMTY3  EXEC  PGM=SCUP,REGION=512K,                                 RAINCODE
//*         PARM='SELECT',COND=(0,NE)                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//**                                                                    RAINCODE
//*SYSUT2   DD  DSN=P12.USVUL$22.MPCM.G0001V00,                         RAINCODE
//CREMTY3  EXEC  PGM=SORT,REGION=512K,                                  RAINCODE
//                COND=(0,NE)                                           RAINCODE
//*                                                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//*                                                                     RAINCODE
//SORTOUT   DD  DSN=P12.USVUL$22.MPCM.G0001V00,                         RAINCODE
//             DISP=(,CATLG,DELETE),                                    MN018841
//             SPACE=(TRK,(1,1),RLSE),                                  MN018841
//             DCB=(MODELDCB,RECFM=FB,LRECL=600,DSORG=PS)               MN018841
//SYSPRINT DD  SYSOUT=*                                                 MN018841
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     MN018841
//********************************************************************* MN018841
//*  BACKUP MCCAMISH MPUL MASTER FILE                                   MN018841
//********************************************************************* MN018841
//*COPY5A  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPY5A  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              MN018841
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MPULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MPULMSTR.T,                             RAINCODE
//             DISP=SHR                                                 MN018841
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MPULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MPULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     MN018841
//             SPACE=(TRK,(60,10),RLSE)                                 MN018841
//SYSUDUMP  DD SYSOUT=D                                                 MN018841
//SYSPRINT  DD SYSOUT=*                                                 MN018841
//SYSOUT    DD SYSOUT=*                                                 MN018841
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     MN018841
//********************************************************************* EP032905
//*    MSULX SECTION                                                    EP032905
//*******************************************************************   EP032905
//*    SORT INPUT FILE FROM MCCAMISH FOR MSULX PRODUCT                  EP032905
//*    ON TRANSACTION AND POLICY NUMBER                                 EP032905
//*******************************************************************   EP032905
//*                                                                     EP032905
//SORT1F   EXEC PGM=SORT,REGION=2548K                                   EP032905
//SYSOUT   DD  SYSOUT=*                                                 EP032905
//SORTIN   DD  DSN=VL2.VCOMDR$A.MSUL.T,DISP=SHR                         EP032905
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MSUL.SORTOUT.T,                         EP032905
//             DISP=(,CATLG,DELETE),                                    EP032905
//             SPACE=(TRK,(50,50),RLSE)                                 EP032905
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP032905
//*                                                                     EP032905
//*******************************************************************   EP032905
//*  ADD SEQUENCE NUMBER TO THE MSULX INPUT RECORD                      EP032905
//*******************************************************************   EP032905
//MSULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP032905
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP032905
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP032905
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP032905
//*                                                                     EP032905
//INFILE   DD  DSN=VL2.VCOMDR$A.MSUL.SORTOUT.T,                         EP032905
//             DISP=SHR                                                 EP032905
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MSUL.SEQNO(+1),                         EP032905
//             DISP=(,CATLG,DELETE),                                    EP032905
//             SPACE=(TRK,(50,50),RLSE)                                 EP032905
//SYSUDUMP DD  SYSOUT=*                                                 EP032905
//SYSOUT   DD  SYSOUT=*                                                 EP032905
//*                                                                     EP032905
//*******************************************************************   EP032905
//* VALIDATE MSULX RECORDS FROM MCCAMISH.                               EP032905
//*    VL2.VCOMDR$A.MSUL.VALID.T     - VALID RECORDS                    EP032905
//*    VL2.VCOMDR$A.MSUL.INVALID(+1) - ERROR REPORT                     EP032905
//*******************************************************************   EP032905
//VALMSUL  EXEC PGM=PWMFCMSV,REGION=4096K,COND=(0,NE)                   EP032905
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP032905
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP032905
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP032905
//MSULIN   DD  DSN=VL2.VCOMDR$A.MSUL.SEQNO(+1),DISP=SHR                 EP032905
//MSULVALD DD  DSN=VL2.VCOMDR$A.MSUL.VALID.T,                           EP032905
//             DISP=(,CATLG,DELETE),                                    EP032905
//             SPACE=(TRK,(50,50),RLSE)                                 EP032905
//MSULERR  DD  DSN=VL2.VCOMDR$A.MSUL.INVALID.T,                         EP032905
//             DISP=(,CATLG,DELETE),                                    EP032905
//             SPACE=(TRK,(50,50),RLSE),                                EP032905
//             DCB=MODELDCB                                             EP032905
//SYSOUT   DD  SYSOUT=*                                                 EP032905
//SYSABOUT DD  SYSOUT=D                                                 EP032905
//SYSDBOUT DD  SYSOUT=D                                                 EP032905
//SYSUDUMP DD  SYSOUT=D                                                 EP032905
//*                                                                     EP032905
//SRTMSUL EXEC PGM=SORT,REGION=2548K                                    EP032905
//SYSOUT   DD  SYSOUT=*                                                 EP032905
//SORTIN   DD  DSN=VL2.VCOMDR$A.MSUL.INVALID.T,                         EP032905
//             DISP=SHR                                                 EP032905
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MSUL.INVALID.SORTED.T,                  EP032905
//             DISP=(,CATLG,DELETE),                                    EP032905
//             SPACE=(CYL,(50,50),RLSE)                                 EP032905
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP032905
//*                                                                     EP032905
//MSULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    EP032905
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP032905
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP032905
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP032905
//VALIDATA DD  DSN=VL2.VCOMDR$A.MSUL.INVALID.SORTED.T,                  EP032905
//             DISP=SHR                                                 EP032905
//VALIRPT DD   DSN=VL2.VCOMDR$A.MSUL.INVALID(+1),                       EP032905
//             DISP=(,CATLG,DELETE),                                    EP032905
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP032905
//             DCB=MODELDCB                                             EP032905
//SYSOUT   DD  SYSOUT=*                                                 EP032905
//SYSABOUT DD  SYSOUT=*                                                 EP032905
//SYSDBOUT DD  SYSOUT=*                                                 EP032905
//SYSUDUMP DD  SYSOUT=*                                                 EP032905
//*                                                                     EP032905
//*******************************************************************   EP032905
//* CONVERT VALID MSULX RECORDS INTO MASTERS                            EP032905
//*******************************************************************   EP032905
//CNVMSUL  EXEC PGM=PWMFCMSC,REGION=4096K,COND=(0,NE)                   EP032905
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP032905
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP032905
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP032905
//MSULREC  DD  DSN=VL2.VCOMDR$A.MSUL.VALID.T,                           EP032905
//             DISP=SHR                                                 EP032905
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MSULMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP032905
//             LABEL=(,SUL),                                            EP032905
//             SPACE=(CYL,(60,25),RLSE),                                EP032905
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 EP032905
//SYSABOUT DD  SYSOUT=D                                                 EP032905
//SYSDBOUT DD  SYSOUT=D                                                 EP032905
//SYSUDUMP DD  SYSOUT=D                                                 EP032905
//*                                                                     EP032905
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MSULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MSULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP032905
//*  BACKUP MCCAMISH MSULX MASTER FILE                                  EP032905
//********************************************************************* EP032905
//*COPYMSU EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYMSU EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP032905
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MSULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MSULMSTR.T,                             RAINCODE
//             DISP=SHR                                                 EP032905
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MSULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MSULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP032905
//             SPACE=(TRK,(60,10),RLSE)                                 EP032905
//SYSUDUMP  DD SYSOUT=D                                                 EP032905
//SYSPRINT  DD SYSOUT=*                                                 EP032905
//SYSOUT    DD SYSOUT=*                                                 EP032905
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     EP032905
//********************************************************************* EP048410
//*    MULX  SECTION                                                    EP048410
//*******************************************************************   EP048410
//*    SORT INPUT FILE FROM MCCAMISH FOR MULX  PRODUCT                  EP048410
//*    BY TRANSACTION AND POLICY NUMBER                                 EP048410
//*******************************************************************   EP048410
//*                                                                     EP048410
//SORT1G   EXEC PGM=SORT,REGION=2548K                                   EP048410
//SYSOUT   DD  SYSOUT=*                                                 EP048410
//SORTIN   DD  DSN=VL2.VCOMDR$A.MULX.T,DISP=SHR                         EP048410
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MULX.SORTOUT.T,                         EP048410
//             DISP=(,CATLG,DELETE),                                    EP048410
//             SPACE=(TRK,(50,50),RLSE)                                 EP048410
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP048410
//*                                                                     EP048410
//*******************************************************************   EP048410
//*  ADD SEQUENCE NUMBER TO THE MULX  INPUT RECORD                      EP048410
//*******************************************************************   EP048410
//MULXSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP048410
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP048410
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP048410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP048410
//*                                                                     EP048410
//INFILE   DD  DSN=VL2.VCOMDR$A.MULX.SORTOUT.T,                         EP048410
//             DISP=SHR                                                 EP048410
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MULX.SEQNO(+1),                         EP048410
//             DISP=(,CATLG,DELETE),                                    EP048410
//             SPACE=(TRK,(50,50),RLSE)                                 EP048410
//SYSUDUMP DD  SYSOUT=*                                                 EP048410
//SYSOUT   DD  SYSOUT=*                                                 EP048410
//*                                                                     EP048410
//*******************************************************************   EP048410
//* VALIDATE MULX  RECORDS FROM MCCAMISH.                               EP048410
//*    VL2.VCOMDR$A.MULX.VALID.T     - VALID RECORDS                    EP048410
//*    VL2.VCOMDR$A.MULX.INVALID(+1) - ERROR REPORT                     EP048410
//*******************************************************************   EP048410
//VALMULX  EXEC PGM=PWMFCMUV,REGION=4096K,COND=(0,NE)                   EP048410
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP048410
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP048410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP048410
//FILEIN   DD  DSN=VL2.VCOMDR$A.MULX.SEQNO(+1),DISP=SHR                 EP048410
//FILEVAL  DD  DSN=VL2.VCOMDR$A.MULX.VALID.T,                           EP048410
//             DISP=(,CATLG,DELETE),                                    EP048410
//             SPACE=(TRK,(50,50),RLSE)                                 EP048410
//FILEERR  DD  DSN=VL2.VCOMDR$A.MULX.INVALID.T,                         EP048410
//             DISP=(,CATLG,DELETE),                                    EP048410
//             SPACE=(TRK,(50,50),RLSE),                                EP048410
//             DCB=MODELDCB                                             EP048410
//SYSOUT   DD  SYSOUT=*                                                 EP048410
//SYSABOUT DD  SYSOUT=D                                                 EP048410
//SYSDBOUT DD  SYSOUT=D                                                 EP048410
//SYSUDUMP DD  SYSOUT=D                                                 EP048410
//*                                                                     EP048410
//SRTMULX EXEC PGM=SORT,REGION=2548K                                    EP048410
//SYSOUT   DD  SYSOUT=*                                                 EP048410
//SORTIN   DD  DSN=VL2.VCOMDR$A.MULX.INVALID.T,                         EP048410
//             DISP=SHR                                                 EP048410
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MULX.INVALID.SORTED.T,                  EP048410
//             DISP=(,CATLG,DELETE),                                    EP048410
//             SPACE=(CYL,(50,50),RLSE)                                 EP048410
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP048410
//*                                                                     EP048410
//MULXRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    EP048410
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP048410
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP048410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP048410
//VALIDATA DD  DSN=VL2.VCOMDR$A.MULX.INVALID.SORTED.T,                  EP048410
//             DISP=SHR                                                 EP048410
//VALIRPT DD   DSN=VL2.VCOMDR$A.MULX.INVALID(+1),                       EP048410
//             DISP=(,CATLG,DELETE),                                    EP048410
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP048410
//             DCB=MODELDCB                                             EP048410
//SYSOUT   DD  SYSOUT=*                                                 EP048410
//SYSABOUT DD  SYSOUT=*                                                 EP048410
//SYSDBOUT DD  SYSOUT=*                                                 EP048410
//SYSUDUMP DD  SYSOUT=*                                                 EP048410
//*                                                                     EP048410
//*******************************************************************   EP048410
//* CONVERT VALID MULX  RECORDS INTO MASTERS                            EP048410
//*******************************************************************   EP048410
//CNVMULX  EXEC PGM=PWMFCMUC,REGION=4096K,COND=(0,NE)                   EP048410
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP048410
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP048410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP048410
//VALREC   DD  DSN=VL2.VCOMDR$A.MULX.VALID.T,                           EP048410
//             DISP=SHR                                                 EP048410
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MULXMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP048410
//             LABEL=(,SUL),                                            EP048410
//             SPACE=(CYL,(60,25),RLSE),                                EP048410
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.MULX.DEFREC.T,                          EP048410
//             DISP=(,CATLG,DELETE),                                    EP048410
//             LABEL=(,SUL),                                            EP048410
//             SPACE=(CYL,(60,25),RLSE)                                 EP048410
//SYSOUT   DD  SYSOUT=*                                                 EP048410
//SYSABOUT DD  SYSOUT=D                                                 EP048410
//SYSDBOUT DD  SYSOUT=D                                                 EP048410
//SYSUDUMP DD  SYSOUT=D                                                 EP048410
//*                                                                     EP048410
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MULXMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MULXMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP048410
//*  BACKUP MCCAMISH MULX  MASTER FILE                                  EP048410
//********************************************************************* EP048410
//*COPYMUL EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYMUL EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP048410
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MULXMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MULXMSTR.T,                             RAINCODE
//             DISP=SHR                                                 EP048410
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MULXMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MULXMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP048410
//             SPACE=(TRK,(60,10),RLSE)                                 EP048410
//SYSUDUMP  DD SYSOUT=D                                                 EP048410
//SYSPRINT  DD SYSOUT=*                                                 EP048410
//SYSOUT    DD SYSOUT=*                                                 EP048410
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************* EP082744
//*    MPIUL SECTION                                                    EP082744
//*******************************************************************   EP082744
//*    SORT INPUT FILE FROM MCCAMISH FOR MPIUL PRODUCT                  EP082744
//*    BY TRANSACTION AND POLICY NUMBER                                 EP082744
//*******************************************************************   EP082744
//*                                                                     EP082744
//SORT1H   EXEC PGM=SORT,REGION=2548K                                   EP082744
//SYSOUT   DD  SYSOUT=*                                                 EP082744
//SORTIN   DD  DSN=VL2.VCOMDR$A.MPIUL.T,DISP=SHR                        EP082744
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MPIUL.SORTOUT.T,                        EP082744
//             DISP=(,CATLG,DELETE),                                    EP082744
//             SPACE=(TRK,(50,50),RLSE)                                 EP082744
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP082744
//*                                                                     EP082744
//*******************************************************************   EP082744
//*  ADD SEQUENCE NUMBER TO THE MPIUL INPUT RECORD                      EP082744
//*******************************************************************   EP082744
//MIULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP082744
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP082744
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP082744
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP082744
//*                                                                     EP082744
//INFILE   DD  DSN=VL2.VCOMDR$A.MPIUL.SORTOUT.T,                        EP082744
//             DISP=SHR                                                 EP082744
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MPIUL.SEQNO(+1),                        EP082744
//             DISP=(,CATLG,DELETE),                                    EP082744
//             SPACE=(TRK,(50,50),RLSE)                                 EP082744
//SYSUDUMP DD  SYSOUT=*                                                 EP082744
//SYSOUT   DD  SYSOUT=*                                                 EP082744
//*                                                                     EP082744
//*******************************************************************   EP082744
//* VALIDATE MPIUL RECORDS FROM MCCAMISH.                               EP082744
//*    VL2.VCOMDR$A.MPIUL.VALID.T    - VALID RECORDS                    EP082744
//*    VL2.VCOMDR$A.MPIUL.INVALID(+1) - ERROR REPORT                    EP082744
//*******************************************************************   EP082744
//VALMIUL  EXEC PGM=PWMFMPIV,REGION=4096K,COND=(0,NE)                   EP082744
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP082744
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP082744
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP082744
//FILEIN   DD  DSN=VL2.VCOMDR$A.MPIUL.SEQNO(+1),DISP=SHR                EP082744
//FILEVAL  DD  DSN=VL2.VCOMDR$A.MPIUL.VALID.T,                          EP082744
//             DISP=(,CATLG,DELETE),                                    EP082744
//             SPACE=(TRK,(50,50),RLSE)                                 EP082744
//FILEERR  DD  DSN=VL2.VCOMDR$A.MPIUL.INVALID.T,                        EP082744
//             DISP=(,CATLG,DELETE),                                    EP082744
//             SPACE=(TRK,(50,50),RLSE),                                EP082744
//             DCB=MODELDCB                                             EP082744
//SYSOUT   DD  SYSOUT=*                                                 EP082744
//SYSABOUT DD  SYSOUT=D                                                 EP082744
//SYSDBOUT DD  SYSOUT=D                                                 EP082744
//SYSUDUMP DD  SYSOUT=D                                                 EP082744
//*                                                                     EP082744
//SRTMIUL EXEC PGM=SORT,REGION=2548K                                    EP082744
//SYSOUT   DD  SYSOUT=*                                                 EP082744
//SORTIN   DD  DSN=VL2.VCOMDR$A.MPIUL.INVALID.T,                        EP082744
//             DISP=SHR                                                 EP082744
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MPIUL.INVALID.SORTED.T,                 EP082744
//             DISP=(,CATLG,DELETE),                                    EP082744
//             SPACE=(CYL,(50,50),RLSE)                                 EP082744
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP082744
//*                                                                     EP082744
//MIULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    EP082744
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP082744
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP082744
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP082744
//VALIDATA DD  DSN=VL2.VCOMDR$A.MPIUL.INVALID.SORTED.T,                 EP082744
//             DISP=SHR                                                 EP082744
//VALIRPT DD   DSN=VL2.VCOMDR$A.MPIUL.INVALID(+1),                      EP082744
//             DISP=(,CATLG,DELETE),                                    EP082744
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP082744
//             DCB=MODELDCB                                             EP082744
//SYSOUT   DD  SYSOUT=*                                                 EP082744
//SYSABOUT DD  SYSOUT=*                                                 EP082744
//SYSDBOUT DD  SYSOUT=*                                                 EP082744
//SYSUDUMP DD  SYSOUT=*                                                 EP082744
//*                                                                     EP082744
//*******************************************************************   EP082744
//* CONVERT VALID MPIUL RECORDS INTO MASTERS                            EP082744
//*******************************************************************   EP082744
//CNVMIUL  EXEC PGM=PWMFMPIC,REGION=4096K,COND=(0,NE)                   EP082744
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP082744
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP082744
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP082744
//VALREC   DD  DSN=VL2.VCOMDR$A.MPIUL.VALID.T,                          EP082744
//             DISP=SHR                                                 EP082744
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MIULMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP082744
//             LABEL=(,SUL),                                            EP082744
//             SPACE=(CYL,(60,25),RLSE),                                EP082744
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.MPIUL.DEFREC.T,                         EP082744
//             DISP=(,CATLG,DELETE),                                    EP082744
//             LABEL=(,SUL),                                            EP082744
//             SPACE=(CYL,(60,25),RLSE)                                 EP082744
//SYSOUT   DD  SYSOUT=*                                                 EP082744
//SYSABOUT DD  SYSOUT=D                                                 EP082744
//SYSDBOUT DD  SYSOUT=D                                                 EP082744
//SYSUDUMP DD  SYSOUT=D                                                 EP082744
//*                                                                     EP082744
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MIULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MIULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP082744
//*  BACKUP MCCAMISH MPIUL MASTER FILE                                  EP082744
//********************************************************************* EP082744
//*COPYMUL EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYMUL EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP082744
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MIULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MIULMSTR.T,                             RAINCODE
//             DISP=SHR                                                 EP082744
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MIULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MIULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP082744
//             SPACE=(TRK,(60,10),RLSE)                                 EP082744
//SYSUDUMP  DD SYSOUT=D                                                 EP082744
//SYSPRINT  DD SYSOUT=*                                                 EP082744
//SYSOUT    DD SYSOUT=*                                                 EP082744
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     EP075046
//********************************************************************* EP075046
//*    IUL   SECTION                                                    EP075046
//*******************************************************************   EP075046
//*    SORT INPUT FILE FROM MCCAMISH FOR IUL   PRODUCT                  EP075046
//*    BY TRANSACTION AND POLICY NUMBER                                 EP075046
//*******************************************************************   EP075046
//*                                                                     EP075046
//SORT1I   EXEC PGM=SORT,REGION=2548K                                   EP075046
//SYSOUT   DD  SYSOUT=*                                                 EP075046
//SORTIN   DD  DSN=VL2.VCOMDR$A.IUL.T,DISP=SHR                          EP075046
//SORTOUT  DD  DSN=VL2.VCOMDR$A.IUL.SORTOUT.T,                          EP075046
//             DISP=(,CATLG,DELETE),                                    EP075046
//             SPACE=(TRK,(50,50),RLSE)                                 EP075046
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP075046
//*                                                                     EP075046
//*******************************************************************   EP075046
//*  ADD SEQUENCE NUMBER TO THE IUL   INPUT RECORD                      EP075046
//*******************************************************************   EP075046
//IULSEQ   EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP075046
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP075046
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP075046
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP075046
//*                                                                     EP075046
//INFILE   DD  DSN=VL2.VCOMDR$A.IUL.SORTOUT.T,                          EP075046
//             DISP=SHR                                                 EP075046
//OUTFILE  DD  DSN=VL2.VCOMDR$A.IUL.SEQNO(+1),                          EP075046
//             DISP=(,CATLG,DELETE),                                    EP075046
//             SPACE=(TRK,(50,50),RLSE)                                 EP075046
//SYSUDUMP DD  SYSOUT=*                                                 EP075046
//SYSOUT   DD  SYSOUT=*                                                 EP075046
//*                                                                     EP075046
//*******************************************************************   EP075046
//* VALIDATE IUL   RECORDS FROM MCCAMISH.                               EP075046
//*    VL2.VCOMDR$A.IUL.VALID.T      - VALID RECORDS                    EP075046
//*    VL2.VCOMDR$A.IUL.INVALID(+1) - ERROR REPORT                      EP075046
//*******************************************************************   EP075046
//VALIDUL  EXEC PGM=PWMFCIUV,REGION=4096K,COND=(0,NE)                   EP075046
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP075046
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP075046
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP075046
//FILEIN   DD  DSN=VL2.VCOMDR$A.IUL.SEQNO(+1),DISP=SHR                  EP075046
//FILEVAL  DD  DSN=VL2.VCOMDR$A.IUL.VALID.T,                            EP075046
//             DISP=(,CATLG,DELETE),                                    EP075046
//             SPACE=(TRK,(50,50),RLSE)                                 EP075046
//FILEERR  DD  DSN=VL2.VCOMDR$A.IUL.INVALID.T,                          EP075046
//             DISP=(,CATLG,DELETE),                                    EP075046
//             SPACE=(TRK,(50,50),RLSE),                                EP075046
//             DCB=MODELDCB                                             EP075046
//SYSOUT   DD  SYSOUT=*                                                 EP075046
//SYSABOUT DD  SYSOUT=D                                                 EP075046
//SYSDBOUT DD  SYSOUT=D                                                 EP075046
//SYSUDUMP DD  SYSOUT=D                                                 EP075046
//*                                                                     EP075046
//SRTIUL EXEC PGM=SORT,REGION=2548K                                     EP075046
//SYSOUT   DD  SYSOUT=*                                                 EP075046
//SORTIN   DD  DSN=VL2.VCOMDR$A.IUL.INVALID.T,                          EP075046
//             DISP=SHR                                                 EP075046
//SORTOUT  DD  DSN=VL2.VCOMDR$A.IUL.INVALID.SORTED.T,                   EP075046
//             DISP=(,CATLG,DELETE),                                    EP075046
//             SPACE=(CYL,(50,50),RLSE)                                 EP075046
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP075046
//*                                                                     EP075046
//IULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                     EP075046
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP075046
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP075046
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP075046
//VALIDATA DD  DSN=VL2.VCOMDR$A.IUL.INVALID.SORTED.T,                   EP075046
//             DISP=SHR                                                 EP075046
//VALIRPT DD   DSN=VL2.VCOMDR$A.IUL.INVALID(+1),                        EP075046
//             DISP=(,CATLG,DELETE),                                    EP075046
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP075046
//             DCB=MODELDCB                                             EP075046
//SYSOUT   DD  SYSOUT=*                                                 EP075046
//SYSABOUT DD  SYSOUT=*                                                 EP075046
//SYSDBOUT DD  SYSOUT=*                                                 EP075046
//SYSUDUMP DD  SYSOUT=*                                                 EP075046
//*                                                                     EP075046
//*******************************************************************   EP075046
//* CONVERT VALID IUL   RECORDS INTO MASTERS                            EP075046
//*******************************************************************   EP075046
//CNVIUL   EXEC PGM=PWMFCIUC,REGION=4096K,COND=(0,NE)                   EP075046
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP075046
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP075046
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP075046
//VALREC   DD  DSN=VL2.VCOMDR$A.IUL.VALID.T,                            EP075046
//             DISP=SHR                                                 EP075046
//MASTOUTS DD  DSN=VL2.VCOMDR$A.IULMSTR.T1,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP075046
//             LABEL=(,SUL),                                            EP075046
//             SPACE=(CYL,(60,25),RLSE),                                EP075046
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.IUL.DEFREC.T,                           EP075046
//             DISP=(,CATLG,DELETE),                                    EP075046
//             LABEL=(,SUL),                                            EP075046
//             SPACE=(CYL,(60,25),RLSE)                                 EP075046
//SYSOUT   DD  SYSOUT=*                                                 EP075046
//SYSABOUT DD  SYSOUT=D                                                 EP075046
//SYSDBOUT DD  SYSOUT=D                                                 EP075046
//SYSUDUMP DD  SYSOUT=D                                                 EP075046
//*                                                                     EP075046
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.IULMSTR.T1,DISP=SHR                     RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.IULMSTR.T,                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP075046
//*  BACKUP MCCAMISH IUL   MASTER FILE                                  EP075046
//********************************************************************* EP075046
//*COPYIUL EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYIUL EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP075046
//*SYSUT1    DD DSN=VL2.VCOMDR$A.IULMSTR.T,                             RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.IULMSTR.T,                              RAINCODE
//             DISP=SHR                                                 EP075046
//*SYSUT2    DD DSN=VL2.VCOMDR$A.IULMSTR.BKUP(+1),                      RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.IULMSTR.BKUP(+1),                      RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP075046
//             SPACE=(TRK,(60,10),RLSE)                                 EP075046
//SYSUDUMP  DD SYSOUT=D                                                 EP075046
//SYSPRINT  DD SYSOUT=*                                                 EP075046
//SYSOUT    DD SYSOUT=*                                                 EP075046
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//********************************************************************* EP102617
//*    MGIUL SECTION                                                    EP102617
//*******************************************************************   EP102617
//*    SORT INPUT FILE FROM MCCAMISH FOR MGIUL PRODUCT                  EP102617
//*    BY TRANSACTION AND POLICY NUMBER                                 EP102617
//*******************************************************************   EP102617
//*                                                                     EP102617
//SORT1J   EXEC PGM=SORT,REGION=2548K                                   EP102617
//SYSOUT   DD  SYSOUT=*                                                 EP102617
//SORTIN   DD  DSN=VL2.VCOMDR$A.MGIUL.T,DISP=SHR                        EP102617
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MGIUL.SORTOUT.T,                        EP102617
//             DISP=(,CATLG,DELETE),                                    EP102617
//             SPACE=(TRK,(50,50),RLSE)                                 EP102617
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP102617
//*                                                                     EP102617
//*******************************************************************   EP102617
//*  ADD SEQUENCE NUMBER TO THE MGIUL INPUT RECORD                      EP102617
//*******************************************************************   EP102617
//MGIUSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP102617
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP102617
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP102617
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP102617
//*                                                                     EP102617
//INFILE   DD  DSN=VL2.VCOMDR$A.MGIUL.SORTOUT.T,                        EP102617
//             DISP=SHR                                                 EP102617
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MGIUL.SEQNO(+1),                        EP102617
//             DISP=(,CATLG,DELETE),                                    EP102617
//             SPACE=(TRK,(50,50),RLSE)                                 EP102617
//SYSUDUMP DD  SYSOUT=*                                                 EP102617
//SYSOUT   DD  SYSOUT=*                                                 EP102617
//*                                                                     EP102617
//*******************************************************************   EP102617
//* VALIDATE MGIUL RECORDS FROM MCCAMISH.                               EP102617
//*    VL2.VCOMDR$A.MGIUL.VALID.T    - VALID RECORDS                    EP102617
//*    VL2.VCOMDR$A.MGIUL.INVALID(+1) - ERROR REPORT                    EP102617
//*******************************************************************   EP102617
//VALMGIU  EXEC PGM=PWMFMGIV,REGION=4096K,COND=(0,NE)                   EP102617
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP102617
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP102617
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP102617
//FILEIN   DD  DSN=VL2.VCOMDR$A.MGIUL.SEQNO(+1),DISP=SHR                EP102617
//INTLAGNT  DD DSN=VISS2.VCOMDR$A.INTLAGNT.NAMES,                       AB216302
//             DISP=SHR                                                 AB216302
//INTLAGT1  DD DSN=VISS2.VCOMDR$A.INTLAGT1.PAYROLL,                     US168570
//             DISP=SHR                                                 US168570
//FILEVAL  DD  DSN=VL2.VCOMDR$A.MGIUL.VALID.T,                          EP102617
//             DISP=(,CATLG,DELETE),                                    EP102617
//             SPACE=(TRK,(50,50),RLSE)                                 EP102617
//FILEERR  DD  DSN=VL2.VCOMDR$A.MGIUL.INVALID.T,                        EP102617
//             DISP=(,CATLG,DELETE),                                    EP102617
//             SPACE=(TRK,(50,50),RLSE),                                EP102617
//             DCB=MODELDCB                                             EP102617
//SYSOUT   DD  SYSOUT=*                                                 EP102617
//SYSABOUT DD  SYSOUT=D                                                 EP102617
//SYSDBOUT DD  SYSOUT=D                                                 EP102617
//SYSUDUMP DD  SYSOUT=D                                                 EP102617
//*                                                                     EP102617
//*******************************************************************   EP102617
//* SORT INVALID MGIUL RECORDS                                          EP102617
//*******************************************************************   EP102617
//SRTMGIU EXEC PGM=SORT,REGION=2548K                                    EP102617
//SYSOUT   DD  SYSOUT=*                                                 EP102617
//SORTIN   DD  DSN=VL2.VCOMDR$A.MGIUL.INVALID.T,                        EP102617
//             DISP=SHR                                                 EP102617
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MGIUL.INVALID.SORTED.T,                 EP102617
//             DISP=(,CATLG,DELETE),                                    EP102617
//             SPACE=(CYL,(50,50),RLSE)                                 EP102617
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP102617
//*                                                                     EP102617
//*MGIURPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                   EP102617
//*STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          EP102617
//*         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          EP102617
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        EP102617
//*VALIDATA DD  DSN=VL2.VCOMDR$A.MGIUL.INVALID.SORTED.T,                EP102617
//*             DISP=SHR                                                EP102617
//*VALIRPT DD   DSN=VL2.VCOMDR$A.MGIUL.INVALID(+1),                     EP102617
//*             DISP=(,CATLG,DELETE),                                   EP102617
//*             UNIT=DEBUG,                                             EP102617
//*             SPACE=(CYL,(50,50),RLSE),                               EP102617
//*             DCB=MODELDCB                                            EP102617
//*SYSOUT   DD  SYSOUT=*                                                EP102617
//*SYSABOUT DD  SYSOUT=*                                                EP102617
//*SYSDBOUT DD  SYSOUT=*                                                EP102617
//*YSUDUMP DD  SYSOUT=*                                                 EP102617
//*                                                                     EP102617
//*******************************************************************   KD102617
//* CONVERT VALID MGIUL RECORDS INTO MASTERS                            KD102617
//*******************************************************************   KD102617
//CNVMGIU  EXEC PGM=PWMFMGIC,REGION=4096K,COND=(0,NE)                   KD102617
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           KD102617
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           KD102617
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         KD102617
//VALREC   DD  DSN=VL2.VCOMDR$A.MGIUL.VALID.T,                          KD102617
//             DISP=SHR                                                 KD102617
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MGIUMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    KD102617
//             LABEL=(,SUL),                                            KD102617
//             SPACE=(CYL,(60,25),RLSE),                                KD102617
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.MGIUL.DEFREC.T,                         KD102617
//             DISP=(,CATLG,DELETE),                                    KD102617
//             LABEL=(,SUL),                                            KD102617
//             SPACE=(CYL,(60,25),RLSE)                                 KD102617
//SYSOUT   DD  SYSOUT=*                                                 KD102617
//SYSABOUT DD  SYSOUT=D                                                 KD102617
//SYSDBOUT DD  SYSOUT=D                                                 KD102617
//SYSUDUMP DD  SYSOUT=D                                                 KD102617
//*                                                                     KD102617
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MGIUMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MGIUMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* KD102617
//*  BACKUP MCCAMISH MGIUL MASTER FILE                                  KD102617
//********************************************************************* KD102617
//*CPYMGIU EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//CPYMGIU EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              KD102617
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MGIUMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MGIUMSTR.T,                             RAINCODE
//             DISP=SHR                                                 KD102617
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MGIUMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MGIUMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     KD102617
//             SPACE=(TRK,(60,10),RLSE)                                 KD102617
//SYSUDUMP  DD SYSOUT=D                                                 KD102617
//SYSPRINT  DD SYSOUT=*                                                 KD102617
//SYSOUT    DD SYSOUT=*                                                 KD102617
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     EP108903
//********************************************************************* AB178834
//*    MGA14 SECTION                                                    AB178834
//*******************************************************************   AB178834
//*    SORT INPUT FILE FROM MCCAMISH FOR MGA14 PRODUCT                  AB178834
//*    BY TRANSACTION AND POLICY NUMBER                                 AB178834
//*******************************************************************   AB178834
//*                                                                     AB178834
//SORT1MGA EXEC PGM=SORT,REGION=2548K                                   AB178834
//SYSOUT   DD  SYSOUT=*                                                 AB178834
//SORTIN   DD  DSN=VL2.VCOMDR$A.MGA14.T,DISP=SHR                        AB178834
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MGA14.SORTOUT.T,                        AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//             SPACE=(TRK,(50,50),RLSE)                                 AB178834
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  AB178834
//*                                                                     AB178834
//*******************************************************************   AB178834
//*  ADD SEQUENCE NUMBER TO THE MGA14 INPUT RECORD                      AB178834
//*******************************************************************   AB178834
//MGA14SEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                  AB178834
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AB178834
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AB178834
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AB178834
//*                                                                     AB178834
//INFILE   DD  DSN=VL2.VCOMDR$A.MGA14.SORTOUT.T,                        AB178834
//             DISP=SHR                                                 AB178834
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MGA14.SEQNO(+1),                        AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//             SPACE=(TRK,(50,50),RLSE)                                 AB178834
//SYSUDUMP DD  SYSOUT=*                                                 AB178834
//SYSOUT   DD  SYSOUT=*                                                 AB178834
//*                                                                     AB178834
//*******************************************************************   AB178834
//* VALIDATE MGA14 RECORDS FROM MCCAMISH.                               AB178834
//*    VL2.VCOMDR$A.MGA14.VALID.T    - VALID RECORDS                    AB178834
//*    VL2.VCOMDR$A.MGA14.INVALID(+1) - ERROR REPORT                    AB178834
//*******************************************************************   AB178834
//VALMGA14 EXEC PGM=PWMFMGIV,REGION=4096K,COND=(0,NE)                   AB178834
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AB178834
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AB178834
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AB178834
//FILEIN   DD  DSN=VL2.VCOMDR$A.MGA14.SEQNO(+1),DISP=SHR                AB178834
//INTLAGNT  DD DSN=VISS2.VCOMDR$A.INTLAGNT.NAMES,                       AB216302
//             DISP=SHR                                                 AB216302
//INTLAGT1  DD DSN=VISS2.VCOMDR$A.INTLAGT1.PAYROLL,                     US168570
//             DISP=SHR                                                 US168570
//FILEVAL  DD  DSN=VL2.VCOMDR$A.MGA14.VALID.T,                          AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//             SPACE=(TRK,(50,50),RLSE)                                 AB178834
//FILEERR  DD  DSN=VL2.VCOMDR$A.MGA14.INVALID.T,                        AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//             SPACE=(TRK,(50,50),RLSE),                                AB178834
//             DCB=MODELDCB                                             AB178834
//SYSOUT   DD  SYSOUT=*                                                 AB178834
//SYSABOUT DD  SYSOUT=D                                                 AB178834
//SYSDBOUT DD  SYSOUT=D                                                 AB178834
//SYSUDUMP DD  SYSOUT=D                                                 AB178834
//*                                                                     AB178834
//*******************************************************************   AB178834
//* SORT INVALID MGA14 RECORDS                                          AB178834
//*******************************************************************   AB178834
//SRTMGA14 EXEC PGM=SORT,REGION=2548K                                   AB178834
//SYSOUT   DD  SYSOUT=*                                                 AB178834
//SORTIN   DD  DSN=VL2.VCOMDR$A.MGA14.INVALID.T,                        AB178834
//             DISP=SHR                                                 AB178834
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MGA14.INVALID.SORTED.T,                 AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//             SPACE=(CYL,(50,50),RLSE)                                 AB178834
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  AB178834
//*                                                                     AB178834
//MGIURPT  EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                   AB178834
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AB178834
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AB178834
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AB178834
//VALIDATA DD  DSN=VL2.VCOMDR$A.MGIUL.INVALID.SORTED.T,                 AB178834
//             DISP=SHR                                                 AB178834
//         DD  DSN=VL2.VCOMDR$A.MGA14.INVALID.SORTED.T,                 AB178834
//             DISP=SHR                                                 AB178834
//VALIRPT DD   DSN=VL2.VCOMDR$A.MGIUL.INVALID(+1),                      AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                AB178834
//             DCB=MODELDCB                                             AB178834
//SYSOUT   DD  SYSOUT=*                                                 AB178834
//SYSABOUT DD  SYSOUT=*                                                 AB178834
//SYSDBOUT DD  SYSOUT=*                                                 AB178834
//SYSUDUMP DD  SYSOUT=*                                                 AB178834
//*                                                                     AB178834
//*******************************************************************   AB178834
//* CONVERT VALID MGA14 RECORDS INTO MASTERS                            AB178834
//*******************************************************************   AB178834
//CNVMGA14 EXEC PGM=PWMFMGIC,REGION=4096K,COND=(0,NE)                   AB178834
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AB178834
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AB178834
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AB178834
//VALREC   DD  DSN=VL2.VCOMDR$A.MGA14.VALID.T,                          AB178834
//             DISP=SHR                                                 AB178834
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MGAMSTR.T1,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    AB178834
//             LABEL=(,SUL),                                            AB178834
//             SPACE=(CYL,(60,25),RLSE),                                AB178834
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.MGA14.DEFREC.T,                         AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//             LABEL=(,SUL),                                            AB178834
//             SPACE=(CYL,(60,25),RLSE)                                 AB178834
//SYSOUT   DD  SYSOUT=*                                                 AB178834
//SYSABOUT DD  SYSOUT=D                                                 AB178834
//SYSDBOUT DD  SYSOUT=D                                                 AB178834
//SYSUDUMP DD  SYSOUT=D                                                 AB178834
//*                                                                     AB178834
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MGAMSTR.T1,DISP=SHR                     RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MGAMSTR.T,                              RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* AB178834
//*  BACKUP MCCAMISH MGIUL MASTER FILE                                  AB178834
//********************************************************************* AB178834
//*CPYMGA14 EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                    RAINCODE
//CPYMGA14 EXEC PGM=SORT,REGION=256K,                                   RAINCODE
//             COND=(0,NE)                                              AB178834
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MGAMSTR.T,                             RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MGAMSTR.T,                              RAINCODE
//             DISP=SHR                                                 AB178834
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MGAMSTR.BKUP(+1),                      RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MGAMSTR.BKUP(+1),                      RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     AB178834
//             SPACE=(TRK,(60,10),RLSE)                                 AB178834
//SYSUDUMP  DD SYSOUT=D                                                 AB178834
//SYSPRINT  DD SYSOUT=*                                                 AB178834
//SYSOUT    DD SYSOUT=*                                                 AB178834
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     EP108903
//********************************************************************* EP108903
//*    PIUL  SECTION                                                    EP108903
//*******************************************************************   EP108903
//*    SORT INPUT FILE FROM MCCAMISH FOR PIUL  PRODUCT                  EP108903
//*    BY TRANSACTION AND POLICY NUMBER                                 EP108903
//*******************************************************************   EP108903
//*                                                                     EP108903
//SORT1K   EXEC PGM=SORT,REGION=2548K                                   EP108903
//SYSOUT   DD  SYSOUT=*                                                 EP108903
//SORTIN   DD  DSN=VL2.VCOMDR$A.PIUL.T,DISP=SHR                         EP108903
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PIUL.SORTOUT.T,                         EP108903
//             DISP=(,CATLG,DELETE),                                    EP108903
//             SPACE=(TRK,(50,50),RLSE)                                 EP108903
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP108903
//*                                                                     EP108903
//*******************************************************************   EP108903
//*  ADD SEQUENCE NUMBER TO THE PIUL  INPUT RECORD                      EP108903
//*******************************************************************   EP108903
//PIULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP108903
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP108903
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP108903
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP108903
//*                                                                     EP108903
//INFILE   DD  DSN=VL2.VCOMDR$A.PIUL.SORTOUT.T,                         EP108903
//             DISP=SHR                                                 EP108903
//OUTFILE  DD  DSN=VL2.VCOMDR$A.PIUL.SEQNO(+1),                         EP108903
//             DISP=(,CATLG,DELETE),                                    EP108903
//             SPACE=(TRK,(50,50),RLSE)                                 EP108903
//SYSUDUMP DD  SYSOUT=*                                                 EP108903
//SYSOUT   DD  SYSOUT=*                                                 EP108903
//*                                                                     EP108903
//*******************************************************************   EP108903
//* VALIDATE PIUL  RECORDS FROM MCCAMISH.                               EP108903
//*    VL2.VCOMDR$A.PIUL.VALID.T     - VALID RECORDS                    EP108903
//*    VL2.VCOMDR$A.PIUL.INVALID(+1) - ERROR REPORT                     EP108903
//*******************************************************************   EP108903
//VALPIUL  EXEC PGM=PWMFPIUV,REGION=4096K,COND=(0,NE)                   EP108903
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP108903
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP108903
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP108903
//FILEIN   DD  DSN=VL2.VCOMDR$A.PIUL.SEQNO(+1),DISP=SHR                 EP108903
//FILEVAL  DD  DSN=VL2.VCOMDR$A.PIUL.VALID.T,                           EP108903
//             DISP=(,CATLG,DELETE),                                    EP108903
//             SPACE=(TRK,(50,50),RLSE)                                 EP108903
//FILEERR  DD  DSN=VL2.VCOMDR$A.PIUL.INVALID.T,                         EP108903
//             DISP=(,CATLG,DELETE),                                    EP108903
//             SPACE=(TRK,(50,50),RLSE),                                EP108903
//             DCB=MODELDCB                                             EP108903
//SYSOUT   DD  SYSOUT=*                                                 EP108903
//SYSABOUT DD  SYSOUT=D                                                 EP108903
//SYSDBOUT DD  SYSOUT=D                                                 EP108903
//SYSUDUMP DD  SYSOUT=D                                                 EP108903
//*                                                                     EP108903
//SRTPIUL EXEC PGM=SORT,REGION=2548K                                    EP108903
//SYSOUT   DD  SYSOUT=*                                                 EP108903
//SORTIN   DD  DSN=VL2.VCOMDR$A.PIUL.INVALID.T,                         EP108903
//             DISP=SHR                                                 EP108903
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PIUL.INVALID.SORTED.T,                  EP108903
//             DISP=(,CATLG,DELETE),                                    EP108903
//             SPACE=(CYL,(50,50),RLSE)                                 EP108903
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP108903
//*                                                                     EP108903
//PIULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    EP108903
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP108903
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP108903
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP108903
//VALIDATA DD  DSN=VL2.VCOMDR$A.PIUL.INVALID.SORTED.T,                  EP108903
//             DISP=SHR                                                 EP108903
//VALIRPT DD   DSN=VL2.VCOMDR$A.PIUL.INVALID(+1),                       EP108903
//             DISP=(,CATLG,DELETE),                                    EP108903
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP108903
//             DCB=MODELDCB                                             EP108903
//SYSOUT   DD  SYSOUT=*                                                 EP108903
//SYSABOUT DD  SYSOUT=*                                                 EP108903
//SYSDBOUT DD  SYSOUT=*                                                 EP108903
//SYSUDUMP DD  SYSOUT=*                                                 EP108903
//*                                                                     EP108903
//*******************************************************************   EP108903
//* CONVERT VALID PIUL  RECORDS INTO MASTERS                            EP108903
//*******************************************************************   EP108903
//CNVPIUL  EXEC PGM=PWMFPIUC,REGION=4096K,COND=(0,NE)                   EP108903
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP108903
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP108903
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP108903
//VALREC   DD  DSN=VL2.VCOMDR$A.PIUL.VALID.T,                           EP108903
//             DISP=SHR                                                 EP108903
//MASTOUTS DD  DSN=VL2.VCOMDR$A.PIULMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP108903
//             LABEL=(,SUL),                                            EP108903
//             SPACE=(CYL,(60,25),RLSE),                                EP108903
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.PIUL.DEFREC.T,                          EP108903
//             DISP=(,CATLG,DELETE),                                    EP108903
//             LABEL=(,SUL),                                            EP108903
//             SPACE=(CYL,(60,25),RLSE)                                 EP108903
//SYSOUT   DD  SYSOUT=*                                                 EP108903
//SYSABOUT DD  SYSOUT=D                                                 EP108903
//SYSDBOUT DD  SYSOUT=D                                                 EP108903
//SYSUDUMP DD  SYSOUT=D                                                 EP108903
//*                                                                     EP108903
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.PIULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PIULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP108903
//*  BACKUP MCCAMISH PIUL  MASTER FILE                                  EP108903
//********************************************************************* EP108903
//*COPPIUL EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPPIUL EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP108903
//*SYSUT1    DD DSN=VL2.VCOMDR$A.PIULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.PIULMSTR.T,                             RAINCODE
//             DISP=SHR                                                 EP108903
//*SYSUT2    DD DSN=VL2.VCOMDR$A.PIULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.PIULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP108903
//             SPACE=(TRK,(60,10),RLSE)                                 EP108903
//SYSUDUMP  DD SYSOUT=D                                                 EP108903
//SYSPRINT  DD SYSOUT=*                                                 EP108903
//SYSOUT    DD SYSOUT=*                                                 EP108903
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     KD102617
//********************************************************************* E108903B
//*    CPIUL SECTION                                                    E108903B
//*******************************************************************   E108903B
//*    SORT INPUT FILE FROM MCCAMISH FOR CPIUL PRODUCT                  E108903B
//*    BY TRANSACTION AND POLICY NUMBER                                 E108903B
//*******************************************************************   E108903B
//*                                                                     E108903B
//SORT1L   EXEC PGM=SORT,REGION=2548K                                   E108903B
//SYSOUT   DD  SYSOUT=*                                                 E108903B
//SORTIN   DD  DSN=VL2.VCOMDR$A.CPIUL.T,DISP=SHR                        E108903B
//SORTOUT  DD  DSN=VL2.VCOMDR$A.CPIUL.SORTOUT.T,                        E108903B
//             DISP=(,CATLG,DELETE),                                    E108903B
//             SPACE=(TRK,(50,50),RLSE)                                 E108903B
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  E108903B
//*                                                                     E108903B
//*******************************************************************   E108903B
//*  ADD SEQUENCE NUMBER TO THE CPIUL INPUT RECORD                      E108903B
//*******************************************************************   E108903B
//CPIUSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   E108903B
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           E108903B
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           E108903B
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         E108903B
//*                                                                     E108903B
//INFILE   DD  DSN=VL2.VCOMDR$A.CPIUL.SORTOUT.T,                        E108903B
//             DISP=SHR                                                 E108903B
//OUTFILE  DD  DSN=VL2.VCOMDR$A.CPIUL.SEQNO(+1),                        E108903B
//             DISP=(,CATLG,DELETE),                                    E108903B
//             SPACE=(TRK,(50,50),RLSE)                                 E108903B
//SYSUDUMP DD  SYSOUT=*                                                 E108903B
//SYSOUT   DD  SYSOUT=*                                                 E108903B
//*                                                                     E108903B
//*******************************************************************   E108903B
//* VALIDATE CPIUL RECORDS FROM MCCAMISH.                               E108903B
//*    VL2.VCOMDR$A.CPIUL.VALID.T    - VALID RECORDS                    E108903B
//*    VL2.VCOMDR$A.CPIUL.INVALID(+1) - ERROR REPORT                    E108903B
//*******************************************************************   E108903B
//VALCPIU  EXEC PGM=PWMFPIUV,REGION=4096K,COND=(0,NE)                   E108903B
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           E108903B
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           E108903B
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         E108903B
//FILEIN   DD  DSN=VL2.VCOMDR$A.CPIUL.SEQNO(+1),DISP=SHR                E108903B
//FILEVAL  DD  DSN=VL2.VCOMDR$A.CPIUL.VALID.T,                          E108903B
//             DISP=(,CATLG,DELETE),                                    E108903B
//             SPACE=(TRK,(50,50),RLSE)                                 E108903B
//FILEERR  DD  DSN=VL2.VCOMDR$A.CPIUL.INVALID.T,                        E108903B
//             DISP=(,CATLG,DELETE),                                    E108903B
//             SPACE=(TRK,(50,50),RLSE),                                E108903B
//             DCB=MODELDCB                                             E108903B
//SYSOUT   DD  SYSOUT=*                                                 E108903B
//SYSABOUT DD  SYSOUT=D                                                 E108903B
//SYSDBOUT DD  SYSOUT=D                                                 E108903B
//SYSUDUMP DD  SYSOUT=D                                                 E108903B
//*                                                                     E108903B
//SRTCPIU EXEC PGM=SORT,REGION=2548K                                    E108903B
//SYSOUT   DD  SYSOUT=*                                                 E108903B
//SORTIN   DD  DSN=VL2.VCOMDR$A.CPIUL.INVALID.T,                        E108903B
//             DISP=SHR                                                 E108903B
//SORTOUT  DD  DSN=VL2.VCOMDR$A.CPIUL.INVALID.SORTED.T,                 E108903B
//             DISP=(,CATLG,DELETE),                                    E108903B
//             SPACE=(CYL,(50,50),RLSE)                                 E108903B
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  E108903B
//*                                                                     E108903B
//CPIURPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    E108903B
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           E108903B
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           E108903B
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         E108903B
//VALIDATA DD  DSN=VL2.VCOMDR$A.CPIUL.INVALID.SORTED.T,                 E108903B
//             DISP=SHR                                                 E108903B
//VALIRPT DD   DSN=VL2.VCOMDR$A.CPIUL.INVALID(+1),                      E108903B
//             DISP=(,CATLG,DELETE),                                    E108903B
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                E108903B
//             DCB=MODELDCB                                             E108903B
//SYSOUT   DD  SYSOUT=*                                                 E108903B
//SYSABOUT DD  SYSOUT=*                                                 E108903B
//SYSDBOUT DD  SYSOUT=*                                                 E108903B
//SYSUDUMP DD  SYSOUT=*                                                 E108903B
//*                                                                     E108903B
//*******************************************************************   E108903B
//* CONVERT VALID CPIUL RECORDS INTO MASTERS                            E108903B
//*******************************************************************   E108903B
//*NVCPIU  EXEC PGM=PWMFPIUC,REGION=4096K,COND=(0,NE)                   E108903B
//CNVCPIU  EXEC PGM=PWMCPIUC,REGION=4096K,COND=(0,NE)                   E108903B
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           E108903B
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           E108903B
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         E108903B
//VALREC   DD  DSN=VL2.VCOMDR$A.CPIUL.VALID.T,                          E108903B
//             DISP=SHR                                                 E108903B
//MASTOUTS DD  DSN=VL2.VCOMDR$A.CPIUMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    E108903B
//             LABEL=(,SUL),                                            E108903B
//             SPACE=(CYL,(60,25),RLSE),                                E108903B
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.CPIUL.DEFREC.T,                         E108903B
//             DISP=(,CATLG,DELETE),                                    E108903B
//             LABEL=(,SUL),                                            E108903B
//             SPACE=(CYL,(60,25),RLSE)                                 E108903B
//SYSOUT   DD  SYSOUT=*                                                 E108903B
//SYSABOUT DD  SYSOUT=D                                                 E108903B
//SYSDBOUT DD  SYSOUT=D                                                 E108903B
//SYSUDUMP DD  SYSOUT=D                                                 E108903B
//*                                                                     E108903B
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.CPIUMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.CPIUMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* E108903B
//*  BACKUP MCCAMISH CPIUL MASTER FILE                                  E108903B
//********************************************************************* E108903B
//*COPCPIU EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPCPIU EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              E108903B
//*SYSUT1    DD DSN=VL2.VCOMDR$A.CPIUMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.CPIUMSTR.T,                             RAINCODE
//             DISP=SHR                                                 E108903B
//*SYSUT2    DD DSN=VL2.VCOMDR$A.CPIUMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.CPIUMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     E108903B
//             SPACE=(TRK,(60,10),RLSE)                                 E108903B
//SYSUDUMP  DD SYSOUT=D                                                 E108903B
//SYSPRINT  DD SYSOUT=*                                                 E108903B
//SYSOUT    DD SYSOUT=*                                                 E108903B
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     KD102617
//********************************************************************* PM177410
//*    MCIUL SECTION                                                    PM177410
//*******************************************************************   PM177410
//*    SORT INPUT FILE FROM MCCAMISH FOR MCIUL PRODUCT                  PM177410
//*    BY TRANSACTION AND POLICY NUMBER                                 PM177410
//*******************************************************************   PM177410
//*                                                                     PM177410
//SORT1N   EXEC PGM=SORT,REGION=2548K                                   PM177410
//SYSOUT   DD  SYSOUT=*                                                 PM177410
//SORTIN   DD  DSN=VL2.VCOMDR$A.MCIUL.T,DISP=SHR                        PM177410
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MCIUL.SORTOUT.T,                        PM177410
//             DISP=(,CATLG,DELETE),                                    PM177410
//             SPACE=(TRK,(50,50),RLSE)                                 PM177410
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  PM177410
//*                                                                     PM177410
//*******************************************************************   PM177410
//*  ADD SEQUENCE NUMBER TO THE MCIUL INPUT RECORD                      PM177410
//*******************************************************************   PM177410
//MCIUSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   PM177410
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PM177410
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PM177410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PM177410
//*                                                                     PM177410
//INFILE   DD  DSN=VL2.VCOMDR$A.MCIUL.SORTOUT.T,                        PM177410
//             DISP=SHR                                                 PM177410
//OUTFILE  DD  DSN=VL2.VCOMDR$A.MCIUL.SEQNO(+1),                        PM177410
//             DISP=(,CATLG,DELETE),                                    PM177410
//             SPACE=(TRK,(50,50),RLSE)                                 PM177410
//SYSUDUMP DD  SYSOUT=*                                                 PM177410
//SYSOUT   DD  SYSOUT=*                                                 PM177410
//*                                                                     PM177410
//*******************************************************************   PM177410
//* VALIDATE MCIUL RECORDS FROM MCCAMISH.                               PM177410
//*    VL2.VCOMDR$A.MCIUL.VALID.T    - VALID RECORDS                    PM177410
//*    VL2.VCOMDR$A.MCIUL.INVALID(+1) - ERROR REPORT                    PM177410
//*******************************************************************   PM177410
//VALMCIU  EXEC PGM=PWMCIULV,REGION=4096K,COND=(0,NE)                   PM177410
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PM177410
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PM177410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PM177410
//FILEIN   DD  DSN=VL2.VCOMDR$A.MCIUL.SEQNO(+1),DISP=SHR                PM177410
//FILEVAL  DD  DSN=VL2.VCOMDR$A.MCIUL.VALID.T,                          PM177410
//             DISP=(,CATLG,DELETE),                                    PM177410
//             SPACE=(TRK,(50,50),RLSE)                                 PM177410
//FILEERR  DD  DSN=VL2.VCOMDR$A.MCIUL.INVALID.T,                        PM177410
//             DISP=(,CATLG,DELETE),                                    PM177410
//             SPACE=(TRK,(50,50),RLSE),                                PM177410
//             DCB=MODELDCB                                             PM177410
//SYSOUT   DD  SYSOUT=*                                                 PM177410
//SYSABOUT DD  SYSOUT=D                                                 PM177410
//SYSDBOUT DD  SYSOUT=D                                                 PM177410
//SYSUDUMP DD  SYSOUT=D                                                 PM177410
//*                                                                     PM177410
//SRTMCIU EXEC PGM=SORT,REGION=2548K                                    PM177410
//SYSOUT   DD  SYSOUT=*                                                 PM177410
//SORTIN   DD  DSN=VL2.VCOMDR$A.MCIUL.INVALID.T,                        PM177410
//             DISP=SHR                                                 PM177410
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MCIUL.INVALID.SORTED.T,                 PM177410
//             DISP=(,CATLG,DELETE),                                    PM177410
//             SPACE=(CYL,(50,50),RLSE)                                 PM177410
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  PM177410
//*                                                                     PM177410
//MCIURPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    PM177410
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PM177410
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PM177410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PM177410
//VALIDATA DD  DSN=VL2.VCOMDR$A.MCIUL.INVALID.SORTED.T,                 PM177410
//             DISP=SHR                                                 PM177410
//VALIRPT DD   DSN=VL2.VCOMDR$A.MCIUL.INVALID(+1),                      PM177410
//             DISP=(,CATLG,DELETE),                                    PM177410
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                PM177410
//             DCB=MODELDCB                                             PM177410
//SYSOUT   DD  SYSOUT=*                                                 PM177410
//SYSABOUT DD  SYSOUT=*                                                 PM177410
//SYSDBOUT DD  SYSOUT=*                                                 PM177410
//SYSUDUMP DD  SYSOUT=*                                                 PM177410
//*                                                                     PM177410
//*******************************************************************   PM177410
//* CONVERT VALID MCIUL RECORDS INTO MASTERS                            PM177410
//*******************************************************************   PM177410
//CNVMCIU  EXEC PGM=PWMCIULC,REGION=4096K,COND=(0,NE)                   PM177410
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           PM177410
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           PM177410
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         PM177410
//VALREC   DD  DSN=VL2.VCOMDR$A.MCIUL.VALID.T,                          PM177410
//             DISP=SHR                                                 PM177410
//MASTOUTS DD  DSN=VL2.VCOMDR$A.MCIUMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    PM177410
//             LABEL=(,SUL),                                            PM177410
//             SPACE=(CYL,(60,25),RLSE),                                PM177410
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.MCIUL.DEFREC.T,                         PM177410
//             DISP=(,CATLG,DELETE),                                    PM177410
//             LABEL=(,SUL),                                            PM177410
//             SPACE=(CYL,(60,25),RLSE)                                 PM177410
//SYSOUT   DD  SYSOUT=*                                                 PM177410
//SYSABOUT DD  SYSOUT=D                                                 PM177410
//SYSDBOUT DD  SYSOUT=D                                                 PM177410
//SYSUDUMP DD  SYSOUT=D                                                 PM177410
//*                                                                     PM177410
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.MCIUMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.MCIUMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* PM177410
//*  BACKUP MCCAMISH CPIUL MASTER FILE                                  PM177410
//********************************************************************* PM177410
//*COPMCIU EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPMCIU EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              PM177410
//*SYSUT1    DD DSN=VL2.VCOMDR$A.MCIUMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MCIUMSTR.T,                             RAINCODE
//             DISP=SHR                                                 PM177410
//*SYSUT2    DD DSN=VL2.VCOMDR$A.MCIUMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MCIUMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     PM177410
//             SPACE=(TRK,(60,10),RLSE)                                 PM177410
//SYSUDUMP  DD SYSOUT=D                                                 PM177410
//SYSPRINT  DD SYSOUT=*                                                 PM177410
//SYSOUT    DD SYSOUT=*                                                 PM177410
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     KD102617
//********************************************************************* EP132479
//*    PSIUL SECTION                                                    EP132479
//*******************************************************************   EP132479
//*    SORT INPUT FILE FROM MCCAMISH FOR PSIUL PRODUCT                  EP132479
//*    BY TRANSACTION AND POLICY NUMBER                                 EP132479
//*******************************************************************   EP132479
//*                                                                     EP132479
//SORT1M   EXEC PGM=SORT,REGION=2548K                                   EP132479
//SYSOUT   DD  SYSOUT=*                                                 EP132479
//SORTIN   DD  DSN=VL2.VCOMDR$A.PSIUL.T,DISP=SHR                        EP132479
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PSIUL.SORTOUT.T,                        EP132479
//             DISP=(,CATLG,DELETE),                                    EP132479
//             SPACE=(TRK,(50,50),RLSE)                                 EP132479
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP132479
//*                                                                     EP132479
//*******************************************************************   EP132479
//*  ADD SEQUENCE NUMBER TO THE PSIUL INPUT RECORD                      EP132479
//*******************************************************************   EP132479
//PSIUSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP132479
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP132479
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP132479
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP132479
//*                                                                     EP132479
//INFILE   DD  DSN=VL2.VCOMDR$A.PSIUL.SORTOUT.T,                        EP132479
//             DISP=SHR                                                 EP132479
//OUTFILE  DD  DSN=VL2.VCOMDR$A.PSIUL.SEQNO(+1),                        EP132479
//             DISP=(,CATLG,DELETE),                                    EP132479
//             SPACE=(TRK,(50,50),RLSE)                                 EP132479
//SYSUDUMP DD  SYSOUT=*                                                 EP132479
//SYSOUT   DD  SYSOUT=*                                                 EP132479
//*                                                                     EP132479
//*******************************************************************   EP132479
//* VALIDATE PSIUL RECORDS FROM MCCAMISH.                               EP132479
//*    VL2.VCOMDR$A.PSIUL.VALID.T    - VALID RECORDS                    EP132479
//*    VL2.VCOMDR$A.PSIUL.INVALID(+1) - ERROR REPORT                    EP132479
//*******************************************************************   EP132479
//VALPSIU  EXEC PGM=PWMFPSIV,REGION=4096K,COND=(0,NE)                   EP132479
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP132479
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP132479
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP132479
//FILEIN   DD  DSN=VL2.VCOMDR$A.PSIUL.SEQNO(+1),DISP=SHR                EP132479
//FILEVAL  DD  DSN=VL2.VCOMDR$A.PSIUL.VALID.T,                          EP132479
//             DISP=(,CATLG,DELETE),                                    EP132479
//             SPACE=(TRK,(50,50),RLSE)                                 EP132479
//FILEERR  DD  DSN=VL2.VCOMDR$A.PSIUL.INVALID.T,                        EP132479
//             DISP=(,CATLG,DELETE),                                    EP132479
//             SPACE=(TRK,(50,50),RLSE),                                EP132479
//             DCB=MODELDCB                                             EP132479
//SYSOUT   DD  SYSOUT=*                                                 EP132479
//SYSABOUT DD  SYSOUT=D                                                 EP132479
//SYSDBOUT DD  SYSOUT=D                                                 EP132479
//SYSUDUMP DD  SYSOUT=D                                                 EP132479
//*                                                                     EP132479
//SRTPSIU EXEC PGM=SORT,REGION=2548K                                    EP132479
//SYSOUT   DD  SYSOUT=*                                                 EP132479
//SORTIN   DD  DSN=VL2.VCOMDR$A.PSIUL.INVALID.T,                        EP132479
//             DISP=SHR                                                 EP132479
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PSIUL.INVALID.SORTED.T,                 EP132479
//             DISP=(,CATLG,DELETE),                                    EP132479
//             SPACE=(CYL,(50,50),RLSE)                                 EP132479
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                  EP132479
//*                                                                     EP132479
//PSIURPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    EP132479
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP132479
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP132479
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP132479
//VALIDATA DD  DSN=VL2.VCOMDR$A.PSIUL.INVALID.SORTED.T,                 EP132479
//             DISP=SHR                                                 EP132479
//VALIRPT DD   DSN=VL2.VCOMDR$A.PSIUL.INVALID(+1),                      EP132479
//             DISP=(,CATLG,DELETE),                                    EP132479
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP132479
//             DCB=MODELDCB                                             EP132479
//SYSOUT   DD  SYSOUT=*                                                 EP132479
//SYSABOUT DD  SYSOUT=*                                                 EP132479
//SYSDBOUT DD  SYSOUT=*                                                 EP132479
//SYSUDUMP DD  SYSOUT=*                                                 EP132479
//*                                                                     EP132479
//*******************************************************************   EP132479
//* CONVERT VALID PSIUL RECORDS INTO MASTERS                            EP132479
//*******************************************************************   EP132479
//CNVPSIU  EXEC PGM=PWMFPSIC,REGION=4096K,COND=(0,NE)                   EP132479
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP132479
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP132479
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP132479
//VALREC   DD  DSN=VL2.VCOMDR$A.PSIUL.VALID.T,                          EP132479
//             DISP=SHR                                                 EP132479
//MASTOUTS DD  DSN=VL2.VCOMDR$A.PSIUMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP132479
//             LABEL=(,SUL),                                            EP132479
//             SPACE=(CYL,(60,25),RLSE),                                EP132479
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.PSIUL.DEFREC.T,                         SA553036
//             DISP=(,CATLG,DELETE),                                    SA553036
//             LABEL=(,SUL),                                            SA553036
//             SPACE=(CYL,(60,25),RLSE)                                 SA553036
//SYSOUT   DD  SYSOUT=*                                                 EP132479
//SYSABOUT DD  SYSOUT=D                                                 EP132479
//SYSDBOUT DD  SYSOUT=D                                                 EP132479
//SYSUDUMP DD  SYSOUT=D                                                 EP132479
//*                                                                     EP132479
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.PSIUMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PSIUMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP132479
//*  BACKUP MCCAMISH PSIUL MASTER FILE                                  EP132479
//********************************************************************* EP132479
//*COPCPIU EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPCPIU EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              EP132479
//*SYSUT1    DD DSN=VL2.VCOMDR$A.PSIUMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.PSIUMSTR.T,                             RAINCODE
//             DISP=SHR                                                 EP132479
//*SYSUT2    DD DSN=VL2.VCOMDR$A.PSIUMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.PSIUMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP132479
//             SPACE=(TRK,(60,10),RLSE)                                 EP132479
//SYSUDUMP  DD SYSOUT=D                                                 EP132479
//SYSPRINT  DD SYSOUT=*                                                 EP132479
//SYSOUT    DD SYSOUT=*                                                 EP132479
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     KD102617
//********************************************************************* EP155025
//*    AIUL  SECTION                                                    EP155025
//*******************************************************************   EP155025
//*    SORT INPUT FILE FROM MCCAMISH FOR AIUL  PRODUCT                  EP155025
//*    BY TRANSACTION AND POLICY NUMBER                                 EP155025
//*******************************************************************   EP155025
//*                                                                     EP155025
//SORT1I   EXEC PGM=SORT,REGION=2548K                                   EP155025
//SYSOUT   DD  SYSOUT=*                                                 EP155025
//SORTIN   DD  DSN=VL2.VCOMDR$A.AIUL.T,DISP=SHR                         EP155025
//SORTOUT  DD  DSN=VL2.VCOMDR$A.AIUL.SORTOUT.T,                         EP155025
//             DISP=(,CATLG,DELETE),                                    EP155025
//             SPACE=(TRK,(50,50),RLSE)                                 EP155025
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX2),DISP=SHR                  EP155025
//*                                                                     EP155025
//*******************************************************************   EP155025
//*  ADD SEQUENCE NUMBER TO THE AIUL  INPUT RECORD                      EP155025
//*******************************************************************   EP155025
//AIULSEQ  EXEC PGM=PWPVULSE,REGION=4096K,COND=(0,NE)                   EP155025
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP155025
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP155025
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP155025
//*                                                                     EP155025
//INFILE   DD  DSN=VL2.VCOMDR$A.AIUL.SORTOUT.T,                         EP155025
//             DISP=SHR                                                 EP155025
//OUTFILE  DD  DSN=VL2.VCOMDR$A.AIUL.SEQNO(+1),                         EP155025
//             DISP=(,CATLG,DELETE),                                    EP155025
//             SPACE=(TRK,(50,50),RLSE)                                 EP155025
//SYSUDUMP DD  SYSOUT=*                                                 EP155025
//SYSOUT   DD  SYSOUT=*                                                 EP155025
//*                                                                     EP155025
//*******************************************************************   EP155025
//* VALIDATE AIUL  RECORDS FROM MCCAMISH.                               EP155025
//*    VL2.VCOMDR$A.AIUL.VALID.T     - VALID RECORDS                    EP155025
//*    VL2.VCOMDR$A.AIUL.INVALID(+1) - ERROR REPORT                     EP155025
//*    VL2.VCOMDR$A.AIUL.INVALID(+1) - ERROR REPORT                     EP155025
//*    VALIDATION MODULE OF AIUL PRODUCT IS REUSED FOR NEW MCCAMISH     AS384573
//*    PRODUCT PUL18 AND MAIUL18 AND MAUL18.                            AS414381
//*******************************************************************   EP155025
//VALIDUL  EXEC PGM=PWMFCAIV,REGION=4096K,COND=(0,NE)                   EP155025
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP155025
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP155025
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP155025
//FILEIN   DD  DSN=VL2.VCOMDR$A.AIUL.SEQNO(+1),DISP=SHR                 EP155025
//FILEVAL  DD  DSN=VL2.VCOMDR$A.AIUL.VALID.T,                           EP155025
//             DISP=(,CATLG,DELETE),                                    EP155025
//             SPACE=(TRK,(50,50),RLSE)                                 EP155025
//FILEERR  DD  DSN=VL2.VCOMDR$A.AIUL.INVALID.T,                         EP155025
//             DISP=(,CATLG,DELETE),                                    EP155025
//             SPACE=(TRK,(50,50),RLSE),                                EP155025
//             DCB=MODELDCB                                             EP155025
//SYSOUT   DD  SYSOUT=*                                                 EP155025
//SYSABOUT DD  SYSOUT=D                                                 EP155025
//SYSDBOUT DD  SYSOUT=D                                                 EP155025
//SYSUDUMP DD  SYSOUT=D                                                 EP155025
//*                                                                     EP155025
//*COMMENTED OUT THE FOLLOWING SORT STEP TO INCLUDE MAIUL AND MAUL      AS414381
//*PRODUCTS IN THE ERROR REPORT.                                        AS414381
//*SRTAIUL EXEC PGM=SORT,REGION=2548K                                   AS414381
//*SYSOUT   DD  SYSOUT=*                                                AS414381
//*SORTIN   DD  DSN=VL2.VCOMDR$A.AIUL.INVALID.T,                        AS414381
//*             DISP=SHR                                                AS414381
//*SORTOUT  DD  DSN=VL2.VCOMDR$A.AIUL.INVALID.SORTED.T,                 AS414381
//*             DISP=(,CATLG,DELETE),                                   AS414381
//*             SPACE=(CYL,(50,50),RLSE)                                AS414381
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDSRT),DISP=SHR                 AS414381
//*                                                                     EP155025
//AIULRPT EXEC PGM=PWMFPAGB,REGION=4096K,COND=(0,NE)                    EP155025
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP155025
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP155025
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP155025
//*VALIDATA DD  DSN=VL2.VCOMDR$A.AIUL.INVALID.SORTED.T,                 AS414381
//VALIDATA DD  DSN=VL2.VCOMDR$A.AIUL.INVALID.T,                         AS414381
//             DISP=SHR                                                 EP155025
//VALIRPT DD   DSN=VL2.VCOMDR$A.AIUL.INVALID(+1),                       EP155025
//             DISP=(,CATLG,DELETE),                                    EP155025
//*             UNIT=DEBUG,                                             RAINCODE
//             UNIT=SYSDA,                                              RAINCODE
//             SPACE=(CYL,(50,50),RLSE),                                EP155025
//             DCB=MODELDCB                                             EP155025
//SYSOUT   DD  SYSOUT=*                                                 EP155025
//SYSABOUT DD  SYSOUT=*                                                 EP155025
//SYSDBOUT DD  SYSOUT=*                                                 EP155025
//SYSUDUMP DD  SYSOUT=*                                                 EP155025
//*                                                                     EP155025
//*******************************************************************   EP155025
//* CONVERT VALID AIUL  RECORDS INTO MASTERS                            EP155025
//*    CONVERSION MODULE OF AIUL PRODUCT IS REUSED FOR NEW MCCAMISH     AS384573
//*    PRODUCT PUL18, MAIUL18, MAUL18.                                  AS414381
//*******************************************************************   EP155025
//CNVAIUL  EXEC PGM=PWMFCAIC,REGION=4096K,COND=(0,NE)                   EP155025
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           EP155025
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           EP155025
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         EP155025
//VALREC   DD  DSN=VL2.VCOMDR$A.AIUL.VALID.T,                           EP155025
//             DISP=SHR                                                 EP155025
//MASTOUTS DD  DSN=VL2.VCOMDR$A.AIULMSTR.T1,                            RAINCODE
//             DISP=(,CATLG,DELETE),                                    EP155025
//             LABEL=(,SUL),                                            EP155025
//             SPACE=(CYL,(60,25),RLSE),                                EP155025
//*             DCB=(RECFM=U,BLKSIZE=4253),                             RAINCODE
//             DCB=(RECFM=VB,BLKSIZE=0,LRECL=4249)                      RAINCODE
//DEFROUT  DD  DSN=VL2.VCOMDR$A.AIUL.DEFREC.T,                          EP155025
//             DISP=(,CATLG,DELETE),                                    EP155025
//             LABEL=(,SUL),                                            EP155025
//             SPACE=(CYL,(60,25),RLSE)                                 EP155025
//SYSOUT   DD  SYSOUT=*                                                 EP155025
//SYSABOUT DD  SYSOUT=D                                                 EP155025
//SYSDBOUT DD  SYSOUT=D                                                 EP155025
//SYSUDUMP DD  SYSOUT=D                                                 EP155025
//*                                                                     EP155025
//********************************************************************  RAINCODE
//SORT     EXEC PGM=SORT                                                RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.AIULMSTR.T1,DISP=SHR                    RAINCODE
//SORTOUT  DD  DSN=VL2.VCOMDR$A.AIULMSTR.T,                             RAINCODE
//             DISP=(,CATLG,DELETE),                                    RAINCODE
//             SPACE=(CYL,(60,25),RLSE),                                RAINCODE
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=0)                      RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSIN    DD  *                                                        RAINCODE
      SORT FIELDS=COPY,SKIPREC=1                                        RAINCODE
//*                                                                     RAINCODE
//********************************************************************  RAINCODE
//********************************************************************* EP155025
//*  BACKUP MCCAMISH AIUL  MASTER FILE                                  EP155025
//********************************************************************* EP155025
//*COPYAIUL EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                    RAINCODE
//COPYAIUL EXEC PGM=SORT,REGION=256K,                                   RAINCODE
//             COND=(0,NE)                                              EP155025
//*SYSUT1    DD DSN=VL2.VCOMDR$A.AIULMSTR.T,                            RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.AIULMSTR.T,                             RAINCODE
//             DISP=SHR                                                 EP155025
//*SYSUT2    DD DSN=VL2.VCOMDR$A.AIULMSTR.BKUP(+1),                     RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.AIULMSTR.BKUP(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     EP155025
//             SPACE=(TRK,(60,10),RLSE)                                 EP155025
//SYSUDUMP  DD SYSOUT=D                                                 EP155025
//SYSPRINT  DD SYSOUT=*                                                 EP155025
//SYSOUT    DD SYSOUT=*                                                 EP155025
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     EP155025
//********************************************************************* EP048410
//CRLABL1  EXEC PGM=PWVULLBL,REGION=4096K,COND=(0,NE)                           
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//DATEFILE DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),DISP=SHR                    RAINCODE
//LABLMAST DD  DSN=VL2.VCOMDR$A.PVUL.LABEL,DISP=(,CATLG,DELETE),                
//             LABEL=(,SUL),SPACE=(TRK,(01,01),RLSE),                           
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*SCUPGA   EXEC PGM=SCUP,REGION=512K,PARM=SELECT                       RAINCODE
//SCUPGA   EXEC PGM=SORT,REGION=512K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.VCO8G(0),DISP=SHR                      RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.VCO8G(0),DISP=SHR                       RAINCODE
//*SYSUT2   DD  DSN=VL2.VCOMDR$A.VCO8G(+1),DISP=(,CATLG,DELETE),        RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$A.VCO8G(+1),DISP=(,CATLG,DELETE),        RAINCODE
//             DCB=(MODELDCB,LRECL=240,RECFM=F,DSORG=PS),                       
//             SPACE=(TRK,(1,1),RLSE)                                           
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                             
//**********************************************************************        
//*      THIS STEP WILL ALLOCATE A TEMP DATASET FOR USE IN THE PROC             
//**********************************************************************        
//*      SPACE FOR BDAM FILE WORK504                                            
//CRSPCE1  EXEC  PGM=PNOWS504,COND=(0,NE),REGION=4096K                          
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//WORK504  DD  DSN=VL2.VCOMDR$A.VCO7.T,                                         
//             SPACE=(10921,(12)),DISP=(,PASS,DELETE),                          
//             DCB=(LRECL=10921,RECFM=F,DSORG=PS)                               
//SYSPRINT DD  SYSOUT=*                                                         
//*                                                                             
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//****                                                             ****         
//*      !!!!!!  I M P O R T A N T  N O T E  B E L O W  !!!!!!        *         
//****                                                             ****         
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***         
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***         
//* IF THIS NEXT STEP (VCOM0300) GOES OUT YOU MUST DO THE FOLLOWING:  *         
//*                                                                   *         
//*     1) DELETE THE CURRENT GENERATIONS OF                          *         
//*               VL2.VCOMDR$A.VCO8G                                  *         
//*               WHICH WERE CREATED IN THIS JOB PRIOR TO ABEND.      *         
//*                                                                   *         
//*     3) RESTART AT THE TOP OF THE PROC.                            *         
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//****--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--***         
//*                                                                             
//PVULDLY  EXEC PGM=PNOWUV00,REGION=4M,PARM='NO',                               
//             TIME=35,COND=(0,NE)                                              
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//**   BEFORE RE-STARTING THIS STEP PLEASE SEE IMPORTANT NOTE ABOVE  **         
//**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--**--*         
//*   VLI   D A I L Y   C O M M I S S I O N   P R O C E S S I N G               
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*                                                                             
//MASTDD   DD  DSN=VL2.VCOMDR$A.PVUL.LABEL,DISP=SHR,                            
//             LABEL=(,SUL),                                                    
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//         DD  DSN=VL2.VCOMDR$A.PVULMSTR.T,DISP=SHR,                            
//             LABEL=(,SUL),                                                    
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                           
//         DD  DSN=VL2.VCOMDR$A.CVULMSTR.T,DISP=SHR,                    05KM1753
//             LABEL=(,SUL),                                            05KM1753
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   05KM1753
//         DD  DSN=VL2.VCOMDR$A.AVULMSTR.T,DISP=SHR,                    06KM8939
//             LABEL=(,SUL),                                            06KM8939
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   06KM8939
//         DD  DSN=VL2.VCOMDR$A.MPVULMST.T,DISP=SHR,                    AK014019
//             LABEL=(,SUL),                                            AK014019
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   AK014019
//         DD  DSN=VL2.VCOMDR$A.MPULMSTR.T,DISP=SHR,                    MN018841
//             LABEL=(,SUL),                                            MN018841
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   MN018841
//         DD  DSN=VL2.VCOMDR$A.SVULMSTR.T,DISP=SHR,                    EP029783
//             LABEL=(,SUL),                                            EP029783
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP029783
//         DD  DSN=VL2.VCOMDR$A.MSULMSTR.T,DISP=SHR,                    EP032905
//             LABEL=(,SUL),                                            EP032905
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP032905
//         DD  DSN=VL2.VCOMDR$A.MSVULMST.T,DISP=SHR,                    EP038822
//             LABEL=(,SUL),                                            EP038822
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP038822
//         DD  DSN=VL2.VCOMDR$A.MVULXMST.T,DISP=SHR,                    EP040639
//             LABEL=(,SUL),                                            EP040639
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP040639
//         DD  DSN=VL2.VCOMDR$A.MVCOLIXM.T,DISP=SHR,                    EP045288
//             LABEL=(,SUL),                                            EP045288
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP045288
//         DD  DSN=VL2.VCOMDR$A.MULXMSTR.T,DISP=SHR,                    EP048410
//             LABEL=(,SUL),                                            EP048410
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP048410
//         DD  DSN=VL2.VCOMDR$A.IULMSTR.T,DISP=SHR,                     EP075046
//             LABEL=(,SUL),                                            EP075046
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP075046
//         DD  DSN=VL2.VCOMDR$A.MIULMSTR.T,DISP=SHR,                    EP082744
//             LABEL=(,SUL),                                            EP082744
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP082744
//         DD  DSN=VL2.VCOMDR$A.MGIUMSTR.T,DISP=SHR,                    EP102617
//             LABEL=(,SUL),                                            EP102617
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP102617
//         DD  DSN=VL2.VCOMDR$A.MGAMSTR.T,DISP=SHR,                     AB178834
//             LABEL=(,SUL),                                            AB178834
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   AB178834
//         DD  DSN=VL2.VCOMDR$A.PIULMSTR.T,DISP=SHR,                    EP108903
//             LABEL=(,SUL),                                            EP108903
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP108903
//         DD  DSN=VL2.VCOMDR$A.CPIUMSTR.T,DISP=SHR,                    E108903B
//             LABEL=(,SUL),                                            E108903B
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   E108903B
//         DD  DSN=VL2.VCOMDR$A.MCIUMSTR.T,DISP=SHR,                    PM177410
//             LABEL=(,SUL),                                            PM177410
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   PM177410
//         DD  DSN=VL2.VCOMDR$A.PSIUMSTR.T,DISP=SHR,                    EP132479
//             LABEL=(,SUL),                                            EP132479
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP132479
//         DD  DSN=VL2.VCOMDR$A.AIULMSTR.T,DISP=SHR,                    EP155025
//             LABEL=(,SUL),                                            EP155025
//             DCB=(RECFM=VB,LRECL=4249,BLKSIZE=4253)                   EP155025
//*                                                                             
//*        GA COMMISSION FILE - GOES TO PWGW0$01                                
//*COMMDD   DD  DSN=VL2.VCOMDR$A.PVUL.COMM(+1),                                 
//COMMDD   DD  DSN=VL2.VCOMDR$A.PVUL.COMM.CREC(+1),                     EP036045
//             DISP=(,CATLG,DELETE),                                            
//             LABEL=(,SUL),                                                    
//             SPACE=(TRK,(900,450),RLSE),                                      
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)                       
//*                                                                     SD032415
//*        VLI\ULI SEUQENCE DELETE REPORT                               SD032415
//SEQDEL   DD  DSN=VL2.VCOMDR$A.SEQDEL.REPORT(+1),                      SD032415
//             DISP=(,CATLG,DELETE),                                    SD032415
//             SPACE=(TRK,(900,450),RLSE),                              SD032415
//             DCB=(MODELDCB,RECFM=FB,LRECL=81,DSORG=PS)                SD032415
//*                                                                     SD032415
//*        AGY PREMIUM TOTALS - GOES TO PWGW0$03                                
//TOTSDD   DD  DUMMY                                                            
//*                                                                             
//*        IDP UPDATES - GOES TO PNMD0$01                                       
//IDPDD    DD  DUMMY                                                            
//*                                                                             
//*        DATALIFE VEP & UEP UPDATES REPORT                                    
//DLUPDAT  DD  DUMMY                                                            
//*                                                                             
//*        TRIMARK MEVL UPDATES REPORT                                          
//TRUPDAT  DD  DUMMY                                                            
//*                                                                             
//*        LEVERAGE MVL2 UPDATES REPORT                                         
//LVUPDAT  DD  DUMMY                                                            
//*                                                                             
//*        PVUL,CVUL UPDATES REPORT                                     05KM1753
//MCUPDAT  DD  DSN=VL2.VCOMDR$A.VULUP(+1),                              05KM1753
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             LABEL=(,SUL),                                            05KM1753
//             SPACE=(TRK,(100,100),RLSE),                              05KM1753
//             DCB=(MODELDCB,RECFM=FBA,LRECL=133,DSORG=PS)              05KM1753
//*                                                                     05KM1753
//*        DA ERROR FILE - GOES TO PWDW0$07                                     
//ERRDA    DD  DUMMY                                                            
//*                                                                             
//*        GA ERROR FILE - GOES TO PWGW0$03                                     
//ERRGA    DD  DSN=VL2.VCOMDR$A.ERROR(+1),                                      
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,RECFM=FB,LRECL=175,DSORG=PS),                      
//             SPACE=(TRK,(25,10),RLSE)                                         
//*                                                                             
//*      PVUL ERROR FILE - GOES TO PWMFPVER                                     
//PVULERR  DD  DSN=VL2.VCOMDR$A.PVULERR(+1),                                    
//             LABEL=(,SUL),                                                    
//             DISP=(,CATLG,DELETE),                                            
//             DCB=(MODELDCB,RECFM=FB,LRECL=207,DSORG=PS),                      
//             SPACE=(TRK,(25,10),RLSE)                                         
//*      MGIUL12 ERROR FILE - GOES TO PWMFPVER                          KD102617
//MGIULERR DD  DSN=VL2.VCOMDR$A.MGIULERR(+1),                           KD102617
//             LABEL=(,SUL),                                            KD102617
//             DISP=(,CATLG,DELETE),                                    KD102617
//             DCB=(MODELDCB,RECFM=FB,LRECL=207,DSORG=PS),              KD102617
//             SPACE=(TRK,(25,10),RLSE)                                 KD102617
//*        DA FRACTURED RECORD FILE - GOES TO PWDWC$05                          
//FRACTURE DD  DUMMY                                                            
//*                                                                             
//*       HIGHLIGHT OF SPECIAL TRANSACTIONS..510,511                            
//HILITE   DD  DUMMY                                                            
//*                                                                             
//* ERISAS RECORDS - GOES TO OERISP$1                                           
//ERISAS   DD  DUMMY                                                            
//* TOP AGENT FILE                                                              
//*AS OF FEBRUARY 2008 THE TOP AGENT PROGRAM IS BEING DISCONTINUED      MN038323
//*SO THAT NO AGENT ON THE TOP AGENT FILE IS EXEMPT FROM EARNED CHARGE  MN038323
//*BACK. KEEPING THIS IN MIND THE TOP AGENT FILE IS BEING DUMMIED OUT   MN038323
//*                                                                     MN038323
//TOPAGT   DD  DUMMY                                                    MN038323
//*OPAGT   DD  DSN=P18.PWMD0$01.PWTAF(0),DISP=SHR                       MN038323
//*                                                                             
//*    I / O    A C C E S S   M O D    J C L                                    
//*                                                                             
//*    PROFILE EXTRACT                                                          
//RECIOG   DD  DSN=VISS2.PWCW0$05.WD00D.Y2K.COMBINE,DISP=SHR                    
//*                                                                             
//*    GAIF  PROFILE                                                            
//GAIFFILE DD  DSN=VISS2.PWFRG$00.WR00D.Y2K,DISP=SHR                            
//*                                                                             
//*    GAL FILE TO DETERMINE ACTIVE CONTRACT                            PM149212
//GALFILE  DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP,DISP=SHR                   PM149212
//*GALFILE1 DD  DSN=VISS2.PWMD0$01.GAPC.AGLKP.PATH,DISP=SHR             PM149212
//*    GARB  FILE                                                       DS064930
//*GARBFILE DD  DSN=VISS2.COMMXXXX.GARB,DISP=SHR                        PM122708
//CVS1FILE DD  DSN=VISS2.COMMXXXX.CVS1.Y2K,DISP=SHR                     PM122708
//*                                                                     DS064930
//INTLAGT1  DD DSN=VISS2.VCOMDR$A.INTLAGT1.PAYROLL,                     US168570
//             DISP=SHR                                                 US168570
//*    WORK  504 FILE                                                           
//WORK504  DD  DSN=VL2.VCOMDR$A.VCO7.T,DISP=(OLD,DELETE,KEEP),                  
//             DCB=(BLKSIZE=10921)                                              
//*                                                                             
//RECDES00 DD  DUMMY                                                            
//*                                                                             
//OUTDES00 DD  DUMMY                                                            
//*                                                                             
//SYSOUT00 DD  SYSOUT=*,                                                        
//             DCB=(RECFM=FBA,LRECL=148,BLKSIZE=2960)                           
//*                                                                             
//SYSOUT01 DD  DUMMY                                                            
//*                                                                             
//RANGECDS DD  DSN=SYS2.SHAR.CTCLIB(EDITSALL),DISP=SHR                          
//*                                                                             
//*    DA TOTAL CHK FILE                                                        
//*    DUMMY OUT TCHKFILE DUE TO ELIMINATION OF PNOWF014 FROM COMM              
//TCHKFILE DD  DUMMY                                                            
//*                                                                             
//*    GA TOTAL CHK FILE                                                        
//GATOTFIL DD  DSN=VL2.VCOMDR$A.VCO8G(+1),DISP=SHR,                             
//             DCB=(BLKSIZE=240)                                                
//*                                                                             
//*    LICENSE FILE                                                             
//LICFILE  DD  DSN=VDUS2.PNOWAGTK,DISP=SHR                                      
//*                                                                             
//*    VSAM AGENT-SERVICE-FEE FILE                                              
//VSAMSFEE  DD DSN=VDUS2.SAGTFEEK,DISP=SHR                                      
//*                                                                             
//*    VSAM CHANNEL-INFO FILE                                                   
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                                 
//*                                                                             
//*    VSAM MGROUP ENTITY FILE                                                  
//VSAMGRUP  DD DSN=VISS2.ISSGROUK,DISP=SHR                                      
//*                                                                             
//*                                                                             
//*    PPARS FACTOR FILE                                                        
//PPRMFCTK DD  DSN=VISS2.PPRMFCTK,DISP=SHR                                      
//*                                                                             
//* FILE CONTAINING THE AS-OF-DATE (ISSUE-START-DATE) FOR THE MA AGENTS         
//MAASOFDT  DD DSN=VDUS2.MAAGENTS.ASOFDT,DISP=SHR                               
//*                                                                             
//NONNYDD  DD  DSN=VL1.COMMXXXX.RATES.NONNY(0),DISP=SHR                         
//*                                                                             
//NEWYRKDD DD  DSN=VL1.COMMXXXX.RATES.NY(0),DISP=SHR                            
//*                                                                             
//SYSOUT   DD  SYSOUT=*                                                         
//SYSUDUMP DD  SYSOUT=D                                                         
//*                                                                             
//*---------------------------------------------------------------------        
//*VERIFY  STEP FOR THE VSAM CLUSTER                                            
//*---------------------------------------------------------------------        
//*---------------------------------------------------------------------        
//*VERIFY  STEP FOR THE VSAM CLUSTER                                            
//*---------------------------------------------------------------------        
//*MAASOFDT FILE                                                                
//VERMAASD EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWMAPV),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PNOWMAPV),DISP=SHR                    C090MIG 
//*                                                                             
//VERWD001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T3),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWD00T3),DISP=SHR                    C090MIG 
//*SYSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWD00T2),DISP=SHR                         
//*                                                                             
//VERWR001 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VVWR00T2),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VVWR00T2),DISP=SHR                    C090MIG 
//*                                                                             
//*  THIS IS A VERIFY STEP IN CASE OF ABEND                                     
//VERIFY   EXEC PGM=IDCAMS,REGION=512K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PPRMFCTV),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PPRMFCTV),DISP=SHR                    C090MIG 
//*                                                                             
//*  THIS IS A VERIFY STEP FOR THE VSAM ENTITY FILE IN CASE OF ABEND            
//PWMD0150 EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(ISSGROUV),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(ISSGROUV),DISP=SHR                    C090MIG 
//*                                                                             
//*  THIS IS A VERIFY STEP FOR THE VSAM LICENSE FILE IN CASE OF ABEND           
//VERIFY   EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(PNOWAGTV),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(PNOWAGTV),DISP=SHR                    C090MIG 
//*                                                                             
//******************************************************************            
//* THIS STEP WILL CREATE A PVUL-ERROR REPORT                                   
//******************************************************************            
//PVULERPT EXEC PGM=PWMFPVER,REGION=4096K,PARM=D0300000100,                     
//             COND=(0,NE)                                                      
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//ERRORPV  DD  DSN=VL2.VCOMDR$A.PVULERR(+1),                                    
//             DISP=SHR,LABEL=(,SUL)                                            
//LCSERRE  DD  DSN=VL2.VCOMDR$A.PVULERR.REPORT(+1),                             
//             DISP=(,CATLG,DELETE),                                            
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//*            DCB=(MODELDCB,LRECL=133,RECFM=FBSA,DSORG=PS)             CTS64939
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS)               RAINCODE
//******************************************************************    KD102617
//* THIS STEP WILL CREATE A MGIUL12-ERROR REPORT                        KD102617
//******************************************************************    KD102617
//MGULERPT EXEC PGM=PWMFPVER,REGION=4096K,PARM=D0300000100,             KD102617
//             COND=(0,NE)                                              KD102617
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           KD102617
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           KD102617
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         KD102617
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               KD102617
//ERRORPV  DD  DSN=VL2.VCOMDR$A.MGIULERR(+1),                           KD102617
//             DISP=SHR,LABEL=(,SUL)                                    KD102617
//LCSERRE  DD  DSN=VL2.VCOMDR$A.MGIULERR.REPORT(+1),                    KD102617
//             DISP=(,CATLG,DELETE),                                    KD102617
//*             UNIT=PRINT,SPACE=(TRK,(30,30),RLSE),                    RAINCODE
//             UNIT=SYSDA,SPACE=(TRK,(30,30),RLSE),                     RAINCODE
//*            DCB=(MODELDCB,LRECL=133,RECFM=FBSA,DSORG=PS)             KD102617
//             DCB=(MODELDCB,LRECL=151,RECFM=FB,DSORG=PS)               RAINCODE
//******************************************************************            
//******************************************************************            
//* SELECT RECORDS WITH NOPAY CODE 72,73 ONLY                                   
//* THIS STEP IS NO LONGER REQUIRED SINCE WE ARE SELECTION NOPAY        AW019749
//* CODE OF 72 AND 73 IN THE PROGRAM PWVULPG2                           AW019749
//******************************************************************    AW019749
//*SCUPCOM  EXEC PGM=SORT,REGION=256K                                   AW019749
//*SYSPRINT DD  SYSOUT=*                                                AW019749
//*SYSOUT   DD  SYSOUT=*                                                AW019749
//*SYSDUMP  DD  SYSOUT=*                                                AW019749
//*SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMM(+1),DISP=SHR                 AW019749
//*SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.COMMSRT(+1),                      AW019749
//*             DISP=(,CATLG,DELETE),                                   AW019749
//*             SPACE=(TRK,(50,50),RLSE),                               AW019749
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)              AW019749
//*SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXE),DISP=SHR                 AW019749
//**********************************************************************EP036045
//*     COMBINE BOLI COMMISSION FILE TO THE COMMISSION FILE FROM        EP036045
//*     THE MAINLINE (PNOWUV00)                                         EP036045
//**********************************************************************EP036045
//SORTCOM  EXEC PGM=SORT,REGION=2548K                                   EP036045
//SYSOUT   DD  SYSOUT=*                                                 EP036045
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMM.CREC(+1),DISP=SHR             EP036045
//         DD  DSN=VL2.VCOMDR$A.BOLI.COMM(+1),DISP=SHR                  EP036045
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.COMM(+1),                          EP036045
//             DISP=(,CATLG,DELETE),                                    EP036045
//             LABEL=(,SUL),                                            EP036045
//             SPACE=(TRK,(900,450),RLSE),                              EP036045
//             DCB=(MODELDCB,RECFM=FB,LRECL=679,DSORG=PS)               EP036045
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXN),DISP=SHR                  EP036045
//******************************************************************            
//* CREATING CRR FILE                                                           
//******************************************************************            
//PG1STEP  EXEC PGM=PWVULPG1,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//PVULFILE DD  DSN=VL2.VCOMDR$A.PVUL.VALID.T,                           NJ028721
//             DISP=SHR                                                         
//         DD  DSN=VL2.VCOMDR$A.CVUL.VALID.T,                           NJ028721
//             DISP=SHR                                                 05KM1753
//         DD  DSN=VL2.VCOMDR$A.AVUL.VALID.T,                           NJ028721
//             DISP=SHR                                                 06KM8939
//         DD  DSN=VL2.VCOMDR$A.MPVUL.VALID.T,                          NJ028721
//             DISP=SHR                                                 AK014019
//         DD  DSN=VL2.VCOMDR$A.MPUL.VALID.T,                           NJ028721
//             DISP=SHR                                                 MN018841
//         DD  DSN=VL2.VCOMDR$A.SVUL.VALID.T,                           EP029783
//             DISP=SHR                                                 EP029783
//         DD  DSN=VL2.VCOMDR$A.MSUL.VALID.T,                           EP032905
//             DISP=SHR                                                 EP032905
//         DD  DSN=VL2.VCOMDR$A.BOLI.VALID.T,                           EP036045
//             DISP=SHR                                                 EP036045
//         DD  DSN=VL2.VCOMDR$A.MSVUL.VALID.T,                          EP038822
//             DISP=SHR                                                 EP038822
//         DD  DSN=VL2.VCOMDR$A.MVULX.VALID.T,                          EP040639
//             DISP=SHR                                                 EP040639
//         DD  DSN=VL2.VCOMDR$A.MVCOLIX.VALID.T,                        EP045288
//             DISP=SHR                                                 EP045288
//         DD  DSN=VL2.VCOMDR$A.MULX.VALID.T,                           EP048410
//             DISP=SHR                                                 EP048410
//         DD  DSN=VL2.VCOMDR$A.IUL.VALID.T,                            EP075046
//             DISP=SHR                                                 EP075046
//         DD  DSN=VL2.VCOMDR$A.MPIUL.VALID.T,                          EP082744
//             DISP=SHR                                                 EP082744
//         DD  DSN=VL2.VCOMDR$A.MGIUL.VALID.T,                          EP102617
//             DISP=SHR                                                 EP102617
//         DD  DSN=VL2.VCOMDR$A.MGA14.VALID.T,                          AB178834
//             DISP=SHR                                                 AB178834
//         DD  DSN=VL2.VCOMDR$A.PIUL.VALID.T,                           EP108903
//             DISP=SHR                                                 EP108903
//         DD  DSN=VL2.VCOMDR$A.CPIUL.VALID.T,                          E108903B
//             DISP=SHR                                                 E108903B
//         DD  DSN=VL2.VCOMDR$A.MCIUL.VALID.T,                          PM177410
//             DISP=SHR                                                 PM177410
//         DD  DSN=VL2.VCOMDR$A.PSIUL.VALID.T,                          EP132479
//             DISP=SHR                                                 EP132479
//         DD  DSN=VL2.VCOMDR$A.AIUL.VALID.T,                           EP155025
//             DISP=SHR                                                 EP155025
//         DD  DSN=VL2.VCOMDR$A.MPVUL.DEFREC.T,                         MN016169
//             DISP=SHR                                                 MN016169
//         DD  DSN=VL2.VCOMDR$A.MPUL.DEFREC.T,                          MN016169
//             DISP=SHR                                                 MN016169
//         DD  DSN=VL2.VCOMDR$A.MSVUL.DEFREC.T,                         EP038822
//             DISP=SHR                                                 EP038822
//         DD  DSN=VL2.VCOMDR$A.MULX.DEFREC.T,                          EP048410
//             DISP=SHR                                                 EP048410
//         DD  DSN=VL2.VCOMDR$A.IUL.DEFREC.T,                           EP075046
//             DISP=SHR                                                 EP075046
//         DD  DSN=VL2.VCOMDR$A.MVULX.DEFREC.T,                         EP078598
//             DISP=SHR                                                 EP078598
//         DD  DSN=VL2.VCOMDR$A.MPIUL.DEFREC.T,                         EP082744
//             DISP=SHR                                                 EP082744
//         DD  DSN=VL2.VCOMDR$A.MGIUL.DEFREC.T,                         KD102617
//             DISP=SHR                                                 KD102617
//         DD  DSN=VL2.VCOMDR$A.AVUL.DEFREC.T,                          PS166474
//             DISP=SHR                                                 PS166474
//         DD  DSN=VL2.VCOMDR$A.MGA14.DEFREC.T,                         AB178834
//             DISP=SHR                                                 AB178834
//         DD  DSN=VL2.VCOMDR$A.PIUL.DEFREC.T,                          EP108903
//             DISP=SHR                                                 EP108903
//         DD  DSN=VL2.VCOMDR$A.CPIUL.DEFREC.T,                         E108903B
//             DISP=SHR                                                 E108903B
//         DD  DSN=VL2.VCOMDR$A.MCIUL.DEFREC.T,                         PM177410
//             DISP=SHR                                                 PM177410
//         DD  DSN=VL2.VCOMDR$A.PSIUL.DEFREC.T,                         SA553036
//             DISP=SHR                                                 SA553036
//         DD  DSN=VL2.VCOMDR$A.AIUL.DEFREC.T,                          EP155025
//             DISP=SHR                                                 EP155025
//PVULAGT  DD  DSN=VL2.VCOMDR$A.PVUL.AGTL(+1),                                  
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//*            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=151)               PM130958
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=177)               PM130958
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//**********************************************************************        
//SORT2  EXEC PGM=SORT,REGION=2048K                                             
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.AGTL(+1),DISP=SHR                          
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.AGTLSORT(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//*            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=151)               PM130958
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=177)               PM130958
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX3),DISP=SHR                          
//**********************************************************************        
//VSAMSTEP EXEC PGM=IDCAMS,REGION=128K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//*SYSIN    DD  DSN=SYS2.VSAM.COPYLIB(VCOMDRX4),DISP=SHR                PM130958
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX4),DISP=SHR                  PM130958
//**********************************************************************        
//REPRO1   EXEC PGM=IDCAMS,REGION=128K                                          
//SYSPRINT DD SYSOUT=*                                                          
//INDD     DD DSN=VL2.VCOMDR$A.PVUL.AGTLSORT(+1),DISP=SHR                       
//OUTDD    DD DSN=VISS2.VCOMDR$A.AGTL.PTECRR,DISP=SHR                           
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VCOMDRX5),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VCOMDRX5),DISP=SHR                    C090MIG 
//*                                                                             
//**********************************************************************        
//RCGEN1  EXEC PGM=RCGEN,COND=(0,EQ,REPRO1),PARM='U999'                 MJ04019 
//**********************************************************************        
//PG2STEP  EXEC PGM=PWVULPG2,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//COMMFILE DD  DSN=VL2.VCOMDR$A.PVUL.COMM(+1),                          AW019749
//             DISP=SHR                                                         
//CRRAGTFL DD  DSN=VISS2.VCOMDR$A.AGTL.PTECRR,                          AW019749
//             DISP=SHR                                                 AW019749
//INTLAGT1  DD DSN=VISS2.VCOMDR$A.INTLAGT1.PAYROLL,                     SA520372
//             DISP=SHR                                                 SA520372
//PVULCOM2 DD  DSN=VL2.VCOMDR$A.PVUL.COMMCRR(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2117)                      
//PVULCOMM DD  DSN=VL2.VCOMDR$A.PVUL.COMMREC(+1),                       AW019749
//             DISP=(,CATLG,DELETE),                                    AW019749
//             SPACE=(TRK,(50,50),RLSE),                                AW019749
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=679)               AW019749
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//**********************************************************************        
//SORT3  EXEC PGM=SORT,REGION=2048K                                             
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMMCRR(+1),DISP=SHR                       
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.CRCMSORT(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2117)                      
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX6),DISP=SHR                          
//**********************************************************************AK014019
//* COMMENTED OUT THIS STEP SINCE COMBINING THE TARGET AND EXCESS ******AK014019
//* RECORDS IN RENEWAL YEARES IS NOT REQUIRED ANY MORE AS WE ARE  ******AK014019
//* CREATEING 131 VARIABLE CODE FOR TARGET AND 136 FOR EXCESS     ******AK014019
//**********************************************************************AK014019
//*PG3STEP  EXEC PGM=PWVULPG3,REGION=4096K                              AK014019
//*STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                          AK014019
//*         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                          AK014019
//*         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        AK014019
//*PVULCOM2 DD  DSN=VL2.VCOMDR$A.PVUL.CRCMSORT(+1),                     AK014019
//*             DISP=SHR                                                AK014019
//*POUTCOM2 DD  DSN=VL2.VCOMDR$A.PVUL.COMMAGT(+1),                      AK014019
//*             DISP=(,CATLG,DELETE),                                   AK014019
//*             SPACE=(TRK,(50,50),RLSE),                               AK014019
//*             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2117)             AK014019
//*SYSUDUMP DD  SYSOUT=*                                                AK014019
//*SYSPRINT DD  SYSOUT=*                                                AK014019
//*SYSOUT   DD  SYSOUT=*                                                AK014019
//**********************************************************************        
//PG4STEP  EXEC PGM=PWVULPG4,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//*OUTCOM2 DD  DSN=VL2.VCOMDR$A.PVUL.COMMAGT(+1),                       AK014019
//POUTCOM2 DD  DSN=VL2.VCOMDR$A.PVUL.CRCMSORT(+1),                      AK014019
//             DISP=SHR                                                         
//CRRAGTFL DD  DSN=VISS2.VCOMDR$A.AGTL.PTECRR,                                  
//             DISP=SHR                                                         
//POUTCOM3 DD  DSN=VL2.VCOMDR$A.PVUL.COMMPTE(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//PTERR    DD  DSN=VL2.VCOMDR$A.COMMPTE.ERR(+1),                                
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB)                                 
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//**********************************************************************        
//*SCUP640  EXEC PGM=SCUP,REGION=256K                                   RAINCODE
//SCUP640  EXEC PGM=SORT,REGION=256K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.COMMPTE(+1),DISP=SHR              RAINCODE
//*SYSUT2   DD  DSN=VL2.VCOMDR$A.PVUL.COMT640(+1),                      RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMMPTE(+1),DISP=SHR               RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$A.PVUL.COMT640(+1),                      RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX7),DISP=SHR                          
//**********************************************************************        
//*SCUP608  EXEC PGM=SCUP,REGION=256K                                   RAINCODE
//SCUP608  EXEC PGM=SORT,REGION=256K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.COMMPTE(+1),DISP=SHR              RAINCODE
//*SYSUT2   DD  DSN=VL2.VCOMDR$A.PVUL.COMT608(+1),                      RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMMPTE(+1),DISP=SHR               RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$A.PVUL.COMT608(+1),                      RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX8),DISP=SHR                          
//**********************************************************************        
//*SCUP800  EXEC PGM=SCUP,REGION=256K                                   RAINCODE
//*SYSPRINT DD  SYSOUT=*                                                RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.COMMPTE(+1),DISP=SHR              RAINCODE
//*SYSUT2   DD  DSN=VL2.VCOMDR$A.PVUL.COMT800(+1),                      RAINCODE
//SCUP800  EXEC PGM=SORT,REGION=256K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 RAINCODE
//SYSOUT   DD  SYSOUT=*                                                 RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMMPTE(+1),DISP=SHR               RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$A.PVUL.COMT800(+1),                      RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRX9),DISP=SHR                          
//**********************************************************************        
//SORT555  EXEC PGM=SORT,REGION=2048K                                   06KM8939
//SYSPRINT DD  SYSOUT=*                                                 05KM1753
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMMPTE(+1),DISP=SHR               06KM8939
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.COMT555(+1),                       06KM8939
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             SPACE=(TRK,(50,50),RLSE),                                05KM1753
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)              05KM1753
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXI),DISP=SHR                  05KM1753
//**********************************************************************05KM1753
//SORT4  EXEC PGM=SORT,REGION=2048K                                             
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMT640(+1),DISP=SHR                       
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.T640SRT(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXA),DISP=SHR                          
//**********************************************************************        
//SORT5  EXEC PGM=SORT,REGION=2048K                                             
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMT608(+1),DISP=SHR                       
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.T608SRT(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXB),DISP=SHR                          
//**********************************************************************        
//SORT6  EXEC PGM=SORT,REGION=2048K                                             
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                        
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMT800(+1),DISP=SHR                       
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.T800SRT(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXA),DISP=SHR                          
//**********************************************************************        
//SORT7  EXEC PGM=SORT,REGION=2048K                                     05KM1753
//SORTLIB  DD  DSN=SYS1.SORTLIB,DISP=SHR                                05KM1753
//SYSPRINT DD  SYSOUT=*                                                 05KM1753
//SYSOUT   DD  SYSOUT=*                                                 05KM1753
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.COMT555(+1),DISP=SHR               05KM1753
//SORTOUT  DD  DSN=VL2.VCOMDR$A.PVUL.T555SRT(+1),                       05KM1753
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             SPACE=(TRK,(50,50),RLSE),                                05KM1753
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)              05KM1753
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXA),DISP=SHR                  05KM1753
//**********************************************************************05KM1753
//PG5S640  EXEC PGM=PWVULPG5,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//TRANFILE DD  DSN=VL2.VCOMDR$A.PVUL.T640SRT(+1),                               
//             DISP=SHR                                                         
//*    VSAM CHANNEL-INFO FILE                                           MJ029871
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         MJ029871
//*                                                                     MJ029871
//TRANOUTF DD  DSN=VL2.VCOMDR$A.PVUL.T640AGR(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//**********************************************************************        
//PG5S608  EXEC PGM=PWVULPG5,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//TRANFILE DD  DSN=VL2.VCOMDR$A.PVUL.T608SRT(+1),                               
//             DISP=SHR                                                         
//*    VSAM CHANNEL-INFO FILE                                           MJ029871
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         MJ029871
//*                                                                     MJ029871
//TRANOUTF DD  DSN=VL2.VCOMDR$A.PVUL.T608AGR(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//**********************************************************************        
//PG5S800  EXEC PGM=PWVULPG5,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//TRANFILE DD  DSN=VL2.VCOMDR$A.PVUL.T800SRT(+1),                               
//             DISP=SHR                                                         
//*    VSAM CHANNEL-INFO FILE                                           MJ029871
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         MJ029871
//*                                                                     MJ029871
//TRANOUTF DD  DSN=VL2.VCOMDR$A.PVUL.T800AGR(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//**********************************************************************        
//PG5S555  EXEC PGM=PWVULPG5,REGION=4096K                               05KM1753
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05KM1753
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05KM1753
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         05KM1753
//TRANFILE DD  DSN=VL2.VCOMDR$A.PVUL.T555SRT(+1),                       05KM1753
//             DISP=SHR                                                 05KM1753
//*    VSAM CHANNEL-INFO FILE                                           MJ029871
//CHANNEL  DD DSN=VDUS2.CHANNEL.LOOKUP,DISP=SHR                         MJ029871
//*                                                                     MJ029871
//TRANOUTF DD  DSN=VL2.VCOMDR$A.PVUL.T555AGR(+1),                       05KM1753
//             DISP=(,CATLG,DELETE),                                    05KM1753
//             SPACE=(TRK,(50,50),RLSE),                                05KM1753
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)              05KM1753
//SYSUDUMP DD  SYSOUT=*                                                 05KM1753
//SYSPRINT DD  SYSOUT=*                                                 05KM1753
//SYSOUT   DD  SYSOUT=*                                                 05KM1753
//**********************************************************************05KM1753
//*SCUPALL  EXEC PGM=SCUP,PARM=SELECT                                   RAINCODE
//SCUPALL  EXEC PGM=SORT                                                RAINCODE
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD SYSOUT=*                                                  RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.T640AGR(+1),DISP=SHR              RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.T640AGR(+1),DISP=SHR               RAINCODE
//         DD  DSN=VL2.VCOMDR$A.PVUL.T608AGR(+1),DISP=SHR                       
//         DD  DSN=VL2.VCOMDR$A.PVUL.T800AGR(+1),DISP=SHR                       
//         DD  DSN=VL2.VCOMDR$A.PVUL.T555AGR(+1),DISP=SHR               05KM1753
//*SYSUT2   DD  DSN=VL2.VCOMDR$A.PVUL.CRRINFIL(+1),                     RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$A.PVUL.CRRINFIL(+1),                     RAINCODE
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(TRK,(50,50),RLSE),                                        
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=2233)                      
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*************************************************************************     
//PG6STEP  EXEC PGM=PWVULPG6,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//INTMEDFL DD  DSN=VL2.VCOMDR$A.PVUL.CRRINFIL(+1),                              
//             DISP=SHR                                                         
//POUTCRR  DD  DSN=VL2.VCOMDR$A.PVUL.CRRFILE(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(50,50),RLSE),                                US89053 
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=290)                       
//INTLCRR  DD  DSN=VL2.VCOMDR$A.PVUL.INTLCRR(+1),                       KD118142
//             DISP=(,CATLG,DELETE),                                    KD118142
//             SPACE=(CYL,(50,50),RLSE),                                US89053 
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=302)               KD118142
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*  
//*---------------------------------------------------------------------
//*  EMPTY CHECK FOR FILE  VL2.VCOMDR$A.PVUL.CRRFILE
//*---------------------------------------------------------------------  
//EMTCHK01 EXEC PGM=IDCAMS,REGION=256K                                  RAINCODE
//SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.CRRFILE(+1),DISP=SHR               RAINCODE
//SYSIN    DD  *                                                        RAINCODE
  PRINT INFILE(SYSUT1) CHARACTER COUNT(1)                               RAINCODE
/*                                                                      RAINCODE
//*   
//*====================================================================*        
//* RCGEN1 - RCGEN - CHECKS RETURN-CODE FROM PREVIOUS STEP                      
//*====================================================================*        
//RCGEN1  EXEC PGM=RCGEN,COND=((0,EQ,EMTCHK01),EVEN),PARM='U999'                 
//*  
//*******************************************************************   KD102617
//*  MODULE PWMGUL12 CREATES FEED FOR MARTIN MONTGOMERY'S AREA          KD102617
//*  SO THAT COMMISSION PAYMENT FOR MGIUL12\MGA14 TRANSACTION WILL BE   KD102617
//*  PROCESSED MANUALLY.                                                KD102617
//*******************************************************************   KD102617
//SORTCRR  EXEC PGM=SORT                                                KD102617
//SYSPRINT DD SYSOUT=*                                                  KD102617
//SYSOUT   DD SYSOUT=*                                                  KD102617
//*SORTIN   DD DSN=VL2.VCOMDR$A.PVUL.CRRFILE(+1),                       KD102617
//SORTIN   DD DSN=VL2.VCOMDR$A.PVUL.INTLCRR(+1),                        KD102617
//            DISP=SHR                                                  KD102617
//SORTOUT  DD DSN=&&TEMP,                                               KD102617
//            DISP=(NEW,PASS),SPACE=(TRK,(900,900),RLSE)                KD102617
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(VCOMDRXO),DISP=SHR                   KD102617
//*INCLUDE COND=(21,3,PD,EQ,59630)                                      KD102617
//*SORT FIELDS=COPY                                                     KD102617
//*                                                                     KD118142
//SORTCRR2 EXEC PGM=SORT                                                KD102617
//SYSPRINT DD SYSOUT=*                                                  KD102617
//SYSOUT   DD SYSOUT=*                                                  KD102617
//SORTIN   DD DSN=&&TEMP,                                               KD102617
//            DISP=SHR                                                  KD102617
//SORTOUT  DD DSN=VL2.VCOMDR$A.PVUL.CRRSORT(+1),                        KD102617
//            DISP=(,CATLG,DELETE),                                     KD102617
//            SPACE=(TRK,(50,50),RLSE),                                 KD102617
//*           DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=290)                KD118142
//            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=302)                KD118142
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(VCOMDRXP),DISP=SHR                   KD102617
//*  SORT FIELDS=(3,8,PD,A)                                             KD102617
//*                                                                     KD102617
//SORTPTE  EXEC PGM=SORT                                                KD102617
//SYSPRINT DD SYSOUT=*                                                  KD102617
//SYSOUT   DD SYSOUT=*                                                  KD102617
//SORTIN   DD DSN=VL2.VCOMDR$A.MGIUL.VALID.T,                           KD102617
//            DISP=SHR                                                  KD102617
//SORTOUT  DD DSN=&&TEMP2,                                              KD102617
//            DISP=(NEW,PASS),SPACE=(TRK,(900,900),RLSE)                KD102617
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(VCOMDRXQ),DISP=SHR                   KD102617
//*INCLUDE COND=(479,3,PD,EQ,59630)                                     KD102617
//*SORT FIELDS=COPY                                                     KD102617
//*                                                                     KD102617
//SORTPT2  EXEC PGM=SORT                                                KD102617
//SYSPRINT DD SYSOUT=*                                                  KD102617
//SYSOUT   DD SYSOUT=*                                                  KD102617
//SORTIN   DD DSN=&&TEMP2,                                              KD102617
//            DISP=SHR                                                  KD102617
//SORTOUT  DD DSN=VL2.VCOMDR$A.MGIUL12.VALID.SORT(+1),                  KD102617
//            DISP=(,CATLG,DELETE),                                     KD102617
//            SPACE=(TRK,(50,50),RLSE),                                 KD102617
//            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=600)                KD102617
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(VCOMDRXR),DISP=SHR                   KD102617
//*SORT FIELDS=(2,5,PD,A)                                               KD102617
//*                                                                     KD102617
//****************************************************************      KD102617
//* THIS MODULE READS SORTED VERSION OF CRR FILE AND MCCAMICH FILE      KD102617
//****************************************************************      KD102617
//PG12STEP  EXEC PGM=PWMGUL12,REGION=4096K                              KD102617
//STEPLIB   DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                           KD102617
//          DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           KD102617
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         KD102617
//PINCRR    DD DSN=VL2.VCOMDR$A.PVUL.CRRSORT(+1),                       KD102617
//             DISP=SHR                                                 KD102617
//INFILE    DD DSN=VL2.VCOMDR$A.MGIUL12.VALID.SORT(+1),                 KD102617
//             DISP=SHR                                                 KD102617
//INTLAGNT  DD DSN=VISS2.VCOMDR$A.INTLAGNT.NAMES,                       AB216302
//             DISP=SHR                                                 AB216302
//OUTFILE   DD DSN=VL2.VCOMDR$A.MGIUL12.OUTPUT(+1),                     KD102617
//             DISP=(,CATLG,DELETE),                                    KD102617
//             SPACE=(TRK,(50,50),RLSE),                                KD102617
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=229)               KD102617
//SYSUDUMP  DD  SYSOUT=*                                                KD102617
//SYSPRINT  DD  SYSOUT=*                                                KD102617
//SYSOUT    DD  SYSOUT=*                                                KD102617
//**                                                                    KD102617
//SORTPTE2 EXEC PGM=SORT                                                AB178834
//SYSPRINT DD SYSOUT=*                                                  AB178834
//SYSOUT   DD SYSOUT=*                                                  AB178834
//SORTIN   DD DSN=VL2.VCOMDR$A.MGA14.VALID.T,                           AB178834
//            DISP=SHR                                                  AB178834
//SORTOUT  DD DSN=&&TEMP3,                                              AB178834
//            DISP=(NEW,PASS),SPACE=(TRK,(900,900),RLSE)                AB178834
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(VCOMDRXQ),DISP=SHR                   AB178834
//*INCLUDE COND=(479,3,PD,EQ,59630)                                     AB178834
//*SORT FIELDS=COPY                                                     AB178834
//*                                                                     AB178834
//SORTPT5  EXEC PGM=SORT                                                AB178834
//SYSPRINT DD SYSOUT=*                                                  AB178834
//SYSOUT   DD SYSOUT=*                                                  AB178834
//SORTIN   DD DSN=&&TEMP3,                                              AB178834
//            DISP=SHR                                                  AB178834
//SORTOUT  DD DSN=VL2.VCOMDR$A.MGA14.VALID.SORT(+1),                    AB178834
//            DISP=(,CATLG,DELETE),                                     AB178834
//            SPACE=(TRK,(50,50),RLSE),                                 AB178834
//            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=600)                AB178834
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(VCOMDRXR),DISP=SHR                   AB178834
//*SORT FIELDS=(2,5,PD,A)                                               AB178834
//*                                                                     AB178834
//********************************************************************* AB178834
//* THIS MODULE READS SORTED VERSION OF CRR FILE AND MCCAMICH FILE      AB178834
//********************************************************************* AB178834
//MGA14STP  EXEC PGM=PWMGUL12,REGION=4096K                              AB178834
//STEPLIB   DD DSN=SYS2.COMM.LINKLIB,DISP=SHR                           AB178834
//          DD DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           AB178834
//          DD DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         AB178834
//PINCRR    DD DSN=VL2.VCOMDR$A.PVUL.CRRSORT(+1),                       AB178834
//             DISP=SHR                                                 AB178834
//INFILE    DD DSN=VL2.VCOMDR$A.MGA14.VALID.SORT(+1),                   AB178834
//             DISP=SHR                                                 AB178834
//INTLAGNT  DD DSN=VISS2.VCOMDR$A.INTLAGNT.NAMES,                       AB216302
//             DISP=SHR                                                 AB216302
//OUTFILE   DD DSN=VL2.VCOMDR$A.MGA14.OUTPUT(+1),                       AB178834
//             DISP=(,CATLG,DELETE),                                    AB178834
//             SPACE=(TRK,(50,50),RLSE),                                AB178834
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=229)               AB178834
//SYSUDUMP  DD  SYSOUT=*                                                AB178834
//SYSPRINT  DD  SYSOUT=*                                                AB178834
//SYSOUT    DD  SYSOUT=*                                                AB178834
//*******************************************************************   KD102617
//* PRODUCTION CREDIT 140,141,143,144 WILL BE EXCLUDED FROM             KD102617
//* INTERNATIONAL FILE WHICH WILL BE FTPED TO MARTIN MONTGOMERY'S AREA  KD102617
//*******************************************************************   KD102617
//*******************************************************************   RAINCODE
//* COPY HEADER SEPERATELY INTO OUTPUT FILE                             RAINCODE
//*******************************************************************   RAINCODE
//SORTINTL0 EXEC PGM=SORT                                               RAINCODE
//SYSPRINT DD SYSOUT=*                                                  RAINCODE
//SYSOUT   DD SYSOUT=*                                                  RAINCODE
//SORTIN   DD DSN=VL2.VCOMDR$A.MGIUL12.OUTPUT(+1),DISP=SHR              RAINCODE
//SORTOUT  DD DSN=VL2.VCOMDR$A.MGIUL12.OUTPUT2(+1),                     RAINCODE
//            DISP=(,CATLG,DELETE),                                     RAINCODE
//            SPACE=(TRK,(50,50),RLSE),                                 RAINCODE
//            DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=229)                RAINCODE
//SYSIN    DD *                                                         RAINCODE
 INCLUDE COND=(1,11,CH,EQ,C'REPORT DATE')                               RAINCODE
 SORT FIELDS=COPY,STOPAFT=1                                             RAINCODE
/*                                                                      RAINCODE
//*******************************************************************   RAINCODE
//* APPEND DATA INTO OUTPUT FILE                                        RAINCODE
//*******************************************************************   RAINCODE
//SORTINTL EXEC PGM=SORT                                                KD102617
//SYSPRINT DD SYSOUT=*                                                  KD102617
//SYSOUT   DD SYSOUT=*                                                  KD102617
//SORTIN   DD DSN=VL2.VCOMDR$A.MGIUL12.OUTPUT(+1),DISP=SHR              KD102617
//         DD DSN=VL2.VCOMDR$A.MGA14.OUTPUT(+1),DISP=SHR                AB178834
//SORTOUT  DD DSN=VL2.VCOMDR$A.MGIUL12.OUTPUT2(+1),DISP=MOD           
//SYSIN    DD DSN=SYS2.COMM.CTCLIB(VCOMDRXS),DISP=SHR                   KD102617
//*OMIT COND=((261,3,ZD,EQ,140),OR,                                     KD102617
//*             (261,3,ZD,EQ,141),OR,                                   KD102617
//*             (261,3,ZD,EQ,143),OR,                                   KD102617
//*             (261,3,ZD,EQ,144))                                      KD102617
//*  SORT FIELDS=COPY                                                   KD102617
//*                                                                     KD102617
//*                                                                     AB178834
//PG8STEP  EXEC PGM=PWVULPG8,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//         DD  DSN=SYSC090.COBRPTWR.PROD.TCXRRUN,DISP=SHR               CTS64939
//CRREPIN  DD  DSN=VL2.VCOMDR$A.PVUL.CRRFILE(+1),                               
//             DISP=SHR                                                         
//CRREPOUT DD  DSN=VL2.VCOMDR$A.PVUL.CRREPORT(+1),                              
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(50,50),RLSE),                                US89053 
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=134)               RAINCODE
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//SORTMSG  DD  SYSOUT=*                                                         
//*                                                                             
//**********************************************************************        
//PG7STEP  EXEC PGM=PWVULPG7,REGION=4096K                                       
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                                   
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                                 
//CRRFILE  DD  DSN=VL2.VCOMDR$A.PVUL.CRRFILE(+1),                               
//             DISP=SHR                                                         
//HASHFILE DD  DSN=VL2.VCOMDR$A.PVUL.CRRHASH(+1),                               
//             DISP=(,CATLG,DELETE),                                            
//             SPACE=(CYL,(50,50),RLSE),                                US89053 
//             DCB=(MODELDCB,DSORG=PS,RECFM=FB,LRECL=88)                        
//SYSUDUMP DD  SYSOUT=*                                                         
//SYSPRINT DD  SYSOUT=*                                                         
//SYSOUT   DD  SYSOUT=*                                                         
//**********************************************************************PM134620
//*COPYCR  EXEC PGM=SCUP,PARM='SELECT',REGION=256K,                     RAINCODE
//COPYCR  EXEC PGM=SORT,REGION=256K,                                    RAINCODE
//             COND=(0,NE)                                              PM134620
//*SYSUT1    DD DSN=VL2.VCOMDR$A.PVUL.CRRFILE(+1),                      RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.PVUL.CRRFILE(+1),                       RAINCODE
//             DISP=SHR                                                 PM134620
//*SYSUT2    DD DSN=VL2.VCOMDR$A.PVUL.CRRFILE.BKUP(+1),                 RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.PVUL.CRRFILE.BKUP(+1),                 RAINCODE
//             DISP=(,CATLG,DELETE),DCB=(MODELDCB),                     PM134620
//             SPACE=(CYL,(60,60),RLSE)                                 US89053 
//SYSUDUMP  DD SYSOUT=D                                                 PM134620
//SYSPRINT  DD SYSOUT=*                                                 PM134620
//SYSOUT    DD SYSOUT=*                                                 PM134620
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     PM134620
//*********************************************************************         
//SCRTCH4  EXEC PGM=IDCAMS,REGION=256K                                          
//SYSPRINT DD  SYSOUT=*                                                         
//SYSIN    DD *                                                                 
   DEL VL2.VCOMDR$A.MGIUL12.OUTPUT2.BKUP                                        
   SET MAXCC=0                                                                  
/*                                                                              
//*********************************************************************         
//SORTMFT  EXEC PGM=SORT                                                RAINCODE
//SORTIN    DD DSN=VL2.VCOMDR$A.MGIUL12.OUTPUT2(+1),DISP=SHR            RAINCODE
//SORTOUT    DD DSN=VL2.VCOMDR$A.MGIUL12.OUTPUT2.BKUP,                  RAINCODE
//             DISP=(,CATLG,DELETE),                                    PM134620
//             SPACE=(TRK,(100,100),RLSE),                              US89053 
//             DCB=(RECFM=FB,LRECL=229,BLKSIZE=27938)                   RAINCODE
//SYSUDUMP  DD SYSOUT=D                                                 PM134620
//SYSPRINT  DD SYSOUT=*                                                 PM134620
//SYSOUT    DD SYSOUT=*                                                 PM134620
//SYSIN     DD *                                                        RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                              
//**********************************************************************KD102617
//* FTP MGIUL12 INTERNATIONAL FILE TO MARTIN MONTGOMERY'S AREA          KD102617
//**********************************************************************KD102617
//*FTPCOMD  EXEC PGM=FTP,REGION=2048K,PARM='WHMM2489 (EXIT'             P#340710
//*STEPLIB  DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                        P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=IS2.COMMSQLS.NETRC,DISP=SHR                         P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(VCOMDRXT),DISP=SHR                 P#340710
//*** CD MGROUP_COMPENSATION                                            KD102617
//*** DIR                                                               KD102617
//*** PUT 'VL2.VCOMDR$A.MGIUL12.OUTPUT2(0)' MGIUL12_Daily.txt           KD102617
//*** QUIT                                                              KD102617
//FTPCOMD   EXEC FTPSMFTP,REGION=2048K,                                 P#340710
//          NETRC=IS2.COMMMGRP.NETRC,                                   P#340710
//          INPUT=SYS2.COMM.CTCLIB(VCOMDRXT)                            P#340710
//*                                                                     KD102617
//*RCGENCMD EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTPCOMD)            P#340710
//RCGENCMD EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTPCOMD.MFTPROD)     P#340710
//*                                                                     KD102617
//**********************************************************************KD102617
//*      EMAIL MGIUL12 LCS MAINLINE ERROR REPORT                        KD102617
//**********************************************************************KD102617
//*---------------------------------------------------------------------KD102617
//*EMAIL1  EXEC PGM=IKJEFT1B,REGION=4096K                               RAINCODE
//*SYSIN    DD DUMMY                                                    RAINCODE
//*YSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                              C090MIG7
//*SYSEXEC  DD DSN=SYS2.ESD.CTCLIB,DISP=SHR                             RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSTSPRT DD SYSOUT=*                                                 RAINCODE
//*SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(VCOMDRXU),DISP=SHR                  RAINCODE
//*TXT      DD DSN=VL2.VCOMDR$A.MGIULERR.REPORT(+1),DISP=SHR            RAINCODE
//*CONTENT  DD DSN=SYS2.COMM.CTCLIB(VCOMDRXV),DISP=SHR                  RAINCODE
//*                                                                     KD102617
//**********************************************************************KD102617
//*      EMAIL MGIUL12 VALIDATION ERROR FILE                            KD102617
//**********************************************************************KD102617
//*---------------------------------------------------------------------KD102617
//*EMAIL2  EXEC PGM=IKJEFT1B,REGION=4096K                               RAINCODE
//*SYSIN    DD DUMMY                                                    RAINCODE
//*YSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                              C090MIG7
//*SYSEXEC  DD DSN=SYS2.ESD.CTCLIB,DISP=SHR                             RAINCODE
//*SYSPRINT DD SYSOUT=*                                                 RAINCODE
//*SYSTSPRT DD SYSOUT=*                                                 RAINCODE
//*SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(VCOMDRXW),DISP=SHR                  RAINCODE
//*TXT      DD DSN=VL2.VCOMDR$A.MGIUL.INVALID(+1),DISP=SHR              RAINCODE
//*CONTENT  DD DSN=SYS2.COMM.CTCLIB(VCOMDRXZ),DISP=SHR                  RAINCODE
//*                                                                     KD102617
//**********************************************************************PS193252
//*     EMAIL INTERNATIONAL FILE TO WANDA & PEDRO                       PS193252
//**********************************************************************PS193252
//*---------------------------------------------------------------------PS193252
//*EMAIL3  EXEC PGM=IKJEFT1B,REGION=4096K                               RAINCODE
//EMAIL3  EXEC PGM=XMITIP,REGION=4096K                                  RAINCODE
//SYSIN    DD DUMMY                                                     PS193252
//*YSEXEC  DD DSN=TSO.SSS.REXXLIB,DISP=SHR                              C090MIG2
//SYSEXEC  DD DSN=SYS2.ESD.CTCLIB,DISP=SHR                              C090MIG2
//SYSPRINT DD SYSOUT=*                                                  PS193252
//SYSTSPRT DD SYSOUT=*                                                  PS193252
//SYSTSIN  DD DSN=SYS2.COMM.CTCLIB(VCOMDRXX),DISP=SHR                   PS193252
//TXT      DD DSN=VL2.VCOMDR$A.MGIUL12.OUTPUT2(+1),DISP=SHR             PS193252
//CONTENT  DD DSN=SYS2.COMM.CTCLIB(VCOMDRXY),DISP=SHR                   PS193252
//*                                                                     PS193252
//**********************************************************************        
//* FTP THE CRR FILE TO AGENY                                                   
//**********************************************************************        
//*FTP01    EXEC PGM=FTP,REGION=4096K,                                  P#340710
//*         PARM='mlixgconvipaa.manulife.com (EXIT'                     P#340710
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            P#340710
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            P#340710
//*NETRC    DD  DSN=VL2.VCOMDR$A.PVUL.NETRC,DISP=SHR                    P#340710
//*SYSPRINT DD  SYSOUT=*                                                P#340710
//*SYSUDUMP DD  SYSOUT=*                                                P#340710
//*OUTPUT   DD  SYSOUT=*                                                P#340710
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(VCOMFTA1),DISP=SHR                 P#340710
//*                                                                             
//FTP01   EXEC FTPSMFTP,REGION=4096K,                                   P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(VCOMFTA1)                             P#340710
//*                                                                     P#340710
//*********************************************************************         
//*VERIFY  STEP FOR THE PTE VSAM FILE                                           
//*********************************************************************         
//VERPTEVS EXEC PGM=IDCAMS,REGION=320K,COND=ONLY                                
//SYSPRINT DD SYSOUT=*                                                          
//*YSIN    DD DSN=SYS2.VSAM.COPYLIB(VCOMDRXD),DISP=SHR                  C090MIG 
//SYSIN    DD DSN=SYS2.ESD.CTCLIB(VCOMDRXD),DISP=SHR                    C090MIG 
//**********************************************************************MJ018108
//* COMBINE ALL THE VALIDATION ERROR REPORT INTO ONE REPORT ------------MJ018108
//**********************************************************************MJ018108
//*SCUP1   EXEC PGM=SCUP,REGION=1024K,PARM='SELECT'                     RAINCODE
//SCUP1   EXEC PGM=SORT,REGION=1024K                                    RAINCODE
//SYSPRINT DD  SYSOUT=*                                                 MJ018108
//SYSOUT  DD SYSOUT=*                                                   RAINCODE
//*SYSUT1   DD  DSN=VL2.VCOMDR$A.PVUL.INVALID(+1),                      RAINCODE
//SORTIN   DD  DSN=VL2.VCOMDR$A.PVUL.INVALID(+1),                       RAINCODE
//             DISP=SHR                                                 MJ018108
//         DD  DSN=VL2.VCOMDR$A.CVUL.INVALID(+1),                       MJ018108
//             DISP=SHR                                                 MJ018108
//         DD  DSN=VL2.VCOMDR$A.AVUL.INVALID(+1),                       MJ018108
//             DISP=SHR                                                 MJ018108
//         DD  DSN=VL2.VCOMDR$A.MPVUL.INVALID(+1),                      MJ018108
//             DISP=SHR                                                 MJ018108
//         DD  DSN=VL2.VCOMDR$A.MPUL.INVALID(+1),                       MJ018108
//             DISP=SHR                                                 MJ018108
//         DD  DSN=VL2.VCOMDR$A.SVUL.INVALID(+1),                       EP029783
//             DISP=SHR                                                 EP029783
//         DD  DSN=VL2.VCOMDR$A.MSUL.INVALID(+1),                       EP032905
//             DISP=SHR                                                 EP032905
//         DD  DSN=VL2.VCOMDR$A.BOLI.INVALID(+1),                       EP036045
//             DISP=SHR                                                 EP036045
//         DD  DSN=VL2.VCOMDR$A.MSVUL.INVALID(+1),                      EP038822
//             DISP=SHR                                                 EP038822
//         DD  DSN=VL2.VCOMDR$A.MVULX.INVALID(+1),                      EP040639
//             DISP=SHR                                                 EP040639
//         DD  DSN=VL2.VCOMDR$A.MVCOLIX.INVALID(+1),                    EP045288
//             DISP=SHR                                                 EP045288
//         DD  DSN=VL2.VCOMDR$A.MULX.INVALID(+1),                       EP048410
//             DISP=SHR                                                 EP048410
//         DD  DSN=VL2.VCOMDR$A.IUL.INVALID(+1),                        EP075046
//             DISP=SHR                                                 EP075046
//         DD  DSN=VL2.VCOMDR$A.MPIUL.INVALID(+1),                      EP082744
//             DISP=SHR                                                 EP082744
//         DD  DSN=VL2.VCOMDR$A.PIUL.INVALID(+1),                       EP108903
//             DISP=SHR                                                 EP108903
//         DD  DSN=VL2.VCOMDR$A.CPIUL.INVALID(+1),                      E108903B
//             DISP=SHR                                                 E108903B
//         DD  DSN=VL2.VCOMDR$A.MCIUL.INVALID(+1),                      PM177410
//             DISP=SHR                                                 PM177410
//         DD  DSN=VL2.VCOMDR$A.PSIUL.INVALID(+1),                      EP132479
//             DISP=SHR                                                 EP132479
//         DD  DSN=VL2.VCOMDR$A.AIUL.INVALID(+1),                       EP155025
//             DISP=SHR                                                 EP155025
//*SYSUT2   DD  DSN=VL2.VCOMDR$A.COMB.INVALID(+1),                      RAINCODE
//SORTOUT   DD  DSN=VL2.VCOMDR$A.COMB.INVALID(+1),                      RAINCODE
//             SPACE=(TRK,(500,50),RLSE),                               MJ018108
//             DCB=(MODELDCB),DISP=(,CATLG,DELETE)                      MJ018108
//SYSIN     DD *                                                        RAINCODE
 SORT FIELDS=COPY                                                       RAINCODE
/*                                                                      RAINCODE
//*                                                                     RL059145
//*******************************************************************   RL059145
//*  CREATE COMMA DELIMITED VERSION OF COMBINED VALIDATION ERR REPORT   RL059145
//*******************************************************************   RL059145
//INVALCOM EXEC PGM=PWMFCOMB,REGION=4096K                               RL059145
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           RL059145
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           RL059145
//         DD  DSN=SYSPROD.CEE.SCEERUN,DISP=SHR                         RL059145
//ININVAL  DD  DISP=SHR,DSN=VL2.VCOMDR$A.COMB.INVALID(+1)               RL059145
//DATEFILE DD  DISP=SHR,DSN=OR1.PWGDD$01.WDAT.Y2K(0)                    RAINCODE
//*                                                                     RL059145
//OUTINVAL DD  DSN=VL2.VCOMDR$A.COMB.INVALID.CD(+1),                    RL059145
//             DISP=(,CATLG,DELETE),                                    RL059145
//             SPACE=(TRK,(5,1),RLSE)                                   RL059145
//SYSUDUMP DD  SYSOUT=*                                                 RL059145
//SYSPRINT DD  SYSOUT=*                                                 RL059145
//SYSOUT   DD  SYSOUT=*                                                 RL059145
//*                                                                     RL059145
//*****************************************************************     RL059145
//* SEND DAILY COMBINED VALIDATION ERR FILE TO WHMM2489 SERVER    *     RL059145
//*****************************************************************     RL059145
//*FTP2     EXEC  PGM=FTP,REGION=2048K,PARM='WHMM2489  (EXIT'           RL059145
//*SYSTCPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(TCPDATA),DISP=SHR            RL059145
//*SYSFTPD  DD  DSN=SYSC090.TCPIP.TCPPARMS(FTPDATA),DISP=SHR            RL059145
//*NETRC    DD  DSN=IS2.BOSSXXXX.NETRC,DISP=SHR                         RL059145
//*SYSUDUMP DD  SYSOUT=*                                                RL059145
//*SYSPRINT DD  SYSOUT=*                                                RL059145
//*OUTPUT   DD  SYSOUT=*                                                RL059145
//*INPUT    DD  DSN=SYS2.COMM.CTCLIB(VCOMFTA2),DISP=SHR                 RL059145
//*                                                                     RL059145
//* CD COMMHIST                                                         RL059145
//* DIR                                                                 RL059145
//* PUT 'VL2.VCOMDR$A.COMB.INVALID.CD(0)' DAILY_LCS_VALIDATION_RPT.TXT  RL059145
//* QUIT                                                                RL059145
//*                                                                     RL059145
//*RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP2)               RL059145
//*                                                                     RL059145
//FTP2     EXEC FTPSMFTP,REGION=2048K,                                  P#340710
//         NETRC=IS2.COMMMGRP.NETRC,                                    P#340710
//         INPUT=SYS2.COMM.CTCLIB(VCOMFTA2)                             P#340710
//*                                                                     RL059145
//RCGENFTP EXEC  PGM=RCGEN,PARM='U0010',COND=(0,EQ,FTP2.MFTPROD)        P#340710
//*                                                                     RL059145
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*********************************************************************         
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='VCOMDRXF',              
//         PFIX1='VDEB2.VCOMDR$A',RUN='VCOMDRXG',SYSOUT='*',                    
//         PFIX2='VL2.VCOMDR$A'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,VCOMDR$A),FREE=CLOSE                           
//*                                                                             
//**********************************************************************        
//INFOPAC.RIS1L881 DD  DSN=VL2.VCOMDR$A.PVUL.INVALID(+1),DISP=SHR               
//INFOPAC.RIS1L882 DD  DSN=VL2.VCOMDR$A.PVULERR.REPORT(+1),DISP=SHR             
//INFOPAC.RIS1L897 DD  DSN=VL2.VCOMDR$A.CVUL.INVALID(+1),DISP=SHR       05KM1753
//INFOPAC.RIS1L898 DD  DSN=VL2.VCOMDR$A.VULUP(+1),DISP=SHR              05KM1753
//INFOPAC.RIS1L913 DD  DSN=VL2.VCOMDR$A.AVUL.INVALID(+1),DISP=SHR       06KM8939
//INFOPAC.RIS1L914 DD  DSN=VL2.VCOMDR$A.MPVUL.INVALID(+1),DISP=SHR      AK014019
//INFOPAC.RIS1L935 DD  DSN=VL2.VCOMDR$A.MPUL.INVALID(+1),DISP=SHR       MN018841
//INFOPAC.RIS1L962 DD  DSN=VL2.VCOMDR$A.COMB.INVALID(+1),DISP=SHR       MJ018108
//INFOPAC.RIS1L964 DD  DSN=VL2.VCOMDR$A.CVUL.ECVCHBK(+1),DISP=SHR       AY26157 
//INFOPAC.RIS1L975 DD  DSN=VL2.VCOMDR$A.SVUL.INVALID(+1),DISP=SHR       EP029783
//INFOPAC.RIS1L981 DD  DSN=VL2.VCOMDR$A.SEQDEL.REPORT(+1),DISP=SHR      SD032415
//INFOPAC.RIS1L986 DD  DSN=VL2.VCOMDR$A.MSUL.INVALID(+1),DISP=SHR       EP032905
//INFOPAC.RIS1L998 DD  DSN=VL2.VCOMDR$A.BOLI.INVALID(+1),DISP=SHR       EP036045
//INFOPAC.RIS1O005 DD  DSN=VL2.VCOMDR$A.MSVUL.INVALID(+1),DISP=SHR      EP038822
//INFOPAC.RIS1O014 DD  DSN=VL2.VCOMDR$A.MVULX.INVALID(+1),DISP=SHR      EP040639
//INFOPAC.RIS1O028 DD  DSN=VL2.VCOMDR$A.MVCOLIX.INVALID(+1),DISP=SHR    EP045288
//INFOPAC.RIS1O052 DD  DSN=VL2.VCOMDR$A.MULX.INVALID(+1),DISP=SHR       EP048410
//INFOPAC.RIS1O234 DD  DSN=VL2.VCOMDR$A.IUL.INVALID(+1),DISP=SHR        EP075046
//INFOPAC.RIS1O290 DD  DSN=VL2.VCOMDR$A.MPIUL.INVALID(+1),DISP=SHR      EP082744
//INFOPAC.RIS1O306 DD  DSN=VL2.VCOMDR$A.MGIUL.INVALID(+1),DISP=SHR      EP102617
//INFOPAC.RIS1O307 DD  DSN=VL2.VCOMDR$A.MGIULERR.REPORT(+1),DISP=SHR    KD102617
//INFOPAC.RIS1O312 DD  DSN=VL2.VCOMDR$A.PIUL.INVALID(+1),DISP=SHR       EP108903
//INFOPAC.RIS1O330 DD  DSN=VL2.VCOMDR$A.CPIUL.INVALID(+1),DISP=SHR      E108903B
//INFOPAC.RIS1O351 DD  DSN=VL2.VCOMDR$A.MCIUL.INVALID(+1),DISP=SHR      PM177410
//INFOPAC.RIS1O345 DD  DSN=VL2.VCOMDR$A.PSIUL.INVALID(+1),DISP=SHR      EP132479
//INFOPAC.RIS1O348 DD  DSN=VL2.VCOMDR$A.AIUL.INVALID(+1),DISP=SHR       EP155025
//*                                                                     MN044697
//*                                                                     MN044697
//*RCGEN2   EXEC PGM=RCGEN,PARM='U0111',COND=(0,EQ,VCOMDRSX.FTP01)      MN044697
//RCGEN2   EXEC PGM=RCGEN,PARM='U0111',COND=(0,EQ,FTP01.MFTPROD)        MN044697
//*                                                                     MN044697
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.PVUL.INVALID(+1),                           P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
//CAVW02  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.PVULERR.REPORT(+1),                         P#454138
//       INFRM=FRM2                                                     P#454138
//*                                                                     P#454138
//CAVW03  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.CVUL.INVALID(+1),                           P#454138
//       INFRM=FRM3                                                     P#454138
//*                                                                     P#454138
//CAVW04  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.VULUP(+1),                                  P#454138
//       INFRM=FRM4                                                     P#454138
//*                                                                     P#454138
//CAVW05  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.AVUL.INVALID(+1),                           P#454138
//       INFRM=FRM5                                                     P#454138
//*                                                                     P#454138
//CAVW06  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MPVUL.INVALID(+1),                          P#454138
//       INFRM=FRM6                                                     P#454138
//*                                                                     P#454138
//CAVW07  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MPUL.INVALID(+1),                           P#454138
//       INFRM=FRM7                                                     P#454138
//*                                                                     P#454138
//CAVW08  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.COMB.INVALID(+1),                           P#454138
//       INFRM=FRM8                                                     P#454138
//*                                                                     P#454138
//CAVW09  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.CVUL.ECVCHBK(+1),                           P#454138
//       INFRM=FRM9                                                     P#454138
//*                                                                     P#454138
//CAVW10  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.SVUL.INVALID(+1),                           P#454138
//       INFRM=FRMA                                                     P#454138
//*                                                                     P#454138
//CAVW11  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.SEQDEL.REPORT(+1),                          P#454138
//       INFRM=FRMB                                                     P#454138
//*                                                                     P#454138
//CAVW12  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MSUL.INVALID(+1),                           P#454138
//       INFRM=FRMC                                                     P#454138
//*                                                                     P#454138
//CAVW13  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.BOLI.INVALID(+1),                           P#454138
//       INFRM=FRMD                                                     P#454138
//*                                                                     P#454138
//CAVW14  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MSVUL.INVALID(+1),                          P#454138
//       INFRM=FRME                                                             
//*                                                                     P#454138
//CAVW15  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MVULX.INVALID(+1),                          P#454138
//       INFRM=FRMF                                                     P#454138
//*                                                                     P#454138
//CAVW16  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MVCOLIX.INVALID(+1),                        P#454138
//       INFRM=FRMG                                                     P#454138
//*                                                                     P#454138
//CAVW17  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MULX.INVALID(+1),                           P#454138
//       INFRM=FRMH                                                     P#454138
//*                                                                     P#454138
//CAVW18  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.IUL.INVALID(+1),                            P#454138
//       INFRM=FRMI                                                     P#454138
//*                                                                     P#454138
//CAVW19  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MPIUL.INVALID(+1),                          P#454138
//       INFRM=FRMJ                                                     P#454138
//*                                                                     P#454138
//CAVW20  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MGIUL.INVALID(+1),                          P#454138
//       INFRM=FRMK                                                     P#454138
//*                                                                     P#454138
//CAVW21  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MGIULERR.REPORT(+1),                        P#454138
//       INFRM=FRML                                                     P#454138
//*                                                                     P#454138
//CAVW22  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.PIUL.INVALID(+1),                           P#454138
//       INFRM=FRMM                                                     P#454138
//*                                                                     P#454138
//CAVW23  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.CPIUL.INVALID(+1),                          P#454138
//       INFRM=FRMN                                                     P#454138
//*                                                                     P#454138
//CAVW24  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.PSIUL.INVALID(+1),                          P#454138
//       INFRM=FRMO                                                     P#454138
//*                                                                     P#454138
//CAVW25  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.AIUL.INVALID(+1),                           P#454138
//       INFRM=FRMP                                                     P#454138
//*                                                                     P#454138
//CAVW26  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=VL2.VCOMDR$A.MCIUL.INVALID(+1),                          P#454138
//       INFRM=FRMQ                                                     P#454138
//                                                                      MN044697
//*                                                                             
//**********************************************************************        
