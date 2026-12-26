mkdir prg_files
petcat -w2 -o src/c64-wifi-preexomizer.prg src/wifi-c64.bas
exomizer sfx basic -o prg_files/wifi-c64 src/c64-wifi-preexomizer.prg src/meatloaf-c64-screen-sys49152.prg
del src\c64-wifi-preexomizer.prg
petcat -w2 -l 1001 -o prg_files/wifi-vic20 src/wifi-vic20.bas
petcat -w3 -o prg_files/wifi-c16 src/wifi-c16.bas
petcat -w70 -o prg_files/wifi-c128 src/wifi-c128.bas
petcat -w2 -o prg_files/wifi src/wifi-loader.bas
petcat -w65 -o prg_files/wifi-mega65 src/wifi-mega65.bas
petcat -w65 -o prg_files/wifi-mega65-loader src/wifi-loader-mega65.bas
petcat -w2 -o prg_files/wifi-x16 src/wifi-x16.bas
7z a prg_files.zip prg_files/*
