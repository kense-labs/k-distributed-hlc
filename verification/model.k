import std;
import distributed_hlc from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for now in 4..6 {
        for mpt in 2..8 {
            for mlc in 1..3 {
                let lpt: i64 = 5;
                let llc: i64 = 1;
                let exp = abs(mpt - now) <= 2;
                let r = distributed_hlc::merge_timestamp(now, lpt, llc, mpt, mlc, 2);
                let gt_loc = r.pt > lpt || (r.pt == lpt && r.lc > llc);
                let gt_msg = r.pt > mpt || (r.pt == mpt && r.lc > mlc);
                let ge_now = r.pt >= now;
                let post = if exp { r.rc == 0 && gt_loc && gt_msg && ge_now } else { r.rc > 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
