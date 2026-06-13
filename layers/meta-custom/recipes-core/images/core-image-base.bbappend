# Ensure wifi/bluetooth features are available
DISTRO_FEATURES:append = " wifi bluetooth"

# Install wpa_supplicant and the Raspberry Pi Zero 2 W firmware
IMAGE_INSTALL:append = " \
    example \
    wpa-supplicant \
    openssh openssh-sshd openssh-sftp-server \
"

SYSTEMD_AUTO_ENABLE:append = " systemd-networkd.service systemd-networkd-wait-online.service"
