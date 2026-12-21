10 dr=30:h$="{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}"
20 l$="{reverse on}{$bb}{reverse off}":r$="{reverse on}{$ac}{reverse off}"
30 rh=1
50 print"{clr}{swlc}{$08}";
60 gosub10000

200 x=fre(0):print"{blk}";:bi$=" Choose your option"
210 bc=1:gosub20000
220 bi$="   {red}W{pur} G I S F {red}R{pur} Q {blu}?{blk}"
230 bc=4:bp=2:gosub20000
240 geta$
250 ifa$="g"thengosub4100:goto200
260 ifa$="i"thengosub4200:goto200
270 ifa$="s"thengosub4450:goto200
280 ifa$="r"thengosub3150:goto200
290 ifa$="q"thenprint"{clr}{blu}{swuc}{$09}":end
300 ifa$="f"thengosub4300:goto200
310 ifa$="w"thengosub1000:goto200
320 ifa$="?"thengosub10000:gosub4500:goto200
330 goto240

1000 print"{clr}":gosub4100:gosub4200:gosub4400
1100 rt$="":sn$="":print:print"New SSID, Return=back":inputsn$
1105 ifsn$=""then1150
1110 pn$="":print"Enter new WiFi pass":inputpn$
1120 print:print"Connecting";:gosub3050:gosub3400
1126 ifrt$="y"thengoto1000
1127 ifrt$="n"thengoto1150
1130 gosub3000:print"Set WiFi SSID to:":print" {blk}";sc$;"{blu}"
1140 gosub3100:printspc(9)"WiFi IP:":print" {blk}";ip$;"{blu}":print
1145 print"Press any key"
1146 geta$:ifa$=""then1146
1150 goto10000

3000 ifrhthen3020
3010 sc$="testssid":return
3020 open1,dr,15,"getssid":input#1,z$:close1:sc$="":ifz$=""thenreturn
3025 fori=1tolen(z$):p=asc(mid$(z$,i,1)):ifp>64andp<91thenp=p+128
3030 ifp>96andp<123thenp=p-32
3035 sc$=sc$+chr$(p):next:return

3050 ifrhthen3070
3060 return
3070 open1,dr,15,"setssid:"+sn$+","+pn$:close1:return

3100 ifrhthen3120
3110 ip$="12.12.12.12":return
3120 open1,dr,15,"localip":input#1,ip$:close1:return

3150 ifrhthenopen1,dr,15,"reset":close1
3155 bi$="Meatloaf reset:":bc=1:gosub20000
3160 bi$="  Restarting...":bc=4:gosub20000:return

3200 ifrhthen3220
3210 s=5:return
3220 open1,dr,15,"scan":input#1,s:close1:return

3250 ifrhthen3270
3260 s$="Home-AP<"+str$(x)+">":return
3270 z$="scanresult,"+str$(x)
3280 open1,dr,15,z$:input#1,p,s$:close1:return

3300 ifrhthen3320
3310 em$="v1.2.3":return
3320 open1,dr,15,"ui":input#1,en,em$,et,es:close1:return

3400 z=ti
3405 gosub3000:ifsc$=sn$thenprint:print"{red}SSID set success!{blu}":goto3500
3410 ifti-z>=600thenprint:gosub3600:return
3415 gosub3450:goto3405

3450 print".";:t=ti
3455 ifti-t<60then3455
3460 return

3500 print"Getting IP";:z=ti
3505 gosub3100:ifip$<>"0.0.0.0"thenprint:return
3510 ifti-z>=600thenprint:goto3650
3515 gosub3450:goto3505

3600 bi$="{reverse on}{red}SSID set failed!{blu}{reverse off}":bc=2:bp=4:gosub20000
3610 print"Current SSID:":print"{blk}";sc$;"{blu}"
3620 print"Requested SSID:":print"{blk}";sn$;"{blu}":print
3630 gosub3800:return

3650 bi$="{reverse on}{red}No IP address!{blu}{reverse off}":bc=2:bp=4:gosub20000
3660 print"Check the password":print:gosub3800:return

3800 bi$="{blu}Try again? (Y/N) {blu}":bc=2:bp=2:gosub20000
3820 gets$
3830 ifs$="y"thenrt$="y":return
3835 ifs$="n"thenrt$="n":return
3840 goto3820

4100 gosub3000:bi$="Current SSID:":bc=1:gosub20000
4120 bi$=sc$:bc=4:gosub20000:return

4200 gosub3100:bi$="Current IP:":bc=1:gosub20000
4210 ifip$="0.0.0.0"thenip$="Not connected"
4220 bi$="   "+ip$:bc=4:gosub20000:return

4300 gosub3300:bi$="FW version:":bc=1:gosub20000
4320 iflen(em$)<=19thenbi$=em$:goto4340
4335 bi$=chr$(95)+right$(em$,19)
4340 bc=4:gosub20000:return

4400 bi$="Scanning WiFi APs...":bc=2:gosub20000
4420 gosub3200:print"{reverse off}{red}";:ifsthenforx=0tos-1:gosub3250:prints$:next
4430 print"{blu}":return

4450 print"{clr}":gosub4400:goto1145

4500 print" {red}W{blk}:Set WiFi SSID/pass"
4520 print" {pur}G{blk}:Get WiFi SSID"
4530 print" {pur}I{blk}:IP address"
4540 print" {pur}S{blk}:Scan WiFi APs"
4550 print" {pur}F{blk}:Get ML FW version"
4560 print" {red}R{blk}:Reset ML"
4570 print" {pur}Q{blk}:Quit   {blu}?{blk}:Show help"
4590 print:return

10000 print"{clr}{blk}";
10030 bi$=l$+"{reverse on}   {reverse off}"+r$+"{reverse on}{cyan} {blk}{reverse off}"
10040 bi$=bi$+"Meatloaf WiFi":bc=1:bp=1:gosub20000
10060 bi$=" "+l$+"{reverse on} {reverse off}"+r$+" "+"{reverse on}{green} {blk}{reverse off}"
10070 bi$=bi$+" by {red}-deadline-{blk}":bc=3:gosub20000
10090 bi$="  {reverse on} {reverse off}  {reverse on}{yellow} {blk}{reverse off}"
10100 bi$=bi$+"github/cityxen":bc=3:gosub20000
10120 bi$="  {reverse on} {reverse off}  {reverse on}{pur} {blk}{reverse off}"
10130 bi$=bi$+"/meatloaf-prgs":bc=3:gosub20000
10150 bi$="  {reverse on} {reverse off}  {reverse on}{red} {blk}{reverse off}"
10160 bi$=bi$+"/wifi-vic20":bc=3:bp=3:gosub20000
10165 bi$="{blu}{reverse on} v2 by CodeMonkeyATL{reverse off}{blk}":bc=4:gosub20000
10170 return

20000 ifbc<3thenprint"{$b0}"h$"{$ae}";
20010 p=20-len(bi$):ifp<0thenp=0
20020 print"{$7d}"bi$spc(p+bp)"{$7d}";:bp=0
20030 ifbc=2orbc=4thenprint"{$ad}"h$"{$bd}"
20040 bc=0:return
