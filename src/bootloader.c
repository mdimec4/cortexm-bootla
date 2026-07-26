#include <stdint.h>

#define APP_PRESENT_MAGIC 0xB00710ADu
#define APP_FLASH_BASE  0x00020000u

static const uint32_t g_boot_flag = APP_PRESENT_MAGIC;

void bootloader_main(void);

void bootloader_main(void) {
    if (g_boot_flag != APP_PRESENT_MAGIC) {
        while (1) { }
    }

    uint32_t *vt = (uint32_t *)APP_FLASH_BASE;
    uint32_t app_initial_msp = vt[0];
    uint32_t app_reset_pc      = vt[1];
    

    __asm volatile (
            "cpsid i\n"
            "msr msp, %0\n"
            "isb\n"
            "bx %1\n"
            :        : "r"(app_initial_msp), "r"(app_reset_pc)
            : "memory"
    );

    while (1) { }
}

