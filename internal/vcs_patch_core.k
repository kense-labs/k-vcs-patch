namespace vcs_patch_core;

import std;

inline fn in_range(offset: i64, old_cnt: i64, total: i64) -> bool {
    return offset >= 0 && old_cnt > 0 && offset + old_cnt <= total;
}
