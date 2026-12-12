import std;
import async_cancel from "..";

fn law(index: i64, expected: bool, actual: bool, post: bool) {
    print(index, " ", if expected { 1 } else { 0 }, " ", if actual { 1 } else { 0 }, " ", if post { 1 } else { 0 });
}
fn main() {
    for i in 256 { var t = async_cancel::Tree { .. }; async_cancel::child(t, -1, 0); async_cancel::child(t, 0, 0); var x = i; var p = 0; var c = 0;
        for step in 4 { let op = x % 4; x /= 4; async_cancel::finish(t, op / 2, op % 2 == 1);
            if op < 2 && p == 0 { p = 1 + op; if p == 2 && c == 0 { c = 2; } }
            if op >= 2 && c == 0 { c = op - 1; } }
        law(i, c == 2, t.status[1] == 2, async_cancel::take(t, 0) == p && async_cancel::take(t, 1) == c && async_cancel::take(t, 0) == 0 && async_cancel::take(t, 1) == 0); }
}
