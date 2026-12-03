#!/bin/sh
# Runs from the project root after flymake's built-in clean.
# Remove generated files that should not be checked in.
rm -f inc/Generated.h
rm -f prebuild.marker postbuild.marker
