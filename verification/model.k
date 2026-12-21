import std;
import async_cancel from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    var t = async_cancel::Tree { .. };
    for i in 256 {
        async_cancel::reset(t);
        async_cancel::child(t, -1, 40);
        async_cancel::child(t, 0, 20);
        var x = i;
        var p = 0;
        var c = 0;
        for step in 4 {
            let op = x % 4;
            x /= 4;
            async_cancel::finish(t, op / 2, op % 2 == 1);
            if op < 2 && p == 0 {
                p = 1 + op;
                if p == 2 && c == 0 { c = 2; }
            }
            if op >= 2 && c == 0 { c = op - 1; }
        }
        let exp_active = (if p == 0 { 1 } else { 0 }) + (if c == 0 { 1 } else { 0 });
        let exp_dl = if c == 0 { 20 } else { if p == 0 { 40 } else { 0 } };
        law(i, c == 2, async_cancel::is_cancelled(t, 1),
            async_cancel::status_of(t, 0) == p
            && async_cancel::is_done(t, 1) == (c != 0)
            && async_cancel::active_count(t) == exp_active
            && async_cancel::next_deadline(t) == exp_dl
            && async_cancel::take(t, 0) == p
            && async_cancel::take(t, 1) == c
            && async_cancel::take(t, 0) == 0
            && async_cancel::take(t, 1) == 0);
    }
    async_cancel::reset(t);
    let r = async_cancel::child(t, -1, 50);
    let c1 = async_cancel::child(t, r, 0);
    async_cancel::expire(t, 50);
    law(256, true, async_cancel::is_cancelled(t, c1),
        async_cancel::active_count(t) == 0 && async_cancel::next_deadline(t) == 0 && !async_cancel::cancel_tree(t, r));
}
