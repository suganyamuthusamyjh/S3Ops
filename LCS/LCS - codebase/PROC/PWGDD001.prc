//*---------------------------------------------------------------------00090300
//* CREATE THE DATE FILE FOR  REPORT ON BASIS OF POLICY NUMBER.         00050002
//*---------------------------------------------------------------------00060002
//SRTREP1  EXEC PGM=SORT,REGION=4096K                                   00090300
//SYSOUT   DD  SYSOUT=*                                                 00090400
//SORTIN   DD  DSN=OR1.PWGDD$01.WDAT.Y2K(0),                            00090500
//             DISP=SHR                                                 00090600
//SORTOUT  DD  DSN=OR1.PWGDD$01.WDAT.Y2K(+1),                           00090700
//             DISP=(,CATLG,DELETE),                                    00100007
//             SPACE=(CYL,(5,5),RLSE)                                   00110000
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGDDW01),DISP=SHR                  00110010
//*                                                                     00110100
//*---------------------------------------------------------------------00090300
//* THIS STEP SORT NON-MGROUP REPORT ON BASIS OF POLICY NUMBER.         00050002
//*---------------------------------------------------------------------00060002
//SRTREP2  EXEC PGM=SORT,REGION=4096K                                   00090300
//SYSOUT   DD  SYSOUT=*                                                 00090400
//SORTIN   DD  DSN=OR1.PWGDD$01.WDAT.Y2K(+1),                           00090500
//             DISP=SHR                                                 00090600
//SORTOUT  DD  DSN=OR1.PWGDD$01.QDAT.Y2K(+1),                           00090700
//             DISP=(,CATLG,DELETE),                                    00100007
//             SPACE=(CYL,(30,30),RLSE)                                 00110000
//SYSIN    DD  DSN=SYS2.COMM.CTCLIB(PWGDDQ01),DISP=SHR                  00110010
//*                                                                     00110100
