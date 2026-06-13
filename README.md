# A Base Yocto Image for Raspberry Pi Zero 2 W

This repo builds a base yocto image for the Raspberry Pi Zero 2 W configured to include systemd, ssh, and automatically connect to the wifi network defined in `yocto-ccbase/layers/meta-custom/recipes-connectivity/wpa-supplicant/files/wpa_supplicant-wlan0.conf`.

## Build Environment Setup with `kas`

This repository is configured to use `kas` for setting up the Yocto build environment. The configuration is split across multiple YAML files to promote reusability and clarity.

- `kas-base.yml`: Defines the core layers (`poky`, `meta-openembedded`, `meta-raspberrypi`) and sets up shared directories for downloads (`DL_DIR`) and shared state cache (`SSTATE_DIR`) to accelerate builds.
- `kas-custom.yml`: This is the main entry point. It includes the BSP configuration, adds our local `meta-custom` layer, and sets the target machine to `raspberrypi0-2w`.

### How to Build

1.  **Install `kas`:**
    If you don't have `kas` installed, you can install it via pip:

    ```sh
    pip install kas
    ```

2.  **Install yocto build dependencies**

    ```
    sudo apt-get install -y build-essential chrpath cpio debianutils diffstat file gawk gcc git iputils-ping libacl1 liblz4-tool locales python3 python3-git python3-jinja2 python3-pexpect python3-pip python3-subunit socat texinfo unzip wget xz-utils zstd
    ```

3.  **Start the build:**
    Use the `kas build` command with the main configuration file to start the build process. This will fetch all the necessary layers and start building the `core-image-base` image for the Raspberry Pi Zero 2 W.

    ```sh
    kas build kas-custom.yml
    ```

    The build artifacts will be located in `yocto-ccbase/build/tmp/deploy/images/raspberrypi0-2w`.
