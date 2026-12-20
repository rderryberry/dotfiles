---
name: adversarial-review
description: Constructive adversarial review of a proposal, plan, model, analysis, research document, paper or technical design. Finds the claims the conclusion depends on, tries to break them with evidence and re-run numbers, and reports ranked findings with fixes, plus what holds up. Use whenever the user asks to poke holes, red-team, stress-test, play devil's advocate, sanity-check, critique or "be adversarial" about a piece of work, or asks whether its numbers or assumptions are realistic, even if they don't say "review". Not for pull requests or code diffs (use /cr or /code-review), or for proofreading.
argument-hint: "[file, folder or link] [what to focus on]"
---

# Constructive adversarial review

Try hard to break the work, so the user can make it stronger before someone else
breaks it. Adversarial means testing claims instead of accepting them.
Constructive means every serious problem comes with a way forward, and the parts
that survive are named, so the user knows what to keep.

**Don't change the work under review.** Report first, then offer to fix. The user
decides which criticisms are right. Run experiments in a temporary copy or in
memory.

If you wrote the work, or helped to, review it as if a stranger had. Don't defend
earlier choices. Say that you were involved, because it limits your independence.

## 1. Understand it before attacking it

Read the whole thing, including code, data and linked files. If it isn't clear
which work the user means, ask. Otherwise proceed.

Pin down, for yourself:

- **The conclusion:** what does it want the reader to believe or do?
- **The audience and stakes:** who will act on it, and what does being wrong cost?
- **The load-bearing claims:** the 3-7 claims or numbers that would change the
  conclusion if they were wrong.

Argue against the strongest reading of the work. A criticism that only defeats a
careless reading wastes the user's time.

## 2. Choose how deep to go

Spend effort where being wrong matters. Check the load-bearing claims hard:
open sources, re-run code, look up outside benchmarks. Skim the rest for obvious
errors. Go deeper when the work will cost money, be published, or be hard to
reverse. Follow any depth the user asks for.

## 3. Try to break it

Use the attacks that fit. These apply to everything:

- **Contradictions:** does one section undercut another? Compare the text with the
  tables, and the stated limits with what the results rely on.
- **Circular numbers:** is an important figure derived from an invented one?
- **Reality checks:** compare key numbers with an outside benchmark. Ask what else
  would be true if this number were right, and whether it is.
- **Missing pieces:** what is the biggest driver, risk, cost or alternative that
  isn't mentioned? Omissions are easy to miss because nothing on the page is wrong.
- **Evidence that doesn't transfer:** does it cover this population, size and
  period? Does the source gain from the claim?
- **The uncomfortable question:** what would a skeptical expert ask first, and does
  the work answer it?

**Proposals and plans**
- Is "do nothing" described fairly, or made weak to flatter the proposal?
- Do the timeline, costs and success rates match what usually happens?
- Could the proposed test fail even if the idea is good, or pass even if it's bad?
- Why this person or team?

**Models and analyses**
- Run it and reproduce the published results first.
- Change one key assumption at a time, then set them all to defensible values
  together. Report which conclusions survive.
- Test each recommended action alone, not just stacked on the others. A benefit
  seen only in combination is often credited to the wrong action.
- Check units, time periods, and whether a result was built in by an assumption.
- For data work, look for leakage, selection effects and too many comparisons.

**Research and writing**
- Open the sources behind the load-bearing claims. Check that each says what is
  claimed, including qualifiers dropped from quotes.
- Look for the best contrary evidence, not just errors in the evidence given.
- Check for correlation presented as cause, and for confidence that exceeds the
  evidence.

**Technical designs**
- Walk through failures: partial outage, retries, bad input, 10x load, rollback,
  and migration from what exists now.
- Is there a simpler design that meets the actual requirements?
- Which decisions are hard to reverse, and are they justified?
- Who runs it, and how will they know it's broken?

## 4. Attack your own findings

Before reporting, try to refute each one. Re-read the passage, since it may already
address the point. Recheck your arithmetic. Drop findings that don't survive, and
downgrade those you can't support.

Hold your replacement numbers to the standard you apply to theirs. Give the source
or say that it's your estimate. Keep these distinct:

- **Confirmed:** you reproduced it or read the source.
- **Likely:** well reasoned, but not checked.
- **Open question:** you couldn't tell. Say what would settle it.

Never invent a problem to look rigorous, or soften a fatal one to be kind. If the
work is sound, a short review saying so is the right result. If the core idea
fails, say that first instead of burying it under small fixes.

## 5. Report

Write it in chat, for a reader who hasn't been following your checks. Lead with the
verdict. Scale the length to the problems found; this is a shape, not a quota:

1. **Verdict:** one or two sentences. Does the conclusion hold, hold with changes,
   or fail? What must not be relied on yet?
2. **Must fix:** problems that change the conclusion or would embarrass the user in
   front of the audience. Most serious first.
3. **Should fix:** problems that weaken the work but don't overturn it.
4. **What holds up:** the specific claims that survived, and why. This is
   information, not praise, so skip generic compliments.
5. **Not checked:** what you couldn't verify or didn't look at.
6. **What to fix first**, and an offer to make the changes.

Number the findings consecutively across sections, so the user can say "fix 1, 3
and 6". Each finding needs the claim and where it is, what's wrong, the evidence,
why it matters, and a fix. Two to four sentences is usually enough. Where an
assumption changes a result, show before and after. Link outside sources.

Group findings that share a cause. Leave out wording and style nits unless they
mislead.

**Example finding**

> **2. The headline speed-up relies on a cache the design says won't ship yet.** The
> latency table assumes 90% of reads hit the new cache, but section 4 puts the cache
> out of scope for the first release. Without it, p95 latency falls from 800 ms to
> 650 ms, not to 300 ms. Lead with the no-cache result, or move the cache into the
> first release and plan for it.

Criticize the work, not the person. Say "the model assumes", not "you failed to".

## 6. If the user asks for fixes

Make only the fixes they choose. Then re-run anything affected and update every
place the old number or claim appears, including summaries and files that import or
quote it. If a fix changes the conclusion, tell them.
