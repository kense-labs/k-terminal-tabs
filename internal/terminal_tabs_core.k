namespace terminal_tabs_core;

fn wrap_index(v: i64, count: i64) -> i64 {
    return ((v % count) + count) % count;
}
