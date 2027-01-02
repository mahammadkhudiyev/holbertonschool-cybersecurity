#!/bin/bash
DIR="$1"
GROUP="$2"

mkdir -p "$DIR"
chgrp "$GROUP" "$DIR"
chmod u=rwx,g=rwxs,o=rxt "$DIR"
