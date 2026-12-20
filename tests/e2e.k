import std;
import vcs_patch from "..";

fn main() {
    let f: i64[4] = [10, 20, 30, 40];
    let ok = vcs_patch::apply_hunks(f[..], 1, 20, 2, 3);
    assert(ok.ok && ok.lines_after == 5);

    let bad = vcs_patch::apply_hunks(f[..], 1, 99, 1, 1);
    assert(!bad.ok && bad.rc == 2);
    assert(vcs_patch::patch_diagnostic(bad.rc) == "hunk_context_mismatch");
    assert(vcs_patch::patch_diagnostic(99) == "unknown_error");
    let e1 = vcs_patch::apply_hunks(f[..], 10, 20, 1, 1);
    assert(!e1.ok && e1.rc == 1);
    print("E2E OK");
}
