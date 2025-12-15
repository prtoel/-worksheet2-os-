CC = gcc
AS = nasm
LD = ld

CFLAGS  = -m32 -ffreestanding -nostdlib -fno-builtin -Wall -Wextra
ASFLAGS = -f elf32
LDFLAGS = -melf_i386 -T source/link.ld

OBJECTS = source/loader.o source/kmain.o drivers/frame_buffer.o

all: os.iso

source/loader.o: source/loader.asm
	$(AS) $(ASFLAGS) $< -o $@

source/kmain.o: source/kmain.c
	$(CC) $(CFLAGS) -c $< -o $@

drivers/frame_buffer.o: drivers/frame_buffer.c drivers/frame_buffer.h
	$(CC) $(CFLAGS) -c drivers/frame_buffer.c -o drivers/frame_buffer.o

kernel.elf: $(OBJECTS)
	$(LD) $(LDFLAGS) $(OBJECTS) -o kernel.elf

os.iso: kernel.elf
	cp kernel.elf iso/boot/kernel.elf
	genisoimage -R \
		-b boot/grub/stage2_eltorito \
		-no-emul-boot \
		-boot-load-size 4 \
		-A os \
		-input-charset utf8 \
		-quiet \
		-boot-info-table \
		-o os.iso \
		iso

run: os.iso
	qemu-system-i386 -nographic -boot d -cdrom os.iso -m 32

run-curses: os.iso
	qemu-system-i386 -curses \
		-monitor telnet::45454,server,nowait \
		-boot d \
		-cdrom os.iso \
		-m 32 \
		-no-reboot \
		-no-shutdown

clean:
	rm -f source/*.o drivers/*.o kernel.elf os.iso
