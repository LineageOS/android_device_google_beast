#!/usr/bin/env -S PYTHONPATH=../../../tools/extract-utils python3
#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

from extract_utils.fixups_blob import (
    blob_fixup,
    blob_fixups_user_type,
)

from extract_utils.main import (
    ExtractUtils,
    ExtractUtilsModule,
)

namespace_imports = [
    'device/amlogic/gx-common/compat/drm',
    'vendor/amlogic/gx-common',
]

blob_fixups: blob_fixups_user_type = {
    'vendor/etc/init/tee-supplicant.rc': blob_fixup()
        .regex_replace('/vendor/lib/', '/vendor/lib/modules/'),
    'vendor/lib/libsecmem.so': blob_fixup()
        .add_needed('libsecmem_shim.so'),
}  # fmt: skip

module = ExtractUtilsModule(
    'beast',
    'google',
    blob_fixups=blob_fixups,
    namespace_imports=namespace_imports,
    add_firmware_proprietary_file=True,
)

if __name__ == '__main__':
    utils = ExtractUtils.device_with_common(module, '../amlogic/gx-common', module.vendor)
    utils.run()
