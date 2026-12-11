import TestimonyArguments.SolaFide.Atoms
import TestimonyArguments.SolaFide.Sources
import TestimonyArguments.SolaFide.Lines
import TestimonyArguments.SolaFide.Packages
import TestimonyArguments.SolaFide.Results
import TestimonyArguments.SolaFide.Dispute
import TestimonyArguments.SolaFide.Johannine
import TestimonyArguments.SolaFide.Gospel
import TestimonyArguments.SolaFide.Definition
import TestimonyArguments.SolaFide.Hearings
import TestimonyArguments.SolaFide.BeforeTrent
import TestimonyArguments.SolaFide.WhatForgivenessLeft
import TestimonyArguments.SolaFide.FaithAndCharity
import TestimonyArguments.SolaFide.Rebuttals
import TestimonyArguments.SolaFide.Reformation
import TestimonyArguments.SolaFide.TrentAnswers
import TestimonyArguments.SolaFide.ReformersAnswer
import TestimonyArguments.SolaFide.WhatScriptureSays
import TestimonyArguments.SolaFide.JesusWords
import TestimonyArguments.SolaFide.Baptism
import TestimonyArguments.SolaFide.WhereTheyPart
import TestimonyArguments.SolaFide.James
import TestimonyArguments.SolaFide.Vulgate
import TestimonyArguments.SolaFide.Ratings
import TestimonyArguments.SolaFide.Verdict
import TestimonyArguments.SolaFide.Abraham
import TestimonyArguments.SolaFide.Burdens
import TestimonyArguments.SolaFide.TheCaseToday

/-!
# TestimonyArguments.SolaFide — justified by grace, through faith, not by works

> "For by grace you are saved through faith, and this is not from yourselves, it
> is the gift of God; it is not from works, so that no one can boast"
> (Ephesians 2:8–9).

The Reformers summed up verses like this one in two Latin words, *sola fide*:
by faith alone. Rome answered at the Council of Trent, in its decree on
justification of 1547, that faith is necessary and is not alone. The two sides
have argued over the same verses ever since, and they still do. These chapters
set the argument out so that a reader with an English Bible can follow every
step of it, and see exactly where the two sides part.

## What these chapters do, and what they cannot do

Each position is written down as a list of premises, the things it takes as
given, and every premise has a source: the verse, the council, the commentator
who holds it. Nothing is assumed silently. Then a machine checks what follows
from each list, and what does not. The checking is done in Lean, a program that
verifies proofs; the Lean is kept behind each chapter, under "How this is
checked", for anyone who wants it.

What the checking cannot do is tell you which premises are true. Whether Paul
meant one thing or another by a phrase is a question for the reader, and for
the scholars cited. The checking adds something narrower, and harder to come by
in a debate this old: if you grant these premises, this conclusion follows; if
you deny that one, here is what you lose and what you keep.

Scripture is quoted from the NET Bible (NET), except where a quotation is
marked otherwise or stands inside a quotation from an older writer, who used
the English or Latin Bible of his day. Where a Greek or Hebrew word matters, it
is given in brackets after the English. The NET often renders Paul's word for
"justify", δικαιόω, as "declare righteous". That is one side's reading of the
word, the one these chapters weigh, so wherever the NET's English takes a side
the Greek word is given beside it. Four words recur throughout:

- A **premise** is something a position takes as given: a verse, or a claim
  about what a word in it means.
- A **reading** is a premise about what a text means where readers disagree.
- A **step** is an inference from some premises, its *starting points*, to a
  conclusion. It is rated like a premise.
- A **rating** says how well a premise or a step is supported among the sources cited.
  It is `disputed` when a cited source grants the evidence and still denies the
  claim; above that come `plausible`, `wellSupported` and `consensus`.

Names set like `this` are the names of premises and results in the source,
given in brackets so that a reader can find them.

## Three claims in one

"By grace, through faith, not by works" is really three claims: salvation is
*by grace*, it is *not by works*, and it is *through faith*. The chapters keep
them apart, because the positions disagree about different parts.

- **Trent** denies the second, in one respect. It grants that nothing before
  justification, "whether faith or works", merits it (Session VI, ch. 8). But
  it holds that works done afterwards, in grace, merit an increase of
  justification (ch. 10; canon 24). So for Trent salvation as a whole is not
  apart from works.
