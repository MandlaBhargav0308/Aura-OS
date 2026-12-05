@echo off
cls

echo ==========================================
echo           AuraOS Build System
echo ==========================================
echo.

echo [1/4] Building Bootloader...
cargo build -p boot
if errorlevel 1 goto fail

echo.
echo [2/4] Copying EFI...
copy /Y target\aarch64-unknown-uefi\debug\boot.efi image\EFI\BOOT\BOOTAA64.EFI >nul

echo.
echo [3/4] Starting QEMU...
"C:\Program Files\qemu\qemu-system-aarch64.exe" ^
-M virt ^
-cpu cortex-a72 ^
-m 1024 ^
-drive if=none,file=fat:rw:image,format=raw,id=hd0 ^
-device virtio-blk-device,drive=hd0 ^
-bios "C:\Program Files\qemu\share\edk2-aarch64-code.fd"

goto end

:fail
echo.
echo Build Failed!
pause

:end