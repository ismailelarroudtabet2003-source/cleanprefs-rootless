THEOS_PACKAGE_SCHEME = rootless
TARGET := iphone:clang:latest:15.0

include $(THEOS)/makefiles/common.mk

BUNDLE_NAME = CleanPrefsPrefs

CleanPrefsPrefs_FILES = CPPRootListController.m
CleanPrefsPrefs_FRAMEWORKS = UIKit
CleanPrefsPrefs_PRIVATE_FRAMEWORKS = Preferences
CleanPrefsPrefs_INSTALL_PATH = /Library/PreferenceBundles

include $(THEOS_MAKE_PATH)/bundle.mk
