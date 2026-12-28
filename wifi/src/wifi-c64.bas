;wifi-c64.prg ==0801==
   10 print chr$(142):sys49152
   12 get a$
   13 ifa$="w"thengoto20
   14 ifa$="r"thengosub520:goto 12
   15 ifa$="q"thenprint"{clr}":end
   16 goto 12
   20 open1,30,15,"wifi":input#1,nf:close1:ifnfthenprint"{red}needs meatloaf fw 20261223 or newer":goto12
   21 print "{clr}{grn}Meatloaf WIFI SSID CFG by {red}-{gry1}Dea{gry2}dl{gry3}ine{red}-":printchr$(14)
   22 print " >{yel}github.com/cityxen/meatloaf-prgs/wifi":print
   23 gosub500:print "{grn}Current WIFI SSID {wht}: {yel}{rvon} "+a$
   24 gosub510:print "{grn}Current WIFI IP   {wht}: {yel}{rvon}"+a$
   25 print:print "{grn}Meatloaf FW {wht}: {yel}{rvon}";
   30 open 1,30,15,"ui":input#1,en,em$,et,es:close1
   35 print mid$(em$,14):print:print
   40 print"{grn}Scanning WIFI APs{wht}...":print
   50 gosub 600:ifs>0thenforx=1tos:gosub 700:print"{yel}{rvon}"+s$+"{rvof}":next
   70 print:input "{grn}Enter NEW WIFI SSID {wht}";s$
   80 input "{grn}Enter NEW WIFI Password {wht}";p$
  100 gosub 505:print 
  140 gosub 500:print "{grn}SET WIFI SSID TO {wht}: {yel}{rvon} "+a$
  150 gosub 510:print "{grn}         WIFI IP {wht}: {yel}{rvon} "+a$
  499 end
  500 open1,30,15,"wifi":input#1,en,w$,a$,ip$,rs$:close1:return
  505 open1,30,15,"wifi:connect,"+s$+","+p$:input#1,en,a$:close1:ifenthenprint"{red}"a$
  506 return
  510 gosub500:a$=ip$:return
  520 open1,30,15,"reset":close1:return
  600 open1,30,15,"wifi:scan":input#1,en,s$:close1:s=val(s$):ifenthenprint"{red}"s$
  601 return
  700 z$="wifi:scan,"+str$(x)
  710 open1,30,15,z$:input#1,en,r$,s$:close1: return
  
  
