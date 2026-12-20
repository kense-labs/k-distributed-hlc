namespace distributed_hlc_core;

import std;

fn max3(a: i64, b: i64, c: i64) -> i64 {
    var m = if a > b { a } else { b };
    return if c > m { c } else { m };
}
