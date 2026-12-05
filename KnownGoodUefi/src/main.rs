#![no_std]
#![no_main]

use uefi::prelude::*;

#[entry]
fn main() -> Status {
    loop {}
}

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! {
    loop {}
}