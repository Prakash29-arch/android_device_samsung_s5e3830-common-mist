//
// SPDX-FileCopyrightText: 2026 Langsdorff
// SPDX-License-Identifier: Apache-2.0
//

#include <cutils/native_handle.h>

namespace vendor {
namespace graphics {

class ExynosGraphicBufferMeta {
  public:
    static int get_video_subview_metadata_fd(const native_handle_t* hnd, int& fd);
};

// the stock exynos 850 codec2 blobs import this, the stock library only returns 0 and leaves fd alone
int ExynosGraphicBufferMeta::get_video_subview_metadata_fd(const native_handle_t*, int&) {
    return 0;
}

}  // namespace graphics
}  // namespace vendor
