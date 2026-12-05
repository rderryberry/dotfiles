---
name: cr
description: Review a GitHub pull request with the user as the judge. Researches intent, verifies findings against the checked-out branch, writes a structured report, then drafts the review comments the user picks (in their voice, via /github-voice) and posts them with gh once the user approves the final draft. Runs only when the user types /cr.
argument-hint: <PR URL or number>
disable-model-invocation: true
---

# /cr: code review with the user as the judge

**The agent reads the diff. The user makes the calls.** Your job is to surface
what a reviewer would otherwise have to infer from the code, so the user can
decide what matters and keep their own mental model of the codebase. Never
decide for them what gets posted, how it is worded, or which review action is
used.

The workflow has six phases. Do them in order. Stop at each **[USER]** gate.

## Phase 1: Gather context

1. Resolve the target from `$ARGUMENTS` (a PR URL, `owner/repo#N`, or a number in
   the current repo). Fetch:
   - `gh pr view <pr> --json number,title,body,author,baseRefName,headRefName,headRefOid,url,files,closingIssuesReferences,commits`
   - the full diff: `gh pr diff <pr>`
   - linked issues (`closingIssuesReferences`, plus any `#N` or issue URLs in
     the body): `gh issue view <n> --json title,body,comments`
   - existing review threads, so nothing already raised is repeated:
     `gh api repos/{owner}/{repo}/pulls/{n}/comments --paginate`
   - the viewer's login: `gh api user -q .login`
2. Note whether the PR author is the viewer. **If so, GitHub only allows a
   `COMMENT` review.** Do not offer Approve or Request Changes. These are
   usually agent-written PRs, so the comments will be read and acted on by an
   agent: be explicit about what is asked.
3. Load the house rules the change must follow, and cite them by file in findings:
   - `~/.claude/CLAUDE.md`, and every `CLAUDE.md` in the repo (root and the
     directories the diff touches)
   - the user's memory rules for this repo:
     `~/.claude/projects/<repo path with / replaced by ->/memory/*.md`
4. If the PR belongs to a stack (base branch is not the default branch, or the
   body links sibling PRs), note it. Code that a later PR in the stack clearly
   moves or uses is not a finding.

## Phase 2: Check out and verify

Never switch the user's working tree. Use a throwaway worktree in the session
scratchpad (or a temp dir). Prune first: the fetch is refused while
`cr/pr-<n>` is checked out in a worktree, even a stale one whose folder is gone.

```sh
git worktree prune
git fetch origin +pull/<n>/head:cr/pr-<n>
git worktree add <scratch>/cr-pr-<n> cr/pr-<n>
```

In the worktree:

- Run the project's linters and tests the way the repo says to (README,
  CLAUDE.md, pyproject, Makefile). For Python repos this is usually `ruff check`,
  `ruff format --check`, and `pytest`. Use the repo's conda/mamba environment
  if it has one; never install packages with pip.
- Read beyond the diff: every caller of a changed function or class, shared
  modules the change relies on, and similar code elsewhere it should match.
- Verify every candidate finding before reporting it. Read the code path, run
  it, or grep for the callers. If you cannot verify a finding, either drop it or
  label it plainly as unverified in the report.
- Clean up when the review ends: `git worktree remove <path>` and
  `git branch -D cr/pr-<n>`.

## Phase 3: Hunt for findings

Look for these concerns, guided by `checklist.md`:

- **Correctness & edge cases:** bugs, unguarded invalid argument combinations,
  off-by-one errors, hidden regressions in other callers of shared code, new
  race conditions, data leakage between train and validation sets.
- **Naming & readability:** unclear or one-letter names, noun-named functions
  (functions are verbs), nonstandard names (`frame` instead of `df`), dead
  imports, unexplained lint suppressions (`noqa`, `type: ignore`).
- **Reuse & simplicity:** hand-rolled code that a library already in the
  environment or an existing helper provides; wrappers that add nothing.
- **Performance & security:** hot loops, needless copies or conversions,
  unsafe input handling, secrets.
- **Documentation:** comments and docstrings that are concise, accurate, and
  explain *why*, not *what*. Flag missing, stale, or padded ones.
- **Tests:** do they check what they claim, and do the claims matter? Are they
  deterministic or seeded well (for example, a loop over random seeds with the
  seed in the assert message, not one fixed seed)?
- **House rules:** any broken CLAUDE.md or memory rule is a finding. Cite the
  file and rule.
- **Global fit:** does the change fit the existing infrastructure, patterns and
  code style beyond the lines it touches?

### Things not to flag

- Formatting that `ruff format` / `ruff check` already pass.
- Jupytext experiment scripts (notebooks as `.py` percent scripts) are held to a
  lower bar than library code. Flag only correctness, leakage, and
  reproducibility problems there.
- Pre-existing problems in code the PR does not touch, unless the change makes
  them worse.
- Anything already raised in an existing review thread.
- Work a later PR in the same stack clearly does.

Add entries here when the user rejects a finding as not worth raising and says
it applies generally.

## Phase 4: Write the report  **[USER]**

Use the structure in `report-template.md`. Report all verified findings, most
severe first, and omit anything unworthy of the user's attention. Severity
reflects expected impact:

- 🔴 **Important:** will cause wrong results, breakage, data loss, a security
  problem, or lasting design damage.
- 🟡 **Your call:** a real trade-off or likely problem where the user's
  priorities decide.
- ⚪ **Might not matter:** nits, naming, small readability points.

Each finding gives a location (`path:line`), evidence (what you ran or read),
and a consequence ("If left unaddressed, ..."). Where a fix is concrete, show
the suggested diff, so the user can judge whether its added complexity is worth
it.

Then stop. Ask the user which findings to raise and how, and invite follow-up
questions. Answer questions by exploring the code, not from memory. The user
may add concerns of their own; verify those too, and draft them as asked.

## Phase 5: Draft the review  **[USER]**

Use the `/github-voice` skill for all wording. Read its `SKILL.md` and follow it.

- One inline comment per chosen finding, anchored to a line **inside the
  diff** (right side for added lines). If the best anchor is outside the diff,
  move it to the nearest changed line or into the review body.
- Add a ```suggestion``` block when the fix fits entirely in the
  commented lines. Otherwise describe the fix in prose. Suggestions
  must not overlap: if two findings change the same line, move one
  suggestion to a neighbouring line or make it prose. A suggestion
  cannot reach lines outside the diff hunk, so ask for those changes
  in prose, giving the line numbers.
- The review body is empty unless there are points that apply across the PR
  (for example, "function names should be verbs").
- Never put research caveats, severity emoji, or report jargon in comments.
- Show the full draft: each comment with its `path:line`, the body, and the
  review action (`COMMENT` only on the user's own PRs; otherwise ask Comment,
  Approve or Request Changes).

When the user edits the wording, apply the edit, then log the correction as
`/github-voice` describes. Repeat until the user explicitly approves the final
draft.

## Phase 6: Post  **[only after explicit approval]**

Post everything as **one** review, as shown in `posting.md`. Then print the
review URL, clean up the worktree, and stop.

## On the user's own uncommitted or unpushed work

If the target is a local branch with no PR, give the same report, then offer
to apply the fixes the user picks as commits instead of posting comments.
