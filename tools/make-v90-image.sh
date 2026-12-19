#!/bin/sh
# Turn a MiyooCFW SD card image into one that is preset for the PowKiddy V90.
#
# It does on a PC what the firstboot menu does when you choose "Powkiddy V90":
#   - writes CONSOLE_VARIANT=v90 to console.cfg on the boot partition, so u-boot
#     loads the V90 keypad driver (L2/R2 included) and the ST7789S screen driver
#     from the very first power-on;
#   - copies suniv-f1c100s-miyoo-4bit.dtb over suniv-f1c100s-miyoo.dtb
#     (4-bit SD card bus, as firstboot does for the V90).
# The rest of the first boot setup (license, partition expansion, ...) still runs.
# Only the FAT boot partition is changed; no root rights or loop devices are needed.
#
# Needs: sfdisk (util-linux), mtools, fsck.fat (dosfstools)
# Usage: tools/make-v90-image.sh <input.img> <output.img>

set -eu

if [ $# -ne 2 ]; then
	echo "usage: $0 <input.img> <output.img>" >&2
	exit 1
fi

IN=$1
OUT=$2

for tool in sfdisk mcopy mtype fsck.fat; do
	command -v "$tool" >/dev/null 2>&1 || { echo "missing tool: $tool" >&2; exit 1; }
done

[ -f "$IN" ] || { echo "no such file: $IN" >&2; exit 1; }
[ "$IN" != "$OUT" ] || { echo "output must differ from input" >&2; exit 1; }

cp --sparse=always "$IN" "$OUT"

# first partition is the FAT "boot" partition
START=$(sfdisk -d "$OUT" | sed -n 's/.*start= *\([0-9]*\).*/\1/p' | head -n 1)
SIZE=$(sfdisk -d "$OUT" | sed -n 's/.*size= *\([0-9]*\).*/\1/p' | head -n 1)
[ -n "$START" ] && [ -n "$SIZE" ] || { echo "could not read the partition table of $OUT" >&2; exit 1; }
OFFSET=$((START * 512))

export MTOOLS_SKIP_CHECK=1
P="$OUT@@$OFFSET"

# sanity check: this must be a MiyooCFW boot partition
mtype -i "$P" ::/console.cfg >/dev/null
mtype -i "$P" ::/suniv-f1c100s-miyoo-4bit.dtb >/dev/null

TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

printf 'CONSOLE_VARIANT=v90\n##DO_NOT_REMOVE_THIS_LINE##\n' > "$TMP/console.cfg"
mcopy -o -i "$P" "$TMP/console.cfg" ::/console.cfg

mcopy -n -i "$P" ::/suniv-f1c100s-miyoo-4bit.dtb "$TMP/4bit.dtb"
mcopy -o -i "$P" "$TMP/4bit.dtb" ::/suniv-f1c100s-miyoo.dtb

# verify
dd if="$OUT" of="$TMP/boot.vfat" bs=512 skip="$START" count="$SIZE" status=none
fsck.fat -n "$TMP/boot.vfat" >/dev/null
mtype -i "$P" ::/console.cfg | grep -qx 'CONSOLE_VARIANT=v90'
mcopy -n -i "$P" ::/suniv-f1c100s-miyoo.dtb "$TMP/check.dtb"
cmp -s "$TMP/4bit.dtb" "$TMP/check.dtb"

echo "done: $OUT is preset for PowKiddy V90"
