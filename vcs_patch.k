namespace vcs_patch;

import std;
import .internal.vcs_patch_core;

struct PatchOut {
    ok:          bool = false,
    rc:          i64  = 0,
    lines_after: i64  = 0,
}

inline fn patch_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "hunk_range_out_of_bounds"; }
    if rc == 2 { return "hunk_context_mismatch"; }
    return "unknown_error";
}

inline fn apply_hunks(lines: const i64[:], offset: i64, expected_old: i64, old_cnt: i64, new_cnt: i64) -> PatchOut {
    if !vcs_patch_core::in_range(offset, old_cnt, lines.len) || new_cnt < 0 {
        return PatchOut { ok: false, rc: 1, lines_after: lines.len };
    }
    if lines[offset] != expected_old {
        return PatchOut { ok: false, rc: 2, lines_after: lines.len };
    }
    return PatchOut { ok: true, rc: 0, lines_after: lines.len - old_cnt + new_cnt };
}
