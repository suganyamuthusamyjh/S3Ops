//**********************************************************************        
//*                                                                    *        
//*  PROC:  PWMMGLS1, ON SYS2.RETAIL.PROCLIB                           *        
//*                                                                    *        
//*  PRODUCTION JOB: PWMMGL$1                                          *        
//*  APPLICATION: COMMISSIONS (LCS)                                    *        
//*                                                                    *        
//*  WHEN RUN:  MONTHLY                                                *        
//*                                                                    *        
//*  FUNCTION:  GLTC PROCESSING AND VALIDATION.                        *        
//*                                                                    *        
//**********************************************************************        
//*  DATE       PR #     PROGRAMMER     COMMENTS                       *        
//*  -------    -------- -------------- ------------------------------ *        
//********************************************************************  P#454138
//*10/30/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  ANIRBAN    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (DANIRBA)  2. ADD CA VIEW STEP                         *  P#454138
//* 08/17/23  RAINCODE  INFOSYS         AS PART OF RAINCODE MIGRATION   RAINCODE
//*                                     REPLACE SCUP TO SORT            RAINCODE
//*                                     TO SUPPORT IN RAINCODE.         RAINCODE
//* 11/20/25  SAMPANA COMMENTED OUT EXISTING FTP STEP & ADDED NEW FTP*  NOVE2025  
//*                   STEP                                           *  NOVE2025 
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#454138
//**********************************************************************        
//CLEAN1   EXEC PGM=IDCAMS                                                      
//SYSPRINT DD   SYSOUT=*                                                        
//SYSIN    DD   DSN=SYS2.COMM.CTCLIB(PWMMGL01),DISP=SHR                         
//******************************************************************    RAINCODE
//* CATALOG THE INBOUND FTP FILE                                   *    RAINCODE
//******************************************************************    RAINCODE
//*FTPINBND1  EXEC FTPINBND,                                            NOVE2025
//*          FTPFILEI=RE2.UGLTC$34.CM20LCS2(+1),                        NOVE2025
//*          APP=COMM,                                                  NOVE2025
//*          FTPFILEO=RE2.UGLTC$34.CM20LCS2(+1),                        NOVE2025
//*          RECFM=FB,                                                  NOVE2025
//*          LRECL=199                                                  NOVE2025
//*                                                                     NOVE2025
//******************************************************************    NOVE2025
//* CHECK  THE FILE FROM FTP LANDING FOLDER                        *    NOVE2025
//******************************************************************    NOVE2025
//FTPTEST  EXEC PGM=FILETEST,PARM='COMM,RE2.UGLTC$34.CM20LCS2(+1)'      NOVE2025
//SYSOUT   DD SYSOUT=*                                                  NOVE2025
//CONDFTP1 IF (FTPTEST.RC EQ 0) THEN                                    NOVE2025
//FTPLOAD  EXEC PGM=IEFBR14                                             NOVE2025
//FILEOUT  DD DSN=RE2.UGLTC$34.CM20LCS2(+1),                            NOVE2025
//            DISP=(NEW,CATLG,DELETE),                                  NOVE2025
//            DCB=(RECFM=FB,LRECL=199,DSORG=PS),                        NOVE2025
//            CODEPAGE=1140,AUTOENCODE=YES,                             NOVE2025
//            PATH=('/app/filestorage/MFT_Landing/COMM                  NOVE2025
//                   /RE2.UGLTC$34.CM20LCS2(+1)',COPY)                  NOVE2025
//CONDFTP2 IF (FTPLOAD.RC EQ 0) THEN                                    NOVE2025
//FTPDELT  EXEC PGM=FTPDELTP,PARM='COMM,RE2.UGLTC$34.CM20LCS2(+1)'      NOVE2025
//SYSOUT   DD SYSOUT=*                                                  NOVE2025
//         ENDIF                                                        NOVE2025
//         ENDIF                                                        NOVE2025
//********************************************************************* 05AW9974
//* AUDIT STEP.                                                         05AW9974
//********************************************************************* 05AW9974
//AUDGLTC  EXEC PGM=PWGLTCAD,REGION=4096K                               05AW9974
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AW9974
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AW9974
//INPUT    DD  DSN=RE2.UGLTC$34.CM20LCS2(+1),DISP=SHR                    05AW9974
//OUTPUT   DD  DSN=P12.PWMMGL$1.GLTC.LCSE.T,                            05AW9974
//             DISP=(,CATLG,DELETE),                                    05AW9974
//             SPACE=(TRK,(900,300),RLSE)                               05AW9974
//SYSUDUMP DD  SYSOUT=D                                                 05AW9974
//SYSABOUT DD  SYSOUT=*                                                 05AW9974
//SYSDBOUT DD  SYSOUT=*                                                 05AW9974
//SYSOUT   DD  SYSOUT=*                                                 05AW9974
//*                                                                     05AW9974
//RCGENC1 EXEC PGM=RCGEN,COND=(0,EQ,AUDGLTC),PARM='U999'                05AW9974
//*                                                                     05AW9974
//********************************************************************* MJ040193
//* VALIDATE THE GLTC FILES                                             MJ040193
//* FOR INPUT TO COMMISSION MAINLINE                                    MJ040193
//********************************************************************* MJ040193
//VALGLTC EXEC PGM=PWGLTCVL,REGION=4096K                                05AW9974
//STEPLIB  DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           05AW9974
//         DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           05AW9974
//INPUT    DD  DSN=P12.PWMMGL$1.GLTC.LCSE.T,DISP=SHR                    05AW9974
//OUTPUT   DD  DSN=P12.PWMMGL$1.GLTC.CONV(+1),                          MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(TRK,(900,300),RLSE)                               MJ040193
//ERRVALD  DD  DSN=P12.PWMMGL$1.GLTC.ERROR(+1),                         MJ040193
//             DISP=(,CATLG,CATLG),                                     MJ040193
//             SPACE=(TRK,(900,300),RLSE)                               MJ040193
//SYSUDUMP DD  SYSOUT=D                                                 05AW9974
//SYSABOUT DD  SYSOUT=*                                                 05AW9974
//SYSDBOUT DD  SYSOUT=*                                                 05AW9974
//SYSOUT   DD  SYSOUT=*                                                 05AW9974
//*                                                                             
//********************************************************************* MJ040193
//* CREATE THE ERROR REPORT FROM THE TRANSACTION ERROR FILE FOR GLTC.   MJ040193
//********************************************************************* MJ040193
//ERRRPT   EXEC PGM=PWGLERPT,REGION=4096K                               MJ040193
//STEPLIB  DD  DSN=SYS2.COMM.LINKLIB,DISP=SHR                           MJ040193
//         DD  DSN=SYS2.SHAR.LINKLIB,DISP=SHR                           MJ040193
//ERRDD    DD  DSN=P12.PWMMGL$1.GLTC.ERROR(+1),DISP=SHR                 MJ040193
//REPDD    DD  DSN=P12.PWMMGL$1.GLTC.ERRRPT(+1),                        MJ040193
//             DISP=(,CATLG,DELETE),                                    MJ040193
//             SPACE=(CYL,(1,5),RLSE)                                   MJ040193
//SYSOUT   DD  SYSOUT=*                                                 MJ040193
//SYSUDUMP DD  SYSOUT=*                                                 MJ040193
//*                                                                             
//********************************************************************* 99RB0971
//*  BACKUP GLTC FILE.                                                  99RB0971
//********************************************************************* 99RB0971
//*GLTCBKP   EXEC PGM=SCUP,PARM='SELECT',REGION=256K                    RAINCODE
//GLTCBKP   EXEC PGM=SORT,REGION=256K                                   RAINCODE
//*                                                                     99RB0971
//SYSUDUMP  DD SYSOUT=D                                                 99RB0971
//SYSPRINT  DD SYSOUT=*                                                 99RB0971
//SYSOUT    DD SYSOUT=*                                                 99RB0971
//*                                                                     99RB0971
//*SYSUT1    DD DSN=RE2.UGLTC$34.CM20LCS2(0),                           RAINCODE
//SORTIN    DD DSN=RE2.UGLTC$34.CM20LCS2(+1),                            RAINCODE
//             DISP=SHR                                                 99RB0971
//*                                                                     99RB0971
//*SYSUT2    DD DSN=P12.PWMMGL$1.GLTCBKUP(+1),                          RAINCODE
//SORTOUT    DD DSN=P12.PWMMGL$1.GLTCBKUP(+1),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    05AW9974
//             SPACE=(TRK,(900,300),RLSE)                               05AW9974
//SYSIN      DD *                                                       RAINCODE
   SORT FIELDS=COPY                                                     RAINCODE
