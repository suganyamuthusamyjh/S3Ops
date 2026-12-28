//NSC1D$03 JOB (D1A614,0,ORD),'BCS NSCC COMMISSIONS',
//    MSGLEVEL=(1,1),
//    MSGCLASS=Z,
//    CLASS=N,
//    USER=@FRLTC0
/*JOBPARM S=C090,R=C03C
//*        EXEC OPRERUN
//*
//NSCCD$01 EXEC NSCCD$01
//*
//********************************************************************  P#454138
//*11/02/2018 PPM454138 @LAST : INFOPAC TO CA VIEW CONVERSION           P#454138
//*COGNIZANT  PRATEEK    1. COMMENT OUT THE INFOPAC STEPS            *  P#454138
//*           (SRIVPRA)  2. ADD CA VIEW STEP                         *  P#454138
//*cognizant  01/10/2024 Removed INFOPAK step
//********************************************************************  P#454138
//*ADDING CA VIEW STEP TO REPLACE INFOPAC STEP. INFOPAC STEP IS NOT  *  P#454138
//*NOT COMMENTED OUT AS IT WILL RUN PARALLEL FOR FIRST FEW WEEKS AND *  P#454138
//*THEN IPACEXEC PROGRAM WILL BE DUMMIED OUT. ANY FUTURE CHANGE      *  P#454138
//*WILL BE DONE IN CA DELIVER/CA VIEW ONLY.                          *  P#454138
//********************************************************************  P#144719
//**********************************************************************
//*                       INFOPAC STEPS                                *
//*                                                                    *
//*                1) INFOPAC STEP  2) RCGEN STEP                      *
//*                                                                    *
//**********************************************************************
//*
//*IPAC01   EXEC IPACEXEC,DLIB='SYS2.NSCC.CTCLIB',
//*         RUN='NSCCD01Y',SYSOUT='*',DPAGE='NSCCD01Z',
//*         PFIX1='VISS2.NSCCD$01',PFIX2='IS0.NSCCD$01'
//*INFOPAC.INPAK11  DD  SYSOUT=(P,NSCCD$01),FREE=CLOSE
//*
//**********************************************************************
//* RIS1L861  NSCC BCS ERROR REPORT                                    *
//**********************************************************************
//*INFOPAC.RIS1L861 DD  DSN=P12.NSCCD$01.ERROR(+1),DISP=SHR
//*
//**********************************************************************
//*RCGENZ  EXEC PGM=RCGEN,COND=(12,GE,IPAC01.INFOPAC),PARM='U999'
//*
//*CAVW01  EXEC CADELIV,IGEN=SHR,                                        P#454138
//*       INDSN=P12.NSCCD$01.ERROR(+1),                                  P#454138
//*       INFRM=FRM1                                                     P#454138
//*RCGENIP EXEC PGM=RCGEN,COND=(0,EQ,CAVW01.PSTEP01),PARM='U999'         P#454138
//********************************************************************* P#454138
//**********************************************************************
