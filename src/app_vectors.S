    .syntax unified
    .cpu cortex-m3
    .thumb

    .section .vectors, "a", %progbits
    .align 2

    .global app_vectors
app_vectors:
    .word  0x20001000          @ app initial MSP (must be valid RAM address in QEMU)
    .word  (app_entry + 1)    @ reset handler address in Thumb
