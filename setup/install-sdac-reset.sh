#!/bin/sh
# uaccess must be tagged before 73-seat-late.rules applies ACLs, hence the 70- prefix.
set -e
rm -f /etc/udev/rules.d/99-sdac-reset.rules
install -Dm644 "$(dirname "$0")/70-sdac-reset.rules" /etc/udev/rules.d/70-sdac-reset.rules
udevadm control --reload
udevadm trigger --action=change --attr-match=idVendor=21b4 --attr-match=idProduct=0144
echo "done"
