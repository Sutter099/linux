#!/bin/sh
# SPDX-License-Identifier: GPL-2.0
#
# Probe for libraries and create header files to record the results. Both C
# header files and Makefile include fragments are created.

OUTPUT_H_FILE=local_config.h_gen
OUTPUT_MKFILE=local_config.mk

tmpdir=
cleanup()
{
    trap '' HUP INT TERM
    if [ -n "$tmpdir" ]; then
        rm -rf -- "$tmpdir"
    fi
}
trap cleanup 0
trap 'exit 129' HUP
trap 'exit 130' INT
trap 'exit 143' TERM

tmpdir=$(mktemp -d) || exit 1
tmpfile_c=$tmpdir/probe.c
tmpfile_o=$tmpdir/probe.o

# liburing
echo "#include <sys/types.h>"        > "$tmpfile_c"
echo "#include <liburing.h>"        >> "$tmpfile_c"
echo "int func(void) { return 0; }" >> "$tmpfile_c"

$CC $CFLAGS -c "$tmpfile_c" -o "$tmpfile_o" >/dev/null 2>&1

if [ -f "$tmpfile_o" ]; then
    echo "#define LOCAL_CONFIG_HAVE_LIBURING 1"  > $OUTPUT_H_FILE
    echo "IOURING_EXTRA_LIBS = -luring"          > $OUTPUT_MKFILE
else
    echo "// No liburing support found"          > $OUTPUT_H_FILE
    echo "# No liburing support found, so:"      > $OUTPUT_MKFILE
    echo "IOURING_EXTRA_LIBS = "                >> $OUTPUT_MKFILE
fi
