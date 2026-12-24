10 dr=30:h$="{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}{$60}"
20 l$="{reverse on}{$bb}{reverse off}":r$="{reverse on}{$ac}{reverse off}"
30 rh=1
50 print"{clr}{swlc}{$08}";
60 gosub10000
70 ifrhthenopen1,dr,15,"wifi":input#1,nf:close1
80 ifnfthenbi$="Needs newer ML FW":bc=2:gosub20000

200 x=fre(0):print"{blk}";:bi$=" Choose your option"
210 bc=1:gosub20000
220 bi$="   {red}W{pur} I S {red}L{pur} F {red}R{pur} Q {blu}?{blk}"
230 bc=4:bp=2:gosub20000
240 geta$
250 ifa$="f"thengosub4300:goto200
260 ifa$="r"thengosub3150:goto200
270 ifa$="q"thenprint"{clr}{blu}{swuc}{$09}":end
280 ifa$="?"thengosub10000:gosub4500:goto200
285 ifnfthen240
290 ifa$="i"thengosub4200:goto200
300 ifa$="s"thengosub4450:goto200
310 ifa$="w"thengosub1000:goto200
320 ifa$="l"thengosub4600:goto200
330 goto240

1000 print"{clr}":gosub4200:gosub4400
1100 rt$="":sn$="":print:print"New SSID, Return=back":inputsn$
1105 ifsn$=""then1150
1110 pn$="":print"Pass, Ret=saved/open":inputpn$
1120 print:print"Connecting...":gosub3050
1125 ifenthengosub3600:ifrt$="y"then1000
1127 ifenthen1150
1130 print"Set WiFi SSID to:":print" {blk}";sc$;"{blu}"
1140 printspc(9)"WiFi IP:":print" {blk}";ip$;"{blu}":print
1145 print"Press any key"
1146 geta$:ifa$=""then1146
1150 goto10000

3000 ifrhthen3020
3010 sc$="testssid":ip$="12.12.12.12":rs=-50:return
3020 open1,dr,15,"wifi":input#1,en,em$,sc$,ip$,rs:close1:return

3050 ifrhthen3070
3060 en=-(sn$<>"testssid"):sc$=sn$:ip$="12.12.12.12":return
3070 open1,dr,15,"wifi:connect,"+sn$+","+pn$:input#1,en,em$,sc$,ip$:close1:return

3150 ifrhthenopen1,dr,15,"reset":close1
3155 bi$="Meatloaf reset:":bc=1:gosub20000
3160 bi$="  Restarting...":bc=4:gosub20000:return

3200 ifrhthen3220
3210 s=5:return
3220 open1,dr,15,"wifi:scan":input#1,en,em$:close1:s=val(em$):return

3250 ifrhthen3270
3260 em$=str$(-20-15*x):s$="Home-AP<"+str$(x)+">":return
3270 open1,dr,15,"wifi:scan,"+str$(x):input#1,en,em$,s$:close1:return

3300 ifrhthen3320
3310 em$="v1.2.3":return
3320 open1,dr,15,"ui":input#1,en,em$,et,es:close1:return

3600 bi$="{reverse on}{red}Could not connect{blu}{reverse off}":bc=2:bp=3:gosub20000

3800 bi$="{blu}Try again? (Y/N) {blu}":bc=2:bp=2:gosub20000
3820 gets$
3830 ifs$="y"thenrt$="y":return
3835 ifs$="n"thenrt$="n":return
3840 goto3820

3900 ifrhthen3920
3910 s=2:goto3260
3920 z$="wifi:list":ifxthenz$=z$+","+str$(x)
3930 open1,dr,15,z$:input#1,en,s$:close1:ifx=0thens=val(s$)
3940 return

3950 ifrhthen3970
3960 en=0:em$="forgot":sc$=sn$:return
3970 open1,dr,15,"wifi:forget,"+sn$:input#1,en,em$,sc$:close1:return

4200 gosub3000:bi$="Current SSID:":bc=1:gosub20000
4210 ifsc$=""thensc$="Not set"
4220 bi$=sc$:iflen(sc$)>20thenbi$=left$(sc$,12)+"{$5f}"+right$(sc$,7)
4230 bc=3:gosub20000:ifip$="0.0.0.0"thenbi$="Not connected":bc=4:goto20000
4240 bi$="IP "+ip$:bc=3:gosub20000
4250 bi$="Signal "+str$(rs)+" dBm":bc=4:goto20000

4300 gosub3300:bi$="FW version:":bc=1:gosub20000
4320 iflen(em$)<=19thenbi$=em$:goto4340
4335 bi$=chr$(95)+right$(em$,19)
4340 bc=4:gosub20000:return

4400 bi$="Scanning WiFi APs...":bc=2:gosub20000
4420 gosub3200:print"{reverse off}{red}";:ifsthenforx=1tos:gosub4440:next
4430 print"{blu}":return
4440 gosub3250:p=val(em$):i=-(p>-80)-(p>-70)-(p>-60)
4445 printleft$("{reverse on}",-(i>1))mid$("{$a4}{$b9}{$b8}{$a3}",i+1,1)"{reverse off} "s$:return

4450 print"{clr}":gosub4400:goto1145

4500 print" {red}W{blk}:Set WiFi SSID/pass"
4520 print" {pur}I{blk}:WiFi status"
4530 print" {pur}S{blk}:Scan WiFi APs"
4540 print" {red}L{blk}:List/forget saved"
4550 print" {pur}F{blk}:Get ML FW version"
4560 print" {red}R{blk}:Reset ML"
4570 print" {pur}Q{blk}:Quit   {blu}?{blk}:Show help"
4590 print:return

4600 print"{clr}":x=0:gosub3900:bi$="Saved WiFi networks:":bc=2:gosub20000
4610 print"{red}";:ifsthenforx=1tos:gosub3900:printx;s$:next
4620 print"{blu}":ifs=0then1145
4630 sn$="":print"Forget #, Return=back":inputsn$
4640 ifsn$=""then1150
4650 gosub3950:print:printem$" "sc$:goto1145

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
