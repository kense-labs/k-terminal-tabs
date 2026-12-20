import std;
import terminal_tabs from "..";

fn main() {
    let r = terminal_tabs::switch_tab(4, 0, true, -1);
    assert(r.ok && r.active == 3);

    let bad = terminal_tabs::switch_tab(4, 0, false, 5);
    assert(!bad.ok && bad.rc == 2);
    assert(terminal_tabs::tabs_diagnostic(bad.rc) == "tab_index_out_of_range");

    let abs_r = terminal_tabs::switch_tab(4, 3, false, 1);
    assert(abs_r.ok && abs_r.active == 1);
    assert(terminal_tabs::tabs_diagnostic(0) == "ok");
    assert(terminal_tabs::tabs_diagnostic(1) == "invalid_tab_bar");
    assert(terminal_tabs::tabs_diagnostic(2) == "tab_index_out_of_range");
    assert(terminal_tabs::tabs_diagnostic(99) == "unknown_error");
    let cov_r_1 = terminal_tabs::switch_tab(0, 0, true, -1);
    assert(!cov_r_1.ok && cov_r_1.rc == 1);
    print("E2E OK");
}
