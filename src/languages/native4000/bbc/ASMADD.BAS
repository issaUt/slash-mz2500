10 REM Add the low bytes of A% and B% using Z80 code
20 DIM code% 31,result% 0
30 P%=code%
40 [ OPT 0
50 ADD A,B
60 LD (result%),A
70 RET
80 ]
90 A%=17:B%=25
100 CALL code%
110 PRINT "17 + 25 = ";?result%
115 INPUT "RETURN TO EXIT " A$
120 END
