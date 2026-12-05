#![no_std]
#![no_main]

use uefi::prelude::*;

#[entry]
fn main() -> Status {
    // If this program starts, it will stay here forever.
    loop {}
}

#[panic_handler]
fn panic(_: &core::panic::PanicInfo) -> ! {
    loop {}
}