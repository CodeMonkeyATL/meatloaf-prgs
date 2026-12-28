;wifi-x16.prg ==0801==
    1 rem *** meatloaf wifi config ***
    2 rem *** commander x16 version ***
    3 rem ported from cityxen/meatloaf-prgs/wifi
    4 rem original c64 version by -deadline-
10 rem meatloaf wifi, commander x16 version: wifi-vic20's features
20 dv=30:rh=1:ts$="connected":print chr$(14);
30 nf=0:if rh then open1,dv,15,"wifi":input#1,nf:close1

100 rem menu
110 print"{clr}{grn}Meatloaf WiFi by {red}-{gry1}Dea{gry2}dl{gry3}ine{red}-":print"{wht} Commander X16 port":print
120 print"{red}W{wht} - Join a network":print"{cyn}I{wht} - Status, firmware version"
130 print"{cyn}S{wht} - Scan for networks":print"{red}L{wht} - Saved networks"
140 print"{red}E{wht} - WiFi on/off":print"{red}R{wht} - Reset Meatloaf"
150 print"{cyn}Q{wht} - Quit":print"{cyn}?{wht} - Help"
160 if nf=0 then 170
165 print:print"{red}WiFi needs Meatloaf firmware":print"20261223 or newer{wht}"
170 gosub 980
180 get a$:if a$="" then 180
190 k=0:for x=1 to 8:if a$=mid$("irq?wsle",x,1) then k=x
200 next:if k=0 or (k>4 and nf<>0) then 180
210 print"{clr}";:on k gosub 2000,3000,220,4000,5000,6000,7000,8000:goto100
220 print"{clr}";:end

980 get a$:if a$<>"" then 980
985 return
990 print:print"{wht}Press any key":gosub 980
994 get a$:if a$="" then 994
996 return

2000 rem i: firmware version, then the wifi status
2010 print"{grn}Firmware version:":gosub 9300:print"{yel} "mid$(em$,14)
2020 if nf then 2040
2030 gosub 2100:goto 990
2040 print:print"{red}WiFi needs Meatloaf firmware":print"20261223 or newer":goto990
2100 gosub 9000:print:print"{grn}Current SSID:":if sc$="" then sc$="Not set"
2110 print"{yel} "sc$:if em$<>"connected" then print"{wht}WiFi "em$:goto 2140
2120 print"{grn}IP      {yel}"ip$:gosub 2140
2130 print"{grn}Signal  {yel}"rs"dBm":return
2140 gosub 9350:if en=0 then print"{grn}MAC     {yel}"s$
2150 return

3000 rem r: reset the meatloaf
3010 if rh then open1,dv,15,"reset":close1
3020 print"{grn}Meatloaf reset:":print"{wht}Restarting...":goto 990

4000 rem ?: help
4010 print"{grn}Meatloaf WiFi by {red}-{gry1}Dea{gry2}dl{gry3}ine{red}-"
4020 print"{wht} v2 by CodeMonkeyATL"
4030 print"{yel} github.com/cityxen/meatloaf-prgs":print
4040 print"{red}W{wht}: Join a network (SSID, password)"
4050 print"{cyn}I{wht}: Status, firmware version"
4060 print"{cyn}S{wht}: Scan for networks"
4070 print"{red}L{wht}: List saved networks, forget one"
4080 print"{red}E{wht}: WiFi on/off"
4090 print"{red}R{wht}: Reset Meatloaf"
4100 print"{cyn}Q{wht}: Quit"
4110 print"{cyn}?{wht}: This help":goto 990

5000 rem w: join a network, with a retry
5010 gosub 2100:if em$="disabled" then 990
5020 gosub 6100
5030 sn$="":print:print"{wht}New SSID, Return=back":input sn$:if sn$="" then return
5040 pn$="":print"Password, Return=saved/open":input pn$
5050 print:print"Connecting...":gosub 9100
5060 if en=0 then 5080
5065 print"{red}"em$:print"{wht}Try again? (Y/N)":gosub 9900
5070 if s$="y" then print"{clr}";:goto 5010
5075 return
5080 print"{grn}Joined: {yel}"sc$:print"{grn}IP:     {yel}"ip$:goto 990

6000 rem s: scan, each network with a signal bar
6010 gosub 6100:goto 990
6100 print:print"{grn}Scanning WiFi APs...":gosub 9200:if en then print"{red}"em$:return
6110 if s=0 then print"{wht}No networks found":return
6120 for x=1 to s:gosub 9250:p=val(em$):i=-(p>-80)-(p>-70)-(p>-60)
6130 print"{grn}"left$("{$a2}{$a2}{$a2}{$a2}",i+1)spc(4-i)"{yel}"s$:next:return

7000 rem l: saved networks, forget one
7010 print"{grn}Saved WiFi networks:":x=0:gosub 9400:s=val(s$)
7020 if s=0 then print"{wht}None":goto 990
7030 for x=1 to s:gosub 9400:print"{yel}"x;s$:next
7040 sn$="":print:print"{wht}Forget #, Return=back":input sn$:if sn$="" then return
7050 gosub 9450:print"{wht}"em$" "sc$:goto 990

8000 rem e: wifi on or off
8010 gosub 9000:z$="wifi:enable":if em$<>"disabled" then z$="wifi:disable"
8020 if rh then open1,dv,15,z$:input#1,en,s$:close1
8030 if rh then 8040
8035 ts$="connected":s$="enabled":if em$<>"disabled" then ts$="disabled":s$=ts$
8040 print"{grn}WiFi "s$:goto 990

9000 rem meatloaf commands; rh=0 is test mode, made-up answers for emulators
9010 if rh then open1,dv,15,"wifi":input#1,en,em$,sc$,ip$,rs:close1:return
9020 em$=ts$:sc$="testssid":ip$="12.12.12.12":rs=-50:return
9100 z$="wifi:connect,"+sn$+","+pn$
9105 if rh then open1,dv,15,z$:input#1,en,em$,sc$,ip$:close1:return
9110 en=-(sn$<>"testssid"):em$="test fail":sc$=sn$:ip$="12.12.12.12":return
9200 if rh then open1,dv,15,"wifi:scan":input#1,en,em$:close1:s=val(em$):return
9210 en=0:s=5:return
9250 if rh then open1,dv,15,"wifi:scan,"+str$(x):input#1,en,em$,s$:close1:return
9260 em$=str$(-20-15*x):s$="Home-AP<"+str$(x)+">":return
9300 if rh then open1,dv,15,"ui":input#1,en,em$,et,es:close1:return
9310 em$="MEATLOAF CBM v1.2.3":return
9350 if rh then open1,dv,15,"wifi:mac":s$="":goto 9370
9360 en=0:s$="00:80:10:aa:bb:cc":return
9370 get#1,z$:if z$<>chr$(13) then s$=s$+z$:if st=0 then 9370
9380 close1:en=val(s$):s$=mid$(s$,3):return
9400 z$="wifi:list":if x then z$=z$+","+str$(x)
9410 if rh then open1,dv,15,z$:input#1,en,s$:close1:return
9420 s$="2":if x then s$="Home-AP<"+str$(x)+">"
9430 return
9450 if rh then open1,dv,15,"wifi:forget,"+sn$:input#1,en,em$,sc$:close1:return
9460 en=0:em$="forgot":sc$=sn$:return

9900 rem y or n, into s$
9910 gosub 980
9920 get s$:if s$<>"y" and s$<>"n" then 9920
9930 return
