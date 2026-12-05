@echo off
cd /d "%~dp0"

"C:\Program Files\qemu\qemu-system-aarch64.exe" ^
-machine virt ^
-cpu cortex-a72 ^
-m 2048 ^
-bios "C:\Program Files\qemu\share\edk2-aarch64-code.fd" ^
-drive if=none,file=fat:rw:image,format=raw,id=hd0 ^
-device virtio-blk-device,drive=hd0 ^
-serial stdio