/*                                                                      RAINCODE
//*                                                                     99RB0971
//********************************************************************* 99RB0971
//*  CREATE EMPTY GLTC FILE                                             99RB0971
//********************************************************************  MJ014020
//*CREMPTY  EXEC PGM=SCUP,REGION=64K,PARM=SELECT                        RAINCODE
//*SYSUT1   DD  DUMMY                                                   RAINCODE
//*SYSUT2   DD  DSN=RE2.UGLTC$34.CM20LCS2(+1),                          RAINCODE
//CREMPTY  EXEC PGM=SORT,REGION=64K                                     RAINCODE
//SORTIN   DD  DUMMY                                                    RAINCODE
//SORTOUT   DD  DSN=RE2.UGLTC$34.CM20LCS2(+2),                          RAINCODE
//             DISP=(,CATLG,DELETE),                                    MJ014020
//             SPACE=(TRK,(1,1),RLSE),                                  MJ014020
//             DCB=(LRECL=199,DSORG=PS,RECFM=FB)                        MJ014020
//SYSPRINT DD  SYSOUT=*                                                 MJ014020
//SYSOUT DD  SYSOUT=*                                                   RAINCODE
//SYSIN      DD *                                                       RAINCODE
    SORT FIELDS=COPY                                                    RAINCODE
/*                                                                      RAINCODE
//*                                                                     MJ014020
//*********************************************************************         
//*                       INFOPAC STEPS                               *         
//*                                                                   *         
//*                    1) INFOPAC STEP  2) RCGEN STEP                 *         
//*                                                                   *         
//*********************************************************************         
//*                                                                             
//IPAC01   EXEC IPACEXEC,DLIB='SYS2.COMM.CTCLIB',DPAGE='PWMMGL02',              
//         PFIX1='VDEB2.PWMMGL$1',RUN='PWMMGL03',SYSOUT='*',                    
//         PFIX2='P12.PWMMGL$1'                                                 
//INFOPAC.INPAK11  DD  SYSOUT=(P,PWMMGL$1),FREE=CLOSE                           
//*                                                                             
//**********************************************************************        
//**********************************************************************        
//**********************************************************************        
//INFOPAC.RIS1L936 DD  DSN=P12.PWMMGL$1.GLTC.ERRRPT(+1),DISP=SHR                
//*                                                                             
//**********************************************************************P#454138
//CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//       INDSN=P12.PWMMGL$1.GLTC.ERRRPT(+1),                            P#454138
//       INFRM=FRM1                                                     P#454138
//*                                                                     P#454138
