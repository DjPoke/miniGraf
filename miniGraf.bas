   10 REM *********************************
   20 REM *         miniGraf              *
   30 REM * tool for interactive fictions *
   40 REM * by Bruno Vignoli              *
   50 REM * (c) 2023-2026 MIT License     *
   60 REM *********************************
   70 :
   80 MODE 8:VDU 26:COLOUR 140:CLS:VDU 23,1,0:VDU 23,0,&C0,0
   90 minx%=80:maxx%=239:miny%=10:maxy%=129:centx%=160:centy%=65:maxcmd%=2000:paper%=0:pen%=15:xc%=centx%:yc%=centy%:stp%=8:tool$="p":cpt%=0
  100 DIM cmd maxcmd%:DIM x maxcmd%:DIM y maxcmd%:DIM c maxcmd%
  110 oldxc%=xc%:oldyc%=yc%
  120 COLOUR 14:PRINT TAB(15,4);"miniGraf"
  130 PRINT TAB(15,5);STRING$(8,"=")
  140 PRINT TAB(1,8);"a vectorial graphic tool by B.Vignoli"
  150 COLOUR 11:PRINT TAB(0,10);STRING$(40,"=")
  160 COLOUR 9:PRINT TAB(7,20);"Press [RETURN] to start !"
  170 IF GET$<>CHR$(13) THEN GOTO 170
  180 :
  190 REM ********** menu
  200 GOSUB 650:GOSUB 480
  210 *FX 19
  220 IF INKEY(-58) THEN GOSUB 1840:yc%=yc%-stp%:IF yc%<miny% THEN yc%=miny%
  230 IF INKEY(-42) THEN GOSUB 1840:yc%=yc%+stp%:IF yc%>maxy% THEN yc%=maxy%
  240 IF INKEY(-26) THEN GOSUB 1840:xc%=xc%-stp%:IF xc%<minx% THEN xc%=minx%
  250 IF INKEY(-122) THEN GOSUB 1840:xc%=xc%+stp%:IF xc%>maxx% THEN xc%=maxx%
  260 IF INKEY(-56) THEN tool$="p":GOSUB 1440:GOSUB 800:key%=-56:GOSUB 720
  270 IF INKEY(-87) AND NOT INKEY(-5) THEN tool$="l":GOSUB 1440:GOSUB 800:key%=-87:GOSUB 720
  280 IF INKEY(-85) THEN GOSUB 510:GOSUB 1780:key%=-85:GOSUB 720
  290 IF INKEY(-94) AND NOT INKEY(-5) AND NOT INKEY(-6) THEN GOSUB 1780:pen%=(pen%+1) MOD 64:GOSUB 480:GOSUB 1780
  300 IF INKEY(-24) AND NOT INKEY(-5) AND NOT INKEY(-6) THEN GOSUB 1780:pen%=(pen%-1):GOSUB 740:GOSUB 480:GOSUB 1780
  310 IF INKEY(-94) AND NOT INKEY(-5) AND INKEY(-6) THEN GOSUB 1780:paper%=(paper%+1) MOD 64:GOSUB 900:GOSUB 800:GOSUB 1650:GOSUB 1780
  320 IF INKEY(-24) AND NOT INKEY(-5) AND INKEY(-6) THEN GOSUB 1780:paper%=(paper%-1):GOSUB 770:GOSUB 900:GOSUB 800:GOSUB 1650:GOSUB 1780
  330 IF INKEY(-94) AND INKEY(-5) AND NOT INKEY(-6) THEN GOSUB 1780:stp%=stp%*2:GOSUB 850:GOSUB 1780
  340 IF INKEY(-24) AND INKEY(-5) AND NOT INKEY(-6) THEN GOSUB 1780:stp%=stp%/2:GOSUB 850:GOSUB 1780
  350 IF INKEY(-82) AND INKEY(-5) THEN GOSUB 930:key%=-82:GOSUB 720
  360 IF INKEY(-87) AND INKEY(-5) THEN GOSUB 1040:key%=-87:GOSUB 720
  370 IF INKEY(-35) AND INKEY(-5) THEN GOSUB 1170:key%=-35:GOSUB 720
  380 IF INKEY(-102) THEN tool$="m":GOSUB 1440:GOSUB 800:key%=-102:GOSUB 720
  390 IF INKEY(-68) THEN tool$="f":GOSUB 1440:GOSUB 800:key%=-68:GOSUB 720
  400 IF INKEY(-54) THEN GOSUB 1600:GOSUB 620:PRINT TAB(0,17);"Undone":GOSUB 1780
  410 IF INKEY(-90) THEN cpt%=0:GOSUB 900:GOSUB 1650:key%=-90:GOSUB 720:oldxc%=centx%:oldyc%=centy%:PLOT 4,oldxc%,oldyc%
  420 IF INKEY(-30) THEN VDU 23,1,1:VDU 23,0,&C0,1:MODE 1:CLS:PRINT"Done!":GOSUB 1780:END
  430 IF INKEY(-36) THEN tool$="t":GOSUB 1440:GOSUB 800:key%=-36:GOSUB 720
  440 IF INKEY(-52) THEN tool$="r":GOSUB 1440:GOSUB 800:key%=-52:GOSUB 720
  450 IF INKEY(-51) THEN tool$="d":GOSUB 1440:GOSUB 800:key%=-51:GOSUB 720
  460 GOSUB 1810
  470 GOTO 210
  480 REM ********** change pen
  490 GCOL 0,pen%:COLOUR 15:GOSUB 620:GOSUB 800
  500 RETURN
  510 REM ********** help
  520 GOSUB 620:COLOUR 11:PRINT TAB(0,17);"HELP:"
  530 rt%=18:RESTORE 2080
  540 READ a$
  550 IF a$="STP" THEN GOTO 600
  560 IF a$="RET" THEN rt%=rt%+1:PRINT TAB(0,rt%);:GOTO 540
  570 IF a$="C11" THEN COLOUR 11:GOTO 540
  580 IF a$="C14" THEN COLOUR 14:GOTO 540
  590 PRINT a$;:GOTO 540
  600 COLOUR 15
  610 RETURN
  620 REM ********** clear text area
  630 FOR i%=17 TO 28:PRINT TAB(0,i%);STRING$(40," ");:NEXT i%
  640 RETURN
  650 REM ********** clear all
  660 COLOUR 128:CLS:?(cmd+0)=ASC("c"):?(c+0)=paper%:?(x+0)=centx%:?(y+0)=centy%
  670 GCOL 0,15:PLOT 4,minx%-1,miny%-1:PLOT 5,maxx%+1,miny%-1
  680 PLOT 5,maxx%+1,maxy%+1:PLOT 5,minx%-1,maxy%+1:PLOT 5,minx%-1,miny%-1
  690 GCOL 0,paper%:PLOT 4,minx%,miny%:PLOT 101,maxx%,maxy%
  700 RETURN
  710 REM ********** wait key released
  720 REPEAT:UNTIL NOT INKEY(key%)
  730 RETURN
  740 REM ********** limit pen
  750 IF pen%<0 THEN pen%=pen%+64
  760 RETURN
  770 REM ********** limit paper
  780 IF paper%<0 THEN paper%=paper%+64
  790 RETURN
  800 REM ********** show infos
  810 GOSUB 620:GOSUB 1990
  820 PRINT TAB(0,19);STR$(cpt%);" dots - Pen:";STR$(pen%)+" - Paper:";STR$(paper%);" - Steps:"+STR$(stp%):PRINT TAB(0,21);"[h] for Help"
  830 GCOL 0,pen%:PLOT 4,20,45:PLOT 101,60,85
  840 RETURN
  850 REM ********** limit steps
  860 IF stp%>32 THEN stp%=32
  870 IF stp%<1 THEN stp%=1
  880 GOSUB 800
  890 RETURN
  900 REM clear drawing area
  910 GCOL 0,paper%:PLOT 4,minx%,miny%:PLOT 101,maxx%,maxy%:?(cmd+0)=ASC("c"):?(c+0)=paper%:?(x+0)=centx%:?(y+0)=centy%
  920 RETURN
  930 REM ********** save data
  940 GOSUB 620:PRINT TAB(0,17);:INPUT"Save filename (no ext):",f$
  950 IF f$="" THEN GOSUB 620:RETURN
  960 f$=f$+".mng"
  970 file=OPENOUT f$
  980 PRINT#file,cpt%:FOR i%=0 TO cpt%
  990   PRINT#file,?(cmd+i%),?(c+i%),?(x+i%),?(y+i%)
 1000 NEXT i%
 1010 CLOSE#file
 1020 GOSUB 620:PRINT TAB(0,17);"File saved !"
 1030 RETURN 
 1040 REM ********** load data
 1050 GOSUB 620:PRINT TAB(0,17);:INPUT"Load filename (no ext):",f$
 1060 IF f$="" THEN GOSUB 620:RETURN
 1070 f$=f$+".mng"
 1080 file=OPENIN f$
 1090 IF file=0 THEN PRINT "File missing !": CLOSE#file:RETURN
 1100 INPUT#file,cpt%
 1110 FOR i%=0 TO cpt%
 1120   INPUT#file,?(cmd+i%),?(c+i%),?(x+i%),?(y+i%)
 1130 NEXT i%:paper%=?(c+0):GOSUB 1650
 1140 CLOSE#file
 1150 GOSUB 620:PRINT TAB(0,17);"File loaded !"
 1160 RETURN
 1170 REM ********** export BASIC
 1180 GOSUB 620:PRINT TAB(0,17);:INPUT"Export BASIC filename (no ext):",f$
 1190 IF f$="" THEN GOSUB 620:RETURN
 1200 f$=f$+".bas"
 1210 INPUT"Start line number:",ln%:INPUT"Line's step:",st%
 1220 INPUT"Origin x:",xo%:INPUT"Origin y:",yo%
 1230 file=OPENOUT f$
 1240 FOR i%=0 TO cpt%
 1250   a$=STR$(ln%):ln%=ln%+st%:GOSUB 1400:a$=a$+" "
 1260   IF ?(cmd+i%)=ASC("c") THEN a$=a$+"GCOL 0,"+STR$(?(c+i%))+":PLOT 4,"+STR$(xo%)+","+STR$(yo%)+":PLOT 101,"+STR$(xo%+maxx%-minx%)+","+STR$(yo%+maxy%-miny%)
 1270   IF ?(cmd+i%)=ASC("m") THEN a$=a$+"GCOL 0,"+STR$(?(c+i%))+":":a$=a$+"PLOT 4,"+STR$(?(x+i%)-minx%+xo%)+","+STR$(?(y+i%)-miny%+yo%)
 1280   IF ?(cmd+i%)=ASC("p") THEN a$=a$+"GCOL 0,"+STR$(?(c+i%))+":":a$=a$+"PLOT 69,"+STR$(?(x+i%)-minx%+xo%)+","+STR$(?(y+i%)-miny%+yo%)
 1290   IF ?(cmd+i%)=ASC("l") THEN a$=a$+"GCOL 0,"+STR$(?(c+i%))+":":a$=a$+"PLOT 4,"+STR$(?(x+i%-1)-minx%+xo%)+","+STR$(?(y+i%-1)-miny%+yo%):a$=a$+":PLOT 5,"+STR$(?(x+i%)-minx%+xo%)+","+STR$(?(y+i%)-miny%+yo%)
 1300   IF ?(cmd+i%)=ASC("f") THEN a$=a$+"GCOL 0,"+STR$(?(c+i%))+":":a$=a$+"PLOT 133,"+STR$(?(x+i%)-minx%+xo%)+","+STR$(?(y+i%)-miny%+yo%)
 1310   IF ?(cmd+i%)=ASC("t") THEN a$=a$+"GCOL 0,"+STR$(?(c+i%))+":":a$=a$+"PLOT 4,"+STR$(?(x+i%-2)-minx%+xo%)+","+STR$(?(y+i%-2)-miny%+yo%)
 1320   IF ?(cmd+i%)=ASC("t") THEN a$=a$+":PLOT 4,"+STR$(?(x+i%-1)-minx%+xo%)+","+STR$(?(y+i%-1)-miny%+yo%):a$=a$+":PLOT 85,"+STR$(?(x+i%)-minx%+xo%)+","+STR$(?(y+i%)-miny%+yo%)
 1330   IF ?(cmd+i%)=ASC("r") THEN a$=a$+"GCOL 0,"+STR$(?(c+i%))+":":a$=a$+"PLOT 4,"+STR$(?(x+i%-1)-minx%+xo%)+","+STR$(?(y+i%-1)-miny%+yo%):a$=a$+":PLOT 101,"+STR$(?(x+i%)-minx%+xo%)+","+STR$(?(y+i%)-miny%+yo%)
 1340   IF ?(cmd+i%)=ASC("d") THEN a$=a$+"GCOL 0,"+STR$(?(c+i%))+":":a$=a$+"PLOT 4,"+STR$(?(x+i%-1)-minx%+xo%)+","+STR$(?(y+i%-1)-miny%+yo%):a$=a$+":PLOT 157,"+STR$(?(x+i%)-minx%+xo%)+","+STR$(?(y+i%)-miny%+yo%)
 1350   FOR j%=1 TO LEN(a$):BPUT#file,ASC(MID$(a$,j%,1)):NEXT j%:BPUT#file,13:BPUT#file,10
 1360 NEXT i%
 1370 CLOSE#file
 1380 GOSUB 620:PRINT TAB(0,17);"File exported !"
 1390 RETURN
 1400 REPEAT
 1410   IF LEN(a$)<5 THEN a$ =" "+a$
 1420 UNTIL LEN(a$)=5
 1430 RETURN
 1440 REM ********** drawing
 1450 IF cpt%=maxcmd% THEN VDU 7:RETURN
 1460 cpt%=cpt%+1:VDU 24,minx%;maxy%;maxx%;miny%;
 1470 IF tool$="m" THEN GCOL 0,pen%:PLOT 4,xc%,yc%
 1480 IF tool$="p" THEN GCOL 0,pen%:PLOT 69,xc%,yc%
 1490 IF tool$="l" THEN GCOL 0,pen%:PLOT 4,oldxc%,oldyc%:PLOT 5,xc%,yc%
 1500 IF tool$="f" THEN GCOL 0,pen%:PLOT 133,xc%,yc%
 1510 IF tool$="t" AND cpt%>2 THEN GCOL 0,pen%:PLOT 4,?(x+cpt%-2),?(y+cpt%-2):PLOT 4,?(x+cpt%-1),?(y+cpt%-1):PLOT 85,xc%,yc%
 1520 IF tool$="r" AND cpt%>1 THEN GCOL 0,pen%:PLOT 4,oldxc%,oldyc%:PLOT 101,xc%,yc%
 1530 IF tool$="d" AND cpt%>1 THEN GCOL 0,pen%:PLOT 4,oldxc%,oldyc%:PLOT 157,xc%,yc%
 1540 IF tool$="t" AND cpt%<=2 THEN cpt%=cpt%-1:VDU 7:RETURN
 1550 IF tool$="r" AND cpt%<=1 THEN cpt%=cpt%-1:VDU 7:RETURN
 1560 IF tool$="d" AND cpt%<=1 THEN cpt%=cpt%-1:VDU 7:RETURN
 1570 oldxc%=xc%:oldyc%=yc%
 1580 ?(cmd+cpt%)=ASC(tool$):?(x+cpt%)=xc%:?(y+cpt%)=yc%:?(c+cpt%)=pen%
 1590 VDU 26:RETURN
 1600 REM ********** undo
 1610 IF cpt%>0 THEN cpt%=cpt%-1
 1620 IF cpt%=0 THEN GOSUB 650:oldxc%=centx%:oldyc%=centy%
 1630 IF cpt%>0 THEN oldxc%=?(x+cpt%):oldyc%=?(y+cpt%)
 1640 GOSUB 1650:RETURN
 1650 REM ********** redraw image
 1660 VDU 24,minx%;maxy%;maxx%;miny%;
 1670 FOR i%=0 TO cpt%
 1680   IF ?(cmd+i%)=ASC("c") THEN GCOL 0,?(c+i%):PLOT 4,minx%,miny%:PLOT 101,maxx%,maxy%
 1690   IF ?(cmd+i%)=ASC("m") THEN GCOL 0,?(c+i%):PLOT 4,?(x+i%),?(y+i%)
 1700   IF ?(cmd+i%)=ASC("p") THEN GCOL 0,?(c+i%):PLOT 69,?(x+i%),?(y+i%)
 1710   IF ?(cmd+i%)=ASC("l") THEN GOSUB 1870
 1720   IF ?(cmd+i%)=ASC("t") THEN GOSUB 1900
 1730   IF ?(cmd+i%)=ASC("r") THEN GOSUB 1930
 1740   IF ?(cmd+i%)=ASC("d") THEN GOSUB 1960
 1750   IF ?(cmd+i%)=ASC("f") THEN GCOL 0,?(c+i%):PLOT 133,?(x+i%),?(y+i%)
 1760 NEXT i%:GOSUB 480:VDU 26
 1770 RETURN
 1780 REM ********** wait a short time
 1790 FOR t%=1 TO 1000:NEXT t%
 1800 RETURN
 1810 REM ********** show pixel pen
 1820 memc%=POINT(xc%,yc%):FOR i%=1 TO 63:GCOL 0,i%:PLOT 69,xc%,yc%:NEXT i%:GCOL 0,memc%:PLOT 69,xc%,yc%
 1830 RETURN
 1840 REM ********** wait a long time showing pixel pen
 1850 FOR j%=1 TO 3:GOSUB 1810:NEXT j%
 1860 RETURN
 1870 REM ********** draw a line
 1880 GCOL 0,?(c+i%):PLOT 4,?(x+i%-1),?(y+i%-1):PLOT 5,?(x+i%),?(y+i%)
 1890 RETURN
 1900 REM ********** draw a triangle
 1910 GCOL 0,?(c+i%):PLOT 4,?(x+i%-2),?(y+i%-2):PLOT 4,?(x+i%-1),?(y+i%-1):PLOT 85,?(x+i%),?(y+i%)
 1920 RETURN
 1930 REM ********** draw a rectangle
 1940 GCOL 0,?(c+i%):PLOT 4,?(x+i%-1),?(y+i%-1):PLOT 101,?(x+i%),?(y+i%)
 1950 RETURN
 1960 REM ********** draw a disc
 1970 GCOL 0,?(c+i%):PLOT 4,?(x+i%-1),?(y+i%-1):PLOT 157,?(x+i%),?(y+i%)
 1980 RETURN
 1990 REM ********** show tool info
 2000 IF tool$="m" THEN PRINT TAB(0,17);"Move Tool"
 2010 IF tool$="p" THEN PRINT TAB(0,17);"Plot Tool"
 2020 IF tool$="l" THEN PRINT TAB(0,17);"Line Tool"
 2030 IF tool$="t" THEN PRINT TAB(0,17);"Triangle Tool"
 2040 IF tool$="r" THEN PRINT TAB(0,17);"Rectangle Tool"
 2050 IF tool$="f" THEN PRINT TAB(0,17);"Fill Tool"
 2060 IF tool$="d" THEN PRINT TAB(0,17);"Disc Tool"
 2070 RETURN
 2080 REM ********** data's
 2090 DATA "RET","C11","[Arrows]","C14"," to position the cursor"
 2100 DATA "RET","C11","[m]","C14","ove ","C11","[p]","C14","lot ","C11","[l]","C14","ine"
 2110 DATA "RET","C11","[d]","C14","isc ","C11","[t]","C14","riangle ","C11","[r]","C14","ectangle"
 2120 DATA "RET","C11","[+/-]","C14"," to set pen ","C11","[Alt +/-]","C14"," to set paper"
 2130 DATA "RET","C11","[CTRL+S]","C14","ave image ","C11","[CTRL+L]","C14","oad an image "
 2140 DATA "RET","C11","[CTRL+E]","C14","xport ","C11","[u]","C14","ndo"
 2150 DATA "RET","C11","[CTRL +/-]","C14"," set cursor speed"
 2160 DATA "RET","C11","[DEL]","C14"," clear image","C11","[F12]","C14"," quit",
 2170 DATA "STP"
