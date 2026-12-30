# Kernel source for HyperOS 3 on Samsung Galaxy M23 5G (SM-M236B, m23xq)

The ROM uses Samsung's kernel 4.19.152 from firmware M236BXXSEEZB1 with the changes below. This repository contains the kernel source and those changes only, not the ROM.

This branch describes **Beta 2**. For Beta 1 see commit `408b6dc`.

## Files

- `hyperos-m23xq.patch`: all source changes against Samsung's source
- `m23xq_hyperos.config`: kernel configuration
- `build.sh`: the build command
- `KERNEL_CHANGES.txt`: what was changed and why
- [Releases](../../releases): Samsung's original source archives, unmodified, from https://opensource.samsung.com

## Build

1. Unpack `Kernel.tar.gz` from `SM-M236B_14_Opensource.zip` (base, M236BXXS9EYB1).
2. Unpack `M236BXXSEEZB1_Kernel.tar.gz` from `SM-M236B_14_Opensource_M236BXXSEEZB1_M236BXXSEEZB2.zip` and copy its files over the base.
3. In the kernel folder run `patch -p1 < hyperos-m23xq.patch`.
4. Get the toolchains from https://android.googlesource.com: clang `r377782d` (10.0.6) and `aarch64-linux-android-4.9`.
5. Run `build.sh` with `SRC`, `OUT`, `CLANG` and `GCC` set.

## Credits

- [Aflaungos](https://github.com/Aflaungos/android_kernel_samsung_sm7225_testing) (mrsiri on XDA) for the touch and proximity commits
- Samsung for the kernel source

## License

GPL-2.0, same as the Linux kernel.
