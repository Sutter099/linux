# SPDX-License-Identifier: GPL-2.0

TEST_GEN_FILES := test_klp-call_getpid
KDIR ?= $(or $(O),$(KBUILD_OUTPUT),$(realpath ../../../..))
override KDIR := $(abspath $(KDIR))
export KDIR
ifneq (,$(wildcard $(KDIR)/Module.symvers))
ifneq ($(shell grep -s '^CONFIG_LIVEPATCH=y$$' $(KDIR)/include/config/auto.conf),)
TEST_GEN_MODS_DIR := test_modules
endif
endif
TEST_PROGS_EXTENDED := functions.sh
TEST_PROGS := \
	test-livepatch.sh \
	test-callbacks.sh \
	test-shadow-vars.sh \
	test-state.sh \
	test-ftrace.sh \
	test-sysfs.sh \
	test-syscall.sh \
	test-kprobe.sh

TEST_FILES := settings

include ../lib.mk
