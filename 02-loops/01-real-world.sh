#!/bin/bash

for file in /home/ubuntu/*.txt
do
	cp "$file" /backup/
	echo "Copied: $file"
done
