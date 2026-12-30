# Fleet briefs: decisions of 2026-12-23

Decided by Dan with `/thinkkit:decide-with-me`, one at a time, after the `sitrep` skill shipped
in thinkkit v0.14.0. The problem behind them: with many agents running at once, it is hard to
see what each is working on, how far along it is, and what it needs.

The pieces: `sitrep` (thinkkit) writes a five-line brief; sandy publishes it from each sandbox
([rappdw/sandy#744](https://github.com/rappdw/sandy/issues/744)); tidepool displays it
([rappdw/tidepool#59](https://github.com/rappdw/tidepool/issues/59)).

| # | Decision | Choice | Deciding reason |
|---|----------|--------|-----------------|
| 1 | What a brief belongs to | One per agent per sandbox (`<brief_dir>/claude.json`) | Sessions map one to one onto sandboxes, and it keeps sandy's read to fixed file names |
| 2 | Priority of sandy#744 | Next minor, as a minimal cut: directory, `brief_dir` marker field, `--print-briefs`. Helper split out | Smallest thing that makes the fleet view work |
| 3 | Briefs written without asking | Sandy installs `sitrep` by default and adds a standing instruction in `bypassPermissions` sessions, with a key to turn it off | Cheapest option that covers sessions not yet visited |
| 4 | Order of `tidepool list` | Reorder `list` only: `blocking`, then `waiting`, then the rest. A stale `blocking` brief sorts with the rest. Tabs are not reordered | Shows who needs attention first without moving tabs |
| 5 | Tab marks | One mark (`needs you`), for a fresh `blocking` brief only | With unprompted briefs, a second mark would sit on most tabs |

## Options not taken

1. Per named session, with names assigned by sandy. It needs changes in three repos before
   anything displays. It stays possible later as an addition.
2. The whole issue in one release; queue order behind the session-restore work; or holding until
   `sitrep` had been used by hand for a week.
3. Install only (a brief appears after the first `/sitrep` in a session); a Stop hook that sends
   the session back to refresh a stale brief; or leaving `sitrep` plugin-only. The Stop hook is
   the next step if briefs written by instruction turn out stale in practice.
4. Mark only with no reordering; or reordering tabs as well, which would reopen tidepool's D31.
5. Two marks (a quieter one for `when_convenient`); or no brief marks on tabs at all.

## What followed

- Recorded on the issues: a
  [comment on sandy#744](https://github.com/rappdw/sandy/issues/744#issuecomment-8006607231)
  and a
  [comment on tidepool#59](https://github.com/rappdw/tidepool/issues/59#issuecomment-8006607761).
- Sandy filed [#745](https://github.com/rappdw/sandy/issues/745) (the `sandy-brief` helper) and
  [#746](https://github.com/rappdw/sandy/issues/746) (default install and unprompted briefs).
- Sandy plans #744 for 2.17.0, not 2.16.0: 2.16.0 was already built, and it carries #728, which
  tidepool uses to detect the new command.
- thinkkit v0.14.1 gave the refresh rule a fixed section, "Keeping the file current", for
  sandy#746 to defer to.
- Sandy 2.17.0 shipped #744, #745 and #746, and thinkkit v0.14.2 moved `sitrep` to `sandy-brief`,
  keeping the direct write as the fallback.

## Still open

- Not decided by Dan: tidepool's suggestion-level detail that `needs you` replaces `waiting` in a
  tab title when both apply.
