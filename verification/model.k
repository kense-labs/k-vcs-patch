import std;
import vcs_patch from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let f: i64[3] = [10, 20, 30];
    var idx: i64 = 0;
    for off in 0..4 {
        for exp_v in 0..2 {
            for nc in 0..3 {
                let want_old = if exp_v == 0 { 20 } else { 99 };
                let in_r = off < 3;
                let exp = in_r && f[off] == want_old;
                let r = vcs_patch::apply_hunks(f[..], off, want_old, 1, nc);
                let post = if exp { r.rc == 0 && r.lines_after == 3 - 1 + nc } else { r.rc > 0 && r.lines_after == 3 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
