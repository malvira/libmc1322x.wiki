Hacking an SMA connector onto an Econotag
=========================================

Warning this can cause permanent damage to your econotag

Antenna Area
------------

### Econotag Antenna:
[![](./files/econotag-antenna-thumb.jpg)](./files/econotag-antenna.jpg)

This hack will be shown on a blank PCB as I'm going to remove the stock antenna completely.

Cut Here
--------

[![](./files/econotag-cut-thumb.jpg)](./files/econotag-cut.jpg)

Cut the antenna off right where the ground plane under the feed ends. You will lose access to the following pins: ADC0-1; VREF1,L,H; IO42, TXON, RXON, IO43.<

Add SMA connector
-----------------

[![](./files/econotag-cut-front-thumb.jpg)](./files/econotag-cut-front.jpg)

Add the SMA connector so that the center pin mates with the feed. Solder the center pin to the feed.</p>

This one from Digikey should be fine: [CONSMA002-ND](http://www.digikey.com/product-search/en?x=0&y=0&lang=en&site=us&KeyWords=CONSMA002-ND)

Solder the ground connection
----------------------------

[![](./files/econotag-cut-back-thumb.jpg)](./files/econotag-cut-back.jpg)

Solder some ground pins on the SMA to the ground plane on the econotag. For the configuration shown, doing this on the back side is best.
