namespace async_cancel;

import std;

struct Tree { n: i64 = 0, parent: i64[256] = [-1; 256], status: i64[256] = [0; 256], deadline: i64[256] = [0; 256], notified: bool[256] = [false; 256] }

inline fn reset(t: Tree&) {
    t.n = 0;
}

inline fn child(t: Tree&, parent: i64, deadline: i64) -> i64 {
    if parent < -1 || parent >= t.n || t.n >= 256 { return -1; }
    let i = t.n & 255;
    t.n += 1;
    t.parent[i] = parent;
    t.deadline[i] = deadline;
    t.notified[i] = false;
    t.status[i] = if parent >= 0 && t.status[parent & 255] == 2 { 2 } else { 0 };
    return i;
}

inline fn finish(t: Tree&, i: i64, cancel: bool) -> bool {
    if i < 0 || i >= t.n || i >= 256 { return false; }
    if t.status[i] != 0 { return false; }
    t.status[i] = if cancel { 2 } else { 1 };
    if cancel {
        for j in i + 1..t.n {
            let jj = j & 255;
            let p = t.parent[jj];
            if p >= 0 && t.status[p & 255] == 2 && t.status[jj] == 0 {
                t.status[jj] = 2;
            }
        }
    }
    return true;
}

inline fn cancel_tree(t: Tree&, i: i64) -> bool {
    return finish(t, i, true);
}

inline fn expire(t: Tree&, now: i64) {
    for i in t.n {
        let ii = i & 255;
        if t.status[ii] == 0 && t.deadline[ii] > 0 && now >= t.deadline[ii] {
            finish(t, ii, true);
        }
    }
}

inline fn take(t: Tree&, i: i64) -> i64 {
    if i < 0 || i >= t.n || i >= 256 || t.notified[i] || t.status[i] == 0 { return 0; }
    t.notified[i] = true;
    return t.status[i];
}

inline fn status_of(t: Tree&, i: i64) -> i64 {
    if i < 0 || i >= t.n || i >= 256 { return -1; }
    return t.status[i];
}

inline fn is_cancelled(t: Tree&, i: i64) -> bool {
    if i < 0 || i >= t.n || i >= 256 { return false; }
    return t.status[i] == 2;
}

inline fn is_done(t: Tree&, i: i64) -> bool {
    if i < 0 || i >= t.n || i >= 256 { return false; }
    return t.status[i] != 0;
}

inline fn next_deadline(t: Tree&) -> i64 {
    var best = 0;
    for i in t.n {
        let ii = i & 255;
        if t.status[ii] == 0 {
            let d = t.deadline[ii];
            if d > 0 && (best == 0 || d < best) {
                best = d;
            }
        }
    }
    return best;
}

inline fn active_count(t: Tree&) -> i64 {
    var c = 0;
    for i in t.n {
        if t.status[i & 255] == 0 {
            c += 1;
        }
    }
    return c;
}
