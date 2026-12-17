#!/bin/bash
set -e
shopt -s nullglob

RAW_DIR="../allpac_raw"

if [ ! -d "$RAW_DIR" ]; then
	echo "Error: directory not found: $RAW_DIR" >&2
	exit 1
fi

count=0
for File in "$RAW_DIR"/*.jpg "$RAW_DIR"/*.JPG "$RAW_DIR"/*.jpeg "$RAW_DIR"/*.JPEG; do
	base="${File##*/}"
	name="${base%.*}"
	lowername="${name,,}"

	for candidate in "$name.png" "$lowername.png"; do
		if [ -f "$candidate" ]; then
			echo "Deletion: $candidate (thumb for $base from allpac_raw)"
			rm -f "$candidate"
			count=$((count + 1))
			break
		fi
	done
done

echo "Done. Files deleted: $count."