Texas Instuments AM62D-EVM Test and Development Board

Description
===========

This configuration will build a complete image for the TI AM62D-EVM
board using TI sources.

How to Build
============

Select the default configuration for the target:

For non-RT linux build
$ make ti_release_am62d_evm_defconfig

For RT linux build
$ make ti_release_am62d_evm_rt_defconfig

Optional: modify the configuration:

$ make menuconfig

IMPORTANT: make sure to use the tiboot3 firmware that match with the TI
K3 SoC boot ROM (tiboot3-am62ax-{gp/hs-fs/hs}-*.bin) used on the board.

HS-FS should be the default for all TI AM6x devices.

Build:

$ make

To copy the resulting output image file to an SD card use dd:

$ dd if=output/images/sdcard.img of=/dev/sdX bs=1M

How to Run
==========

Insert the SD card into the AM62D-EVM board and power it up. The system
should come up. The serial console is on main_uart0 (ttyS2, 115200n8).
