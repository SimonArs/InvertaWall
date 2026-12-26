export TARGET = iphone:clang:15.6:13.0
export ARCHS = arm64 arm64e
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = InvertaWall
InvertaWall_FILES = Tweak.x
InvertaWall_CFLAGS = -fobjc-arc
InvertaWall_FRAMEWORKS = UIKit

include $(THEOS_MAKE_PATH)/tweak.mk

SUBPROJECTS += prefs
include $(THEOS_MAKE_PATH)/aggregate.mk