Freescale MC1322x Series ARM7 802.15.4 Processor
================================================

The purpose of this site is to develop Open Source tools and hardware
for the Freescale
[MC13224V](http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=MC13224V)
and
[MC13226V](http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=MC13226V)
processor.

Guides and Documentation
------------------------

 * [[MC13224 Hardware Guide|hardware.md]] - list of MC13224 hardware and development kits available from a variety of vendors.

 * [[Linux and Windows Toolchain|toolchain.md]]"> - the preferred pre-built toolchain for Linux and Window from [Codesourcery](http://www.codesourcery.com)

<li> <a href="https://gist.github.com/1854389"> Mac OSX setup guide - building from scratch </a> - Building the toolchain from scratch for Mac OSX 
<li> <a href="./mac.html">Mac OSX setup guide - using ports</a> - toolchain and openocd setup for Mac using Ports. 
<li> <a href="./libmc1322x.html">Getting started with libmc1322x </a> - how to build test programs and your own code using libmc1322x.
<li> <a href="./beekit.md">Beekit with Econotags Quickstart </a> - steps to take to use BeeKit with Econotags.
<li> <a href="./openocd.html">OpenOCD and the MC13224 quick start</a> - OpenOCD walkthrough
<li> <a href="./eclipse.md">Setting up Eclipse and the Econotag</a> - how to setup OpenOCD, GDB, and Eclipse to use with the Econotag.
<li> <a href="./bbmc.html">BBMC - Bitbang the mc13224v </a> - building and using the bbmc utility to erase and reset the mc13224 with FTDI controllers. 
<li> <a href="./linux802154-serialdev.html">Getting and Building the MC13224 Linux 802.15.4 Serial Driver Firmware</a>
<li> <a href="./wireshark.md">Sniffing with Wireshark</a> - two ways to use wireshark with the mc13224v.
<li> <a href="./doc/doc.md">HOWTO write and submit docs</a> - how to help by writing documentation 
<li> <a href="./repos/contiki-mc1322x/cpu/mc1322x/doc/rpl-tutorial.md">HOWTO setup a Contiki RPL network of econotags</a> - set up your Contiki RPL 6LowPAN of econotags 
<li> <a href="./repos/contiki-mc1322x/cpu/mc1322x/doc/rest-tutorial.md">HOWTO REST/CoAP</a> - try out the Contiki COAP application layer 
<li> <a href="./files/MC1322xRM-r0.pdf">Early revision MC13224v datasheet</a> - contains documentation that isn't present in later revisions.
<li> <a href="./files/qc-2010.pdf">QuahogCon 2010 slides</a> - good overview of the MC1322x project and how to use the hardware.
<li> <a href="./files/bsm-2010.pdf">Boston Security Meetup slides</a> - another talk about the  MC1322x project.
</ul>

<h2> Projects </h2>
<ul>
<li> <a href="http://www.sics.se/contiki/wiki/index.php/Mobile_Econotag">
Mobilize your econotag</a>: Low power operation with Contiki/RPL and
Econotags
<li> <a href="./econotag-antenna-hack.html">
Modify econotag with SMA connector</a>: hack off the PCB antenna and use an SMA connector instead: great way to test different antennas.
<li> <a href="./projects/coap-fob.md">Wireless Key Fob for Your Car
Using Contiki and CoAP</a> - Wirelessly enable your car using ipv6 and AES encryption.
</ul>

<h2 id="software">Software Packages</h2>

<p>The project currently contains the software packages described below:

<ul>

<li> <a href="./libmc1322x.html"><b>libmc1322x:</b></a> Simple build
system, library, and test programs for mc13224v based hardware. Easy
to include into your own projects as a submodule to build stand-alone
programs.

<li> <b>linux802154-serialdev:</b> Firmware that implements the
<a href="http://sourceforge.net/apps/trac/linux-zigbee/wiki/WikiStart">Linux
802.15.4</a> serial device driver. 

<li> <b>contiki:</b> the mainline Contiki code has a port for the MC1322x

<li> <b>python-on-a-chip:</b>
Working <a href="http://code.google.com/p/python-on-a-chip/">python-on-a-chip</a>
port. See the econotag branch.

<li> <b>mc1322x-rowley:</b> MC13224v project files
for <a href="http://www.rowley.co.uk/">Rowley CrossWorks</a>.

</ul>

<h3 id="getstarted">Getting the code</h3>

<h4>Toolchains</h4>

See the <a href="./toolchain.md">Toolchain Guide</a>

