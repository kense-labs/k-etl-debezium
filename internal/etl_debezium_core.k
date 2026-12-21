namespace etl_debezium_core;

import std;

// 'c'=99, 'r'=114, 'u'=117, 'd'=100
inline fn is_create_or_read(op: u8) -> bool {
    return op == 99 || op == 114;
}
