MC13224 Hardware Guide
=======================

This is the MC13224v Hardware Guide. The purpose of this page is to
catalog and document all the known available hardware based on the
MC13224.

Quicks links to each manufacturer's section
-------------------------------------------

<ul>
<li> 
[Redwire](http://www.redwirellc.com/store)

 * [Econotag][econotag]:  ~$55. inexpensive stand-alone dev. kit. Easy JTAG debugging. No extra programming hardware needed. Open Hardware released under CC-BY-SA.

<li> <a href="#module">Redbee Module</a>: ~$45. connector-ized module. 
    <li> <a href="#dev">Redbee Dev</a>: ~$55. simple development board for the Redbee Module.
    <li> <a href="#qcbadge">QuahogCon 2010 Badge</a>: Econotag with batteries. Precursor to the EconoMOTE. Open Hardware released under CC-BY-SA.
  </ul>
<li> <a href="http://www.cel.com/">CEL</a>
  <ul>
    <li> <a href="#freestar">FreeStar Pro</a>: ~$27. inexpensive FCC approved module. Has PA. Needs to be soldered to an application board. 
  </ul>
<li> <a href="http://www.frescale.com">Freescale</a>
  <ul>
    <li><a href="#SRB">1322x-SRB (Sensor Reference Board)</a> ~$540. Many different sensors, lights, and pushbuttons.
    <li><a href="#NCB">1322x-NCB (Network Coordinator Board)</a> ~-$160. (yes, negative, see below) Sensor Reference Board with Graphic LCD.
    <li><a href="#LPN">1322x-LPN (Low Power Node)</a> ~$120. Sensor board but without the sensor --- and trimmed down a bit.
    <li><a href="#USB">1322x-USB (USB dongle and 802.15.4/ZigBee packet sniffer)</a> ~$80. Bare bones MC13224v and FT232 UART in a small case. 
  </ul>
<li> <a href="http://www.nivis.com/">Nivis</a>
  <ul>
    <li> <a href="#nivis">VersaNode</a>: price unknown. FCC approved module. Has PA. Needs to be soldered to an application board. 
  </ul>
</ul>

<h3>What's up with those Freescale prices?</h3>

<p>Freescale only sells the USB board individually, the rest are
available in
bundles. From <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&fsrch=1">http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&fsrch=1</a>:
	
<ul>
  <li>1322XEVK&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp: 4S + 3N + 2L +  U = $2000
  <li>1322XNSK-DBG:  S +  N +  L +  U = $ 580
  <li>1322XDSK-DBG:  S +  N           = $ 380
  <li>1322XUSB&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp:                 U = $  80
 </ul>
  
    <p> If you solve this system on equations (4 equations and 4 unknowns), then you get:
      
<ul>
  <li> S = $  540
  <li> N = $ -160
  <li> L = $  120
  <li> U = $   80
</ul>

<h2><a href="http://www.redwirellc.com/store">Redwire</a></h2>

[econotag]
<h3 id="econotag">Redwire Econotag: buy now from <a href="http://www.redwirellc.com/store/node/1">Redwire</a><br>

<a href="./files/econotag-r2-top.jpg"><img src="./files/econotag-r2-top.jpg" width="25%"></a>

<a href="./files/econotag-r2-bottom.jpg"><img src="./files/econotag-r2-bottom.jpg" width="23%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> USB regulated to 3v29 (short JP11 to regulate to
3v55); up to 16V in on JP13; VBAT available on JP12.

<li><b>JTAG:</b>  on-board FT2232H --- interface A

<li><b>NEXUS:</b> No.

<li><b>UART1:</b> on-board FT2232H --- interface B

<li><b>VREF2:</b> connected to FT2232H pins. Available on JP15 and
JP16. Additional pads available to make VREF2 erases easy. (Short JP15
and JP16).

<li><b>RESET:</b> Push button, FT2232H, or through-hole.

<li><b>Antenna:</b> PCB inverted-F

<li><b>Power Amplifier:</b> None.

<li><b>LNA:</b> None.

<li><b>32kHz:</b> Optional. Pads available on JP26, C9 and C10.

<li><b>Buck inductor:</b> Optional. Cut JP27 on back of board. Populate L1. Populate D2 on the back. 

<li><b>FCC ID:</b> No.

</ul>

<h4>Other features:</h4>
<ul>
<li> Red LED, Q3 on TX_ON (can be used to indicate either TX or RX)
<li> Green LED, Q4 on RX_ON (can be used to indicate either TX or RX)
<li> Two push buttons: S1 (between KBI0 and 4); and S2 (between KBI1 and 5)
<li> Stand-alone operation: no extra programming hardware is necessary.
</ul>

