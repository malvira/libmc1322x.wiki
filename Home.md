Freescale MC1322x Series ARM7 802.15.4 Processor
================================================

The purpose of this site is to develop Open Source tools and hardware
for the Freescale
[MC13224V](http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=MC13224V)
and
[MC13226V](http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=MC13226V)
processor.

[Old Site](http://mc1322x.devl.org/index-old.html)

Guides and Documentation
------------------------

 * [[MC13224 Hardware Guide|hardware]]: list of MC13224 hardware and development kits available from a variety of vendors.

 * [[Linux and Windows Toolchain|toolchain]]: the preferred pre-built toolchain for Linux and Window from [Codesourcery](http://www.codesourcery.com)

 * [[OS X setup guide|mac]]: Instructions to quickly setup a working toolchain and openocd on OS X using [homebrew](http://mxcl.github.com/homebrew/). 
 * [[Getting started with libmc1322x|libmc1322x]]: how to build test programs and your own code using libmc1322x.
 * [[Beekit with Econotags Quickstart|beekit]]: steps to take to use BeeKit with Econotags.
 * [[OpenOCD|openocd]]: OpenOCD with mc13224v walkthrough
 * [[Setting up Eclipse and the Econotag|eclipse]]: how to setup OpenOCD, GDB, and Eclipse to use with the Econotag.
 * [[BBMC|bbmc]]: building and using the bbmc utility to erase and reset the mc13224 with FTDI controllers. 
 * [[Linux 802.15.4 Driver|linux802154-serialdev]]: Getting and Building the MC13224 Linux 802.15.4 Serial Driver Firmware.
 * [[Sniffing with Wireshark|wireshark]]: two ways to use wireshark with the mc13224v.
 * [[HOWTO setup a Contiki RPL network of econotags|rpl-tutorial]]: set up your Contiki RPL 6LowPAN of econotags 
 * [[HOWTO REST/CoAP|rest-tutorial]]: try out the Contiki COAP application layer 
 * [Early revision MC13224v datasheet](./wiki/files/MC1322xRM-r0.pdf): contains documentation that isn't present in later revisions.
 * [QuahogCon 2010 slides](./wiki/files/qc-2010.pdf): good overview of the MC1322x project and how to use the hardware.
 * [Boston Security Meetup slides](./wiki/files/bsm-2010.pdf): another talk about the  MC1322x project.
 * [Manual OS X Toolchain Instructions](https://gist.github.com/1854389): Building the toolchain from scratch for Mac OSX (Not Recommended)
 * [[libmc1322x Developers Guide]]: Code documentation and development.

Projects
--------

* [[Mobilize your econotag|https://github.com/contiki-os/contiki/wiki/Mobile-Econotag]]: Low power operation with Contiki/RPL and
Econotags
* [[Modify econotag with SMA connector|econotag-antenna-hack]]: hack off the PCB antenna and use an SMA connector instead: great way to test different antennas.
* [[Using Contiki and CoAP for a Wireless Key Fob for Your Car |projects-coap-fob]]: Wirelessly enable your car using ipv6 and AES encryption.

Software Packages
-----------------

The project currently contains the software packages described below:

[[libmc1322x|https://github.com/malvira/libmc1322x]]: Simple build system, library, and
test programs for mc13224v based hardware. Easy to include into your
own projects as a submodule to build stand-alone programs.

[[linux802154-serialdev|http://sourceforge.net/apps/trac/linux-zigbee/wiki/WikiStart]]
Firmware that implements the Linux 802.15.4 serial device driver.

QEMU
----

```
$ git clone git://git.devl.org/git/malvira/qemu.git
```

Very basic support for qemu. No peripherals yet, but you can load
images to address 0x00000000 and 0x00400000.

See
[README.qemu.mc1322x](http://git.devl.org/?p=malvira/qemu.git;a=blob;f=README.qemu.mc1322x;hb=refs/heads/mc1322x)
for details.

The machine does not support the NVM (onboard flash memory) which
might contain important factory calibration data. This would be very
nice to have.

Mailing List
------------

The mailing list for this project is
[mc1322x@devl.org](mailto:mc1322x@devl.org). Click here to
[subscribe](http://devl.org/cgi-bin/mailman/listinfo/mc1322x). View
the [archives](http://devl.org/pipermail/mc1322x).


Links
------

 * [Jcoap](http://code.google.com/p/jcoap/): open source COAP-HTTP proxy
 * [open-mc13224v](http://code.google.com/p/open-mc13224v): more open source mc1322x code
 * [Freaklabs.org](http://freaklabs.org/): open source zigbee stack
 * [Contiki](http://www.sics.se/contiki/): open source networking operating system
 * [Open-ZB](http://www.open-zb.net/): open zigbee 
 * [Freescale](http://www.freescale.com/webapp/sps/site/prod_summary.jsp?code=MC13224V&fsrch=1"): product page for the MC13224V
 * [Yargarto](http://www.yagarto.de/index.html"): ARM toolchain for windows and mac.
 * [Linux 802.15.4](http://apps.sourceforge.net/trac/linux-zigbee/): stack
 * [python-on-a-chip](http://code.google.com/p/python-on-a-chip/)
 * [Libcoap](http://sourceforge.net/projects/libcoap/): CoAP stack in C
 * [Copper](https://addons.mozilla.org/en-US/firefox/addon/copper-270430/): CoAP plugin for Firefox
 * [Californium](http://people.inf.ethz.ch/mkovatsc/californium.php): CoAP Java server
 * [Coapy](http://coapy.sourceforge.net/): CoAP stack in Python
 * [Kunen toolchain](http://www.kunen.org/uC/gnu_tool.html) Bare metal ARM toolchain
