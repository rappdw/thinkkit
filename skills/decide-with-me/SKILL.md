---
name: decide-with-me
user-invocable: true
argument-hint: [decisions to walk through — or blank to use the ones pending in this conversation]
allowed-tools: Read, Write, Glob, Grep, Bash(sandy-await-input)
description: >
  Walk the user through pending decisions one at a time. For each: the details, the real
  options, and a recommendation; iterate as long as the user wants; lock it only when they say
  "go", then carry it forward and move to the next. Use when work is blocked on choices that are
  the user's to make and they want to work through them deliberately rather than answer a pile
  of questions at once. Trigger on phrases like "walk me through the decisions", "walk me
  through the N decisions you need", "I need details, options and a recommendation", "one
  decision at a time", "I'll say go when I've decided", "let's go through these one by one", or
  "decide-with-me".
---

# Decide With Me

When work reaches choices that belong to the user, the usual failure is to put every open
question in one message. The user answers each one briefly, the nuance gets lost, and a later
answer quietly contradicts an earlier one. This skill slows that down on purpose. For each
decision, give the details, the real options, and a recommendation. Let the user iterate as long
as they want. Lock the decision only when they say **go**, and apply each locked decision to the
ones that follow.

The user is the decider. Your job is to make each decision easy to make well: clear framing,
honest options, and a recommendation that takes a position.

## Step 1: Build the docket

**Check for sandy.** Once, before anything else, check whether `/etc/sandy-session.json`
exists. Make this its own tool call with Glob (pattern `sandy-session.json`, path `/etc`) or
Read, and don't combine it with anything else. Don't use Bash for it: a shell command asks for
permission in sessions with prompts on, and these two tools don't. No match, or a "file not
found" error, means the session isn't under sandy. The result tells you whether "Signaling the
wait" below applies.

**Source the decisions.** Use the argument if one was given. Otherwise, use the decisions
pending in this conversation: questions you've asked, forks you're blocked on, and choices you
flagged for the user. If you can't find any, ask what needs deciding.

**Separate real decisions from defaults.** If a choice has an obvious conventional answer, it is
not a decision. List it as a default ("I'll assume X unless you object") instead of spending a
round on it. If two questions are really one choice, merge them. If one question hides two
separate choices, split it.

**Order them.** Put a decision first if it constrains the others. After that, put the costliest
and hardest-to-reverse decisions first.

**Present the docket briefly** as a numbered list with one line per decision, plus any defaults
you're assuming. Explain the order only if it isn't obvious. Then go straight into Decision 1
in the same message. Don't wait for the user to approve the docket; they can reorder it at any
time.

## Step 2: Present one decision

Use this shape:

> ### Decision N of M: <short name>
>
> **What's being decided:** One sentence.
>
> **Context:** Why it matters, what it affects later, the constraints that apply, and any
> locked decision that bears on it. Be specific: use real file paths, numbers, config, and
> code. Read the workspace to ground this instead of speaking in generalities.
>
> **Options:**
>
> **A. <name>.** How it works, concretely. *Pros:* ... *Cons:* ... *Cost / reversibility:* ...
>
> **B. <name>.** ...
>
> **Recommendation:** Option X. Give the deciding reason in a sentence or two.
> **Confidence:** high / medium / low. **What would change my mind:** the specific fact or
> preference that would flip the recommendation.
>
> Questions, pushback, or **go** to lock X.

Guidance:

- Give **2–4 options**, and make them real. Don't add weak options just to make the
  recommendation look good. Include "defer" or "do nothing" when it's actually viable.
- When the decision is about code, config, or commands, show what each option actually looks
  like with a short snippet. Seeing the options side by side is often what settles it.
- **Always recommend.** "It depends" is not a recommendation. Say what it depends on, then say
  what you'd pick given what you know now.
- **Stop after one decision.** Don't preview the next decision in the same message. End the
  turn as described in "Signaling the wait" below.
- Present decisions in prose. Don't use a multiple-choice question widget; it cuts off the
  back-and-forth this skill is built for.

## Step 3: Iterate

Stay on the current decision until the user says go. There's no round limit, and you should
never push toward "go."

- Answer questions directly. If an answer needs facts, look them up in the workspace instead of
  guessing.
- If new information changes your recommendation, say so explicitly: "That moves me from A to
  B, because ...". Don't hold onto a recommendation the facts no longer support.
- Don't switch just because the user pushed back, either. If you still think your
  recommendation is right, explain why once. After that, respect their call.
- If the user proposes a new option, judge it on the same terms as the others.
- If the discussion has changed the decision a lot, show a short revised version with the
  current options and recommendation, so the user can see exactly what "go" would lock.
- **Don't act yet.** Don't edit files or run commands that change anything while a decision is
  open. Reading and exploring are fine. Only build a quick throwaway test to inform the decision
  if the user asks for one.

## Step 4: Lock on "go"

- **What counts as go:** "go", "go with B", "lock it", "B, go", "decided: B". A plain "go"
  locks whatever option is currently on the table. That's your recommendation, unless the user
  has since said they prefer a different option. If it's unclear which option they mean, ask a
  one-line question instead of guessing.
- **Confirm in one line:** `Locked, Decision N: <option>. <the decision in a few words>.`
- **Check the remaining decisions.** A locked decision can change the rest of the docket. It can
  rule out options, answer a later decision outright, create a new decision, or change the best
  order. Say so briefly: "Locking B settles #3 (it has to be Postgres now), so I've removed it."
- **Move on immediately.** Present the next decision in the same message.

The user can also say **skip** (come back later), **reorder**, or **go back to N**. Honor all of
these. Skipped decisions stay on the docket and come back up at the end.

**Locked stays locked.** Don't reopen a locked decision on your own. The one exception is when
something you learn later actually makes it wrong. In that case, flag it explicitly ("New info
bears on locked #1: ... Reopen it?") and let the user decide.

## Signaling the wait

Every turn in Steps 2–4 ends waiting for the user: a decision presented, a question answered,
or a lock followed by the next decision. If `/etc/sandy-session.json` existed in Step 1, the
session runs inside a sandy sandbox: make the last action of each such turn its own Bash call,
`sandy-await-input`. It does nothing visible; it tells the host that this session is waiting
for the user, not idle. If the command fails or isn't found, ignore it and don't retry. If the
file didn't exist, skip this entirely and don't mention it.

## Step 5: Wrap up

After the last lock, give a summary table:

| # | Decision | Choice | Deciding reason |
|---|----------|--------|-----------------|

Then:

- **If these decisions were blocking a task the user already asked for**, state the plan in a
  line or two, with the locked choices built in, and carry on with the work.
- **If the skill was used on its own**, ask what the user wants to do next.
- **Offer to save the record.** If the workspace already has a decision log (such as the
  `decision-log.md` that `/thinkkit:init-discovery` creates, or a PKA `.pka/decision-log.md`),
  offer to append these decisions in that log's existing format. Otherwise, offer to save them
  to `decisions/YYYY-MM-DD-<slug>.md`. Only write a file if the user says yes.