<h4>libmc1322x</h4>
<pre>
$ git clone git://git.devl.org/git/malvira/libmc1322x.git
</pre>

<p> Branches:
<ul>
  <li> <b>master:</b> stable mc1322x code --- use this
  <li> <b>adc:</b> WIP code for the ADC. Just needs clean up at this point.
  <li> <b>injecting-isr:</b> experimental maca isr using seq_inject ROM call --- doesn't work quite right but may avoid the need for check_maca

</ul>

<h4>Linux serial driver for the mc13224v</h4>
<pre>
$ git clone git://git.devl.org/git/malvira/linux802154-serialdev.git
</pre>

<h4 id="contiki">Contiki</h4>

The MC1322x is part of the official Contiki tree:

<pre>
git clone git://contiki.git.sourceforge.net/gitroot/contiki/contiki
</pre>

The project's bleeding edge development occurs here:

<pre>
$ git clone git://git.devl.org/git/malvira/contiki-2.x.git
</pre>

<h4> Python on a chip</h4>

<p> <a href="http://code.google.com/p/python-on-a-chip/"> http://code.google.com/p/python-on-a-chip/ </a>

<p>PyMite VM is working. Requires the following toolchain:

<p> <a href="http://github.com/jsnyder/arm-eabi-toolchain"> http://github.com/jsnyder/arm-eabi-toolchain </a>

<h4 id="qemu">QEMU</h4>
<pre>
$ git clone git://git.devl.org/git/malvira/qemu.git
</pre>

<p> Very basic support for qemu. No peripherals yet, but you can load
images to address 0x00000000 and 0x00400000.

<p>
See <a href="http://git.devl.org/?p=malvira/qemu.git;a=blob;f=README.qemu.mc1322x;hb=refs/heads/mc1322x">README.qemu.mc1322x</a>
for details.

<p> The machine does not support the NVM (onboard flash memory) which
might contain important factory calibration data. This would be very
nice to have.

<p> Please see
our <a href="http://git.devl.org/?p=malvira/qemu.git;a=shortlog;h=refs/heads/mc1322x">
development branch</a> in
our <a href="http://git.devl.org/?p=malvira/qemu.git">qemu tree</a>
for more details.

<h3 id="softstatus">General Status</h3>

<ul>

<li> Easy to install and use Toolchain (see <a href="./toolchain.md">the Toolchain Guide</a>)

<li> Fully working GPIO code (see <a href="http://git.devl.org/?p=malvira/libmc1322x.git;a=blob;f=tests/blink-allio.c;hb=master">blink-allio.c</a>)

<li> Fully working UART bootloader tool (see <a href="http://git.devl.org/?p=malvira/libmc1322x.git;a=blob;f=tools/mc1322x-load.pl;hb=master">mc1322x-load.pl</a>)

<li> Basic QEMU mc1322x machine
(see <a href="http://git.devl.org/?p=malvira/qemu.git">our qemu clone</a>) including support for factory
ROM images (no NVM support yet). 

<li> Fully working UART (see <a href="http://git.devl.org/?p=malvira/libmc1322x.git;a=blob;f=tests/uart1-loopback.c;hb=master">uart1-loopback.c</a>)

<li> Working radio (MACA) (90% of features supported)
(see <a href="http://git.devl.org/?p=malvira/libmc1322x.git;a=blob;f=tests/rftest-rx.c;hb=master">rftest-rx.c</a>
and <a href="http://git.devl.org/?p=malvira/libmc1322x.git;a=blob;f=tests/rftest-tx.c;hb=master">rftest-tx.c</a>)
including set_power and set_channel (no energy_detect scan
yet). Performs the factory calibration that is stored in NVM and is
different for each chip. Option for NCD demodulation (which increased
receive sensitivity from -94dBm to -100dBm and current draw by
2mA). Queued TX and RX packets. Full speed DMA transfers (sustained
125 byte packets transferred and received at approx 210 kbps). 

Supports hardware autoacking:

(see <a href="http://git.devl.org/?p=malvira/libmc1322x.git;a=blob;f=tests/autoack-rx.c;hb=master">autoack-rx.c</a>
and <a href="http://git.devl.org/?p=malvira/libmc1322x.git;a=blob;f=tests/autoack-tx.c;hb=master">autoack-tx.c</a>)

per 802.15.4 specified turnaround time (i.e. fast).

<li> Read, write, and erase support for on-board non-volatile storage (NVM)

