# Kernel source for HyperOS 3 on Samsung Galaxy M23 5G (SM-M236B, m23xq)

The ROM uses Samsung's kernel 4.19.152 from firmware M236BXXSEEZB1 with two small changes. This repository contains the kernel source and those changes only, not the ROM.

## Files

- `hyperos-m23xq.patch`: the two changes as a source patch
- `KERNEL_CHANGES.txt`: what was changed in the kernel binary and why
- [Releases](../../releases): Samsung's original source archives, unmodified, from https://opensource.samsung.com

## How to get the full source

1. Unpack the kernel source from `SM-M236B_14_Opensource.zip` (base, M236BXXS9EYB1).
2. Unpack `SM-M236B_14_Opensource_M236BXXSEEZB1_M236BXXSEEZB2.zip` and copy its files over the base.
3. In the kernel folder run `patch -p1 < hyperos-m23xq.patch`.

Build instructions are in Samsung's archives. The kernel in the ROM was patched as a binary, not rebuilt from this source.

The boot image also contains [Magisk](https://github.com/topjohnwu/Magisk) (GPL-3.0).

## License

GPL-2.0, same as the Linux kernel.
