SECTIONS
{
  . = 0x00000000;

  .vectors 0x0 : {
    KEEP(*(.vectors))
  }

  .text : {
    *(.text*)
    *(.rodata*)
  }

  .data : {
    *(.data*)
  }

  .bss : {
    *(.bss*)
    *(COMMON)
  }
}

ENTRY(bootloader_main)
