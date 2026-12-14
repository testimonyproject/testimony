# Writing for the reader

> **Who wrote this page.** Drafted by Claude, an AI assistant, under Dean
> Berris's direction, and reviewed and copy-edited by him. See
> [Who wrote what](./authorship.md).

Every argument page on this site is generated from docstrings in the Lean
source. So the people who write Lean here are also writing the pages, and this
is the standard that prose is held to.

## Two things this project is

Keep both in view. Most bad prose here comes from forgetting one of them.

1. **A guide for lay people reading an English Bible, in language precise
   enough that a theologian can work with it.** A reader should be able to
   follow a page with a Bible open beside it and no Greek, no Hebrew and no
   logic. A scholar reading the same page should find every claim stated
   exactly, with its source, and nothing softened.
2. **A code library for encoding arguments and checking them for consistency.**
   Positions are written as lists of premises. The machine checks what follows
   from each list, what does not, and which positions can be held together. It
   never decides whether a premise is true.

The first tells you who you are writing for. The second tells you what you may
claim.

## Who is reading

Picture two people at the same table.

**The first** teaches a Bible study. They know the passages well and have heard
of the Reformation debates. They have never seen a turnstile, do not read Greek,
and will stop reading at the first sentence they cannot parse.

**The second** has a theology degree. They read Greek, know who Dunn and
Campbell are, and are looking for the place where the page gets their
tradition wrong.

Write so the first can follow every sentence and the second can check every
claim. When the two pull apart, the first sets the vocabulary and the second
sets the accuracy.

## The rules

**Start from the passage, in English.** Quote the verse as an English Bible
prints it before you say anything about it. A reader who has the words in front
of them can follow an argument about those words.

