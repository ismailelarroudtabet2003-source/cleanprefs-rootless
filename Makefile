THEOS_PACKAGE_SCHEME = rootless
TARGET := iphone:clang:latest:15.0
INSTALL_TARGET_PROCESSES = Preferences

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = CleanPrefs

CleanPrefs_FILES = Tweak.x
CleanPrefs_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
SUBPROJECTS += CleanPrefsPrefs
include $(THEOS_MAKE_PATH)/aggregate.mk
