# SPDX-License-Identifier: GPL-2.0-or-later

CFLAGS += $(KHDR_INCLUDES)
CFLAGS += -Wall -O2 -g $(TOOLS_INCLUDES)
TEST_GEN_PROGS := openat2_test resolve_test rename_attack_test emptypath_test

LOCAL_HDRS += helpers.h

include ../../lib.mk

# gcc requires -static-libasan in order to ensure that Address Sanitizer's
# library is the first one loaded. However, clang already statically links the
# Address Sanitizer if -fsanitize is specified. Therefore, simply omit
# -static-libasan for clang builds.
# By default, sanitizers are disabled to prevent allocator aborts on architectures
# with non-standard virtual address space layouts (e.g. RISC-V sv39/sv48).
# Enable with SANITIZER=1 or ENABLE_SANITIZER=1.
ifeq ($(or $(SANITIZER),$(ENABLE_SANITIZER)),1)
SANITIZER_CFLAGS := -fsanitize=address -fsanitize=undefined
ifeq ($(shell $(CC) $(CFLAGS) -dM -E -x c /dev/null 2>/dev/null | \
	grep -q '__clang__' && echo y),)
    SANITIZER_CFLAGS += -static-libasan
endif

# Build without the sanitizers when the toolchain cannot link them.
ifeq ($(shell echo 'int main(void) { return 0; }' | $(CC) $(CFLAGS) \
	$(SANITIZER_CFLAGS) $(LDFLAGS) -x c - -o /dev/null >/dev/null 2>&1 && \
	echo y),y)
CFLAGS += $(SANITIZER_CFLAGS)
endif
endif
