import std;
import terminal_tabs from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}

fn main() {
    var idx: i64 = 0;
    for cnt_i in 0..2 {
        for cur in 0..3 {
            for rel in 0..2 {
                for arg_i in 0..4 {
                    let cnt = if cnt_i == 0 { 0 } else { 3 };
                    let arg = if arg_i == 0 { -1 } else if arg_i == 1 { 0 } else if arg_i == 2 { 2 } else { 4 };
                    let exp = cnt > 0 && cur < cnt && (rel == 1 || (arg >= 0 && arg < cnt));
                    let r = terminal_tabs::switch_tab(cnt, cur, rel == 1, arg);
                    let post = if exp {
                        let ea = if rel == 1 { ((cur + arg) % cnt + cnt) % cnt } else { arg };
                        r.rc == 0 && r.active == ea && r.active >= 0 && r.active < cnt
                    } else {
                        r.rc > 0
                    };
                    law(idx, exp, r.ok, post);
                    idx += 1;
                }
            }
        }
    }
}
