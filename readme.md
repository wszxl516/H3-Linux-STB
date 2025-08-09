# COSMO VISTA TV BOX Firmware

- Build Kernel

```bash
    CROSS=armv7m-linux-musleabi-
    mkdir sunxi_defconfig && cd sunxi_defconfig
    make -C .. sunxi_defconfig CROSS_COMPILE=${CROSS} ARCH=arm O=./sunxi_defconfig
    make -C .. menuconfig CROSS_COMPILE=${CROSS} ARCH=arm O=./sunxi_defconfig
    make -C .. zImage modules dtbs modules_prepare CROSS_COMPILE=${CROSS} ARCH=arm O=./sunxi_defconfig -j8
    #arch/arm/boot/zImage drivers/staging/rtl8723bs/r8723bs.ko
```

- Build u-boot

```bash
    make O=orangepi_pc_plus_defconfig ARCH=arm CROSS_COMPILE=arm-none-eabi- -j8 
```

- Flash u-boot to mmc

```bash
    dd if=u-boot-sunxi-with-spl.bin of=/dev/mmcblk2 bs=1024 seek=8 conv=fsync
```

- IR Remote Control

```bash
    pacman -S v4l-utils
    ir-keytable  -p nec -w /etc/rc_keymaps/protocols/h3mbox.toml
    echo 1 > /sys/class/leds/ir\:status/brightness #Red led on
    echo 0 > /sys/class/leds/ir\:status/brightness #Green led on
```

- bluetooth not work
