namespace etl_debezium;

import std;
import .internal.etl_debezium_core;

struct UnwrappedRow {
    ok:           bool = false,
    rc:           i64  = 0,
    is_tombstone: bool = false,
    value:        i64  = 0,
}

inline fn debezium_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "unknown Debezium op code"; }
    return "missing required before/after envelope payload";
}

inline fn unwrap_event(op: u8, has_before: bool, before_val: i64, has_after: bool, after_val: i64) -> UnwrappedRow {
    if etl_debezium_core::is_create_or_read(op) {
        if !has_after { return UnwrappedRow { ok: false, rc: 2, .. }; }
        return UnwrappedRow { ok: true, rc: 0, is_tombstone: false, value: after_val };
    }
    if op == 117 && (!has_before || !has_after) {
        return UnwrappedRow { ok: false, rc: 2, .. };
    }
    if op == 117 {
        return UnwrappedRow { ok: true, rc: 0, is_tombstone: false, value: after_val };
    }
    if op == 100 {
        if !has_before { return UnwrappedRow { ok: false, rc: 2, .. }; }
        return UnwrappedRow { ok: true, rc: 0, is_tombstone: true, value: before_val };
    }
    return UnwrappedRow { ok: false, rc: 1, .. };
}
