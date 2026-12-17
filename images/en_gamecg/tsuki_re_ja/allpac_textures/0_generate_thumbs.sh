#!/bin/bash
shopt -s nullglob
[ ! -d "thumb" ] && mkdir "thumb"
for File in *.png; do
	echo Processing: "$File"
	magick "$File" -resize 16.69% \
			-define png:exclude-chunk=date,time,tEXt,zTXt \
			"thumb/$File"
done
