# building and running amiga assembly language on linux

## fs-uae

### install 

install from apt (enable contrib repo)
apt install fs-uae

### run

fs-uae --kickstart_file ./kick.rom 

#### mac

/Applications/FS-UAE.app/Contents/MacOS/fs-uae fsuae/config.fs-uae

get mouse back with fn-f12-G

## vbcc / vasm

https://royal.owl.de/~frank/vbcc/docs/vasm.pdf

### install

see http://www.ibaug.de/vbcc/vbcc_linux_arm.tar.gz
download arm binaries (for linux vm on mac)

### build

vasm -Fhunkexe -o helloworld helloworld.s

## links

https://www.reaktor.com/articles/crash-course-to-amiga-assembly-programming

# Plan

## 1. No coplist setup, change background colour

Write the setup registers directly, simply change the background colour, click to exit

## 2. coplist setup, change background colour

Same as 1. but use a coplist to set up the registers

## 3. show a sprite

## 4. move a sprite using interrupt

## 5. use the blitter to draw a rectangle and have the sprite move over the top of it
