include $(sort $(wildcard $(BR2_EXTERNAL_EGLANTINEOS_PATH)/package/*/*.mk))

# Steam Deck firmware that Buildroot has no option for:
# OLED Wi-Fi/Bluetooth, and the Cirrus speaker amplifiers.
LINUX_FIRMWARE_FILES += \
	ath11k/QCA2066/hw2.1/* \
	qca/hpbtfw21.tlv qca/hpnv21* \
	cirrus/cs35l41*