<h4>Documentation:</h4>
<ul>
  <li><a href="./files/econotag-r2-release.zip">Open Hardware Econotag CAD files --- CC-BY-SA</a> 
  <li><a href="./files/econotag-r2-erase.jpg">Shorting JP15 and JP16 to erase the EconoTAG</a>
</ul>
</ul>

<h3 id="module">Redbee Module: buy now from <a href="http://redwirellc.com/store/index.php?route=product/product&product_id=53">Redwire</a>, <a href="http://shop.oflabs.com/">OFLabs</a></h3>

<a href="./files/redbee-top.jpg"><img src="./files/redbee-top.jpg" width="10%"></a>
<a href="./files/redbee-bot.jpg"><img src="./files/redbee-bot.jpg" width="10%"></a>
<a href="./files/redbee-bot-angle.jpg"><img src="./files/redbee-bot-angle.jpg" width="10%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> VBAT available on underside connector.

<li><b>JTAG:</b> JTAG pads available on JP2.

<li><b>NEXUS:</b> No.

<li><b>UART1:</b> available on underside connector.

<li><b>VREF2:</b> Can be toggled via DIP switch S2

<li><b>RESET:</b> Push button, JTAG pads, or underside connector.

<li><b>Antenna:</b> PCB inverted-F

<li><b>Power Amplifier:</b> None.

<li><b>LNA:</b> None.

<li><b>32kHz:</b> Yes.

<li><b>Buck inductor:</b> Optional. Remove R5. Populate L1 on underside. 

<li><b>FCC ID:</b> No.

</ul>

<h4>Other features:</h4>
<ul>
<li> Red LED, Q2 on TX_ON (can be used to indicate either TX or RX)
<li> Module with connector.
</ul>

<h4>Documentation:</h4>
<ul>
  <li><a href="./doc/redbee-module/redbee-module-r3.pdf"> Redbee Module Schematic</a> 
  <li><a href="./doc/redbee-module/redbee-module-bom.csv">Redbee Module BOM</a>
</ul>


<h3 id="dev">Redbee DEV: buy now from <a href="http://redwirellc.com/store/index.php?route=product/product&product_id=52">Redwire</a></h3>

<a href="./files/dev.jpg"><img src="./files/dev.jpg" width="25%"></a>

<h4>Other features:</h4>
<ul>
<li> Accepts Redbee Module.
<li> Powers module from USB.
<li> FT232 connects to UART1.
<li> RGB LED Q2
<li> Five push buttons: short to GND. 
<li> AT45 serial dataflash
<li> Potentiometer
<li> 1v8 reference
<li> Temperature sensor
<li> 2kHz Buzzer
<li> 50-pin breakout
</ul>

<h4>Documentation:</h4>
<ul>
  <li><a href="./doc/redbee-dev/redbee-dev-r3.pdf">Redbee Dev. Schematic</a> 
  <li><a href="./doc/redbee-dev/dev-bom.csv">Redbee Dev. BOM</a>
</ul>

<h3 id="qcbadge"><a href="http://www.quahogcon.com">QuahogCon 2010 Badge:</a></h3>

<a href="./files/quahogcon-badge-r1.jpg"><img src="./files/quahogcon-badge-r1.jpg" width="25%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> USB regulated to 3v29 (short JP11 to regulate to
3v55); up to 16V in on JP13; VBAT available on JP12; 2xAAA battery
holders connected in series to VBAT.

<li><b>JTAG:</b>  on-board FT2232H --- interface A

<li><b>NEXUS:</b> No.

<li><b>UART1:</b> on-board FT2232H --- interface B

<li><b>VREF2:</b> connected to FT2232H pins. Available on JP15 and
JP16. Additional pads available to make VREF2 erases easy. (Short JP15
and JP16).

<li><b>RESET:</b> Push button, FT2232H, or through-hole.

<li><b>Antenna:</b> PCB inverted-F

<li><b>Power Amplifier:</b> None.

<li><b>LNA:</b> None.

<li><b>32kHz:</b> Optional. Pads available on JP26, C9 and C10.

<li><b>Buck inductor:</b> Optional. Cut JP27 on back of board. Populate L1. Populate D2 on the back. 

<li><b>FCC ID:</b> No.

</ul>

<h4>Other features:</h4>
<ul>
<li> Red LED, Q3 on TX_ON (can be used to indicate either TX or RX)
<li> Green LED, Q4 on RX_ON (can be used to indicate either TX or RX)
<li> 5x Red LEDs on bottom left corner
<li> Red, Yellow and Green LEDs on bottom right.
<li> Two push buttons: S1 (between KBI0 and 4); and S2 (between KBI1 and 5)
<li> Stand-alone operation: no extra programming hardware is necessary.
</ul>

<h4>Documentation:</h4>
<ul>
  <li><a href="./files/qc-badge-r2-distrib.zip">Doc package</a> --- schematic, gerber, and BOM released under CC-BY-SA. 