- **The apocalyptic reading of Paul** (Martyn, Campbell), so called because it
  reads Paul's gospel as God breaking into the world to rescue it, does not
  reach the third. It takes "the righteousness of God" as God's act of rescue,
  not as a status given on condition of faith. So it has no ground of its own
  for "through faith", though it reaches grace and "not by works" by its own
  route (`apocalyptic_establishes_grace_not_works`).

Splitting the claim also shows what the hard questions are for. Grace and "not
by works" follow from the verses that say so in as many words, once James is
answered, with every one of those readings taken away
(`grace_and_works_rest_on_no_lexical_premise`). Those readings decide one
thing only: *through faith*.

## Four witnesses

The Reformed case reaches "through faith" by four routes, called *strands*:

- **Paul**, answering the teachers in Galatia: "we have come to believe in
  Christ Jesus, so that we may be justified … and not by the works of the
  law" (Galatians 2:16).
- **Jesus, in Luke**, to the woman who anointed His feet: "your faith has saved
  you; go in peace" (Luke 7:50).
- **Peter, in Acts**, at the Jerusalem council: "we believe that we are saved
  through the grace of the Lord Jesus, in the same way as they are" (Acts 15:11).
- **Jesus, in John**: "This is the deed God requires (τὸ ἔργον τοῦ θεοῦ, "the
  work of God")—to believe in the one whom he sent" (John 6:29).

Each rests on its own texts and on a reading of them that the conclusion needs.
For Paul, Peter and John that reading is one a scholar cited here denies; for
Luke it is that "saved" at 7:50 means saved, which no scholar found denies. The
case does not hang on any one of those readings: take any one away
and the others still reach the conclusion. Only when such a reading is
taken from every strand at once does sola fide fail to follow
(`lexical_premises_jointly_load_bearing`). The chapter "Four witnesses: Paul,
Luke, Acts and John" takes the four in turn, and John has a chapter of his own.

## What justification is

Underneath the argument about faith lies a second question, which these
chapters keep separate: what justification *is*. Three answers are heard.

- **The Reformed answer** is that justification is a verdict only (the
  technical word is "forensic", as in a court): God pardons, and counts
  righteousness to the believer, and that is not a change worked inside the
  person (Westminster Confession XI.1).
- **Trent's answer** is that justification is "not remission of sins merely,
  but also the sanctification and renewal of the inward man".
- **The Finnish reading of Luther** (Mannermaa and his school) is that in faith
  Christ Himself is present in the believer, so justification is not a verdict
  *and nothing more*.

The Reformed case with the Finnish denial added, that justification is not only
a verdict, still establishes sola fide
(`forensic_justification_not_load_bearing`). Trent
denies it and does not. So denying the verdict-only account is not, by itself,
what separates Trent from the Reformers. What Trent's objection needs is its
fuller definition: justification includes the inner renewal, that renewal grows
through good works, and so works increase justification. Both sides grant the
growth. The Reformed call it sanctification, distinct from justification and
following it (Westminster XIII.1; Calvin, *Institutes* III.xi.6). Put that
distinction in place of Trent's definition, and Trent's case no longer denies
"not by works" (`trent_objection_rests_on_its_definition`). Whether works merit
anything in justification turns on whether justification includes the inner
renewal.

## James 2:24

> "You see that a person is justified by works and not by faith alone" (James
> 2:24).

This is the only place in the New Testament where the words *faith alone*
occur, and they are denied. The chapters do not assume the verse away. They
derive James's agreement with Paul from two cited premises. The first is that
James is attacking a barren faith, mere assent ("even the demons believe",
2:19). The second is that works are the fruit and evidence of saving faith, and
not a ground of justification. Moo and Johnson are cited for the reading of
James, and the Westminster Confession for the doctrine:

> faith "is not alone in the person justified, but is ever accompanied with all
> other saving graces, and is no dead faith, but worketh by love" (XI.2).

The case depends on this answer. Take it away and sola fide does not follow
(`james_harmonisation_is_load_bearing`). Grace alone does not need it
(`grace_needs_no_answer_to_james`), because James bears on "not by works", the
part he appears to contradict.

## The positions weighed against each other

So far the question has been what follows from each position's own premises.
The chapter "Weighing the positions" asks a different one: when the positions
are set against one another, which survive? It uses three words in a sense of
its own.

