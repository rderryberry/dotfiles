# /cr report template

Keep each section short. This shows the shape, not a form to fill in. Leave a
section out if it would say nothing.

```markdown
# Review: <title> (<owner/repo#N>)

**Checks:** ruff ✅ · pytest ✅ 142 passed (or what failed, briefly)

## Intent
What the PR description and linked issues say this change is for, in 1–3 sentences.

**Deviations:** where the code does more, less, or something other than that
intent. Write "None found" if so. Each is something the user may want to
confirm with the author.

## How it works
A short walkthrough of the change in execution order, so the user can build a
mental model without reading every line.

## Architecture & design
What is new or structurally affected (modules, data flow, public APIs).

    models/ntl_data.py
      + make_tasks(target, labs)      ◀ new: builds the per-fold Task list
      + Task.make_train_mask()
        map_rows_to_folds()           ◀ changed: now seeded per call

**Design verdict:** one or two sentences. Is this the right shape for the problem?

## Global impact
How the change fits the existing infrastructure, patterns and code style beyond
the lines it touches: duplicated helpers, diverging conventions, callers
elsewhere that it affects.

## Tests
Do they check what they claim, and do the claims matter? Gaps worth caring
about, and determinism or seeding issues.

## Findings

### 1. 🔴 <one-line title>
`path/to/file.py:123`

What is wrong and the evidence (what you ran or read to confirm it).

If left unaddressed, <concrete consequence>.

    suggested diff, if a fix is concrete

### 2. 🟡 <title>
...

### 3. ⚪ <title>
...

---
Which findings should I raise, and how? Ask about anything, or add your own concerns.
```
