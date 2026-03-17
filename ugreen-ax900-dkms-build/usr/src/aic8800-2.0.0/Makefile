# Top-level Makefile for DKMS build
# DKMS calls make in the subdirectories directly via dkms.conf

KDIR ?= /lib/modules/$(shell uname -r)/build
KVER ?= $(shell uname -r)

all:
	$(MAKE) -C aic_load_fw KDIR=$(KDIR)
	$(MAKE) -C aic8800_fdrv KDIR=$(KDIR)

clean:
	$(MAKE) -C aic_load_fw clean
	$(MAKE) -C aic8800_fdrv clean

install:
	$(MAKE) -C aic_load_fw install KVER=$(KVER)
	$(MAKE) -C aic8800_fdrv install KVER=$(KVER)

uninstall:
	$(MAKE) -C aic_load_fw uninstall KVER=$(KVER)
	$(MAKE) -C aic8800_fdrv uninstall KVER=$(KVER)
