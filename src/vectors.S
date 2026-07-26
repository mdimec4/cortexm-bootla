    .syntax unified
    .cpu cortex-m3
    .thumb

    .section .vectors, "a", %progbits
    .align  2

    .global boot_vectors
boot_vectors:
    .word   0x20001000              @ initial MSP (adjust if needed)
    .word   (bootloader_main + 1)  @ reset handler in Thumb state


