---
name: growing-the-grammar
description: Use when a Testimony claim cannot be given a meaning because the grammar of meanings lacks a construction, not a word — "or", "no one", a purpose ("so that"), a reward, whose a thing is, "leads to" — and the claim would otherwise stay opaque. Covers choosing the smallest construction that states the waiting claims, adding it to Content or Statement in Grammar.lean, teaching the ontology to read it, re-reading every claim that waited on it, moving the pins, and reporting any verdict that moved.
---

# Growing the grammar

A claim with no meaning is a claim no check can read: the fallacy checks skip every line it is
on, and the joins never see it. `encoding-meanings` grows the vocabulary by one word at a time.
This skill is for the harder case, when no word will do because the grammar itself cannot say
the claim. "Baptism, or the desire thereof" needs "or". "No one living is righteous" needs "no
one". "A people zealous for good works" needs a purpose.

The grammar is `Testimony/Semantics/Grammar.lean`: a `Statement` (says, teaches, holds,
heldBy, …) wraps a `Content`, which today is a relation between two terms, its negation, or two
contents together (`rel`, `not`, `both`). The ontology (`Testimony/Semantics/Ontology.lean`)
reads a statement as a `Shape` of literals and nogoods, and decides whether two shapes exclude or
entail each other. A new construction touches both.

## 1 — Gather the claims that wait

Every opaque claim has its own issue naming the construction it lacks (`encoding-meanings`,
section 6). Collect every one that waits on this construction, across all arguments: search the
meanings files for `.opaque` and the issues for the construction's name. The construction is
designed for all of them, not for the first.

Write each as the sentence its holder says, and the meaning it should get, in words. If two of
them need different things from the construction, the design must serve both or the
construction is two constructions.

## 2 — Choose the smallest construction that states them

Prefer, in order:

1. **A new relation (`Rel`) or term**, if the claim is still one relation between two things.
   "Whose a righteousness is" may be one relation, not a new form; a named person or event is
   already a term (`Term.particular`, written `pt`). This is `encoding-meanings` work, not this
   skill's.
2. **A new `Content` form**, if the claim combines contents in a way `both` and `not` cannot:
   disjunction (`either c d`), a purpose (`toward c d`: the first for the sake of the second).
3. **A new `Statement` form**, if the claim is about a text, a voice or a scope in a new way:
   "no one in this scope" (`none p c`), a conditional a text states (`leadsTo c d`).

The names above are illustrations; choose the real ones in review. Each new form gets a docstring
that says what it means in plain words, with a sentence from an argument as its example, and which
claims it was added for. Say what it does not express in the same sentence: "`either c d` is
inclusive or; an exclusive or is `both (either c d) (not (both c d))`".

## 3 — Teach the ontology to read it

Every function that matches on `Content` or `Statement` must handle the new form; Lean's
exhaustiveness check finds them all (`words`, `isOpaque`, `Statement.shape`, `held`, `within`,
and the fallacy checks' readers). For each, decide and document:

- **its shape**: the literals and nogoods it contributes. A disjunction contributes no literal
  (neither disjunct is asserted) and one nogood (not both denied); a universal negative
  contributes the negated literal for the scope.
- **what it excludes and entails** under `excludes` and `entails`, with a theorem for each case a
  reader will rely on: `either c d` with `not c` and `not d` excludes; `both c d` entails
  `either c d`.
- **what stays unread**: if a form cannot yet be read by a check, it must say so as `unread`,
  never pretend to a shape it does not have. A wrong shape creates joins that move verdicts.

Prove the cases in `Testimony/Checks/` or beside the ontology, decided by the kernel, so a later
change to the reading fails the build.

## 4 — Re-read every waiting claim

Give each gathered claim its meaning with the new form (`encoding-meanings`, sections 1–5). Then
rebuild each argument and read what moved:

- `coverage_now` rises; re-pin it with a docstring saying which claims were read.
- New joins appear. Each is either a definition at work (pin it) or a premise a tradition
  disputes (make it a cited premise, not a join). A join nobody intended is a meaning that says
  too much: fix the meaning, never the pin.
- `#check_postulates` may now find that a package cannot hold together with its meanings. That
  is a finding about the package; report it.
- The fallacy checks read lines they skipped. New findings are reported, whichever side they
  land on, and pinned.

## 5 — Report what moved

A verdict that moves is the first line of the pull request. List, per argument: claims read,
lines newly read by the checks, new joins and what they rest on, new findings. Close each
claim's issue, and the construction's issue, in the same pull request.

## Checklist

- [ ] Every claim waiting on the construction gathered, each as its holder's sentence.
- [ ] The smallest construction chosen; docstring with an example and its limit.
- [ ] Every match on `Content` or `Statement` handles it; its shape, exclusions and entailments
      documented and proved; anything unread says so.
- [ ] Each waiting claim given its meaning; coverage, joins and postulates re-pinned with what
      moved.
- [ ] New fallacy findings reported and pinned; moved verdicts first in the pull request.
- [ ] The claims' issues and the construction's issue closed.