- One position **defeats** another when it contradicts it and rests on premises
  rated at least as well.
- A position is **forced** when it must be accepted however the open
  disagreements are settled.
- Two positions that defeat each other are a **tie**. A reader may hold either,
  and neither is forced.

Seventeen positions are heard: the four strands, each argued alone; Trent; the
apocalyptic reading; Sanders and his critics; Jervell; Aquinas on John, and
Luther's answer; Chrysostom on John 3:36, and the Reformed answer; Paul's gospel
in Galatians; and three positions on what Paul's word "justify" means.

The meaning of Paul's verb "justify" (δικαιόω) is forced
(`pauls_word_prevails`). It is argued two ways, from the word's usage and from
Romans 4, and both take the step from the courtroom sense of the verb to "and it
means nothing more". Trent grants the courtroom sense and denies the "nothing
more", but its reason reads the Greek word through the Latin *iustificare*,
"make righteous", a sense found in no use of the Greek word. A step like that
does not count as a dissent, whichever side takes it, so the step is rated
`wellSupported`, and Trent's definition, taken as a claim about what Paul's word
means, cannot be defended (`trent_on_pauls_word_indefensible`).

Everything else ties. Every other position rests on something rated `disputed`,
and every other attack between Trent and a Reformed strand runs in both
directions.
Luke's case, Paul's gospel and Trent can each be defended, and none is forced.
John's case ties with Trent, the apocalyptic reading, Aquinas and Chrysostom, as
the other strands tie with their rivals.

## The story, in the order it was told

