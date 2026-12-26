#!/bin/sh
set -e
export THEOS="$HOME/Tweaks/theos"

make clean
cp control.rootful control
make package FINALPACKAGE=1

make clean
cp control.rootless control
make package FINALPACKAGE=1 THEOS_PACKAGE_SCHEME=rootless