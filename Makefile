TARGET := iphone:clang:latest:14.0
ARCHS = arm64

include $(THEOS)/makefiles/common.mk

LIBRARY_NAME = TelegramGate
TelegramGate_FILES = TelegramGate.m
TelegramGate_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/library.mk
