10 dr=30:h$="{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}"
30 rh=1
50 print"{clr}{swlc}{$08}";:gosub10000
70 ifrhthenopen1,dr,15,"wifi":input#1,nf:close1
80 ifnfthenbi$="Needs newer ML FW":bc=2:gosub20000

200 x=fre(0):print"{blk}";:bi$=" Choose your option":bc=1:gosub20000
220 bi$="   {red}W{pur} I S {red}L E R{pur} Q {blu}?{blk}":bc=4:bp=2:gosub20000
240 geta$:i=0:forx=1to8:ifa$=mid$("irq?swle",x,1)theni=x
250 next:ifi=0or(i>4andnf<>0)then240
260 onigosub4300,3150,270,280,4450,1000,4600,4700:goto200
270 print"{clr}{blu}{swuc}{$09}":end
280 gosub10000:goto4500

1000 print"{clr}{blk}":gosub4200:ifem$="disabled"then1145
1010 gosub4400:sn$="":print:print"New SSID, Return=back":inputsn$
1105 ifsn$=""then1150
1110 pn$="":print"Pass, Ret=saved/open":inputpn$:print:print"Connecting...":gosub3050
1125 ifenthengosub3600:on1-(s$="n")goto1000,1150
1130 print"Set WiFi SSID to:":print" {blk}"sc$"{blu}"
1140 printspc(9)"WiFi IP:":print" {blk}"ip$"{blu}":print
1145 print"Press any key"
1146 geta$:ifa$=""then1146
1150 sn$="":pn$="":goto10000

3000 ifrhthenopen1,dr,15,"wifi":input#1,en,em$,sc$,ip$,rs:close1:return
3010 sc$="testssid":ip$="12.12.12.12":rs=-50:return

3050 ifrhthen3070
3060 en=-(sn$<>"testssid"):em$="test fail":sc$=sn$:ip$="12.12.12.12":return
3070 open1,dr,15:print#1,"wifi:connect,"sn$","pn$;:input#1,en,em$,sc$,ip$:close1:return

3150 ifrhthenopen1,dr,15,"reset":close1
3155 bi$="Meatloaf reset:":bc=1:gosub20000:bi$="  Restarting...":bc=4:goto20000

3200 ifrhthenopen1,dr,15,"wifi:scan":input#1,en,em$:close1:s=val(em$):return
3210 s=5:return

3250 ifrhthenopen1,dr,15,"wifi:scan,"+str$(x):input#1,en,em$,s$:close1:return
3260 em$=str$(-20-15*x):s$="Home-AP<"+str$(x)+">":return

3300 ifrhthenopen1,dr,15,"ui":input#1,en,em$,et,es:close1:return
3310 em$=h$+h$:return

3350 ifrh=0thenbi$="MAC00:80:10:aa:bb:cc":goto20010
3360 open1,dr,15,"wifi:mac":get#1,z$:ifz$="0"thenget#1,z$:print"{$7d}MAC";:goto3370
3365 close1:return
3370 get#1,z$:ifz$<>chr$(13)thenprintz$;:ifst=0then3370
3380 print"{$7d}";:close1:return

3600 v=len(em$):bi$="{reverse on}{red}"+em$+"{blu}{reverse off}":bc=2:bp=4+(v>16)*(v-16):gosub20000
3800 bi$="{blu}Try again? (Y/N) ":bc=2:bp=1:gosub20000
3820 gets$:ifs$<>"y"ands$<>"n"then3820
3830 return

3900 z$="wifi:list":ifxthenz$=z$+","+str$(x)
3910 ifrhthenopen1,dr,15,z$:input#1,en,s$:close1:return
3920 s$="2":ifxthen3260
3930 return

3950 ifrhthenopen1,dr,15,"wifi:forget,"+sn$:input#1,en,em$,sc$:close1:return
3960 en=0:em$="forgot":sc$=sn$:return

4200 bc=1
4205 gosub3000:bi$="Current SSID:":gosub20000:ifsc$=""thensc$="Not set"
4220 bi$=sc$:iflen(sc$)>20thenbi$=left$(sc$,12)+"{$5f}"+right$(sc$,7)
4230 bc=3:gosub20000:bi$="WiFi "+em$:ifem$<"d"thenbi$="IP "+ip$
4240 gosub20000:gosub3350
4250 bc=4:ifem$>"d"then20030
4260 bi$="Signal "+str$(rs)+" dBm":goto20000

4300 print"{clr}":sc$="":ip$="":s$="":gosub3300:bi$="Firmware version:":bc=1:gosub20000
4310 forx=14tolen(em$)step20:bi$=mid$(em$,x,20):bc=3:gosub20000:next
4320 ifnfthenbc=4:gosub20030:goto1145
4325 gosub4205:goto1145

4400 bi$="Scanning WiFi APs...":bc=2:gosub20000
4420 gosub3200:print"{reverse off}{red}";:ifenthenprintem$
4425 ifs=0then4445
4430 forx=1tos:gosub3250:p=val(em$):i=-(p>-80)-(p>-70)-(p>-60)
4440 printleft$("{reverse on}",-(i>1))mid$("{$a4}{$b9}{$b8}{$a3}",i+1,1)"{reverse off} "s$:next
4445 print"{blu}":return

4450 print"{clr}":gosub4400:goto1145

4500 print" {red}W{blk}:Set WiFi SSID/pass":print" {pur}I{blk}:Status, FW version"
4540 print" {pur}S{blk}:Scan WiFi APs":print" {red}L{blk}:List/forget saved":print" {red}E{blk}:WiFi on/off"
4570 print" {red}R{blk}:Reset ML":print" {pur}Q{blk}:Quit   {blu}?{blk}:Show help":print:return

4600 print"{clr}":x=0:gosub3900:s=val(s$):bi$="Saved WiFi networks:":bc=2:gosub20000
4610 print"{red}";:ifsthenforx=1tos:gosub3900:printx;s$:next
4620 print"{blu}":ifs=0then1145
4630 sn$="":print"Forget #, Return=back":inputsn$:ifsn$=""then1150
4650 gosub3950:print:printem$" "sc$:goto1145

4700 gosub3000:z$="wifi:"+mid$("disableenable",1-7*(em$="disabled"),7):gosub3910
4720 print"{clr}":bi$="WiFi "+s$:bc=2:gosub20000:goto1145

10000 print"{clr}{blk}";:bi$="{reverse on}{$bb}   {$ac}{cyan} {blk}{reverse off}Meatloaf WiFi":bc=1:bp=1:gosub20000
10060 bi$=" {reverse on}{$bb} {$ac}{reverse off} {reverse on}{green} {blk}{reverse off} by {red}-deadline-{blk}":bc=3:gosub20000
10090 bi$="  {reverse on} {reverse off}  {reverse on}{yellow} {blk}{reverse off}github/cityxen":bc=3:gosub20000
10120 bi$="  {reverse on} {reverse off}  {reverse on}{pur} {blk}{reverse off}/meatloaf-prgs":bc=3:gosub20000
10150 bi$="  {reverse on} {reverse off}  {reverse on}{red} {blk}{reverse off}/wifi-vic20":bc=3:bp=3:gosub20000
10165 bi$="{blu}{reverse on} v2 by CodeMonkeyATL{reverse off}{blk}":bc=4:goto20000

20000 ifbc<3thenprint"{$b0}"h$"{$ae}";
20010 p=20-len(bi$):p=-p*(p>0):print"{$7d}"bi$spc(p+bp)"{$7d}";:bp=0
20030 ifbc=2orbc=4thenprint"{$ad}"h$"{$bd}"
20040 return
