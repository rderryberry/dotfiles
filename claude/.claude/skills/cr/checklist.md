# What the reviewer wants to learn

Work through these for every PR. Most of them feed report sections, not findings.

1. **Intent:** what is the change for? Does the code match the PR description
   and linked issues?
2. **Fit with project direction:** does it match where the repo is going (its
   CLAUDE.md, recent PRs, open issues)?
3. **How it works:** can you explain it in execution order?
4. **Architecture:** what is new or affected, and does it suit the need, or is
   it over- or under-built?
5. **Code design:** clear responsibilities, sensible boundaries, functions named
   as verbs, no needless wrappers.
6. **Fit with existing code:** does it reuse existing helpers and libraries
   already in the environment, and follow the patterns and naming used
   elsewhere?
7. **Tests:** do they check what they claim, and are the claims worth checking?
   Are random tests seeded, and do they report the seed when they fail?
8. **Security & performance:** unsafe input, leaked secrets, needless work in
   hot paths.
9. **User experience:** CLI flags, error messages, and outputs a person will
   see.
10. **Bugs:** edge cases, invalid argument combinations, other callers of
    changed shared code.

# Patterns this reviewer has raised before

These come from past reviews. Weight them up.

- An unexplained `noqa` / lint suppression: "Can't we make sure these are
  imported by the correct modules?"
- A hand-rolled computation that a library provides (softmax → `scipy.special.softmax`).
- "Is this safe to do?" on subtle behavior, such as special token ids and masks.
- An argument silently ignored in some code paths: "should we add a guard
  against that combination?"
- One-letter or opaque names: "What does `m` stand for?"
- Nonstandard conventional names (`frame` instead of `df`).
- Imports nobody uses (`from __future__ import annotations` on py314).
- Determinism tested with a single seed: loop over random seeds, and log them in
  the assert message.
- Functions named as nouns (`empty_output` → `init_output`).
