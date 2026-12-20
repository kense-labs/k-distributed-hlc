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
    // edge coverage
    let e_neg = distributed_hlc::merge_timestamp(-1, 10, 0, 10, 0, 3);
    assert(!e_neg.ok && e_neg.rc == 1 && distributed_hlc::hlc_diagnostic(e_neg.rc) == "negative HLC clock input");
    let r_msg = distributed_hlc::merge_timestamp(10, 9, 2, 11, 4, 3);
    assert(r_msg.ok && r_msg.pt == 11 && r_msg.lc == 5);
    print("E2E OK");
}
