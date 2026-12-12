namespace async_cancel;

import std;

struct Tree { n: i64 = 0, parent: i64[256] = [-1; 256], status: i64[256] = [0; 256], deadline: i64[256] = [0; 256], notified: bool[256] = [false; 256] }
fn child(t: Tree&, parent: i64, deadline: i64) -> i64 {
    if parent < -1 || parent >= t.n || t.n == 256 { return -1; }
    let i = t.n; t.n += 1; t.parent[i] = parent; t.deadline[i] = deadline;
    if parent >= 0 && t.status[parent] == 2 { t.status[i] = 2; }
    return i;
}
fn finish(t: Tree&, i: i64, cancel: bool) -> bool {
    if i < 0 || i >= t.n { return false; }
    if t.status[i] != 0 { return false; }
    t.status[i] = if cancel { 2 } else { 1 };
    if cancel { for j in i + 1..t.n { let p = t.parent[j]; if p >= 0 && t.status[p] == 2 && t.status[j] == 0 { t.status[j] = 2; } } }
    return true;
}
fn expire(t: Tree&, now: i64) { for i in t.n { if t.deadline[i] > 0 && now >= t.deadline[i] { finish(t, i, true); } } }
fn take(t: Tree&, i: i64) -> i64 { if i < 0 || i >= t.n || t.notified[i] || t.status[i] == 0 { return 0; } t.notified[i] = true; return t.status[i]; }