</ul>
</ul>

<h2><a href="http://www.cel.com/">CEL</a></h2>

<h3 id="freestar">CEL Freestar PRO: buy now
from <a href="http://search.digikey.com/scripts/DkSearch/dksus.dll?Detail&name=ZFSM-201-1-ND">Digikey</a> or 
<a href="http://mouser.com/Search/Refine.aspx?Keyword=freestar+pro">Mouser</a></h3>

<a href="./files/FreeStar_Pro_Module.jpg"><img src="./files/FreeStar_Pro_Module.jpg" width="25%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> VBAT pin

<li><b>JTAG:</b>  pads available.

<li><b>NEXUS:</b> No.

<li><b>UART1:</b> pads available.

<li><b>VREF2:</b> pads available.

<li><b>RESET:</b> pad available.

<li><b>Antenna:</b> PCB inverted-F (ZFSM-201-1) or MMCX connector (ZFSM-201-1C)

<li><b>Power Amplifier:</b> Yes. +20dBm max. (193mA)

<li><b>LNA:</b> None.

<li><b>32kHz:</b> Yes.

<li><b>Buck inductor:</b> pads available.

<li><b>FCC ID:</b> Yes.

</ul>

<h4>Documentation:</h4>
  <p>See the <a href="http://www.cel.com/static.do?command=ZigBeeNewProd&group=5">Freestar Pro</a> product page for full documentaion.

<h2>Freescale</h2>

<h3 id="SRB">Freescale Sensor Reference Board: buy now from <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&tab=Buy Now_Parametric_Tab&nodeId=0106B9837F7103&pspll=1&fromSearch=false">Freescale</a></h3>

<a href="./files/freescale-SRB.jpg"><img src="./files/freescale-SRB.jpg" width="25%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> USB or DC Jack (12V Max) or 2x AA batteries

<li><b>JTAG:</b>  20-pin 0.1'' header

<li><b>NEXUS:</b> No.

<li><b>UART1:</b> FT232.

<li><b>VREF2:</b> Toggle with Jumpers.

<li><b>RESET:</b> JTAG and push button.

<li><b>Antenna:</b> PCB inverted-F

<li><b>Power Amplifier:</b> None.

<li><b>LNA:</b> None.

<li><b>32kHz:</b> Optional.

<li><b>Buck inductor:</b> No.

<li><b>FCC ID:</b> No.

</ul>

<h4>Other features:</h4>
<ul>
<li>Audio: input and output
<li>Pressure sensor
<li>Temp. Sensor
<li>3 axis accelerometer
<li>Joysick
<li>Power LED
<li>4 push buttons
<li>4 GPIO LEDs.
<li>On/Off switch
</ul>

<h4>Documentation:</h4>
  <p>
  <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&fpsp=1&tab=Documentation_Tab">Freescale Reference Manuals </a>

<h3 id="NCB">Freescale Network Coordinator Board: buy now from <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&tab=Buy Now_Parametric_Tab&nodeId=0106B9837F7103&pspll=1&fromSearch=false">Freescale</a></h3>

<a href="./files/freescale-nrb.jpg"><img src="./files/freescale-nrb.jpg" width="25%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> USB or DC Jack (12V Max) or 2x AA batteries

<li><b>JTAG:</b>  20-pin 0.1'' header

<li><b>NEXUS:</b> Yes.

<li><b>UART1:</b> FT232.

<li><b>VREF2:</b> Toggle with Jumpers.

<li><b>RESET:</b> JTAG and push button.

<li><b>Antenna:</b> External SMA antenna or PCB inverted-F

<li><b>Power Amplifier:</b> None.

<li><b>LNA:</b> None.

<li><b>32kHz:</b> Optional.

<li><b>Buck inductor:</b> No.

<li><b>FCC ID:</b> No.

</ul>

<h4>Other features:</h4>
<ul>
<li>128x64 LCD with LED backlight 
<li>Audio: input and output
<li>Pressure sensor
<li>Temp. Sensor
<li>3 axis accelerometer
<li>Joysick
<li>Power LED
<li>4 push buttons
<li>4 GPIO LEDs.
<li>On/Off switch
</ul>

<h4>Documentation:</h4>
  <p>
  <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&fpsp=1&tab=Documentation_Tab">Freescale Reference Manuals </a>

<h3 id="LPN">Freescale Low Power Node: buy now from <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&tab=Buy Now_Parametric_Tab&nodeId=0106B9837F7103&pspll=1&fromSearch=false">Freescale</a></h3>

<a href="./files/freescale-lpn.jpg"><img src="./files/freescale-lpn.jpg" width="25%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> DC Jack (12V Max), or 2x AAA batteries, or
optionally coin-cell (pads for CR2450 or CR2477 provided)

<li><b>JTAG:</b>  20-pin 0.1'' header

