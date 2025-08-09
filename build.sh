#!/bin/sh
CROSS=armv7m-linux-musleabi-
make -C .. sunxi_defconfig CROSS_COMPILE=${CROSS} ARCH=arm O=./sunxi_defconfig
make -C .. menuconfig CROSS_COMPILE=${CROSS} ARCH=arm O=./sunxi_defconfig
make -C .. zImage modules dtbs modules_prepare CROSS_COMPILE=${CROSS} ARCH=arm O=./sunxi_defconfig -j8

