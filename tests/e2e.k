import std;
import etl_debezium from "..";

fn main() {
    let r1 = etl_debezium::unwrap_event(99, false, 0, true, 42);
    assert(r1.ok && !r1.is_tombstone && r1.value == 42);
    let r2 = etl_debezium::unwrap_event(100, true, 42, false, 0);
    assert(r2.ok && r2.is_tombstone && r2.value == 42);

    let bad = etl_debezium::unwrap_event(117, false, 0, true, 99);
    assert(!bad.ok && bad.rc == 2);
    assert(etl_debezium::debezium_diagnostic(bad.rc) == "missing required before/after envelope payload");
    // edge coverage
    let r_upd = etl_debezium::unwrap_event(117, true, 10, true, 20);
    assert(r_upd.ok && !r_upd.is_tombstone && r_upd.value == 20);
    let e_op = etl_debezium::unwrap_event(63, true, 1, true, 2);
    assert(!e_op.ok && e_op.rc == 1 && etl_debezium::debezium_diagnostic(e_op.rc) == "unknown Debezium op code");
    print("E2E OK");
}
