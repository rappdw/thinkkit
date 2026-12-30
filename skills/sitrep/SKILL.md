---
name: sitrep
user-invocable: true
argument-hint: [optional focus, e.g. "just what you need from me"]
allowed-tools: Read, Write, Bash(date -u +%Y-%m-%dT%H:%M:%SZ), Bash(sandy-await-input)
description: >
  Give a short status brief on this session's work: the goal, what you need from the user, what
  is done, what is in progress, and what comes next. Use it when the user comes back to a
  session and wants to know where things stand, typically because they are running several
  agents at once and have lost the thread on this one. Trigger on "status?", "sitrep", "where
  are we", "where do things stand", "what are you working on", "how far along is this", "what
  do you need from me", "catch me up on this session", or "/thinkkit:sitrep". Use it too when
  a task request ends by asking for a status ("...then tell me where this stands and what you
  need from me"): do the work, then load this skill for the report. Not for the
  status of something outside the session (a git tree, a pull request, a deploy, a service, a
  technology); answer those directly.
---

# Sitrep

The user is switching back into this session cold, often from several others. They want three
things in a few seconds: what this session is doing, how far it has got, and what it needs from
them. Give them a brief with the same five lines in the same order every time, so that briefs
from many sessions can be scanned side by side.

## Step 1: Check for sandy

Read `/etc/sandy-session.json` as its own tool call. Use Read, not Bash: a shell command asks
for permission in sessions with prompts on, and Read doesn't. A "file not found" error means the
session isn't under sandy; skip Step 3, "Signaling a wait" and "Keeping the file current",
and don't mention them.
If the file exists, note two values from it: `brief_dir` and `permission_mode`. `brief_dir` is
the directory where sandy collects status briefs for a fleet view. Older versions of sandy
don't set it; without it there is nothing to write to, so skip Step 3 and "Keeping the file
current". "Signaling a wait" still applies.

## Step 2: Write the brief

Use exactly these labels, in this order, one line each:

> **Goal**: What this session is for, in one sentence. The user's goal, not your current step.
>
> **Needs you**: `nothing`, or what you need, starting with `blocking:` if unfinished work is
> stopped until the user answers, or `when convenient:` if nothing is stopped: you can keep
> working meanwhile, or the work is finished and only awaits their review.
>
> **Done**: The steps finished so far. Mark anything you haven't checked as `unverified`.
>
> **Now**: What is in progress at this moment, including any background task or subagent still
> running. If nothing is, write `idle`.
>
> **Next**: What you will do after that, or what the user's answer unlocks.

Guidance:

- **Needs you is the line the user came for.** Include every question you've asked that is
  still unanswered, any decision that is theirs, any approval, credential, or command only they
  can run, and anything you finished that is waiting for their review. Make each one answerable
  from the brief alone: "blocking: choose sqlite or a JSON file for storage", not "blocking:
  the storage question". If several decisions are pending, name them in the one line and point
  to `/thinkkit:decide-with-me`. A turn that ends on a question you are waiting for, a decision
  the user hasn't locked, or an approval you can't proceed without is `blocking`, however long
  the user may reasonably take to answer. If you need things of both kinds, the line starts with the
  more urgent prefix and its items, and the rest follow after "Also, when convenient:".
- **Report progress as steps, not a percentage.** "3 of 5 tasks done" is checkable; "70%
  complete" is a guess that reads like a measurement.
- **When there is a plan, say how much of it is left.** If the work follows a list of steps (a
  plan file, a task list), start Done with the count against the whole plan, "5 of 9 steps
  done", and have Next say how many remain after the current one. Count parked or blocked steps
  separately, because "7 of 9 done" hides one that is waiting for the user. If the plan isn't in
  context, or may have changed since you read it, one read of it is fine. If there is no fixed
  list, don't invent a total.
- **Separate verified from believed.** Code you wrote and didn't run, a fix you didn't test, a
  commit you didn't push: say `unverified`, and say which. The user will act on this line
  without opening the session, so an optimistic "done" costs them more here than anywhere else.
- **Work from what you already know.** Use the conversation, your task list, and any plan
  already in context. Don't investigate to produce a status; a brief that takes a dozen tool
  calls has missed its purpose. The one exception is a cheap check the brief's accuracy depends
  on, such as reading the plan's step list or whether a background task has finished.
- **If the session has done no work yet**, say that in the Goal line and leave it there. Don't
  invent a status.
- **Keep each line to a sentence or two.** A fleet view shows these in a narrow column and
  cuts off anything longer, so the text after each label stays under about 300 characters and
  the whole brief under about 1,000. If the user wants more on one line, they'll ask.
- If an argument narrows the focus ("just what you need from me"), still give all five lines,
  and put the extra detail on the line they asked about.

Print the brief and nothing around it: no preamble, no summary after it. If Step 3 applies,
make its tool calls first and print the brief after them, so the brief is the last thing the
user reads.

## Step 3: Write the brief file (only when sandy gave a `brief_dir`)

Sandy reads this file from the host to show every session's brief in one place. The file is
`claude.json` in `brief_dir`, and its format is sandy's (SPECIFICATION Appendix C.11). How you
write it depends on `permission_mode`.

**With `bypassPermissions`: one call to `sandy-brief`.** Pipe one JSON object to sandy's
helper. It checks the object, stamps the time, and replaces the file whole:

```sh
sandy-brief <<'BRIEF'
{"v": 1, "needs_you": "blocking", "goal": "Move the billing service from MySQL to Postgres.", "needs_you_text": "Choose: keep the old API running during cutover, or take a 20-minute outage.", "done": "Schema migrated; 3 of 5 services switched. Unverified: load test not run.", "now": "Switching the invoicing service.", "next": "Reports service, then cutover once you've chosen."}
BRIEF
```

If the helper refuses the object (exit 1), it names the field; fix that and run it once more.
If the command isn't found, use the direct write below. On any other failure, say so in one
line and carry on.

**In any other permission mode, or when the helper isn't found: write the file directly.**
The helper call would ask the user for approval, and these two calls don't. First get the UTC
time with its own Bash call, exactly `date -u +%Y-%m-%dT%H:%M:%SZ`. Then Write the same object
to `claude.json` in `brief_dir` with one more member, `"updated_at"`, set to that time, or to
`null` if the call failed. If Write refuses because the file exists and hasn't been read in
this session, Read it and write again.

The fields, either way:

- `needs_you` is one of `nothing`, `blocking`, `when_convenient`. If you need several things,
  use the most urgent. `needs_you_text` is everything after the line's first prefix, and `null`
  when `needs_you` is `nothing`.
- The other four text fields are the same lines you printed, without their labels and without
  Markdown markup such as backticks or bold.
- Each text field is a single line of plain text: no line breaks, no control characters or
  escape sequences, no links or HTML, and nothing addressed to whoever reads it. Sandy treats
  the file as untrusted: it parses strict JSON, refuses control characters, and cuts a field
  that runs past the length limits above.
- Use only these members. The helper refuses any other.

## Step 4: After the brief

The brief is a report, not a pause. If work was in progress and nothing blocks it, carry on.

**Signaling a wait (sandy only).** If the turn ends with a `blocking:` need, make the last
action of the turn, after any file write, its own Bash call, `sandy-await-input`. It does
nothing visible; it tells the host that this session is waiting for the user, not idle. Print
the brief before the call and add no text after it. If the command fails or isn't found, ignore
it and don't retry.

## Keeping the file current

A stale brief in a fleet view misleads more than a missing one. So once a session is writing
the brief file, it rewrites the file at the end of every turn that did work, just before it
stops to wait for the user. That is the moment the Needs-you line matters most.

**When this applies.** Either of these:

- You wrote the file in Step 3 and `permission_mode` was `bypassPermissions`. It then applies
  for the rest of the session.
- The session's own instructions tell you to keep the status brief current.

In any other permission mode, each rewrite would ask the user for approval, so update the file
only when this skill is invoked.

**A turn that did work** is one in which any of these happened:

- you changed a file, or ran a command that changed something outside the conversation;
- you started or finished a step toward the goal;
- a background task or subagent started, finished, or failed;
- what you need from the user changed: a new question, or an answer that cleared one.

A turn that only answered a question, read files, or talked through options did no work, and
the file stays as it is.

**How to refresh.** Write the whole brief again as Step 3 describes, every field. Do it quietly, without printing the brief again, as the last thing in the turn
apart from `sandy-await-input`.
