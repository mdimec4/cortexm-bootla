CC=arm-none-eabi-gcc
CFLAGS=-O0 -g -ffreestanding -nostdlib -nostartfiles -mcpu=cortex-m3 -mthumb
LDFLAGS=

all: bootloader.bin app.bin

bootloader.elf: src/bootloader.c src/vectors.S bootloader.ld
	$(CC) $(CFLAGS) -T bootloader.ld src/bootloader.c src/vectors.S -o $@

app.elf: src/app.c src/app_vectors.S app.ld
	$(CC) $(CFLAGS) -T app.ld  src/app.c src/app_vectors.S -o $@

bootloader.bin: bootloader.elf
	arm-none-eabi-objcopy -O binary $< $@

app.bin: app.elf
	arm-none-eabi-objcopy -O binary $< $@

clean:
	rm -f *.elf *.bin
