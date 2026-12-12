# Who wrote what

> **Who wrote this page.** Drafted by Claude, an AI assistant, under Dean
> Berris's direction, and reviewed and copy-edited by him.

Every page on this site was drafted by Claude, Anthropic's AI assistant, under
the direction of Dean Berris, who started the project and is its only
maintainer. Dean directed and supervised the writing of every page, reviewed
it, and copy-edited it. He did not write the first draft of any page, and he has not
rewritten any page in his own words. So the prose may still read as machine
prose: long, even, and short on a human voice. A reader who finds that tiring
is right, and this page exists so you know what you are reading.

## What the machine checks, and what it does not

Whoever wrote it, these parts are checked by Lean, and the build fails if they
are wrong:

- that each result's conclusion follows from the premises written down;
- that a rival's countermodel really does satisfy every premise of the rival
  while falsifying the conclusion;
- that every claim has a citation, because a claim without one does not compile;
- that the code on the [Hello world](./hello-world.md) page is the code that
  compiles.

These parts are **not** checked, and need a human reader:

- the prose around the results;
- whether a cited source says what the entry says it does;
- whether a rating (`consensus`, `wellSupported`, `plausible`, `disputed`)
  is the right rating (`refuted` is computed, and checked);
- whether a formal statement faithfully represents the argument it names.

The last three are the review this project most needs. It needs a theologian
or biblical scholar, and it needs no Lean. See [Reading the logic](./reading-the-logic.md).

## How a page says who wrote it

Every hand-written page opens with a note under its title saying who wrote it,
and the build fails on a page without one. Today every note says the same
thing: drafted by Claude under Dean's direction, reviewed and copy-edited by
him. When a person writes a page, or rewrites one in their own words, its note
will say so.

The argument pages are generated from the docstrings in the Lean source, and
their opening note says the same of those docstrings. The PDFs name the people
behind each argument from its history in git, and add "Written with Claude
Code" wherever Claude took part.

## Why this is written down

An argument whose purpose is that nothing is hidden should not hide how it was
written. A theologian reviewing a page should know whether a person or a
language model chose its words, because the two fail differently. The first
may be wrong, and the second may be fluent and wrong at once.

If you can help bring the prose to a human voice, the project would like that.
See [Contributing](./contributing.md).
