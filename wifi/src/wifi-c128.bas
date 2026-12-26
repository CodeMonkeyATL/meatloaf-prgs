;wifi-c128.prg ==1c01==
   10 print chr$(142):print"{clr}"
   11 print "W-Wifi Settings":print"R-Reset ML":print"Q-Quit":print
   12 get a$
   13 ifa$="w"thengoto20
   14 ifa$="r"thengosub520:goto 12
   15 ifa$="q"thenprint"{clr}":end
   16 goto 12
   20 open1,30,15,"wifi":input#1,nf:close1:ifnfthenprint"needs meatloaf fw 20261223 or newer":goto12
   21 print "{clr}Meatloaf WIFI SSID CFG by -Deadline-":printchr$(14)
   22 print " >github.com/cityxen/meatloaf-prgs/wifi":print
   23 gosub500:print "Current WIFI SSID : "+a$
   24 gosub510:print "Current WIFI IP   : "+a$
   25 print:print "Meatloaf FW : ";
   30 open 1,30,15,"ui":input#1,en,em$,et,es:close1
   35 print mid$(em$,14):print:print
   40 print"Scanning WIFI APs...":print
   50 gosub 600:ifs>0thenforx=1tos:gosub 700:prints$:next
   70 print:input "Enter NEW WIFI SSID ";s$
   80 input "Enter NEW WIFI Password ";p$
  100 gosub 505:print 
  140 gosub 500:print "SET WIFI SSID TO : "+a$
  150 gosub 510:print "         WIFI IP : "+a$
  499 end
  500 open1,30,15,"wifi":input#1,en,w$,a$,ip$,rs$:close1:return
  505 open1,30,15,"wifi:connect,"+s$+","+p$:input#1,en,a$:close1:ifenthenprinta$
  506 return
  510 gosub500:a$=ip$:return
  520 open1,30,15,"reset":close1:return
  600 open1,30,15,"wifi:scan":input#1,en,s$:close1:s=val(s$):ifenthenprints$
  601 return
  700 z$="wifi:scan,"+str$(x)
  710 open1,30,15,z$:input#1,en,r$,s$:close1: return

