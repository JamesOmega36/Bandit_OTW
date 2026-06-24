#!/bin/bash

# Repeatedly check and decode data.txt until it's plain ASCII text
# without any hex dump prefixes like "00000000:".

while :; do
    if file data.txt | grep -q "ASCII" && ! grep -q "00000000:" data.txt; then
        # If it's a plain ASCII file and not a hex dump, print last field from each line.
        awk '{print $NF}' data.txt
        break

    elif file data.txt | grep -q "ASCII"; then
        # If it's ASCII but contains hex dump (xxd format), reverse it back to binary.
        xxd -r data.txt tmp
        mv tmp data.txt

    elif file data.txt | grep -q "gzip"; then
        # If it's a gzip-compressed file, decompress it.
        mv data.txt data.gz
        gzip -d data.gz
        mv data data.txt

    elif file data.txt | grep -q "bzip2"; then
        # If it's a bzip2-compressed file, decompress it.
        mv data.txt data.bz2
        bzip2 -d data.bz2
        mv data data.txt

    elif file data.txt | grep -q "tar"; then
        # If it's a tar archive, extract it and rename extracted file to data.txt.
        mv data.txt data.tar
        tar --transform 's|.*|data.txt|' -xf data.tar
        rm data.tar
    fi
done