<li><b>NEXUS:</b> No.

<li><b>UART1:</b> On pin header.

<li><b>VREF2:</b> Toggle with Jumpers.

<li><b>RESET:</b> JTAG and push button.

<li><b>Antenna:</b> PCB inverted-F.

<li><b>Power Amplifier:</b> None.

<li><b>LNA:</b> None.

<li><b>32kHz:</b> Yes.

<li><b>Buck inductor:</b> Optional. 

<li><b>FCC ID:</b> No.

</ul>

<h4>Other features:</h4>
<ul>
<li>PFET to switch off peripherals
<li>1v5 voltage reference
<li>Power LED
<li>2 push buttons
<li>2 GPIO LEDs.
<li>On/Off Switch
</ul>

<h4>Documentation:</h4>
  <p>
  <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&fpsp=1&tab=Documentation_Tab">Freescale Reference Manuals </a>

<h3 id="USB">Freescale USB stick: buy now from <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&tab=Buy Now_Parametric_Tab&nodeId=0106B9837F7103&pspll=1&fromSearch=false">Freescale</a></h3>

<a href="./files/freescale-usb.jpg"><img src="./files/freescale-usb.jpg" width="25%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> USB

<li><b>JTAG:</b>  pads for 20-pin 0.1'' header (you have to remove the PCB from the casing)

<li><b>NEXUS:</b> No.

<li><b>UART1:</b> FT232.

<li><b>VREF2:</b> Pads for jumpers.

<li><b>RESET:</b> JTAG and push button.

<li><b>Antenna:</b> SMD ceramic.

<li><b>Power Amplifier:</b> None.

<li><b>LNA:</b> None.

<li><b>32kHz:</b> No.

<li><b>Buck inductor:</b> No.

<li><b>FCC ID:</b> No.

</ul>

<h4>Other features:</h4>
<ul>
<li>Power LED
<li>2 push buttons
<li>1 GPIO LEDs.
</ul>

<h4>Documentation:</h4>
  <p>
  <a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=1322x_Dev_Kits&fpsp=1&tab=Documentation_Tab">Freescale Reference Manuals </a>


<h2><a href="http://www.nivis.com/">Nivis</a></h2>

<h3 id="nivis">Nivis VersaNode: 

<a href="./files/nivis.jpg"><img src="./files/nivis.jpg" width="20%"></a>

<h4> Important MC13224 details: </h4>
<ul>

<li><b>Power:</b> VBAT pin

<li><b>JTAG:</b>  pads available.

<li><b>NEXUS:</b> No.

<li><b>UART1:</b> pads available.

<li><b>VREF2:</b> pads available. 

<li><b>RESET:</b> pad available.

<li><b>Antenna:</b> MMCX connector

<li><b>Power Amplifier:</b> Yes. +12dBm max. (57mA)

<li><b>LNA:</b> None.

<li><b>32kHz:</b> Yes.

<li><b>Buck inductor:</b> No.

<li><b>FCC ID:</b> Yes.

</ul>

<h4>Documentation:</h4>
<p><a href="http://www.nivis.com/industrial_sensor_networks/VersaNode.php">VersaNode</a> datasheet

<div class="footer">
	<span class="menu">
		This page is maintained by Mariano Alvira. Please email me
		at <a href="mailto:mar@devl.org">mar@devl.org</a>
		with patches, suggestions and comments.
	</span>
</div>

<script type="text/javascript">
var gaJsHost = (("https:" == document.location.protocol) ? "https://ssl." : "http://www.");
document.write(unescape("%3Cscript src='" + gaJsHost + "google-analytics.com/ga.js' type='text/javascript'%3E%3C/script%3E"));
</script>
<script type="text/javascript">
try {
var pageTracker = _gat._getTracker("UA-9770084-1");
pageTracker._trackPageview();
} catch(err) {}</script>
</body>
</html>

<!--  LocalWords:  FAQ Wiki OE's Gitweb tests's USB RGB Freescale MC toolchain
 -->
<!--  LocalWords:  Openembedded mc oe bootloader pl QEMU qemu NVM uart loopback
 -->
<!--  LocalWords:  rftest rx tx onboard Redwire freescale pinouts GPLv Alvira
 -->
<!--  LocalWords:  Petr Baudis Fonseca ELinks Freaklabs org zigbee rom init ft
 -->
<!--  LocalWords:  NVMSetSVar Freescale's Gadgetworks com jeffw FreeRTOS glibc
 -->
<!--  LocalWords:  OpenOCD interworking linux gcc fno ffixed msoft mcpu tdmi fb
 -->
<!--  LocalWords:  mthumb interwork armv mcallee mtune src lds contiki cpu bb
 -->
<!--  LocalWords:  TestTool GPIO nvm romimg bps hardcoded IP Quicks Econotag
 -->
