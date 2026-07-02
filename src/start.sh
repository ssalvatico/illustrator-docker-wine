#!/bin/bash
export WINEPREFIX=/home/user/.wine
export DISPLAY=:0

wine explorer /desktop=illustrator,1024x768 "Z:\\app\\IllustratorCC17\\IllustratorCC64.exe" -no-splash -no-verify
