#!/bin/sh
# Runs from the project root before compile/link.
echo "prebuild cwd=$PWD" > prebuild.marker
mkdir -p inc
echo "/* generated, do not check in */" > inc/Generated.h
