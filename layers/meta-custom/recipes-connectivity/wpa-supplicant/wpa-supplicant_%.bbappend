# Look for files in our layer's files/ directory
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# Add our config file to the recipe's sources
SRC_URI += "file://wpa_supplicant-wlan0.conf"

# Ask systemd integration to enable the service at boot
SYSTEMD_SERVICE:${PN} = "wpa_supplicant@wlan0.service"
SYSTEMD_AUTO_ENABLE = "enable"

# Install the config into /etc/wpa_supplicant/wpa_supplicant-wlan0.conf
do_install:append() {
    install -d ${D}${sysconfdir}/wpa_supplicant
    install -m 0644 ${WORKDIR}/wpa_supplicant-wlan0.conf ${D}${sysconfdir}/wpa_supplicant/wpa_supplicant-wlan0.conf
}

# Create the netdev group
inherit useradd
USERADD_PACKAGES = "${PN}"
GROUPADD_PARAM:${PN} = "netdev"
