namespace distributed_hlc;

import std;
import .internal.distributed_hlc_core;

struct HlcStamp {
    ok: bool = false,
    rc: i64  = 0,
    pt: i64  = 0,
    lc: i64  = 0,
}

inline fn hlc_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "negative HLC clock input"; }
    return "remote clock drift exceeds max_drift";
}

inline fn merge_timestamp(now_pt: i64, loc_pt: i64, loc_lc: i64, msg_pt: i64, msg_lc: i64, max_drift: i64) -> HlcStamp {
    if now_pt < 0 || loc_pt < 0 || loc_lc < 0 || msg_pt < 0 || msg_lc < 0 || max_drift < 0 {
        return HlcStamp { ok: false, rc: 1, pt: loc_pt, lc: loc_lc };
    }
    if abs(msg_pt - now_pt) > max_drift {
        return HlcStamp { ok: false, rc: 2, pt: loc_pt, lc: loc_lc };
    }
    let new_pt = distributed_hlc_core::max3(now_pt, loc_pt, msg_pt);
    var new_lc: i64 = 0;
    if new_pt == loc_pt && new_pt == msg_pt {
        new_lc = (if loc_lc > msg_lc { loc_lc } else { msg_lc }) + 1;
    } else if new_pt == loc_pt {
        new_lc = loc_lc + 1;
    } else if new_pt == msg_pt {
        new_lc = msg_lc + 1;
    } else {
        new_lc = 0;
    }
    return HlcStamp { ok: true, rc: 0, pt: new_pt, lc: new_lc };
}
