;wifi-mega65.prg ==2001==
    1 rem *** meatloaf wifi config ***
    2 rem *** mega65 native version ***
    3 rem ported from cityxen/meatloaf-prgs/wifi
    4 rem original c64 version by -deadline-
   10 print chr$(142):print"{clr}"
   20 print"{grn}meatloaf wifi {red}-{gry1}dea{gry2}dl{gry3}ine{red}-{wht}"
   21 print" mega65 native port":print
   30 print"{cyn}w{wht} - wifi settings"
   31 print"{cyn}r{wht} - reset meatloaf"
   32 print"{cyn}q{wht} - quit":print
   40 get a$
   41 if a$="w" then 90
   42 if a$="r" then gosub 520:goto 40
   43 if a$="q" then print"{clr}":end
   44 goto 40
   90 open 1,30,15,"wifi":input#1,nf:close 1:if nf then print"{red}needs meatloaf fw 20261223 or newer{wht}":goto 40
  100 print"{clr}{grn}meatloaf wifi ssid cfg {red}-{gry1}dea{gry2}dl{gry3}ine{red}-":print chr$(14)
  101 print" {yel}github.com/cityxen/meatloaf-prgs/wifi":print
  110 gosub 500:print"{grn}current wifi ssid {wht}: {yel}{rvon} "+a$
  111 gosub 510:print"{grn}current wifi ip   {wht}: {yel}{rvon}"+a$
  120 print:print"{grn}meatloaf fw {wht}: {yel}{rvon}";
  121 open 1,30,15,"ui":input#1,en,em$,et,es:close 1
  122 print mid$(em$,14):print:print
  130 print"{grn}scanning wifi aps{wht}...":print
  131 gosub 600:if s>0 then for x=1 to s:gosub 700:print"{yel}{rvon}"+s$+"{rvof}":next
  140 print:input"{grn}enter new wifi ssid {wht}";s$
  141 input"{grn}enter new wifi password {wht}";p$
  150 gosub 505:print
  160 gosub 500:print"{grn}set wifi ssid to {wht}: {yel}{rvon} "+a$
  161 gosub 510:print"{grn}        wifi ip {wht}: {yel}{rvon} "+a$
  499 end
  500 open 1,30,15,"wifi":input#1,en,w$,a$,ip$,rs$:close 1:return
  505 open 1,30,15,"wifi:connect,"+s$+","+p$:input#1,en,a$:close 1:if en then print"{red}"a$
  506 return
  510 gosub 500:a$=ip$:return
  520 open 1,30,15,"reset":close 1:return
  600 open 1,30,15,"wifi:scan":input#1,en,s$:close 1:s=val(s$):if en then print"{red}"s$
  601 return
  700 z$="wifi:scan,"+str$(x)
  710 open 1,30,15,z$:input#1,en,r$,s$:close 1:return
