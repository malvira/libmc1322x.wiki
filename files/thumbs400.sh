#!/bin/sh

rm *thumb.jpg

for i in *.jpg; do convert -thumbnail 400 $i `basename $i .jpg`-thumb.jpg; done

