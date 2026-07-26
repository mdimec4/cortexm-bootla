SECTIONS
{
  . = 0x00020000;

  .vectors : ALIGN(4) {
    KEEP(*(.vectors))
  }

  .text : ALIGN(4) {
    *(.text*)
    *(.rodata*)
  }

  .data : ALIGN(4) {
    *(.data*)
  }

  .bss : ALIGN(4) {
    *(.bss*)
    *(COMMON)
  }
}

ENTRY(app_entry)

