import std;
import etl_debezium from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    let ops: u8[5] = [99, 114, 117, 100, 120];
    var idx: i64 = 0;
    for oi in 0..5 {
        let op = ops[oi];
        for hb in 0..2 {
            for ha in 0..2 {
                var exp = false;
                if oi <= 1 { exp = ha == 1; }
                else if oi == 2 { exp = hb == 1 && ha == 1; }
                else if oi == 3 { exp = hb == 1; }
                let wt = exp && oi == 3;
                let wv = if !exp { 0 } else if wt { 10 } else { 20 };
                let r = etl_debezium::unwrap_event(op, hb == 1, 10, ha == 1, 20);
                let post = if exp { r.rc == 0 && r.is_tombstone == wt && r.value == wv } else { r.rc > 0 && r.value == 0 };
                law(idx, exp, r.ok, post);
                idx += 1;
            }
        }
    }
}
