#!/bin/sh
imgs=`adb shell "ls /sdcard/DCIM/Camera" | awk '/^IMG_/ {print $0}'`;
#echo $imgs
for img in $imgs
do
  adb pull /sdcard/DCIM/Camera/${img};
done