**Quote a modern translation made from the earliest texts, and say which.** The
library does not quote the King James Version, whose New Testament rests on the
late Greek text of its day. Quote, in this order of preference, the NET Bible
(NET), the Legacy Standard Bible (LSB) or the New Revised Standard Version
(NRSV or NRSVue); otherwise the New International Version (NIV). The English
Standard Version (ESV) is not quoted: Crossway's terms forbid it in any
publication made available under a Creative Commons licence, and the library's
prose is under CC BY 4.0 (#394). Pick one per argument and say so once, in the
argument's opening prose; mark any quotation from another translation with its
abbreviation, "(Genesis 3:15, LSB)". Quote the translation word for word,
capitals included, from the publisher's own text.

The King James wording appears only where a cited source itself quotes the
King James Version, and then it is kept: when Wesley gives 2 Peter 1:10 as "if
ye do these things, ye shall never fall", the page quotes Wesley as he wrote,
and says that the wording is the King James Version's. A contributor's own
quotation from the KJV, or a verse the library quotes in its own voice, is never
that exception; it is quoted from the argument's translation instead.

Keeping a source's wording can hide a difference in the text it rests on. The
King James Version follows the late Greek text of the sixteenth century, and a
writer quoting the Vulgate follows a Latin that sometimes departs from the
Greek. If a source's reading depends on such a variant, or on a Latin rendering
the Greek does not support, that dependence is a step of the argument, not a
matter of wording: encode it as a premise or step of its own, cited to the
apparatus or a commentator who discusses the variant, so the reading's reliance
on it is visible and can be denied. If it is too large to encode at once, file
it as an issue before the pull request is opened.

When the argument turns on a word, check that the translation you quote does
not settle the question for one side. The LSB prints "He shall bruise you on the
head" (Genesis 3:15) with a capital, because it reads the verse of Christ; the
modern translations give "contrary to" for παρ' ὅ ("contrary to") in Galatians 1:8, where the
older "other than" suits Calvin and "contrary to" suits Aquinas. Where that
happens, give the Greek or Hebrew in brackets and say how the translations part,
rather than choosing the wording that helps.

Every translation but the NET limits how much may be quoted without written
permission: the NIV 500 verses, the LSB 1,000, the NRSV 500, the
NABRE 5,000 words, none of them a whole book. Each also asks for a notice, which
the translation's bibliography entry carries in its note and the printed
editions repeat in "How this edition was made". A translation the library has
not quoted before needs an entry, with its notice, before its first quotation.

**English first, then the original term in brackets.** Write "works of the law"
(ἔργα νόμου), not ἔργα νόμου alone. The English is what the lay reader holds
on to. The Greek or Hebrew is the handle a scholar needs to look the question
up. Give both, once, where the term first appears in a section. A claim's label
is a section of its own, because the page prints it alone in a list of claims.

Where the translations part, give both renderings: ἐνεργουμένη ("working" or
"made operative"). The English comes from the glossary,
`arguments/TestimonyArguments/Glossary.lean`, where each rendering names the
translation or lexicon that gives it, or says why the library gives it itself.
A new word goes into the glossary first, with its source, and rule L13 of the
linter fails on a Greek or Hebrew word printed without one of its renderings
beside it.

**Say what a technical word means where you use it.** This applies to theology
as much as to logic. "Forensic" needs "a verdict, as in a court". "Objective
genitive" needs "faith *in* Christ, as opposed to Christ's own faithfulness".
"Grounded extension" needs "what must be accepted however the open disagreements
are settled". If a term needs a paragraph, link to
[Reading the logic](./reading-the-logic.md) and still give the short gloss.

**Name the people who hold a view.** "Some scholars" tells a reader nothing.
"Dunn and Wright, building on Sanders" tells them where to look, and tells the
scholar whether the position is fairly described.

**Say exactly what a result is, with its limit inside the claim.** A reader
will take "John carries the conclusion alone" to mean John's reading is beyond
dispute, so the sentence has to say what it rests on: "John carries the
conclusion alone, on a reading of 'believe' that Aquinas denies." Do not add a
sentence of its own about what the result does not show ("It does not show
that…", "Nor does it show…", a section headed "What this does not show"). Said
that way the limit reads as a hedge, and a page full of them reads as
generated. Describe what the result is, and if it needs a stronger
qualification, make it part of the sentence.

**Put source names in brackets, at the end.** A reader does not need
`pistisChristou_jointly_load_bearing` to follow a sentence. State the point in
words and give the name afterwards, in brackets, so it can be found. A
sentence that only makes sense if you already know what the identifier means
needs rewriting.

**Report the result the machine gave.** If the dispute comes out a tie, the
page says tie. Do not write a tie as a near-win, and do not write "not forced"
so that it sounds like "false".

**Describe a rival in words its holders would accept.** A Catholic reader
should recognise Trent's position in the paragraph that states it, and should
find the Council's own words there.

**Make each sentence say something, and vary their length.** Plain words, and
one point at a time. But a page of nothing but short sentences reads like a
telegram: join the ones that belong together with *because*, *so* or *but*, and
keep a short one where it lands a point. If a sentence could be cut without the
reader losing anything, cut it.

## What to avoid

These are habits of writing quickly, and each one costs the lay reader.

- **Clever contrasts.** "The dispute is not about Paul's Greek but about
  Second Temple Judaism" makes the reader hold two things to get one. Say what
  it is about.
- **Announcing that something matters.** "And that is the point." "The result
  worth having." Say the thing; the reader will see whether it matters.
- **Shorthand from the code.** "Load-bearing", "hinge", "strand", "forced",
  "standoff" are useful words here, and each needs a plain gloss the first time
  it appears on a page.
- **Stacked qualifications.** One clear statement of the limit is better than
  three hedges.
- **Describing the machinery to people who came for the argument.** How a
  result is proved belongs in the Lean. What it shows belongs in the docstring.
- **Writing to a template.** A bold label opening every paragraph, the same
  "What this claims … What it does not claim" frame on every result, three-part
  lists in every other sentence. Each is harmless once; together they make a
  page read as generated, and readers have said so.

## How it should sound

The rules above are about what a reader can follow and trust. How the prose
sounds matters as much: a page can keep every rule and still read like a form.
Write as a good teacher writes for a study group that includes a retired
professor, with people acting in history, quotations doing the arguing,
paragraphs that develop a point with *because* and *so*, and verdicts stated
plainly. Two skills in `.claude/skills/` hold the working detail: `prose-voice`
for drafting, with how a paragraph and a chapter move, and `removing-ai-tells`
for the editing pass, with the habits that make prose sound generated. The
script `scripts/prose_tells.py` counts those habits on a page, as a prompt to
look rather than a rule.

## An example

Before, set as text because it breaks the rule this page states:

```text
The dominical strand rests on Jesus' own words rather than Paul's. ἡ πίστις
σου σέσωκέν σε occurs four times in Luke. It is not a free win: σῴζω means
both *save* and *heal*, and carries `sozoIsSoteriological` as its own premise.
```

After:

> **Jesus, in Luke.** "Your faith has saved you; go in peace" (Luke 7:50), said
> to the woman who anointed his feet. The saying occurs four times in Luke. The
> Greek verb for "saved" (σῴζω) means both *save* and *heal*, and in the other three places
> the person has just been healed, which is why most English Bibles print "made
> you well" there. So the strand rests on 7:50 alone, where the saying follows
> "your sins are forgiven" and no one is ill. That the word means *saved* there
> is its disputed reading (`sozoIsSoteriological`).

The second version is longer. It begins with the verse, explains why the Greek
matters by pointing at something visible in an English Bible, and gives the
identifier last. Nothing a scholar needs has been lost.

## Before you open a pull request

Read the generated page, not the docstring. Then ask:

1. Could someone with an English Bible and no Greek follow each paragraph?
2. Is every Greek, Hebrew or Latin term given in English first?
3. Does each result say exactly what it claims, with its limits inside the
   sentences they qualify, and no "it does not show" sentence?
4. Would a holder of each position accept the description of it?
5. Does every paragraph agree with the result it describes, as it stands after
   your change?

The `reader-review` agent in `.claude/agents/` reads a page this way and reports
what it could not follow. It is a first pass. A person who does not know the
code is the real test.

## Where this applies

- Module and declaration docstrings under `arguments/TestimonyArguments/` and
  `examples/`, which become the argument pages and the PDF.
- The hand-written pages of this site that a visitor reads first: the
  introduction, the rationale, scope and limits, and the roadmap's findings.

It applies less strictly to pages written for contributors, such as the
architecture and performance pages, and to docstrings in the library's own
machinery under `Testimony/`. Those are read by people who write Lean. They
should still be plain.

## What has been brought up to this standard

The standard is newer than most of the prose. As of this writing the whole of
sola fide follows it: every chapter's prose, and the description of every
claim, position and result. Sola fide is also the first argument set as
chapters, one for each question a reader brings to it (see "An argument set as
chapters" in [Architecture](./architecture.md)), and its chapters' prose has had
the editing pass in `removing-ai-tells`. The descriptions behind each chapter,
under "How this is checked", have not had that pass yet. The other five argument pages
were written before it and have not been revised. When you change a docstring
on one of them for another reason, bring it up to the standard in the same
change, and update this paragraph.

Two things about the sola fide page are worth knowing before copying its
vocabulary elsewhere. It says "position" for what the code calls a party or a
package, "tie" for two positions that defeat each other, "starting points" for
a step's grounds, and "can be held without contradiction" for satisfiable. And
it keeps a small set of words as terms of its own, each explained where it
first appears on the page: *strand*, *defeats*, *forced*, *can be defended*,
and the ratings.
