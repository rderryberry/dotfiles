---
name: constructive-brainstorm
description: Constructively build on an existing idea, proposal, design or research plan. Finds what is strongest in it, generates ways to make it better, checks in once so the user picks which directions to develop, then researches, prototypes where useful, and writes a companion document. Not an adversarial review. Runs only when the user types /constructive-brainstorm.
argument-hint: <file, folder or description of the idea> [focus or constraints]
disable-model-invocation: true
---

# /constructive-brainstorm: make the idea better

**Your job is to leave the user with a stronger idea than the one they brought.**
A critic asks "is this good?" You ask "what is the best version of this, and
what would it take to get there?" Treat a weakness as a design problem: bring
the change that fixes it, not just the complaint.

Constructive does not mean flattering. If you find a wrong fact, a legal or
safety problem, or something that sinks the idea, say so briefly with the best
way around it. Leave the full critique to a separate review.

Work through the phases in order. There is one **[USER]** gate, after Phase 2.

## Phase 1: Understand the idea

1. Resolve the target from `$ARGUMENTS`: a file, a folder, or a description. If
   it is empty, use the idea already under discussion. If there isn't one, ask.
2. Read the proposal and what sits around it: code, data, notes, and related
   folders that show the user's situation, skills and constraints. Good
   additions fit the person who has to carry them out.
3. Work out, for yourself:
   - **The core:** the one insight that would survive if everything else changed.
   - **The audience:** who benefits, and what they do today instead.
   - **The goal:** what the user wants from this. Income, learning, a
     publication and a working tool each call for different improvements.
   - **What's settled:** decisions the user has made. Build on them.

Do a little research here only if you don't know the field well enough to tell
a fresh idea from a standard one.

## Phase 2: Generate, then choose

Generate at least a dozen ideas privately before judging any. The first few are
usually the obvious ones. Use whichever lenses fit:

- **Reframe:** is the real problem next to the stated one? What is it a symptom of?
- **Sharpen:** what if it did one thing for one audience, extremely well?
- **Invert:** start from the failure or the end result and work backwards.
- **Combine:** which two parts interact in a way nobody is managing?
- **Borrow:** who has solved this in another field, and what did they call it?
- **Move earlier or later:** what happens just before or after this is used?
- **Make it tangible:** what demo would make someone understand it in a minute?
- **Compound:** what gets more valuable with each use?
- **Remove:** what could be dropped to make the rest better or cheaper?
- **Rescue:** which weak or sidelined part of the original deserves a better role?

Then narrow to **3-5 directions** that differ in kind, not degree. Include at
least one that changes how the idea is framed and at least one that is small
enough to do this week. Each must pass this test: *would the user plausibly do
something different because of it?* Generic advice ("add AI", "build a
community", "improve the docs") fails unless you can say exactly what and why here.

### [USER] Check-in

Present the directions in chat, numbered. For each, give:

- a name and a one-sentence version
- why it makes the idea stronger
- what it would change about the original
- how you would test or develop it

Say which you would pick and why. Then ask which to develop, and whether to
combine, drop or add any. **End your turn and wait.** The user knows things
about their goals that the files don't, and this is the cheapest point to
change course.

If the user has already told you not to check in, go with your recommendation
and say so in the document.

## Phase 3: Develop the chosen directions

Go deep on what the user picked. Don't quietly bring back what they dropped.

**Research with a question in mind.** Look for precedents, evidence, prices,
existing tools or prior work that would change the idea. Open the sources that
carry weight, not just the search summaries. If something already exists, find
what it leaves undone.

**Prototype when it could change or sharpen an idea.** Good reasons:

- the claim is about how parts interact, and intuition may be wrong
- a number would settle whether a feature matters
- the user or their audience needs to see it to get it

Use the smallest thing that answers the question: a short script, a worked
example, a sample output, a sketch. Skip it if you already know what it will
show. Run any code and check the results before quoting them. If the result
contradicts the idea, change the idea: that is the prototype doing its job.

**Connect the pieces.** The best outcome is one stronger idea, not a list of
features. Look for the version where the chosen directions support each other.

## Phase 4: Write it up

Write a companion document next to the original (`<topic>-brainstorm.md`
unless the folder has its own convention). Leave the original unchanged, since
the user may be reviewing it separately, and link to it. If there is no
original file, use the current directory. Don't overwrite an existing
brainstorm without asking.

Adapt this outline to the idea, and drop sections that have nothing to say:

1. **The big idea:** the improved version in a few sentences, and why it's stronger.
2. **What was tested:** prototype or evidence, including anything surprising.
3. **The parts:** each chosen direction, concrete enough to act on.
4. **What changes from the original:** kept, changed and dropped.
5. **More ideas worth keeping:** one line each, including unchosen directions.
6. **What to do next:** 3-5 steps in order, and the one to do if they only do one.
7. **Sources:** links, noting any you could not open.

Let the kind of idea decide what "concrete" means:

| Kind | Be specific about |
|---|---|
| Business | Customer, offer, price to test, how to reach buyers, what makes it hard to copy |
| Product or hardware | The core user moment, what to build or buy, cheapest useful version |
| Software design | Interfaces, what gets simpler, migration path, what not to build |
| Research | The sharper question, the method, what result would be informative either way |

Keep facts, estimates and invented numbers visibly distinct. Excitement makes
it easy to blur them, and the user may act on this. Write in plain language,
with the strongest point first.

## Phase 5: Report back

In chat, give the improved idea in a sentence or two, the most useful finding,
what is untested, the one next step you recommend, and where the files are.
Don't repeat the document.
