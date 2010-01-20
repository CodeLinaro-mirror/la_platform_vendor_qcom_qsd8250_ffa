.PHONY : all
all: appsboot.mbn

appsboot.mbn :
	cd boot && $(MAKE)
	cd ../legacy && $(MAKE)
	cd boot/tools && $(MAKE)
	boot/tools/mkheader-8x50 ../legacy/usbloader/usbloader appsboothd.mbn
	cat appsboothd.mbn ../legacy/usbloader/usbloader > $@
