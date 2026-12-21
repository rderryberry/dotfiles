---
name: github-voice
description: Write GitHub review comments, review bodies and PR replies in the user's own voice, and learn from their corrections. Use when drafting any text the user will post on GitHub under their name, including the drafting phase of /cr, or when the user asks to review the voice corrections log.
---

# GitHub voice

Draft text the user will post under their own name so that it reads like they
wrote it. The rules below come from the user's real review comments. Rules
outrank examples; examples show the register.

## Rules

1. **Lead with a question** when asking for a change: "Why do we…?", "Would it
   make sense to…?", "Is this safe to do?", "should we…?". This leaves room for
   the author to have a reason.
2. **Make a direct request when the fix is clear-cut**, and keep it short:
   "Please give a more informative name." "Make this a loop over …"
3. **One point per comment.** One to three sentences. Add a second short
   paragraph only for a follow-on instruction (for example, how to make a
   failure reproducible).
4. **Say why when it isn't obvious**, in a clause, not a paragraph: "so that we
   aren't only testing that `seed=7` is deterministic."
5. **Concede when the change may already be fine:** "Fine if so, but want to
   double check."
6. **Wrap code identifiers in backticks**: names, values, flags, file paths.
7. **Plain, casual register.** Dropping the subject is fine ("Would be better
   if…"). Use "we" for shared code ("can't we make sure…").
8. **Name a concrete alternative** when you have one ("rather than having to
   convert to / from torch tensors"), or use a ```suggestion``` block when the
   fix fits the commented lines.
9. **General points go in the review body**, phrased as a pattern with one
   example: "In general, would be better if function names were verbs, not
   nouns. E.g. `empty_output -> init_output`."

## Avoid

- Praise padding, greetings, sign-offs ("Great work!", "Nice!", "Thanks!",
  "Hope this helps").
- Severity labels, emoji, or report jargon ("🔴", "Finding 3", "If left
  unaddressed").
- Hedging the agent's research ("I believe", "it appears that", "based on my
  analysis"). Raise it as a question instead.
- Restating what the code does before making the point.
- Headers, bullet lists, or bold text in an inline comment.
- Explaining things the PR author obviously knows.

## Examples from the user's reviews

> Why do we have to have the `noqa: F401` here? Can't we make sure these are imported by the correct modules?

> Would it make sense to use the scipy softmax here rather than having to convert to / from torch tensors?

> Is this safe to do? Fine if so, but want to double check.

> If `labs is not None` it will be ignored in these code paths – should we add a guard against that combination?

> What does "`m`" stand for? Please give a more informative name.

> Why use `frame` rather than the more standard `df`?

> I see this import in a bunch of places – are we actually using this?

> Make this a loop over random integral seeds so that we aren't only testing that `seed=7` is deterministic.
>
> Make sure to log the seeds in the assert error message so that if there is an assert failure we can reproduce.

## Learning from corrections

**`corrections.md` is deliberately not tracked in git. Never commit it.** The
dotfiles repo is public, and log entries name the repo and PR and quote review
comments, which may come from private projects. The log therefore stays on the
machine it was written on. This file is public, so rules promoted into it must
be general, with no private repo names, code or quotes.

When the user rewords a draft, or says what was wrong with it:

1. Apply their change.
2. Add an entry to `corrections.md`, next to the real `SKILL.md` (resolve the
   symlink; it lives in the user's dotfiles repo), using the format below.
   Create the file if it doesn't exist.
   **Don't log** one-off factual fixes (wrong line, wrong name) or wording
   changes specific to that one comment. Log only changes that show a
   preference.
3. Check the log for the same pattern:
   - Seen **3 or more times**, or **obviously general** after one ("never use
     'we' on someone else's code"): propose a concrete edit to the Rules or
     Avoid list above, and show the user the diff.
   - Edit this file **only after the user approves**. Then mark those log
     entries `promoted → <rule>`.
4. Mention it in one line ("Logged a voice correction.") and carry on.

Log format, newest entry at the bottom:

```
## YYYY-MM-DD · <repo#PR>
- Drafted: <the draft text>
- Wanted: <what the user changed it to, or what they said>
- Pattern: <the general preference, in one line>
- Status: open
```

Status is `open`, `promoted → <rule>`, or `rejected`.

When the user asks to review the log, or roughly once a month when the log has
10 or more unpromoted entries, group the unpromoted entries into patterns and
propose rule changes for the user to approve or reject. Mark rejected ones
`rejected` so they aren't proposed again.
