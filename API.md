# async_cancel API

Namespace: `async_cancel`

## Types

- `struct Tree` — Cooperative cancellation and deadline tree (up to 256 nodes).

## Functions

- `reset(t: Tree&)` — Reset the tree to empty for reuse.
- `child(t: Tree&, parent: i64, deadline: i64) -> i64` — Add a child node under `parent` (`-1` for root) with optional positive `deadline`. Returns node index or `-1`.
- `finish(t: Tree&, i: i64, cancel: bool) -> bool` — Transition node `i` to completed (`1`) or cancelled (`2`). Cancelling propagates to all active descendants.
- `cancel_tree(t: Tree&, i: i64) -> bool` — Cancel node `i` and all active descendants.
- `expire(t: Tree&, now: i64)` — Cancel all active nodes whose positive deadline is `<= now` (and their descendants).
- `take(t: Tree&, i: i64) -> i64` — Consume the one-shot terminal notification (`1` completed, `2` cancelled, `0` if pending or already consumed).
- `status_of(t: Tree&, i: i64) -> i64` — Query node status (`0` active, `1` completed, `2` cancelled, `-1` invalid).
- `is_cancelled(t: Tree&, i: i64) -> bool` — Return `true` if node `i` is cancelled.
- `is_done(t: Tree&, i: i64) -> bool` — Return `true` if node `i` has reached a terminal state.
- `next_deadline(t: Tree&) -> i64` — Return the earliest positive deadline among active nodes, or `0` if none.
- `active_count(t: Tree&) -> i64` — Return the number of active nodes.
