#!/bin/bash
# SPDX-License-Identifier: GPL-2.0
#
# Generate GKI kernel and P11-specific kernel binaries

DEVICE_KERNEL_BUILD_CONFIG="private/devices/google/p11/build.config.p11" \
  DEVICE_BAZELRC_FILE="private/devices/google/p11/device.bazelrc" \
  DEVICE_BAZEL_BUILD_PARAMETERS="--config=p11" \
  DEVICE_BAZEL_DIST_TARGET="//private/devices/google/p11:sw5100_p11_dist" \
  BUILD_KERNEL=${BUILD_KERNEL:-0} \
  private/google-modules/soc/msm/scripts/build_mixed.sh "$@"