The first part of the book tells the story of the doctrine in the order its
voices wrote. It begins with the texts themselves
("What Scripture says"). Then it asks whether faith alone was read in Paul by
the fathers and the schoolmen, from the 350s to the 1270s ("Was faith alone read
in Paul before Trent?"), and traces the penalty the medieval church held was still
owed after forgiveness, from Tertullian's satisfaction to purgatory, the treasury
of indulgences and Luther's theses ("What forgiveness left unpaid, 203–1520"). It
follows the Reformers and their Catholic opponents from 1521 to the colloquy at
Regensburg ("The Reformation's case, 1521–1541"), comes to the council's decree
of 1547 ("The council answers, 1547"), and ends
with the Reformers' answer to it, from Calvin that same year to the Westminster
Confession of 1647 ("The Reformers answer the council, 1547–1647"). Each
chapter after the texts hears the voices of its own time, with the earlier
voices they answer, and cites for what they hold only what was written by then,
so that a reply never comes before what it answers; the ratings name readers of
any date. The library checks that too: each exchange is told turn by turn, every
turn dated by the work it comes from, and a hearing limited to a year is proved
to cite nothing written after it. Each chapter closes with which positions
survive the others and which have been defeated so far.

## The questions, in three parts

The rest of the book takes the questions a reader brings to this debate, one
chapter each. They fall into three parts, because they need three kinds of
answer, and each part shows a different kind of checking at work. The table at
the end of this chapter lists every kind, the question it answers, and the
chapters that use it, read off the chapters themselves.

### What follows from what

The first part asks what each position can reach from its own premises, and
what it loses if one premise goes. Each position is written out premise by
premise, each step says who draws it, and where a premise is load-bearing the
chapter shows a *countermodel*: a way the facts could stand on which every other
premise holds and the conclusion fails.

- **Does the case hang on one text?** No. Paul, Luke, Peter in Acts and John
  each reach "through faith" on their own, and only when a reading is taken from
  every one of them at once does sola fide fail to follow ("Four witnesses:
  Paul, Luke, Acts and John").
- **What does John add?** "This is the deed God requires—to believe in the one
  whom he sent" (John 6:29), read against Aquinas and Chrysostom ("John").
- **What does Genesis say about Abraham?** "Abram believed the Lord, and the Lord
  credited it as righteousness to him" (Genesis 15:6), and then God alone passes
  between the pieces of the covenant. Read so, Abraham was counted righteous with
  no work as a condition; read from his testing in Genesis 22, as 1 Maccabees
  reads it, he was not. The texts of Genesis alone do not decide ("Abraham,
  counted righteous").

### Where the positions part

The second part asks where, exactly, two positions stop agreeing. Each chapter
uses a different tool for it: the one step two positions part at, with what
each side grants; every reading of a rival's ambiguous claim, each answered;
the list of what an opponent would have to deny; a reading shown wrong for a
reason the build checks; and positions set as tests over the same facts, and
compared case by case.

- **Where exactly do Trent and Paul part?** At one step: that a verdict on
  Christ's finished work excludes the renewal worked in us. Trent can grant
  every text, and the verdict sense of the verb ("Where Trent parts from
  Paul").
- **Is Trent's definition about Paul's word, or about what God does?** Taken as
  a claim about the word, it cannot be held with the arguments about the word,
  and ties with them at the step from the courtroom sense to "nothing more".
  Taken as a claim about what God does, nothing about the word reaches it, and
  it meets Paul at steps rated `disputed`: Augustine accepts Romans 4 and reads
  it as God making the ungodly godly ("What Trent means by justification").
- **What would each side have to deny?** Every way of rejecting the arguments
  about Paul's word, listed ("What each side must deny about Paul's word").
- **Does faith justify only once it works through love?** Bellarmine's reading
  of Galatians 5:6, and why it is wrong ("Faith working through love").
- **Was the thief on the cross justified, and does charity come first?** Trent,
  Rome today, Feeney and Westminster set as rules over the same facts, every row
  checked ("Where the positions part, row by row").

### How the evidence is weighed

The third part sets the positions against each other and asks which survive.
Some chapters hear only a few voices, or only what could be said by a given
year; the last two weigh everything heard, and show how each rating was
reached.

- **Does justification have degrees?** A verdict acquits or condemns, and has no
  degrees, so if justification is only a verdict, Trent's "increase of
  justification" has nothing to increase. Trent can grant the courtroom texts;
  the two part only at the definition ("Does justification have degrees?").
- **What does "justified by works" mean in James?** The same kind of hearing,
  over James 2:24 and the two other texts Trent cites for the increase of
  justification ("James 2:24" and "Trent's two Latin texts").
- **What does Jesus Himself say?** The tax collector "went down to his home
  justified" (Luke 18:14). Trent's case is consistent with every word of the
  parable, and meets it where it meets Luke 7:50, at its own definition. Calvin's
  step from the plea to "faith suffices" outranks that definition, so Luke's
  sayings are forced, except under the tradition standard, where a council's
  word counts and nothing is. Matthew 7:21–23 and 19:16–22
  are each read both ways, and neither settles its question alone ("What Jesus'
  own words say about faith and works").
- **Is baptism necessary?** Trent makes water baptism the instrument of
  justification, "or the desire thereof". Water, the Spirit and "fire" are kept
  apart, so that no argument slides from one sense of "baptism" to another, and
  John 3:5 is examined under each of the four readings of its "water" ("Is
  baptism how we are justified?").
- **What did the Reformation itself decide? And without Trent, would Scripture
  establish sola fide?** Heard as Rome and the Reformers alone, nothing is
  forced, not even the meaning of Paul's word. Heard without Trent, two things
  are forced: Paul's gospel, and the meaning of Paul's word. *Faith alone* still is not, and
  neither is Luke's "faith suffices". Campbell, Sanders and Dunn, Jervell, and
  Aquinas each still stand against one strand, and Chrysostom against all four
  ("Weighing the positions").
- **How firm are the ratings?** Each rating a verdict depends on is recomputed
  under three standards ("Why each step is rated as it is").

## The case today

After the questions comes the case as it is argued now. The philosopher William Lane
Craig and the historical theologian Gavin Ortlund both answer the oldest charge
against faith alone, that it makes good works unnecessary, by one distinction:
works are necessary as the fruit of faith, and are no cause of being justified.
Set beside the Council of Trent and E. P. Sanders as rules over the same facts,
that distinction is checked case by case. Craig's and Ortlund's rules grant that
the justified do good works, so the charge fails against them; and that rule
cannot decide between Rome and the Reformers, because Sanders keeps it with
either side. On the justified believer who does good works they part on one
question, whether those works increase his justification. That turns on the step
from the courtroom sense of "justify" to "and nothing more", which is rated
`disputed` ("Necessary, or a cause? The case today").

The claims themselves, each with its number, its source and its rating, are
listed in the appendix, "The claims and their sources".
-/
