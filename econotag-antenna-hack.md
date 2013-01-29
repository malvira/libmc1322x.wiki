<?xml version="1.0" encoding="iso-8859-1" ?> <!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.1//EN"
        "http://www.w3.org/TR/xhtml1/DTD/xhtml1-strict.dtd">
<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en">
<head>
    <title>
Hacking antenna connector on to econotag
</title>
    
<meta name="google-site-verification" content="v0f77rQveaDsFoqiBLkdsFkBxLTfaz4JeGpVPVHqpnM" /> <meta name="description" content="MC1322x" /> <meta name="author" content="Mariano Alvira" /> <meta http-equiv="reply-to" content="mar@devl.org" /> <meta http-equiv="content-language" content="en" /> <meta http-equiv="content-type" content="text/html; charset=iso-8859-1" /> <link type="text/css" rel="stylesheet" media="screen" href="stylesheets/screen.css" /> <link type="text/css" title="Default" rel="stylesheet" media="screen" href="stylesheets/screen-default.css" /> <link type="text/css" title="Gitweb Gray" rel="alternate stylesheet" media="screen" href="stylesheets/screen-gitweb-gray.css" /> <link type="text/css" title="Blue" rel="alternate stylesheet" media="screen" href="stylesheets/screen-blue.css" /> <link type="text/css" title="Green" rel="alternate stylesheet" media="screen" href="stylesheets/screen-green.css" /> <link rel="icon" href="favicon.png" type="image/png" />
</head>

<body>

<h1>
Hacking an SMA connector onto an Econotag
</h1>

<h2>
Antenna Area
</h2>

<p>
<p>Econotag Antenna:</p>
<a href="./files/econotag-antenna.jpg"><img src="./files/econotag-antenna.jpg" width="25%"></a>
<p>
<p>This hack will be shown on a blank PCB as I'm going to remove the stock antenna completely.</p>
<h2>
Cut Here
</h2>

<a href="./files/econotag-cut.jpg"><img src="./files/econotag-cut.jpg" width="25%"></a>
<p>
<p>Cut the antenna off right where the ground plane under the feed ends. You will lose access to the following pins: ADC0-1; VREF1,L,H; IO42, TXON, RXON, IO43.</p>
<h2>
Add SMA connector
</h2>

<a href="./files/econotag-cut-front.jpg"><img src="./files/econotag-cut-front.jpg" width="25%"></a>
<p>
<p>Add the SMA connector so that the center pin mates with the feed. Solder the center pin to the feed.</p>
<h2>
Solder the ground connection
</h2>

<a href="./files/econotag-cut-back.jpg"><img src="./files/econotag-cut-back.jpg" width="25%"></a>
<p>
<p>Solder some ground pins on the SMA to the ground plane on the econotag. For the configuration shown, doing this on the back side is best.</p>
<div class="footer">
    
<span class="menu"> This page is maintained by Mariano Alvira. Please email me at <a href="mailto:mar@devl.org">mar@devl.org</a> with patches, suggestions and comments. </span>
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


