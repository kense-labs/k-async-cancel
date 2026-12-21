import std;
import async_cancel from "..";

fn main() {
    var t = async_cancel::Tree { .. };
    let a = async_cancel::child(t, -1, 50);
    let b = async_cancel::child(t, a, 30);
    assert(async_cancel::active_count(t) == 2);
    assert(async_cancel::next_deadline(t) == 30);
    assert(!async_cancel::is_done(t, a) && !async_cancel::is_cancelled(t, b));
    assert(async_cancel::status_of(t, a) == 0 && async_cancel::status_of(t, 99) == -1);

    async_cancel::expire(t, 30);
    assert(async_cancel::is_cancelled(t, b) && !async_cancel::is_done(t, a));
    assert(async_cancel::next_deadline(t) == 50);
    assert(async_cancel::active_count(t) == 1);

    async_cancel::expire(t, 50);
    assert(!async_cancel::finish(t, a, true) && !async_cancel::finish(t, b, false));
    assert(async_cancel::take(t, b) == 2 && async_cancel::take(t, b) == 0);
    assert(async_cancel::next_deadline(t) == 0 && async_cancel::active_count(t) == 0);

    async_cancel::reset(t);
    let r = async_cancel::child(t, -1, 0);
    let c1 = async_cancel::child(t, r, 100);
    assert(async_cancel::cancel_tree(t, r));
    assert(async_cancel::is_cancelled(t, r) && async_cancel::is_cancelled(t, c1));
    assert(async_cancel::status_of(t, c1) == 2 && async_cancel::is_done(t, c1));
    print("E2E OK");
}
