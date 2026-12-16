# SPDX-License-Identifier: GPL-2.0-only
# Makefile for kexec tests

top_srcdir = ../../../..
include $(top_srcdir)/scripts/subarch.include
ARCH_PROCESSED := $(shell echo $(or $(ARCH),$(SUBARCH)) | sed -e s/i.86/x86/ -e s/x86_64/x86/)

include ../lib.mk

ifeq ($(ARCH_PROCESSED),x86)
TEST_PROGS := test_kexec_load.sh test_kexec_file_load.sh
TEST_FILES := kexec_common_lib.sh

include ../../../scripts/Makefile.arch

ifeq ($(IS_64_BIT)$(ARCH_PROCESSED),1x86)
TEST_PROGS += test_kexec_jump.sh
TEST_GEN_PROGS := $(OUTPUT)/test_kexec_jump
all: $(TEST_GEN_PROGS)
endif
else ifneq (,$(filter $(ARCH_PROCESSED),powerpc ppc64le))
# The upstream tests support 64-bit little-endian PowerPC only.
IS_PPC64LE := $(strip $(if $(filter ppc64le,$(ARCH_PROCESSED)),y,\
	$(shell $(CC) $(CFLAGS) -dM -E -x c /dev/null 2>/dev/null | \
	awk '/__powerpc64__/ { powerpc64 = 1 } \
	     /__BYTE_ORDER__ __ORDER_LITTLE_ENDIAN__/ { little_endian = 1 } \
	     END { if (powerpc64 && little_endian) print "y" }')))
ifeq ($(IS_PPC64LE),y)
TEST_PROGS := test_kexec_load.sh test_kexec_file_load.sh
TEST_FILES := kexec_common_lib.sh
endif
endif

