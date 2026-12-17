#!/bin/bash
shopt -s nullglob
for File in *.JPG; do
	outname="${File%.*}.png"
	lowername="${outname,,}"
	echo Processing: "$File"
	magick "$File" -colorspace RGB -resize 16.69% -colorspace sRGB \
			-define png:exclude-chunk=date,time,tEXt,zTXt \
			"../allpac_textures/$lowername"
done
