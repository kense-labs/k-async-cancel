import std;
import async_cancel from "..";

fn main() {
    var t = async_cancel::Tree { .. }; let a = async_cancel::child(t, -1, 50); let b = async_cancel::child(t, a, 0); async_cancel::expire(t, 50); assert(!async_cancel::finish(t, a, true) && !async_cancel::finish(t, b, false)); assert(async_cancel::take(t, b) == 2 && async_cancel::take(t, b) == 0);
    print("E2E OK");
}
