#!/bin/sh -x

dtb_file=""

while [ $# -gt 0 ]; do
	case "$1" in
		-d)
			# Check if the next argument exists and is not another flag
			if [ -n "$2" ] && [ "${2#-}" = "$2" ]; then
				dtb_file="$2"
				shift
			else
				echo "Error: Missing or invalid filename after -d flag"
				exit 1
			fi
			;;
		*)
			;;
	esac
	shift
done

if [ -n "$dtb_file" ]; then
	echo "dtb file provided : $dtb_file"
else
	echo "No dtb file provided with -d flag"
	exit 1
fi

mkdir -p $TARGET_DIR/boot/dtb/ti
mkdir -p $TARGET_DIR/lib/firmware/ti-connectivity

cp $BINARIES_DIR/Image $TARGET_DIR/boot
cp $BINARIES_DIR/$dtb_file $TARGET_DIR/boot/dtb/ti
cp $BUILD_DIR/ti-k3-boot-firmware-*/ti-ipc/am62dxx/ipc_rpmsg_echo.mcu-r5f0_0.release.strip.out $TARGET_DIR/lib/firmware/am62d-mcu-r5f0_0-fw
cp $BUILD_DIR/ti-k3-boot-firmware-*/ti-ipc/am62dxx/dsp_edgeai_c7x_1_release_strip.out $TARGET_DIR/lib/firmware/am62d-c71_0-fw
cp $BUILD_DIR/ti-k3-boot-firmware-*/ti/pcm6240/pcm6240-2dev-reg.bin $TARGET_DIR/lib/firmware/
cp $BUILD_DIR/ti-k3-boot-firmware-*/ti-connectivity/* $TARGET_DIR/lib/firmware/ti-connectivity/
