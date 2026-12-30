#!/usr/bin/env bash
set -euxo pipefail

KVER=$(rpm -q kernel-core --qf '%{VERSION}-%{RELEASE}.%{ARCH}')

# The kmod requires this exact kernel, so a mismatch fails here.
dnf5 -y install \
    /akmods/common/broadcom-wl-*.rpm \
    /akmods/kmods/kmod-wl-"$KVER"-*.rpm \
    gparted \
    gsmartcontrol \
    ibus-speech-to-text

# Never publish an image whose kernel changed or can't load the driver.
test "$(rpm -q kernel-core --qf '%{VERSION}-%{RELEASE}.%{ARCH}')" = "$KVER"
depmod -a "$KVER"
modinfo -k "$KVER" wl
modprobe --set-version "$KVER" --show-depends wl
