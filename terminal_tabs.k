namespace terminal_tabs;

import std;
import .internal.terminal_tabs_core;

struct TermTabResult {
    ok:     bool = false,
    rc:     i64  = 0,
    active: i64  = 0,
}

inline fn tabs_diagnostic(rc: i64) -> const u8[:] {
    if rc == 0 { return "ok"; }
    if rc == 1 { return "invalid_tab_bar"; }
    if rc == 2 { return "tab_index_out_of_range"; }
    return "unknown_error";
}

inline fn switch_tab(count: i64, cur: i64, relative: bool, arg: i64) -> TermTabResult {
    if count <= 0 || cur < 0 || cur >= count {
        return TermTabResult { ok: false, rc: 1, .. };
    }
    if relative {
        let next = ((cur + arg) % count + count) % count;
        return TermTabResult { ok: true, rc: 0, active: next };
    }
    if arg < 0 || arg >= count {
        return TermTabResult { ok: false, rc: 2, active: cur };
    }
    return TermTabResult { ok: true, rc: 0, active: arg };
}
