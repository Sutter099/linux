TESTMODS_DIR := $(realpath $(dir $(abspath $(lastword $(MAKEFILE_LIST)))))
KDIR ?= $(or $(O),$(KBUILD_OUTPUT),$(realpath $(TESTMODS_DIR)/../../../../..))
override KDIR := $(abspath $(KDIR))
export KDIR

obj-m += test_klp_atomic_replace.o \
	test_klp_callbacks_busy.o \
	test_klp_callbacks_demo.o \
	test_klp_callbacks_demo2.o \
	test_klp_callbacks_mod.o \
	test_klp_kprobe.o \
	test_klp_livepatch.o \
	test_klp_mod_patch.o \
	test_klp_mod_target.o \
	test_klp_shadow_vars.o \
	test_klp_state.o \
	test_klp_state2.o \
	test_klp_state3.o \
	test_klp_syscall.o

# Skip compilation unless the kernel build has generated its symbol versions.
modules:
ifneq ($(wildcard $(KDIR)/Module.symvers),)
ifneq ($(shell grep -s '^CONFIG_LIVEPATCH=y$$' $(KDIR)/include/config/auto.conf),)
	$(Q)$(MAKE) -C $(KDIR) modules KBUILD_EXTMOD=$(TESTMODS_DIR)
endif
endif

# A kernel Makefile is sufficient for cleaning external module artifacts.
clean:
ifneq ($(wildcard $(KDIR)/Makefile),)
	$(Q)$(MAKE) -C $(KDIR) clean KBUILD_EXTMOD=$(TESTMODS_DIR)
endif