<li> Working calls to ROM services (tested so far: _rom_data_init, NVM_Detect, NVM_Read, NVM_Write, NVM_Erase, NVMSetSVar)

<li> Working flash loader (flasher.bin and mc1322x-load.pl)

<li> Fully working interrupts

<li> Fully working timers (all modes)

<li> Working ADCs (sample code <a href="./files/adc.h">adc.h</a>
and <a href="./files/adc.c">adc.c</a>)

<li> Full AES encrytion engine support.

<li> Contiki support.

<li> Python-on-a-chip support.

<li>
Working <a href="http://sourceforge.net/apps/trac/linux-zigbee">Linux
802.15.4</a> <a href="http://git.devl.org/?p=malvira/linux802154-serialdev.git;a=summary">serial
device driver</a>. 

</ul>

<h2 id="community">Community and Development</h2>

<h3 id="list">Mailing List</h3>

<p>The mailing list for this project
is <a href="mailto:mc1322x@devl.org">mc1322x@devl.org</a>. Click here
to <a href="http://devl.org/cgi-bin/mailman/listinfo/mc1322x">subscribe</a>. View
the <a href="http://devl.org/pipermail/mc1322x/">archives</a>.

<h3>Donate</h3>

<p>If you like this project then send your <a href="www.bitcoin.org">bitcoins</a> here:

<p><b>1Nnj5w65E1pZWZpjSPnuBXBwf8hVgCBhq2</b>

<h3>Patchworks tracker</h3>

<p><a href="http://patchwork.devl.org">Patches</a> sent to the mailing list are caught by
our <a href="http://ozlabs.org/~jk/projects/patchwork">Patchworks</a>
server located
here: <a href="http://patchwork.devl.org">http://patchwork.devl.org</a>

<h3> mc1322x Website </h3>

<p>This website is tracked in Git -
you can
<a href="http://git.devl.org/?p=malvira/mc1322x-homepage.git;a=summary">browse its development history</a>
or clone it from git://git.devl.org/git/malvira/mc1322x-homepage.git.
The site is covered by GPLv2
and maintained by <a href="mailto:mar@devl.org">Mariano Alvira</a>.
This website is based on a design by <a href="mailto:pasky@suse.cz">Petr Baudis</a> for GIT which was 
based on a design by <a href="mailto:fonseca@diku.dk">Jonas Fonseca</a>
for the <a href="http://elinks.cz">ELinks homepage</a>.</p>


<hr />

<h2 id="links">Links</h2>

<p><a href="http://code.google.com/p/jcoap/">Jcoap</a> --- open source COAP-HTTP proxy

<p><a href="http://code.google.com/p/open-mc13224v">open-mc13224v</a> --- these guys are also writing free mc1322x code.

<p><a href="http://freaklabs.org/">Freaklabs.org </a> --- open source zigbee stack</a>

<p><a href="http://www.sics.se/contiki/">Contiki</a> --- the easy way to
do TCP/IP and wireless networks is to have someone else do them!

<p><a href="http://www.open-zb.net/">Open-ZB</a> --- open zigbee 

<p><a href="http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=MC13224V&fsrch=1"> Freescale </a> --- product page for the MC13224V

<p><a href="http://www.yagarto.de/index.html"> Yargarto </a> --- ARM toolchain for windows and mac.

<p><a href="http://apps.sourceforge.net/trac/linux-zigbee/">Linux 802.15.4</a> stack</a>

<p><a href="http://code.google.com/p/python-on-a-chip/">python-on-a-chip</a>

<p><a href="http://sourceforge.net/projects/libcoap/">Libcoap</a> - CoAP stack in C

<p><a href="https://addons.mozilla.org/en-US/firefox/addon/copper-270430/">Copper</a> - CoAP plugin for Firefox

<p><a href="http://people.inf.ethz.ch/mkovatsc/californium.php">Californium</a> - CoAP Java stack

<p><a href="http://coapy.sourceforge.net/">Coapy</a> - CoAP stack in Python

<p><a href="http://www.kunen.org/uC/gnu_tool.html"> http://www.kunen.org/uC/gnu_tool.html</a>

<h2>Older documentation --- may or may not be useful</h2>

<ul>
<li> <a href="./ubuntu.html">Debian and Ubuntu with OE setup guide</a> - building a MC13224v toolchain with OpenEmbedded on Ubuntu or Debian
</ul>

<!-- arm dev for windows, etc... -->
<!-- http://www.voti.nl/mkt/ -->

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
<!--  LocalWords:  TestTool GPIO nvm romimg bps hardcoded IP
 -->
