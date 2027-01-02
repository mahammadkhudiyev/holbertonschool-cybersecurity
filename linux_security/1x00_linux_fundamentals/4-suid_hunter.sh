#!/bin/bash
find "${1:-/usr/bin}" -type f -perm -4000 2>/dev/null
