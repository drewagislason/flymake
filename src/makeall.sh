#!/bin/bash -ev
# Build flymake from src/. Requires a sibling checkout of flylibc (../../flylibc).
# file2c must be on PATH if the embedded user guide needs to be regenerated
# (build it with: cd ../../flylibc/tools && make, then copy file2c into ~/bin).
# Honors CC if set, e.g. CC=clang ./makeall.sh
make -B
