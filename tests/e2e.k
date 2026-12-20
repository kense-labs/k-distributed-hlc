import std;
import distributed_hlc from "..";

fn main() {
    let r = distributed_hlc::merge_timestamp(10, 10, 2, 10, 5, 3);
    assert(r.ok && r.pt == 10 && r.lc == 6);
    let r2 = distributed_hlc::merge_timestamp(12, 10, 2, 10, 5, 3);
    assert(r2.ok && r2.pt == 12 && r2.lc == 0);

    let bad = distributed_hlc::merge_timestamp(10, 10, 0, 20, 0, 3);
    assert(!bad.ok && bad.rc == 2);
    assert(distributed_hlc::hlc_diagnostic(bad.rc) == "remote clock drift exceeds max_drift");
    print("E2E OK");
}
