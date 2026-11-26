#!/bin/sh
# SPDX-FileCopyrightText: 2026 RiftWii contributors
# SPDX-License-Identifier: GPL-3.0-or-later
#
# Builds tools/save_list_check from the few RiftWii sources it needs: the
# Wii's own catalogue parser, which checks every list before it is
# published. Only these files, so a warning a newer compiler finds
# elsewhere in RiftWii can't stop the nightly list.
#
#   build_save_list_check.sh <riftwii checkout> <output binary>
set -eu
riftwii="$1"
out="$2"
c++ -std=c++17 -O2 -Wall -Wextra -I "$riftwii/include" \
    "$riftwii/tools/save_list_check.cpp" "$riftwii/src/net/savelist.cpp" \
    "$riftwii/src/data/emunand.cpp" "$riftwii/src/data/sharednand.cpp" -o "$out"
