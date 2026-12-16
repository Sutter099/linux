# SPDX-License-Identifier: GPL-2.0
# Copyright (c) 2026 NVIDIA CORPORATION & AFFILIATES

TESTMODS_DIR := $(realpath $(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
KDIR ?= $(or $(O),$(KBUILD_OUTPUT),$(realpath $(TESTMODS_DIR)/../../../../..))
override KDIR := $(abspath $(KDIR))
export KDIR

obj-m += scx_enq_blocked_test.o

all:
ifneq ($(wildcard $(KDIR)/Module.symvers),)
	+$(Q)$(MAKE) -C $(KDIR) M=$(TESTMODS_DIR) modules
endif

clean:
ifneq ($(wildcard $(KDIR)/Makefile),)
	+$(Q)$(MAKE) -C $(KDIR) M=$(TESTMODS_DIR) clean
endif
