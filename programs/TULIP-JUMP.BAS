1000 '--------------------------------------------------------------------------
1010 '   *****  T U L I P   J U M P  *****
1015 '   GUSTAV STRIJKERS
1020 '
1030 '   A RUN AND JUMP GAME FOR GW-BASIC ON THE HERCULES SCREEN (SCREEN 1)
1040 '   THE GARDENS ARE THE DATA LINES FROM 6000: 23 ROWS OF 40 PLACES EACH
1050 '   # EARTH   T TULIP   ^ THISTLE   D GATE   S SNAIL   P START
1060 '--------------------------------------------------------------------------
1070 :
1100 DEFINT A-Z:KEY OFF:SCREEN 1:CLS
1110 DIM M(40,25),SX(3),SY(3),SD(3),SL(3),SR(3)
1120 DIM HA(15),HB(15),HC(15),HD(15),SA(15),SB(15),TU(15),TH(15),GA(15),GB(15),PA(15),PB(15)
1130 RESTORE 5000
1132 FOR I=0 TO 15:READ HA(I):NEXT:FOR I=0 TO 15:READ HB(I):NEXT
1135 FOR I=0 TO 15:READ HC(I):NEXT:FOR I=0 TO 15:READ HD(I):NEXT
1138 FOR I=0 TO 15:READ SA(I):NEXT:FOR I=0 TO 15:READ SB(I):NEXT
1141 FOR I=0 TO 15:READ TU(I):NEXT:FOR I=0 TO 15:READ TH(I):NEXT
1144 FOR I=0 TO 15:READ GA(I):NEXT:FOR I=0 TO 15:READ GB(I):NEXT
1147 FOR I=0 TO 15:READ PA(I):NEXT:FOR I=0 TO 15:READ PB(I):NEXT
1150 KL$=CHR$(0)+"K":KR$=CHR$(0)+"M":KU$=CHR$(0)+"H":KD$=CHR$(0)+"P"
1160 B$=STRING$(2,178):E$="#"+SPACE$(38)+"#":S$=" #T^DSP":NL=4:PLAY "MBT255"
1170 :
1200 'TITLE
1210 CLS:LOCATE 2,31:PRINT "T U L I P   J U M P"
1220 PUT (48,56),HA,PSET:LOCATE 5,9:PRINT "THE GARDENER.  CURSOR LEFT, RIGHT = RUN     CURSOR DOWN = STOP"
1230 LOCATE 6,9:PRINT "               CURSOR UP OR SPACE = JUMP    ESC = END"
1240 PUT (48,112),TU,PSET:LOCATE 9,9:PRINT "PICK ALL THE TULIPS OF THE GARDEN: 10 POINTS EACH"
1250 PUT (48,154),SA,PSET:LOCATE 12,9:PRINT "JUMP ON A SNAIL: 50 POINTS.  DO NOT WALK INTO ONE"
1260 PUT (48,196),TH,PSET:LOCATE 15,9:PRINT "KEEP OFF THE THISTLES AND OUT OF THE PITS"
1270 PUT (48,224),GA,PSET:PUT (48,238),GB,PSET:LOCATE 18,9:PRINT "THE GATE OPENS WHEN ALL TULIPS ARE PICKED: ON TO THE NEXT GARDEN"
1280 LOCATE 22,30:PRINT "PRESS SPACE TO START"
1290 A$=INKEY$:IF A$=CHR$(27) THEN 3950
1295 IF A$<>" " THEN 1290
1300 SC=0:LV=3:L=1
1310 GOSUB 4000:GOSUB 4500
1320 :
2000 'ONE STEP.  THE KEYS: LEFT AND RIGHT START A RUN, THE OTHER WAY OR DOWN STOPS IT
2010 A$=INKEY$:IF A$="" THEN 2100
2020 IF A$=KR$ OR A$="6" THEN IF DX<0 THEN DX=0 ELSE DX=6:FA=0
2030 IF A$=KL$ OR A$="4" THEN IF DX>0 THEN DX=0 ELSE DX=-6:FA=2
2040 IF A$=KD$ OR A$="5" THEN DX=0
2050 IF A$=KU$ OR A$=" " OR A$="8" THEN IF G=1 THEN VY=-12:G=0:PLAY "L16O3CG"
2060 IF A$=CHR$(27) THEN 3800
2070 GOTO 2010
2090 'SIDEWAYS: THE GARDENER IS 12 WIDE (X+2 TO X+13) AND 14 HIGH; A PLACE IS 18 BY 14
2100 NX=X+DX:NY=Y:IF G=0 THEN 2180
2110 IF DX=0 THEN 2250
2120 C=(NX+8+DX)\18:R=Y\14:IF M(C,R)=1 THEN NX=X:GOTO 2250
2130 'ON THE GROUND (G=1): STILL EARTH BELOW?
2150 R=R+1:IF M((NX+2)\18,R)<>1 THEN IF M((NX+13)\18,R)<>1 THEN G=0:VY=0
2160 GOTO 2230
2170 'IN THE AIR: UP OR DOWN BY VY, AND VY GROWS BY 2 EACH STEP
2180 IF DX THEN C=(NX+8+DX)\18:IF M(C,Y\14)=1 OR M(C,(Y+13)\14)=1 THEN NX=X
2185 NY=Y+VY:A=(NX+2)\18:B=(NX+13)\18:IF VY<0 THEN 2210
2190 R=(NY+13)\14:IF M(A,R)=1 OR M(B,R)=1 THEN NY=R*14-14:G=1:VY=0:GOTO 2230
2200 VY=VY+2:IF VY>12 THEN VY=12
2205 IF NY>322 THEN 2800 ELSE 2230
2210 R=NY\14:IF M(A,R)=1 OR M(B,R)=1 THEN NY=R*14+14:VY=0
2220 VY=VY+2
2225 'WHAT IS AT THE GARDENER'S PLACE: 2 TULIP, 3 THISTLE, 4 OPEN GATE, 5 CLOSED GATE
2230 T=M((NX+8)\18,(NY+7)\14):IF T>1 THEN ON T-1 GOTO 2600,2800,2900,2250
2245 'THE SNAILS: ONE OF THE THREE MOVES EACH STEP
2250 I=I+1:IF I>3 THEN I=1
2260 IF SX(I)<0 THEN 2300
2270 IF SD(I)>0 THEN PUT (SX(I),SY(I)),SA,XOR ELSE PUT (SX(I),SY(I)),SB,XOR
2280 IF SX(I)+SD(I)<SL(I) OR SX(I)+SD(I)>SR(I) THEN SD(I)=-SD(I)
2285 SX(I)=SX(I)+SD(I)
2290 IF SD(I)>0 THEN PUT (SX(I),SY(I)),SA,XOR ELSE PUT (SX(I),SY(I)),SB,XOR
2300 IF NS=0 THEN 2320
2310 FOR J=1 TO NS:IF ABS(SX(J)-NX)<12 THEN IF ABS(SY(J)-NY)<12 THEN 2500
2315 NEXT
2318 'DRAW THE GARDENER (PUT WITH XOR: ONCE TO WIPE, ONCE TO DRAW)
2320 NF=FA+1+((NX\12) AND 1)
2330 IF NX=X AND NY=Y AND NF=F THEN 2380
2340 ON F GOSUB 3010,3020,3030,3040:X=NX:Y=NY:F=NF:ON F GOSUB 3010,3020,3030,3040
2370 'NOT FASTER THAN THE CLOCK TICKS (18.2 STEPS A SECOND)
2380 IF TIMER=TM! THEN 2380
2390 TM!=TIMER:GOTO 2010
2400 :
2490 'A SNAIL: FROM ABOVE IT IS SQUASHED, OTHERWISE A LIFE IS LOST
2500 IF G=1 OR VY<=0 THEN 2800
2510 IF SD(J)>0 THEN PUT (SX(J),SY(J)),SA,XOR ELSE PUT (SX(J),SY(J)),SB,XOR
2520 SX(J)=-99:SC=SC+50:VY=-8:PLAY "L16O2GO3G":GOSUB 3100:GOTO 2320
2590 'A TULIP
2600 C=(NX+8)\18:R=(NY+7)\14:M(C,R)=0:PUT (C*18+1,R*14),TU,XOR
2610 SC=SC+10:GT=GT+1:PLAY "L16O4EG":GOSUB 3100:IF GT=NT THEN GOSUB 2700
2620 GOTO 2250
2690 'THE GATE OPENS: ITS PICKETS GO
2700 M(GC,GR)=4:M(GC,GR-1)=4:PUT (GC*18+1,GR*14),PB,XOR:PUT (GC*18+1,GR*14-14),PA,XOR:PLAY "L16O3CEGO4C":RETURN
2790 'A LIFE LOST
2800 PLAY "L8O2ECO1G":ON F GOSUB 3010,3020,3030,3040:LV=LV-1:GOSUB 3150
2810 WT=12:GOSUB 3200:IF LV=0 THEN 3800
2820 GOSUB 4500:GOTO 2010
2890 'THE GATE
2900 SC=SC+100:PLAY "L16O4CEGEG"
2910 GOSUB 3150:WT=18:GOSUB 3200:L=L+1:IF L>NL THEN 3700
2920 GOSUB 4000:GOSUB 4500:GOTO 2010
2930 :
3000 'THE GARDENER AT X,Y IN STANCE F
3010 PUT (X,Y),HA,XOR:RETURN
3020 PUT (X,Y),HB,XOR:RETURN
3030 PUT (X,Y),HC,XOR:RETURN
3040 PUT (X,Y),HD,XOR:RETURN
3090 'SCORE AND TULIPS; THE WHOLE TOP LINE
3100 LOCATE 1,6:PRINT SC;:LOCATE 1,59:PRINT GT;"OF";NT;:RETURN
3150 LOCATE 1,1:PRINT "SCORE";SC;TAB(22);"LIVES";LV;TAB(38);"GARDEN";L;TAB(53);"TULIPS";GT;"OF";NT;:LOCATE 1,80:RETURN
3190 'WAIT WT CLOCK TICKS
3200 FOR W=1 TO WT:TM!=TIMER
3210 IF TIMER=TM! THEN 3210
3220 NEXT:RETURN
3230 :
3700 LOCATE 11,27:PRINT " ALL GARDENS DONE.  WELL DONE! ":PLAY "L8O3CEGO4CO3GO4C":GOTO 3900
3800 LOCATE 11,31:PRINT " G A M E   O V E R "
3900 LOCATE 13,31:PRINT " PLAY AGAIN (Y/N) ? "
3910 A$=INKEY$:IF A$<>"" THEN 3910
3920 A$=INKEY$:IF A$="" THEN 3920
3930 IF A$="Y" OR A$="y" THEN RUN
3940 IF A$<>"N" AND A$<>"n" AND A$<>CHR$(27) THEN 3920
3950 SCREEN 0:CLS:KEY ON:END
3960 :
3990 'DRAW GARDEN L AND FILL THE MAP M: 1 EARTH, 2 TULIP, 3 THISTLE, 5 GATE (4 WHEN OPEN)
4000 CLS:ERASE M:DIM M(40,25):NS=0:NT=0:GT=0:I=0:FOR J=1 TO 3:SX(J)=-99:NEXT
4010 FOR C=0 TO 39:M(C,0)=1:NEXT:FOR R=0 TO 24:M(0,R)=1:M(39,R)=1:NEXT
4020 GOSUB 3150:ON L GOSUB 4910,4920,4930,4940
4030 FOR R=1 TO 23:READ R$:IF R$=E$ THEN LOCATE R+1,1:PRINT B$;:LOCATE R+1,79:PRINT B$;:GOTO 4060
4040 FOR C=0 TO 39:T=INSTR(S$,MID$(R$,C+1,1)):IF T>1 THEN ON T-1 GOSUB 4100,4110,4120,4130,4140,4150
4050 NEXT C
4060 NEXT R
4065 'HOW FAR EACH SNAIL CAN GO: FREE PLACES WITH EARTH BELOW
4070 FOR J=1 TO NS:C=SX(J)\18:R=SY(J)\14
4075 A=C:WHILE (M(A-1,R) OR 2)=2 AND M(A-1,R+1)=1:A=A-1:WEND:SL(J)=A*18
4080 A=C:WHILE (M(A+1,R) OR 2)=2 AND M(A+1,R+1)=1:A=A+1:WEND:SR(J)=A*18
4085 IF SL(J)=SR(J) THEN SD(J)=0
4087 PUT (SX(J),SY(J)),SB,XOR:NEXT
4090 GOSUB 3150:IF NT=0 THEN GOSUB 2700
4095 RETURN
4100 M(C,R)=1:LOCATE R+1,C*2+1:PRINT B$;:RETURN
4110 M(C,R)=2:NT=NT+1:PUT (C*18+1,R*14),TU,PSET:RETURN
4120 M(C,R)=3:PUT (C*18+1,R*14),TH,PSET:RETURN
4130 M(C,R)=5:M(C,R-1)=5:GC=C:GR=R:PUT (C*18+1,R*14),GB,PSET:PUT (C*18+1,R*14-14),GA,PSET:RETURN
4140 IF NS<3 THEN NS=NS+1:SX(NS)=C*18:SY(NS)=R*14:SD(NS)=-6
4145 RETURN
4150 X0=C*18:Y0=R*14:RETURN
4490 'THE GARDENER AT THE START OF THE GARDEN
4500 X=X0:Y=Y0:DX=0:VY=0:G=0:FA=0:F=1:PUT (X,Y),HA,XOR
4510 A$=INKEY$:IF A$<>"" THEN 4510
4520 RETURN
4910 RESTORE 6100:RETURN
4920 RESTORE 6200:RETURN
4930 RESTORE 6300:RETURN
4940 RESTORE 6400:RETURN
4990 :
4995 'THE PICTURES: 16 WIDE, 14 HIGH, ONE NUMBER FOR EACH ROW
5000 DATA 16,14,&H800F,&HC01F,&HF07F,&HC00E,&HC00F,&H8007,&HE01F:'HA GARDENER, RIGHT
5005 DATA &HB037,&HB037,&H8007,&H8007,&HC00C,&H6018,&H7038
5010 DATA 16,14,&H800F,&HC01F,&HF07F,&HC00E,&HC00F,&H8007,&HE01F:'HB GARDENER, RIGHT, STEP
5015 DATA &HB037,&HB037,&H8007,&H8007,&H8007,&HC006,&HE00E
5020 DATA 16,14,&HF001,&HF803,&HFE0F,&H7003,&HF003,&HE001,&HF807:'HC GARDENER, LEFT
5025 DATA &HEC0D,&HEC0D,&HE001,&HE001,&H3003,&H1806,&H1C0E
5030 DATA 16,14,&HF001,&HF803,&HFE0F,&H7003,&HF003,&HE001,&HF807:'HD GARDENER, LEFT, STEP
5035 DATA &HEC0D,&HEC0D,&HE001,&HE001,&HE001,&H6003,&H7007
5040 DATA 16,14,&H0000,&H0000,&H0000,&H1200,&H0A1F,&H8E3F,&HDE71:'SA SNAIL, RIGHT
5045 DATA &HDE6E,&HDC6A,&HDC68,&HDC77,&HBC3F,&HFEFF,&HFC7F
5050 DATA 16,14,&H0000,&H0000,&H0000,&H0048,&HF850,&HFC71,&H8E7B:'SB SNAIL, LEFT
5055 DATA &H767B,&H563B,&H163B,&HEE3B,&HFC3D,&HFF7F,&HFE3F
5060 DATA 16,14,&H0000,&H9009,&HB00D,&HF00F,&HF00F,&HF00F,&HE007:'TU TULIP
5065 DATA &HC003,&H8001,&H8C31,&H9C39,&HB81D,&HF00F,&H8001
5070 DATA 16,14,&H0000,&H0000,&H0000,&H0000,&H0000,&H4210,&H4A12:'TH THISTLE
5075 DATA &HEA92,&HEEBA,&HFFBB,&HFFFF,&HFFFF,&HFFFF,&HFFFF
5080 DATA 16,14,&H0000,&H0000,&H0420,&H0E70,&HAE75,&HAE75,&HFE7F:'GA GATE, TOP
5085 DATA &HAE75,&HAE75,&HAE75,&HAE75,&HAE75,&HAE75,&HAE75
5090 DATA 16,14,&HAE75,&HAE75,&HAE75,&HAE75,&HAE75,&HAE75,&HAE75:'GB GATE, BOTTOM
5095 DATA &HAE75,&HAE75,&HFE7F,&HAE75,&HAE75,&HAE75,&HAE75
5100 DATA 16,14,&H0000,&H0000,&H0000,&H0000,&HA005,&HA005,&HF00F:'PA THE PICKETS OF THE GATE, TOP
5105 DATA &HA005,&HA005,&HA005,&HA005,&HA005,&HA005,&HA005
5110 DATA 16,14,&HA005,&HA005,&HA005,&HA005,&HA005,&HA005,&HA005:'PB THE PICKETS OF THE GATE, BOTTOM
5115 DATA &HA005,&HA005,&HF00F,&HA005,&HA005,&HA005,&HA005
5990 :
6095 'GARDEN 1
6100 DATA "#                                      #"
6101 DATA "#                                      #"
6102 DATA "#                                      #"
6103 DATA "#                                      #"
6104 DATA "#                                      #"
6105 DATA "#                                      #"
6106 DATA "#                                      #"
6107 DATA "#                                      #"
6108 DATA "#                                      #"
6109 DATA "#                                      #"
6110 DATA "#                                      #"
6111 DATA "#                                      #"
6112 DATA "#                                      #"
6113 DATA "#                                      #"
6114 DATA "#                                      #"
6115 DATA "#              T  T                    #"
6116 DATA "#             ######                   #"
6117 DATA "#         T                  T T       #"
6118 DATA "#        ####              #####       #"
6119 DATA "#    T                                 #"
6120 DATA "#   ###               ###              #"
6121 DATA "# P         T     S        ^    T   D  #"
6122 DATA "##############  ########################"
6195 'GARDEN 2
6200 DATA "#                                      #"
6201 DATA "#                                      #"
6202 DATA "#                                      #"
6203 DATA "#                                      #"
6204 DATA "#                                      #"
6205 DATA "#                                      #"
6206 DATA "#                                      #"
6207 DATA "#                                      #"
6208 DATA "#                                      #"
6209 DATA "#                                      #"
6210 DATA "#                                      #"
6211 DATA "#                                      #"
6212 DATA "#                                      #"
6213 DATA "#                            S  T      #"
6214 DATA "#                          ########    #"
6215 DATA "#                     T                #"
6216 DATA "#                    ####              #"
6217 DATA "#              T                   T   #"
6218 DATA "#             ####              ####   #"
6219 DATA "#        T                             #"
6220 DATA "#       ###                            #"
6221 DATA "# P          T    T  ^  S    T      D  #"
6222 DATA "#######   #####  ########   ############"
6295 'GARDEN 3
6300 DATA "#                                      #"
6301 DATA "#                                      #"
6302 DATA "#                                      #"
6303 DATA "#                                      #"
6304 DATA "#                                      #"
6305 DATA "#                                      #"
6306 DATA "#                                      #"
6307 DATA "#                                      #"
6308 DATA "#                                      #"
6309 DATA "#                                 T  D #"
6310 DATA "#                                #######"
6311 DATA "#                             T        #"
6312 DATA "#                            ###       #"
6313 DATA "#                      T  S            #"
6314 DATA "#                     ######           #"
6315 DATA "#                T                     #"
6316 DATA "#               ####                   #"
6317 DATA "#           T                          #"
6318 DATA "#         ####                         #"
6319 DATA "#     T                                #"
6320 DATA "#    ####                              #"
6321 DATA "# P         ^^    S      ^^     T  T   #"
6322 DATA "############################  ##########"
6395 'GARDEN 4
6400 DATA "#                                      #"
6401 DATA "#                                      #"
6402 DATA "#                                      #"
6403 DATA "#                                      #"
6404 DATA "#                                      #"
6405 DATA "#                                      #"
6406 DATA "#                                      #"
6407 DATA "#                                      #"
6408 DATA "#                                      #"
6409 DATA "#                                      #"
6410 DATA "#                                      #"
6411 DATA "#                                      #"
6412 DATA "#                                      #"
6413 DATA "#                                      #"
6414 DATA "#                                      #"
6415 DATA "#                 T  S  T              #"
6416 DATA "#               ##########             #"
6417 DATA "#          T                  T        #"
6418 DATA "#         ####              ####       #"
6419 DATA "#    T              T                  #"
6420 DATA "#   ###           #####                #"
6421 DATA "# P      T  S             ^  S    ^ D  #"
6422 DATA "######  ######  ######  #######  #######"
