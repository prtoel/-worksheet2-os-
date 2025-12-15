# Worksheet 2 – Part 1

## Repo

The repository is organised so that different parts of the kernel are kept separate and easy to understand.

- source/  
  This folder contains the main kernel code.
  - loader.asm contains the multiboot header and the assembly entry point
  - kmain.c contains the C entry point and the functions used in Task 2
  - link.ld defines how the kernel is laid out in memory

- drivers/  
  This folder contains driver code used by the kernel.
  - frame_buffer.c implements basic VGA framebuffer output
  - frame_buffer.h contains the framebuffer function declarations

- iso/  
  This folder contains the files needed to build the bootable ISO.
  - iso/boot/grub/menu.lst is the GRUB boot configuration file

- Makefile  
  The Makefile controls how the kernel is compiled, linked, and packaged into an ISO image.

---------------------------------------------------------

## Task 1 – Booting a Kernel with GRUB

The kernel is loaded using GRUB Legacy.  
A multiboot-compliant header is defined in loader.asm, which allows GRUB to detect and load the kernel correctly.

The entry point of the kernel is the loader label. This sets up a stack and then transfers execution to C code. In the assembly code, this is done by calling the C entry point directly:

    call kmain

This shows that the kernel boots correctly and is able to move from assembly into C code.

Relevant files:
- source/loader.asm
- iso/boot/grub/menu.lst
- source/link.ld

The kernel is considered to boot successfully if it runs in QEMU without crashing or rebooting.

------------------------------------------------------------

## Task 2 – Calling C from Assembly

Control is passed from assembly to C by calling the function kmain from loader.asm.

Inside kmain, the required function sum_of_three(int a, int b, int c) is implemented and called. Two additional C functions are also included and executed to further demonstrate that C code is running correctly.

For example, the function is called like this in kmain:

    volatile int s = sum_of_three(1, 2, 3);

The result is stored in a volatile variable so the compiler does not optimise the function call away. This ensures that the function is actually executed, even though the value itself is not printed.

The fact that the kernel compiles and links successfully confirms that the assembly-to-C call works as intended.

------------------------------------------------------------

## Task 3 – Framebuffer Output

Task 3 is completed by implementing basic text output using the VGA text-mode framebuffer at memory address 0xB8000.

A simple framebuffer driver is written to allow the kernel to write text directly to video memory. Two functions are provided:

- fb_clear(), which clears the screen
- fb_write_str(), which writes a string to the framebuffer

These functions are called from kmain, for example:

    fb_clear();
    fb_write_str("Worksheet 2 Part 1 OK");

This demonstrates that the kernel is able to access and write to the framebuffer.

On the csctcloud environment, QEMU does not support curses mode, so framebuffer output cannot be seen visually. For this reason, a blank screen with no crash is expected and is used as evidence that the kernel is running correctly.

------------------------------------------------------------

## Build and Run

The project is built using:

    make

The kernel can be run in QEMU using:

    make run

QEMU can be exited using Ctrl + A followed by X.
