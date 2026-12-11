import Testimony.Logic.Declare
import TestimonyArguments.SolaFide.Vulgate
import Testimony.Logic.Credibility
import Testimony.Logic.Contest
import Testimony.Semantics.MadeUp
import Testimony.Semantics.Finding
import TestimonyArguments.Meanings.SolaFide
import TestimonyArguments.SolaFide.Definition
import TestimonyArguments.SolaFide.JesusWords
import Testimony.Corpus.Greek

/-!
# TestimonyArguments.SolaFide.Ratings — is an objection an argument, or only a disagreement?

A step is rated `disputed` when someone objects to it. A reader's next question
is: **is the objection an argument, or only a disagreement?** This chapter asks
that of every objection written down here to several steps of the Reformed
reading. An objection counts as an argument (the code calls it *credible*, or a
*critique*) when it does all of these:

- it does not contradict itself;
- it denies the step's conclusion;
- it accepts the step's starting points;
- it argues for its denial by a step of its own, and does not merely state it;
- it rests its own starting points on what a stated standard allows.

There are three standards, and every result is worked out under each.

- The **evidence** standard allows Scripture and evidence anyone can check.
- The **tradition** standard also allows the word of a council or a confession.
- The **Scripture** standard is the evidence standard, with one addition: an
  objection to a step that rests on Scripture alone must itself rest on
  Scripture alone. Here it gives the same answer as the evidence standard every
  time.

## James's word: how a rating changes

One step reads James's "justified" (δικαιόω) in the declaring sense the word has
outside Paul (`jamesLexicalLine`). Two objections to it are written down.

- **Trent's reading of the word** takes the increase of justice as a premise.
  That is a disagreement, not an argument, under any standard.
- **The reading through Paul** argues for it. Paul's "justify" means renewal, as
  VanLandingham argues from the lexicon and as Augustine explained it. James
  uses the word as Paul does. And James says Abraham was justified by works
  after Genesis 15:6. This is the strongest objection found, and it is an
  argument. But one of its starting points, that James uses the word as Paul
  does, rests on Trent's word alone (chapter 10). No scholar's statement of it
  has been verified.

So the step's rating depends on whether a council's word counts
(`lexical_step_ratings`). Under the evidence standard its support stands at
`wellSupported`, because every objection written down fails, the strongest among
them. Under the tradition standard it is `disputed`, by the reading through
Paul.

Without the reading through Paul, the same checks refuse any rating above
`disputed` under all three standards, because the strongest known objection is
missing (`lexical_step_before_the_steelman`). A step rises above `disputed` only
once its strongest objection is heard, and only where that objection fails.

## Works as fruit, not ground

Westminster's step (`fruitLine`) derives "fruit, not ground" from its proof
texts. Its support is `wellSupported`: the Lutheran World Federation and the
Catholic Church confess together that good works "follow justification and are
its fruits" (§37), and that "whatever in the justified precedes or follows the
free gift of faith is neither the basis of justification nor merits it" (§25,
*Joint Declaration*). That joint statement is about the *ground* of
justification, and leaves open whether works do anything further. On that the
Declaration records the two sides apart. Catholics hold that good works
"contribute to growth in grace, so that the righteousness that comes from God is
preserved and communion with Christ is deepened" (§38). Lutherans hold "a
preservation of grace and a growth in grace and faith", and view good works "as
the fruits and signs of justification and not as one's own 'merits'" (§39). Two
objections are written down, both from Trent, and both argued.

- **Canon 24, applied to James 2:24**: works cause the increase of
  justification. That claim rests on the council's word alone.
- **Chapter 16, from the texts that promise a reward** (1 Corinthians 15:58,
  Hebrews 6:10, Hebrews 10:35, 2 Timothy 4:8). The texts are Scripture, and
  Westminster accepts them (XVI.6). But they say God *rewards* the works.
  Chapter 16 adds that the reward is "rendered to their good works and merits",
  and that "we must believe" the justified "have truly merited eternal life".
  The passage from reward to merit is the council's own claim. Dulles, defending
  Trent's teaching, grants that "the fact that a reward is promised does not
  make it merited". In the *Joint Declaration*, Catholics say that in affirming
  the "meritorious" character of good works "they wish to say that, according to
  the biblical witness, a reward in heaven is promised to these works", and to
  emphasise "the responsibility of persons for their actions" (§38).

So each of Trent's objections rests, at one claim, on the council's word, and
the step's rating depends on whether that word counts (`fruit_step_ratings`).
Under the evidence standard neither objection stands, and the support remains
`wellSupported`. Under the tradition standard both stand, and the step is
`disputed`.

So Trent's denial does not stand on Scripture and checkable evidence alone. A
reader who accepts the council's word has an argued objection, and a reader who
does not has none, because Trent's objection, as written down here, needs one
claim that is cited to the council alone. The reward texts themselves are still
read both ways.

## The same checks, applied the other way

A check applied in one direction only would be unfair. So the Reformed
objections to Rome's claims are assessed by the same checks, under the same
three standards.

- **Westminster against chapter 16's premise about merit** (XVI.5, XVI.6). God
  does not forget the work of believers: that is Hebrews 6:10, which Westminster
  gives as a proof and which is one of Trent's own four texts. Having done all,
  believers are unworthy servants who have done only their duty (Luke 17:10).
  Wages are counted as due to one who works, and as a gift to one who believes
  (Romans 4:4–5). Their sacrifices are acceptable to God through Jesus Christ (1
  Peter 2:5). So the reward is of grace, and is not given to merits. Every claim
  Westminster states outright is a text it cites. What is its own is the step, a
  reading rated `disputed` (`westminster_answers_from_the_texts`).
- **The Reformed reconciliation of James with Paul, against canon 24's step and
  against chapter 16's.** It accepts each step's starting points, and argues
  from Westminster's proof texts that works are the fruit of faith and not its
  ground.

Each is an argument under **every** standard, so each of Trent's claims is
`disputed` under every standard (`rome_steps_ratings`). Set beside
`fruit_step_ratings`, that is the difference the checks find. The Reformed
objections to Trent are arguments under each of the three standards. Trent's
objections to the Reformed step are arguments only under the standard that
allows the council's word. Neither side's step is shown to be right by this.
What differs is what each side's objection rests on.

One caution. The checks test an objection's starting points, not its step.
Trent's move from reward to merit is written as a starting point, because
chapter 16 states it as something to be believed. Westminster's move from the
same texts to "not given to merits" is written as its step, and is rated
`disputed`. A reader who thinks the two moves are alike should weigh this result
accordingly.

## Trent's definition, and whether faith suffices

Trent's definition, that justification is "not remission of sins merely, but
also the sanctification and renewal of the inward man" (ch. 7), can be taken two
ways (`whatTrentsDefinitionClaims`), and Trent draws from it that faith does not
suffice (ch. 7, canon 9). The checks are applied to each, in both directions.

From the Reformed side, each of these is an argument under every standard
(`trent_definition_ratings`):

- Paul's gospel and Romans 4, against the definition taken as a claim about what
  God does;
- Romans 4, explaining Paul's verb from Paul's own text, against the definition
  taken as a claim about Paul's word;
- Luke 18, against the step to "faith does not suffice".

So each of Trent's three claims is `disputed` under all three standards.

From Trent's side (`trent_dissents_from_the_definition_steps`):

- **Its reading of Paul's word** is an argument against the step about the word,
  under all three standards. Trent keeps the courtroom sense, the step's first
  starting point, and argues from Augustine that the word means making righteous
  as well, which is what the step denies. So the step is `disputed` under every
  standard.
- **Its definition, taken as a claim about what God does**, is stated, not
  argued, against Paul's gospel: Trent holds it as a premise.
- **Its denial that faith suffices** is an argument against Luke 18's step under
  the tradition standard only. Its one starting point is the definition, which
  rests on the council's word.

The question of the word is argued from both sides. The argument from Paul's
word holds the courtroom sense as a premise, cited to the lexicon, and argues
from it, from Paul's other words for renewal and from the rule of least meaning
that the word means no more. Trent holds that it means renewal, cited to itself
and to VanLandingham, and keeps the courtroom sense beside it. Neither premise,
by what it means, denies the other, so each is an argument against the other
(`lexicalOnWordAssessment`, `trentWordOnLexicalAssessment`). Romans 4 argues
against Trent's reading from the text as well.

## Luke 18's step, and what Jesus' words force

Luke 18's own step runs from the tax collector's plea, "God, be merciful to me,
sinner that I am!" (Luke 18:13), and God's verdict, to "faith suffices". Calvin
draws it: he "obtained righteousness solely by imploring pardon". Trent's
objection, set out above, is argued and accepts the parable, but its starting
points are its definition and its premise that the renewal grows through good
works, and both rest on the council's word. So the step stands at
`wellSupported` under the evidence and Scripture standards, and is `disputed`
under the tradition standard (`luke_eighteen_step_ratings`).

The debate over Jesus' words is heard again under each standard
(`luke_eighteen_turns_on_the_standard`). Under the evidence standard Trent is
not heard, and Luke 7:50 and Luke 18 are forced. Under the tradition standard
Trent is heard, the step is weighed as `disputed`, and nothing is forced.

## The reward: an inheritance by adoption, or merit

Trent holds that eternal life is rendered to the works of the justified as
merits (ch. 16, canon 32). Calvin answers from Colossians 3:24, "you will
receive your inheritance from the Lord as the reward": "the very thing that is
bestowed in reward of works is freely given to us by God, for inheritance comes
from adoption". Paul's own words bear him out as far as they go. Where Paul
speaks of inheritance, twenty-one times in eighteen verses, the word for works
never stands, and the word for law stands only where it is set against the
promise (`paul_inheritance_usage`). Calvin's objection is an argument under every
standard.

Calvin also argues from Romans 6:23, "the payoff (ὀψώνιον) of sin is death, but
(δέ) the gift (χάρισμα) of God is eternal life". He asks why Paul, setting life
against death, does not also set righteousness against sin, and answers that
Paul meant "that death is due to the deserts of men, but that life was treasured
up solely in the mercy of God" (*Institutes* III.xiv.21). So the gift is not a
payoff.

Aquinas grants every text of Calvin's and argues the other way. Eternal life is
"due by right of adoption" (Romans 8:17), and a work done in grace merits it,
because the Spirit is in the one who does it "a fountain of water springing up
into life everlasting" (John 4:14; *Summa* I-II q.114 a.3). He defines the word
he uses: "a reward means something given anyone in return for work or toil, as
a price for it" (a.1). He meets Romans 6:23 through the gloss, which says Paul
"might have truly said: 'The wages of justice, life everlasting'", and answers
that the verse speaks "of the first cause of our reaching everlasting life, viz.
God's mercy. But our merit is a subsequent cause" (a.3, ad 2). On his account,
then, the life the verse calls a gift is also a payoff for the work.

That is the step Paul's own words rule out. The verse sets the gift against the
payoff with "but", and a reading that makes the one also the other carries into
the verse a sense its words exclude. The build reads the contrast from the Greek,
and the Latin Aquinas read keeps it: *stipendia ... peccati mors, gratia autem
Dei vita aeterna*. His word "condignly" comes from the Vulgate too, from Romans
8:18, *non sunt condignae*, where Paul says our sufferings "cannot even be
compared" (οὐκ ἄξια) to the glory; it names a kind of merit, and no charge
rests on it. So Aquinas's reading of Romans 6:23 is rated `refuted`
(`aquinas_reads_the_gift_as_a_payoff`). His position, holding merit as he defines
it, cannot be held together with the verse, so his objections to Calvin's step
and to Calvin's reading of the verse both fail, and each stands at
`wellSupported` under every standard (`calvin_step_stands_against_aquinas`).

Trent's premise that the reward is rendered to merits stays `disputed`. Trent
does not define the word as Aquinas does, and the Catholic side of the *Joint
Declaration* takes "meritorious" to mean that "a reward in heaven is promised to
these works" (§38), which makes no gift a payoff. What settles Aquinas's
definition does not settle Trent's word.

## Claims that exclude each other by their meaning

Some claims that are listed separately exclude each other by what they mean.
"Justification includes the remission of sins, and not sanctification" denies
"justification includes both" in so many words. Every check here takes those
exclusions as given (`Meanings.SolaFide.joins`), in the same way for an
objection on either side, and the list is proved to contain exactly the
exclusions the meanings imply. Without them, a position could count as granting
a starting point that, by what it means, it denies.

## The debate heard under each standard

Which objections are arguments decides who is heard, and how each step is
weighed. Under a given standard, the debate over James (`jamesDispute`) is heard
among every position that is not an objection, together with every objection
that counts as an argument under that standard, and each rated step is weighed
at the rating worked out under that standard. So who is heard and how the steps
are weighed come from one record, and cannot disagree about the standard.

Both sides are entered in that record. Trent's readings object to the Reformed
steps, and the Reformed positions object to Trent's: the argument from James's
word to the reading through Paul, the Reformed reconciliation to canon 24 and
chapter 16, and Westminster to the claim that the reward is given to merits. So
a Reformed position that rests on Calvin's or Westminster's word is set aside by
the evidence standard exactly as a Catholic one that rests on Trent's is.

- **Under the evidence standard no reading of James's "by works" is heard**
  (`james_readings_heard`). Every one of them needs James to keep "justify" and
  "works" in one sense through 2:21–25, and that is Calvin's reading and
  Trent's, not a fact anyone can check without a reader. Some need more: the
  argument from James's word needs Calvin's word that James uses "justify" as
  it is used outside Paul, and the reading through Paul needs Trent's that he
  uses it as Paul does.
- **What James's "justified" means depends on the standard**
  (`james_word_turns_on_the_standard`). Under the evidence standard the question
  is not heard: both readings of the word are set aside. Under the tradition
  standard both are heard, as in the full debate, and the question is contested.
  The argument from James's word and the reading through Paul can each be
  defended, and neither is forced.
- **Whether works are fruit and not ground depends on the standard too**
  (`fruit_turns_on_the_standard`). Under the evidence standard the question is
  not heard either. The Reformed reconciliation rests on Westminster's and
  Calvin's word that Ephesians 2 and James 2:18 share "faith" and "works", and
  each of Trent's objections rests on the council's word. What is forced there is
  Westminster's answer on the reward, which argues from its proof texts alone.
  Under the tradition standard all of them are heard. The reconciliation and
  chapter 16's reading can each be defended, and so can Westminster's answer and
  chapter 16, which defeat each other. None of them is forced.

Under the tradition standard the rating and the verdict agree: a step rated
`disputed` there is contested when the debate is heard under it. Under the
evidence standard they no longer line up. The step about James's word and the
step to "fruit, not ground" stand there at `wellSupported`, because no objection
the standard admits brings them down. But the positions that take them are not
heard, because each rests a premise of its own on a reader's word. A rating
says whether an objection brings a step down; a hearing also asks what the
step's own premises rest on.

The full debate still weighs every step at the rating *cited* for it. For the
step about the word that is `wellSupported`, which is also what is worked out
under the evidence standard. Under the tradition standard it is this narrower
hearing, not the full debate, that gives the consistent result. Having every
debate weigh worked-out ratings is the next stage of the design
(`docs/src/computed-ratings.md`).

## What the checks decide

These checks decide whether the disagreement is one between arguments. An
objection that counts as an argument may still lose, and a step whose objections
fail is unopposed, not proved. Which side prevails is what the hearing
works out, from the ratings each side rests on.
-/

namespace TestimonyArguments.SolaFide

open Testimony

open Testimony Testimony.Bib Testimony.Logic Testimony.Logic.Framework

/-! ### The objections, assessed -/

/-- **Canon 24, against "fruit, not ground".** It is argued, and it accepts
Westminster's proof texts. But it states that good works are a cause of the
increase of justification on the council's word alone. So it is an argument
under the tradition standard and not under the evidence standard. -/
def canon24Assessment : Assessment Claim where
  dissenter := "Trent, canon 24"
  against := fruitLine.name
  dissent :=
    { claim := p .worksAreFruitNotGround
    , grounds := fruitLine.grounds
    , position := catholicJamesOnWorks }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.worksCauseIncreaseOfJustification, .jamesKeepsHisWordsThroughTheParagraph])
        , (.tradition, [])
        , (.scriptural,
            [.worksCauseIncreaseOfJustification, .jamesKeepsHisWordsThroughTheParagraph]) ] }
  checked := by horn_certify

/-- **Chapter 16, against "fruit, not ground".** It is argued, and it accepts
Westminster's proof texts. Its starting points are the texts that promise a
reward, which are Scripture and which Westminster accepts, and the claim that
the reward is given to the works as merits. The texts do not say that; Trent
states it on its own word ("we must believe"). So it is an argument under the
tradition standard and not under the evidence standard. -/
def rewardAssessment : Assessment Claim where
  dissenter := "Trent, Session VI, ch. 16"
  against := fruitLine.name
  dissent :=
    { claim := p .worksAreFruitNotGround
    , grounds := fruitLine.grounds
    , position := trentOnReward }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.rewardRenderedToMerits])
        , (.tradition, [])
        , (.scriptural, [.rewardRenderedToMerits]) ] }
  checked := by horn_certify

/-- **Trent's reading of James's word, against the step about the word.** It takes
as a premise that James's "justified" means the increase of justice, and that
premise alone contradicts the step's conclusion. A disagreement, not an
argument, under any standard. -/
def trentWordAssessment : Assessment Claim where
  dissenter := "Trent, Session VI, ch. 10"
  against := jamesLexicalLine.name
  dissent :=
    { claim := notP .jamesJustifyDenotesIncrease
    , grounds := jamesLexicalLine.grounds
    , position := catholicJamesOnTheWord }
  findings :=
    { consistent := true, denies := true, grants := true, argued := false, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.jamesJustifyDenotesIncrease, .jamesKeepsHisWordsThroughTheParagraph])
        , (.tradition, [])
        , (.scriptural, [.jamesJustifyDenotesIncrease, .jamesKeepsHisWordsThroughTheParagraph]) ] }
  checked := by horn_certify

/-- **The reading through Paul, against the step about the word.** It is argued,
from Paul's word as renewal and James's word as Paul's, and it accepts the
step's starting points. It is an argument under the tradition standard. Under
the evidence standard it is not, because one of its starting points, that
James's word is Paul's, rests on Trent's word alone. -/
def renewalAssessment : Assessment Claim where
  dissenter := "The renewal reading"
  against := jamesLexicalLine.name
  dissent :=
    { claim := notP .jamesJustifyDenotesIncrease
    , grounds := jamesLexicalLine.grounds
    , position := renewalOnTheWord }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.jamesUsesDikaioAsPaul, .jamesKeepsHisWordsThroughTheParagraph])
        , (.tradition, [])
        , (.scriptural, [.jamesUsesDikaioAsPaul, .jamesKeepsHisWordsThroughTheParagraph]) ] }
  checked := by horn_certify

/-- **Trent's reading of James's word is a disagreement, not an argument.** What it
states outright includes the increase of justice, which alone contradicts the
step's conclusion. It needs no step of its own to reach its denial. -/
theorem trent_on_the_word_is_asserted :
    trentWordAssessment.findings.kind = .asserted ∧
      ∀ s, ¬ Dissent.Credible s trentWordAssessment.dissent := by
  refine ⟨by decide, fun s => trentWordAssessment.complete ?_⟩
  cases s <;> decide

/-! ### The steps, rated -/

/-- **"Works are fruit, not ground", with the objections to it**: canon 24's and
chapter 16's. Chapter 16's is the strongest known: it argues from texts both
sides accept. -/
def fruitStep : RatedStep Claim where
  step := fruitLine.name
  support := fruitSource
  register := [canon24Assessment, rewardAssessment]
  strongest := some 1

/-- **The rating of "fruit, not ground" depends on whether a council's word
counts.** Under the evidence standard its support stands at `wellSupported`.
Both of Trent's objections are argued, and each rests at one claim on the
council's word alone: canon 24's, that works cause the increase of
justification; and chapter 16's, that the reward the texts promise is given to
the works as merits. Under the tradition standard, which allows the council's
word, both count as arguments, and the step is `disputed`. So Trent's
objection, as written down here, needs one claim cited to the council alone. -/
@[headline]
theorem fruit_step_ratings :
    fruitStep.ratings =
      [ (.evidence, .stands .wellSupported)
      , (.tradition, .disputedBy ["Trent, canon 24", "Trent, Session VI, ch. 16"])
      , (.scriptural, .stands .wellSupported) ] := by
  decide +kernel

#print axioms fruit_step_ratings

/-- **The step about James's word, with the objections to it**: Trent's reading of
the word, and the reading through Paul, which is the strongest known objection
because it argues for the increase from Paul's word. -/
def lexicalStep : RatedStep Claim where
  step := jamesLexicalLine.name
  support := jamesLexicalSource
  register := [trentWordAssessment, renewalAssessment]
  strongest := some 1

/-- **The rating of the step about James's word depends on whether a council's word
counts.** Under the evidence standard its support stands at `wellSupported`.
Every objection written down fails a check, the strongest known among them,
because the reading through Paul rests its claim that James's word is Paul's on
Trent alone. Under the tradition standard, which allows Trent's word, that
reading counts as an argument and the step is `disputed`. -/
@[headline]
theorem lexical_step_ratings :
    lexicalStep.ratings =
      [ (.evidence, .stands .wellSupported)
      , (.tradition, .disputedBy ["The renewal reading"])
      , (.scriptural, .stands .wellSupported) ] := by
  decide +kernel

#print axioms lexical_step_ratings

/-- **Before the strongest objection was written down, no rating above `disputed`
was permitted.** With only Trent's reading of the word on record, no objection
counts as an argument. But the strongest known one is missing, so the rating is
withheld under every standard. Writing down the reading through Paul is what
changes it: to `wellSupported` under the evidence standard, and to `disputed`
under the tradition standard. -/
theorem lexical_step_before_the_steelman :
    ({ lexicalStep with
        register := [trentWordAssessment], strongest := none, overruled := [] }).ratings =
      [(.evidence, .withheld), (.tradition, .withheld), (.scriptural, .withheld)] := by
  decide +kernel

/-! ### Rome's steps, by the same checks -/

/-- **Westminster, against Trent's premise that the reward is given to merits**
(XVI.5, XVI.6). It argues from texts Westminster gives as proofs: Hebrews 6:10,
one of Trent's own four; Luke 17:10; Romans 4:4–5; 1 Peter 2:5. It argues by a
step of its own, its reading of them. Every claim it states outright is a text.
So it is an argument under all three standards. -/
def westminsterAssessment : Assessment Claim where
  dissenter := "Westminster XVI.5, XVI.6"
  against := "Trent: the reward is rendered to merits (ch. 16, canon 32)"
  dissent :=
    { claim := p .rewardRenderedToMerits
    , position := westminsterOnReward }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **The Reformed reconciliation, against canon 24's step.** It accepts James 2:24,
the works by which Abraham and Rahab were justified, and canon 24's own claim
that works cause the increase. It argues from Westminster's proof texts that
works are the fruit of faith and not its ground. What it states outright rests
on Scripture and on readings argued from it. So it is an argument under every
standard. -/
def harmonyOnCanon24Assessment : Assessment Claim where
  dissenter := "The Reformed harmony (Westminster XVI.2, XVI.5)"
  against := catholicJamesWorksLine.name
  dissent :=
    { claim := notP .worksAreFruitNotGround
    , grounds := catholicJamesWorksLine.grounds
    , position := jamesHarmonyCase }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.fruitTextsShareFaithAndWorks])
        , (.tradition, [])
        , (.scriptural, [.fruitTextsShareFaithAndWorks]) ] }
  checked := by horn_certify

/-- **The Reformed reconciliation, against chapter 16's step.** It accepts the
reward texts, and accepts for the sake of argument even that the reward is given
to merits. It argues that works are the fruit of faith and not its ground. An
argument under all three standards. Westminster's own answer goes further and
denies the second starting point (`westminsterAssessment`), because "we cannot
by our best works merit pardon of sin, or eternal life at the hand of God"
(XVI.5). -/
def harmonyOnRewardAssessment : Assessment Claim where
  dissenter := "The Reformed harmony (Westminster XVI.2, XVI.5)"
  against := trentRewardLine.name
  dissent :=
    { claim := notP .worksAreFruitNotGround
    , grounds := trentRewardLine.grounds
    , position := jamesHarmonyCase }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.fruitTextsShareFaithAndWorks])
        , (.tradition, [])
        , (.scriptural, [.fruitTextsShareFaithAndWorks]) ] }
  checked := by horn_certify

/-- **The argument from James's word, against the reading through Paul.** It
grants that reading's starting points as starting points: that Paul's "justify"
means renewal, that James uses the word as Paul does, that Abraham was justified
by works, and that James keeps his words through the paragraph. Holding them
beside its own does not contradict it, because what contradicts it is the
reading's step, not its premises. It argues, from the word's use outside Paul and
the rule of least meaning, that James's "justified" does not mean the increase of
justice. So it is an argument against the reading's step, as that reading is
against its own (`renewalAssessment`).

It is held to the standards by the same test. Two of its starting points rest on
Calvin's word: that James uses "justify" as it is used outside Paul (Calvin on
James 2:21), and that James keeps his words in one sense through 2:21–25 (Calvin
on James 2:24, with Trent). So it is an argument under the tradition standard,
and not under the evidence or the Scripture standard. -/
def lexicalOnRenewalAssessment : Assessment Claim where
  dissenter := "James's word (δικαιόω, “justify”, by the rule of least meaning)"
  against := renewalWordLine.name
  dissent :=
    { claim := p .jamesJustifyDenotesIncrease
    , grounds := renewalWordLine.grounds
    , position := jamesLexicalCase }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.jamesUsesDikaioAsOutsidePaul, .jamesKeepsHisWordsThroughTheParagraph])
        , (.tradition, [])
        , (.scriptural, [.jamesUsesDikaioAsOutsidePaul, .jamesKeepsHisWordsThroughTheParagraph])
        ] }
  checked := by horn_certify

/-- **The reading through Paul's step, with the objection to it**: the argument
from James's word, the strongest known, because it argues from the word's use
outside Paul and does not merely deny the reading. -/
def renewalStep : RatedStep Claim where
  step := renewalWordLine.name
  support := renewalWordSource
  register := [lexicalOnRenewalAssessment]
  strongest := some 0

/-- **The rating of the reading through Paul depends on whether a theologian's word
counts.** Under the tradition standard the argument from James's word is an
argument against it, and the step is `disputed`. Under the evidence and the
Scripture standards the argument from James's word is not heard, because it
rests on Calvin's word at two premises, and the step stands at its cited rating,
which is `disputed` already.

Set beside `lexical_step_ratings`, the two readings of James's word are held to
the same test, and each fails it at the evidence standard for the same kind of
reason: each needs a reader's word for how James uses "justify". -/
@[headline]
theorem renewal_step_ratings :
    renewalStep.ratings =
      [ (.evidence, .stands .disputed)
      , (.tradition,
          .disputedBy ["James's word (δικαιόω, “justify”, by the rule of least meaning)"])
      , (.scriptural, .stands .disputed) ] := by
  decide +kernel

#print axioms renewal_step_ratings

/-- **The Reformed reconciliation meets the same test against chapter 16's step as
against canon 24's.** Its position is the same in both, so what the checks find
of it is the same, under every standard. That is why the record of the debate
can enter it once. -/
theorem harmony_assessed_alike :
    harmonyOnRewardAssessment.findings = harmonyOnCanon24Assessment.findings := by
  decide

/-- **Trent's premise that the reward is given to merits, with the objection to
it**: Westminster's, the strongest known. -/
def meritPremise : RatedStep Claim where
  step := "Trent: the reward is rendered to merits (ch. 16, canon 32)"
  support := (baseCite .rewardRenderedToMerits).source
  register := [westminsterAssessment]
  strongest := some 0

/-- **Canon 24's step, with the objection to it**: the Reformed reconciliation's. -/
def canon24Step : RatedStep Claim where
  step := catholicJamesWorksLine.name
  support := trentWorksSource
  register := [harmonyOnCanon24Assessment]
  strongest := some 0

/-- **Chapter 16's step, with the objection to it**: the Reformed reconciliation's. -/
def rewardStep : RatedStep Claim where
  step := trentRewardLine.name
  support := trentRewardSource
  register := [harmonyOnRewardAssessment]
  strongest := some 0

/-- **The same checks, applied the other way: what Rome's steps meet under each
standard.** Westminster's answer to Trent's premise about merit argues from texts
and rests on no one's word alone. So it counts as an argument under every
standard, and Trent's premise is `disputed` under all three.

The Reformed reconciliation's answers to canon 24's step and to chapter 16's are
another matter. Each needs Ephesians 2:8–10 and James 2:18 to use "faith" and
"works" in one sense, so that Paul's works and James's are the same works, and
only Westminster (XVI.2) and Calvin (on James 2:18) say that they do. So each
answer rests at that premise on a confession's and a theologian's word. It is an
argument under the tradition standard, and not under the evidence or the
Scripture standard. There, canon 24's step and chapter 16's stand at their cited
rating, `disputed`.

Set beside `fruit_step_ratings`, the checks find the two sides alike. Trent's
objections to the Reformed step are arguments only under the standard that
allows the council's word, and the Reformed objections to Trent's two steps are
arguments only under the standard that allows the Assembly's. The one exception
is Westminster's answer on merit, which needs no one's word. -/
@[headline]
theorem rome_steps_ratings :
    meritPremise.ratings =
        [ (.evidence, .disputedBy ["Westminster XVI.5, XVI.6"])
        , (.tradition, .disputedBy ["Westminster XVI.5, XVI.6"])
        , (.scriptural, .disputedBy ["Westminster XVI.5, XVI.6"]) ] ∧
      canon24Step.ratings =
        [ (.evidence, .stands .disputed)
        , (.tradition, .disputedBy ["The Reformed harmony (Westminster XVI.2, XVI.5)"])
        , (.scriptural, .stands .disputed) ] ∧
      rewardStep.ratings =
        [ (.evidence, .stands .disputed)
        , (.tradition, .disputedBy ["The Reformed harmony (Westminster XVI.2, XVI.5)"])
        , (.scriptural, .stands .disputed) ] := by
  decide +kernel

#print axioms rome_steps_ratings

/-- **Westminster's answer rests on no one's word alone; Trent's claim does.** Every
claim that Westminster's reading of the reward states outright is a text it
gives as a proof. The one claim chapter 16 adds to its texts, that the reward is
given to merits, is the council's own. -/
theorem westminster_answers_from_the_texts :
    westminsterOnReward.restingOnAuthority = [] ∧
      trentOnReward.restingOnAuthority = [.rewardRenderedToMerits] := by
  decide

/-! ### Trent's definition, and whether faith suffices -/

/-- Trent's step from its definition to the denial that faith suffices. If
justification is the renewal of the inward person by charity poured in, then
faith, "unless hope and charity be added thereto, neither unites man perfectly
with Christ" (Session VI, ch. 7), and whoever says that "nothing else is
required to co-operate" is anathema (canon 9). Rated `disputed`: the Reformed
read Luke 18 and Luke 7:50 as a plea that sufficed (`luke18Line`). -/
def trentSufficiencySource : Source :=
  { primary := .work tannerDecrees
      (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 7; canon 9")
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- **Faith does not suffice, from Trent's definition** (ch. 7, canon 9): the
definition, and the step from it. This states Trent's denial as these pages
state it throughout, as a consequence of what Trent says justification is
(`trentDefinitionSteps`). -/
@[solaFideDefs]
def trentSufficiencyLine : Line Claim :=
  { name := "Faith does not suffice (Trent, ch. 7, canon 9)"
  , grounds := [p .justificationIncludesSanctification]
  , step := p .justificationIncludesSanctification ➝ notP .faithIsSufficient
  , delivers := notP .faithIsSufficient
  , inference := some trentSufficiencySource }

/-- Trent on whether faith suffices, as a position of its own. -/
@[solaFideDefs]
def trentOnSufficiency : ArgumentPackage Claim :=
  trentSufficiencyLine.asPackage baseCite "Faith does not suffice"

/-- **Paul's word, as the Latin West read it.** Augustine explained "being
justified" as "being made righteous", and Trent reads the Apostle so (ch. 8). So
Paul's "justify" (δικαιόω) means the renewal of the inward person. This is
Trent's definition taken as a claim about the word (`trentOnPaulsWord`), set out
as a line of argument. -/
@[solaFideDefs]
def trentWordLine : Line Claim :=
  { name := "Paul's word, as the Latin West read it (Augustine; Trent, ch. 8)"
  , grounds := [p .augustineReadsJustifyAsMakeRighteous, p .latinWordBearsPaulsSense]
  , step :=
      ⋀ [p .augustineReadsJustifyAsMakeRighteous, p .latinWordBearsPaulsSense]
      ➝ p .paulsJustifyDenotesRenewal
  , delivers := p .paulsJustifyDenotesRenewal
  , inference := some trentReadsPaulsWord }

/-- Trent's reading of Paul's word, as a position of its own. -/
@[solaFideDefs]
def trentOnTheWordOfPaul : ArgumentPackage Claim :=
  trentWordLine.asPackage baseCite "Paul's δικαιόω (“justify”) denotes renewal"

/-- **Paul's gospel, against Trent's definition taken as a claim about what God
does.** It argues from Galatians 1:6–9, 2:21 and 5:2–4, 1 Corinthians 15:3,
Romans 8:33–34 and the courtroom sense of the verb. Every claim it states
outright is a text, or a reading argued from the lexicon. An argument under all
three standards. -/
def gospelOnDefinitionAssessment : Assessment Claim where
  dissenter := "Paul's gospel (Galatians 1; Westminster XI.1)"
  against := "Trent: justification is the renewal of the inward man (ch. 7)"
  dissent :=
    { claim := p .justificationIncludesSanctification
    , position := galatianGospel }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **Romans 4, against Trent's definition.** The righteousness God counts to the
ungodly is sin not counted (4:5–8), and the verb is a courtroom word. An
argument under every standard. -/
def romansFourOnDefinitionAssessment : Assessment Claim where
  dissenter := "Romans 4:3–8"
  against := "Trent: justification is the renewal of the inward man (ch. 7)"
  dissent :=
    { claim := p .justificationIncludesSanctification
    , position := romansFourCase }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **Romans 4, on Paul's word, against Trent's definition taken as a claim about
the word.** Paul explains the righteousness God counts to the ungodly as sin not
counted (4:5–8), and by the rule of least meaning his verb means no more than
that verdict. It argues from Paul's own text, without assuming the courtroom
sense. So it is an argument under all three standards, and the strongest known
against taking the definition this way. -/
def romansFourOnWordAssessment : Assessment Claim where
  dissenter := "Romans 4:3–8, on Paul's word"
  against := "Trent: Paul's δικαιόω (“justify”) denotes renewal (ch. 8, with Augustine)"
  dissent :=
    { claim := p .paulsJustifyDenotesRenewal
    , position := romansFourOnTheWord }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **The argument from Paul's word, against Trent's definition taken as a claim
about the word.** It holds as a premise that Paul's "justify" is a verdict, cited
to the lexicon, and argues from that, from Paul's other words for renewal and
from the rule of least meaning that the word does not also mean renewal. So it
reaches its denial by a step, and is an argument under all three standards.
Trent's reading stands against it in the same way
(`trentWordOnLexicalAssessment`): each grants the verdict sense, and each argues
its own answer to whether that is all the word means. -/
def lexicalOnWordAssessment : Assessment Claim where
  dissenter := "Paul's word (by the rule of least meaning)"
  against := "Trent: Paul's δικαιόω (“justify”) denotes renewal (ch. 8, with Augustine)"
  dissent :=
    { claim := p .paulsJustifyDenotesRenewal
    , position := lexicalCase }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **Luke 18, against Trent's step to "faith does not suffice".** The tax
collector's plea, without works, and God's verdict. It can be held together with
Trent's definition, the step's starting point, and argues that the plea
sufficed. An argument under all three standards. -/
def luke18OnSufficiencyAssessment : Assessment Claim where
  dissenter := "Luke 18:9–14 (the tax collector justified)"
  against := trentSufficiencyLine.name
  dissent :=
    { claim := notP .faithIsSufficient
    , grounds := trentSufficiencyLine.grounds
    , position := luke18Case }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **Trent's definition, with the objections to it**: Paul's gospel and Romans 4. -/
def definitionPremise : RatedStep Claim where
  step := "Trent: justification is the renewal of the inward man (ch. 7)"
  support := (baseCite .justificationIncludesSanctification).source
  register := [gospelOnDefinitionAssessment, romansFourOnDefinitionAssessment]
  strongest := some 0

/-- **Trent's reading of Paul's word, with the objections to it**: Romans 4 on the
word, the strongest known, and the argument from Paul's word. -/
def wordPremise : RatedStep Claim where
  step := "Trent: Paul's δικαιόω (“justify”) denotes renewal (ch. 8, with Augustine)"
  support := (baseCite .paulsJustifyDenotesRenewal).source
  register := [romansFourOnWordAssessment, lexicalOnWordAssessment]
  strongest := some 0

/-- **Trent's step to "faith does not suffice", with the objection to it**: Luke 18. -/
def sufficiencyStep : RatedStep Claim where
  step := trentSufficiencyLine.name
  support := trentSufficiencySource
  register := [luke18OnSufficiencyAssessment]
  strongest := some 0

/-- **Trent's definition, and what follows from it, are disputed under every
standard.** Taken as a claim about what God does, the definition is met by
Paul's gospel and Romans 4. Taken as a claim about Paul's word, it is met by
Romans 4's explanation of the verb. Its step to "faith does not suffice" is met
by Luke 18. Each of those argues from texts and from evidence anyone can check,
so each is an argument under each of the three standards. `disputed` means
there is an argued objection, still to be weighed. -/
@[headline]
theorem trent_definition_ratings :
    definitionPremise.ratings =
        [ (.evidence, .disputedBy
            ["Paul's gospel (Galatians 1; Westminster XI.1)", "Romans 4:3–8"])
        , (.tradition, .disputedBy
            ["Paul's gospel (Galatians 1; Westminster XI.1)", "Romans 4:3–8"])
            , (.scriptural, .disputedBy
            ["Paul's gospel (Galatians 1; Westminster XI.1)", "Romans 4:3–8"]) ] ∧
      wordPremise.ratings =
        [ (.evidence, .disputedBy ["Romans 4:3–8, on Paul's word",
            "Paul's word (by the rule of least meaning)"])
        , (.tradition, .disputedBy ["Romans 4:3–8, on Paul's word",
            "Paul's word (by the rule of least meaning)"])
        , (.scriptural, .disputedBy ["Romans 4:3–8, on Paul's word",
            "Paul's word (by the rule of least meaning)"]) ] ∧
      sufficiencyStep.ratings =
        [ (.evidence, .disputedBy ["Luke 18:9–14 (the tax collector justified)"])
        , (.tradition, .disputedBy ["Luke 18:9–14 (the tax collector justified)"])
        , (.scriptural, .disputedBy ["Luke 18:9–14 (the tax collector justified)"]) ] := by
  decide +kernel

#print axioms trent_definition_ratings

/-- **Trent's reading of Paul's word, against the step about the word.** It argues
its conclusion from Augustine's explanation: Paul's "justify" means making
righteous. It can be held with every starting point of the step, the courtroom
sense among them, because Trent keeps the verdict: the justified "are not only
reputed, but are truly called, and are, just" (Session VI, ch. 7). So it grants
the step's grounds. But it argues from Augustine's Latin to Paul's Greek: it reads
the verb δικαιόω ("justify") off the Latin *iustificare*, a kindred word, which
gives the Greek a sense its own uses do not show. That step is struck
(`Testimony.Semantics.MadeUp`), and without it the reading no longer denies the
step about Paul's word. -/
def trentWordOnLexicalAssessment : Assessment Claim where
  dissenter := "Trent, with Augustine (ch. 8)"
  against := lexicalLine.name
  dissent :=
    ({ claim := notP .paulsJustifyDenotesRenewal
     , grounds := lexicalLine.grounds
     , position := trentOnTheWordOfPaul } : Dissent Claim).strikingMadeUpSenses
  findings :=
    { consistent := true, denies := false, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.latinWordBearsPaulsSense])
        , (.tradition, [])
        , (.scriptural, [.latinWordBearsPaulsSense]) ] }
  checked := by horn_certify

/-- **Trent's definition taken as a claim about what God does, against the step in
Paul's gospel.** It holds the definition as a premise, and that premise alone
contradicts the step's conclusion. A disagreement, not an argument, under each
of the three standards. -/
def trentGraceOnGospelAssessment : Assessment Claim where
  dissenter := "Trent, read as what God does (ch. 7; Joint Declaration §22)"
  against := "Paul's gospel: a verdict on a finished work is no renewal"
  dissent :=
    { claim := notP .justificationIncludesSanctification
    , grounds := [p .christsWorkIsTheWholeGround, p .dikaioIsForensic, p .romans8_33_34]
    , position := tridentineOnWhatGodDoes }
  findings :=
    { consistent := true, denies := true, grants := true, argued := false, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.justificationIncludesSanctification, .renewalGrowsThroughGoodWorks])
        , (.tradition, [])
        , (.scriptural, [.justificationIncludesSanctification, .renewalGrowsThroughGoodWorks]) ] }
  checked := by horn_certify

/-- **Trent's denial that faith suffices, against Luke 18's step.** It is argued,
from its definition, and it accepts the parable. Its one starting point is the
definition, which rests on the council's word. So it is an argument under the
tradition standard only. -/
def trentSufficiencyOnLuke18Assessment : Assessment Claim where
  dissenter := "Trent, ch. 7 and canon 9"
  against := luke18Line.name
  dissent :=
    { claim := p .faithIsSufficient
    , grounds := luke18Line.grounds
    , position := trentOnSufficiency }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.justificationIncludesSanctification])
        , (.tradition, [])
        , (.scriptural, [.justificationIncludesSanctification]) ] }
  checked := by horn_certify

/-- **Trent on Paul's word at its strongest, against the step about the word.**
Trent's reading with both of the roads a modern Catholic exegete gives it:
Fitzmyer's from Romans 5:19 and Kertelge's from God's effective verdict
(`tridentineOnPaulsWordAtItsStrongest`). Each road ends by giving the verb a
sense its own uses do not show: Fitzmyer's reads it off the adjective
"righteous" (δίκαιοι) in 5:19, and Kertelge's takes it from what God's verdict
does. So the two roads are struck as Trent's step from the Latin is, and what is
left no longer denies the step about Paul's word. -/
def strongestWordOnLexicalAssessment : Assessment Claim where
  dissenter := "Trent, with Fitzmyer and Kertelge (Romans, 118–19)"
  against := lexicalLine.name
  dissent :=
    ({ claim := notP .paulsJustifyDenotesRenewal
     , grounds := lexicalLine.grounds
     , position := tridentineOnPaulsWordAtItsStrongest } : Dissent Claim).strikingMadeUpSenses
  findings :=
    { consistent := true, denies := false, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.justificationIncludesSanctification, .renewalGrowsThroughGoodWorks])
        , (.tradition, [])
        , (.scriptural, [.justificationIncludesSanctification, .renewalGrowsThroughGoodWorks]) ] }
  checked := by horn_certify

/-- **The step about Paul's word, with the objections to it**: Trent's reading of
the word, and the same with Fitzmyer's and Kertelge's roads, the strongest
known. -/
def lexicalWordStep : RatedStep Claim where
  step := lexicalLine.name
  support := leastMeaningSource
  register := [trentWordOnLexicalAssessment, strongestWordOnLexicalAssessment]
  strongest := some 1

/-- **The same checks, from Trent's side.** Trent objects three times to the
Reformed steps over its definition.

- Its reading of Paul's word misses. Trent keeps the courtroom sense, since the
  justified "are not only reputed, but are truly called, and are, just"
  (Session VI, ch. 7), and argues from Augustine that the word means making
  righteous too. But Augustine wrote of the Latin *iustificare*, and the argument
  reads Paul's Greek δικαιόω ("justify") off that Latin word, which Melanchthon
  and Calvin deny, because the Greek word is a courtroom word. Melanchthon: "to
  justify signifies, according to forensic usage, to acquit a guilty one and
  declare him righteous" (*Apology* IV, on Romans 5:1). Calvin: "To justify,
  therefore, is nothing else than to acquit from the charge of guilt"
  (*Institutes* III.xi.3). Reading one word off a kindred one gives it a sense
  its own uses do not show, so that step is struck, and what is left of Trent's
  reading does not deny the step about the word.
- Its definition, taken as a claim about what God does, is stated and not argued
  against Paul's gospel.
- Its denial that faith suffices is an argument against Luke 18's step under the
  tradition standard only, because its one starting point is the definition.

So of Trent's three objections, only the one against Luke 18 counts, and only
under the tradition standard. -/
@[headline]
theorem trent_dissents_from_the_definition_steps :
    trentWordOnLexicalAssessment.findings.kind = .offTarget ∧
      trentGraceOnGospelAssessment.findings.kind = .asserted ∧
      trentSufficiencyOnLuke18Assessment.profile = [(.evidence, false), (.tradition, true)
      , (.scriptural, false)] := by
  decide +kernel

#print axioms trent_dissents_from_the_definition_steps

/-- **The step about Paul's word, after the strike.** Trent's reading of the word,
and the same reading at its strongest with Fitzmyer's road from Romans 5:19 and
Kertelge's from God's effective verdict, each reach "renewal" by a step that
gives the verb δικαιόω ("justify") a sense its own uses do not show: read off the
Latin *iustificare*, off the adjective "righteous" (δίκαιοι) of Romans 5:19, or
from what God's verdict does. The build strikes each such step from a dissent
(`Testimony.Semantics.MadeUp`), whichever side takes it, and what is left of
either reading does not deny the step. So neither is a credible objection under
any standard, and the step stands at its cited rating, `wellSupported`, under
the evidence, tradition and Scripture standards alike. The strongest known
objection is the one entered, so nothing is left out to raise the rating. -/
@[headline]
theorem the_word_step_after_the_strike :
    trentWordOnLexicalAssessment.profile =
        [(.evidence, false), (.tradition, false), (.scriptural, false)] ∧
      strongestWordOnLexicalAssessment.profile =
        [(.evidence, false), (.tradition, false), (.scriptural, false)] ∧
      lexicalWordStep.ratings =
        [(.evidence, .stands .wellSupported), (.tradition, .stands .wellSupported)
        , (.scriptural, .stands .wellSupported)] := by
  decide +kernel

#print axioms the_word_step_after_the_strike

/-! ### Luke 18's step, under each standard -/

/-- **Trent's case, against Luke 18's step.** The same objection as
`trentSufficiencyOnLuke18Assessment`, made by Trent's case as it is heard in the
debate over Jesus' words, which concludes that salvation is not apart from works.
It accepts the parable and argues from its definition of justification, which
rests on the council's word, and on its premise that the renewal grows through
good works (ch. 10), which rests on the council's word too. -/
def tridentineOnLuke18Assessment : Assessment Claim where
  dissenter := "Trent, ch. 7 and canon 9"
  against := luke18Line.name
  dissent :=
    { claim := p .faithIsSufficient
    , grounds := luke18Line.grounds
    , position := tridentineCase }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted :=
        [ (.evidence, [.justificationIncludesSanctification, .renewalGrowsThroughGoodWorks])
        , (.tradition, [])
        , (.scriptural, [.justificationIncludesSanctification, .renewalGrowsThroughGoodWorks])
        ] }
  checked := by horn_certify

/-- **Luke 18's step, with the objection to it**: Trent's, from its definition, the
strongest known. Trent's chapter 6 grounds the dispositions it lists in Hebrews
11:6, Matthew 9:2, Acts 2:38 and Matthew 28:19, but what it sets against the plea
at Luke 18 is the definition: justification is renewal, so faith alone does not
suffice. -/
def luke18Step : RatedStep Claim where
  step := luke18Line.name
  support := luke18StepSource
  register := [tridentineOnLuke18Assessment]
  strongest := some 0

/-- **The rating of Luke 18's step depends on whether a council's word counts.**
The tax collector brings no works, only "God, be merciful to me, sinner that I
am!" (Luke 18:13), and goes home justified (18:14). Calvin draws the step: he
"obtained righteousness solely by imploring pardon". Trent's objection is
argued, and it accepts the parable, but its one starting point is its own
definition of justification, which rests on the council's word. So under the
evidence and the Scripture standards the step stands at `wellSupported`, and
under the tradition standard it is `disputed`, by Trent. -/
@[headline]
theorem luke_eighteen_step_ratings :
    luke18Step.ratings =
      [ (.evidence, .stands .wellSupported)
      , (.tradition, .disputedBy ["Trent, ch. 7 and canon 9"])
      , (.scriptural, .stands .wellSupported) ] := by
  decide +kernel

#print axioms luke_eighteen_step_ratings

/-! ### The debate over Jesus' words, heard under each standard -/


/-- **The register for the debate over Jesus' words**: Trent entered as a dissent
from Luke 18's step, and the step it is rated against. -/
def jesusWordsRegister : Register jesusWordsDispute where
  assessmentOf
    | .trent => some tridentineOnLuke18Assessment
    | _ => none
  ownPosition i a h := by
    cases i <;> simp only [Option.some.injEq, reduceCtorEq] at h
    subst h; rfl
  steps := [luke18Step]

/-- The debate over Jesus' words at each standard's ratings. Each position's
weakest link is as cited, except that under the tradition standard Luke 18's step
is weighed as `disputed`, its computed rating there. -/
declare_rerated jesusWordsRegister
  /-- **Who defeats whom at each standard's ratings**: under the evidence and
  Scripture standards, as in the full debate; under the tradition standard, Trent
  defeats Luke 18 as well, because the two are then rated alike at the link Trent
  attacks. Computed from the positions' premises and the re-rated steps, and
  checked by the kernel. -/
  defeats fun
    | .tradition => (.trent, .luke18) :: jesusWordsDispute.defeatsTable
    | _ => jesusWordsDispute.defeatsTable

/-- How the debate over Jesus' words is settled under the evidence standard:
Trent's dissent rests on its definition, which the standard does not admit, so
Trent is not heard, and Luke's two sayings stand unattacked. -/
declare_verdict jesusWordsUnderEvidenceSettled for (jesusWordsRegister.hearing .evidence)
    using (jesusWordsRegister.under .evidence) :
    .groundedExactly [Witness.listSub _ [.luke7, .luke18]]
      (Witness.Table.sub _
        [ (.matthew7Obedience, .matthew7Faith), (.matthew7Faith, .matthew7Obedience)
        , (.matthew19Way, .matthew19Legal), (.matthew19Legal, .matthew19Way) ])

/-- How it is settled under the tradition standard: Trent is heard, Luke 18's
step is weighed as `disputed`, and Trent ties with each of Luke's sayings, so
nothing is forced. -/
declare_verdict jesusWordsUnderTraditionSettled for (jesusWordsRegister.hearing .tradition)
    using (jesusWordsRegister.under .tradition) :
    .nothingGrounded
      (Witness.Table.sub _
        [ (.luke7, .trent), (.luke18, .trent), (.trent, .luke7)
        , (.matthew7Obedience, .matthew7Faith), (.matthew7Faith, .matthew7Obedience)
        , (.matthew19Way, .matthew19Legal), (.matthew19Legal, .matthew19Way) ])

/-- **What Jesus' words force turns on the standard, and the hearing and the
rating agree.** Under the evidence standard Trent is not heard, because its one
objection to Luke 18 is its own definition of justification, and Luke 7:50 and
Luke 18 are forced: faith sufficed. Under the tradition standard, where a
council's word counts, Trent is heard, the step from the tax collector's plea to
"faith suffices" is weighed as `disputed`, and nothing is forced. -/
@[headline]
theorem luke_eighteen_turns_on_the_standard :
    grounded (jesusWordsRegister.hearing .evidence).defeats =
        Solver.toSet (Witness.listSub _ [WordsParty.luke7, .luke18]) ∧
      grounded (jesusWordsRegister.hearing .tradition).defeats = ∅ :=
  ⟨jesusWordsUnderEvidenceSettled.holds, jesusWordsUnderTraditionSettled.holds⟩

#print axioms luke_eighteen_turns_on_the_standard

/-! ### The reward and the inheritance: Calvin and Aquinas -/

greek_usage inheritanceNounInPaul of "κληρονομία" in Paul
greek_usage heirInPaul of "κληρονόμος" in Paul
greek_usage inheritVerbInPaul of "κληρονομέω" in Paul
greek_usage fellowHeirInPaul of "συγκληρονόμος" in Paul
greek_usage workInPaul of "ἔργον" in Paul
greek_usage lawInPaul of "νόμος" in Paul
greek_usage promiseInPaul of "ἐπαγγελία" in Paul

/-- Every use of a word for inheritance in Paul's letters: κληρονομία
("inheritance"), κληρονόμος ("heir"), κληρονομέω ("inherit"), and the word for
"fellow heir". -/
def inheritanceInPaul : List Testimony.Corpus.Greek.Token :=
  inheritanceNounInPaul ++ heirInPaul ++ inheritVerbInPaul ++ fellowHeirInPaul

/-- The verses a list of words stands in, each once, in order. -/
def versesOf (u : List Testimony.Corpus.Greek.Token) : List (Book × Nat × Nat) :=
  (u.map fun t => (t.book, t.chapter, t.verse)).eraseDups

/-- **Where Paul speaks of inheritance, he never names works.** Paul uses the
words for inheritance twenty-one times, in eighteen verses. ἔργον ("work") stands
in none of those verses. νόμος ("law") stands in three, Romans 4:13, 4:14 and
Galatians 3:18, and ἐπαγγελία ("promise") stands in each of those three: "if the
inheritance is based on the law, it is no longer based on the promise, but God
graciously gave it to Abraham through the promise" (Galatians 3:18). This is a
count of the SBL Greek text, read word by word, and it says nothing beyond what
stands in those verses. -/
theorem paul_inheritance_usage :
    inheritanceInPaul.length = 21 ∧ (versesOf inheritanceInPaul).length = 18 ∧
      (versesOf inheritanceInPaul).filter (· ∈ versesOf workInPaul) = [] ∧
      (versesOf inheritanceInPaul).filter (· ∈ versesOf lawInPaul) =
        [(.galatians, 3, 18), (.romans, 4, 13), (.romans, 4, 14)] ∧
      [(Book.romans, 4, 13), (.romans, 4, 14), (.galatians, 3, 18)].all
        (· ∈ versesOf promiseInPaul) := by
  decide +kernel

/-- **Who draws the step from the inheritance and the gift to "not rendered to
merits".** Calvin, on Colossians 3:24: "it is the reward of inheritance, by which
he means that the very thing that is bestowed in reward of works is freely given
to us by God, for inheritance comes from adoption". On Matthew 25:34–35, Christ
"does not simply invite believers to possess the kingdom, as if they had obtained
it by their merits, but expressly says that it is bestowed on them as heirs", and
the "for" of "For I was hungry" marks "the order of procedure", not the cause. On
Romans 6:23 (*Institutes* III.xiv.21), Paul "employed the comparison to express
the fact, that death is due to the deserts of men, but that life was treasured up
solely in the mercy of God". Rated `wellSupported`: the one cited reader who
grants the inheritance and argues merit from it, Aquinas, must then read the gift
of Romans 6:23 as also a payoff, which the verse's Greek refutes
(`calvin_step_stands_against_aquinas`). -/
def calvinAdoptionSource : Source :=
  { primary := .work calvinPhilippians (.adLoc ⟨.colossians, 3, 24⟩)
  , supporting :=
      [ .work calvinHarmony3 (.adLoc ⟨.matthew, 25, 34⟩)
      , .work calvinInstitutes (.sectionRef "III.xiv.21") ]
  , tradition := .reformedProtestant
  , confidence := .wellSupported }

/-- **The reward is the inheritance, and the inheritance is of adoption and gift**
(Calvin). God rewards the labour of believers. The justified are heirs as
children (Romans 8:17, Galatians 4:7, Titus 3:7). The reward is the inheritance
(Colossians 3:24). Where Paul speaks of inheritance he never names works, and
names the law only to set it against the promise (`paul_inheritance_usage`). And
the eternal life God gives is His gift, which Paul sets against a payoff (Romans
6:23). So the reward is not rendered to the works as merits. -/
@[solaFideDefs]
def calvinAdoptionLine : Line Claim :=
  { name := "The reward of inheritance, of adoption and gift (Calvin, on Colossians 3:24)"
  , grounds :=
      [ p .rewardTextsPromiseReward, p .inheritanceBySonship
      , p .colossians3_24InheritanceTheReward, p .paulsInheritanceVersesNameNoWorks
      , p .romans6_23GiftIsEternalLife, p .giftOfLifeIsNoPayoff ]
  , step :=
      ⋀ [ p .rewardTextsPromiseReward, p .inheritanceBySonship
        , p .colossians3_24InheritanceTheReward, p .paulsInheritanceVersesNameNoWorks
        , p .romans6_23GiftIsEternalLife, p .giftOfLifeIsNoPayoff ]
      ➝ notP .rewardRenderedToMerits
  , delivers := notP .rewardRenderedToMerits
  , inference := some calvinAdoptionSource }

/-- Calvin on the reward, as a position of its own. -/
@[solaFideDefs]
def calvinOnReward : ArgumentPackage Claim :=
  calvinAdoptionLine.asPackage baseCite "The reward is of inheritance, not rendered to merits"

/-- **Who draws the step from the inheritance to merit.** Aquinas: a work "inasmuch
as it proceeds from the grace of the Holy Ghost moving us to life everlasting, it
is meritorious of life everlasting condignly", because its worth "depends on the
dignity of grace, whereby a man ... is adopted as a son of God, to whom the
inheritance is due by right of adoption, according to Romans 8:17". Romans 6:23,
"the gift of God is eternal life", he takes of "the first cause of our reaching
everlasting life, viz. God's mercy. But our merit is a subsequent cause" (I-II
q.114 a.3, ad 2). Rated `disputed`, because Calvin grants the adoption and
denies the merit. -/
def aquinasMeritSource : Source :=
  { primary := .work aquinasSumma (.sectionRef "I-II q.114 a.3")
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- **The inheritance is due by adoption, and a work done in grace merits it**
(Aquinas). The justified are heirs as children (Romans 8:17). The water Christ
gives becomes in them "a fountain of water springing up to eternal life" (John
4:14). So a work moved by that grace merits eternal life, and the reward is
rendered to the works as merits. -/
@[solaFideDefs]
def aquinasMeritLine : Line Claim :=
  { name := "Merit by the grace of the Holy Spirit (Aquinas, I-II q.114 a.3)"
  , grounds := [p .inheritanceBySonship, p .john4_14FountainToEternalLife]
  , step :=
      ⋀ [p .inheritanceBySonship, p .john4_14FountainToEternalLife]
      ➝ p .rewardRenderedToMerits
  , delivers := p .rewardRenderedToMerits
  , inference := some aquinasMeritSource }

/-- **Who draws the step from merit to a payoff.** Aquinas: "Merit and reward
refer to the same, for a reward means something given anyone in return for work
or toil, as a price for it" (I-II q.114 a.1). Against condign merit he sets the
gloss on Romans 6:23, "He might have truly said: 'The wages of justice, life
everlasting'; but He preferred to say 'The grace of God, life everlasting'", and
answers that the verse is "to be understood of the first cause of our reaching
everlasting life, viz. God's mercy. But our merit is a subsequent cause" (a.3,
ad 2). He qualifies the debt: God "is made our debtor" not "simply, but His own"
(a.1, ad 3); the price stays a price. Rated `disputed`: the Catholic side of the
Joint Declaration takes "meritorious" to mean only that "a reward in heaven is
promised to these works" (§38), granting the merit and the verse without making
the gift a payoff. -/
def aquinasPriceSource : Source :=
  { primary := .work aquinasSumma (.sectionRef "I-II q.114 a.1; a.3, ad 2")
  , supporting := [.work jointDeclarationJustification (.sectionRef "§38")]
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- **Merit is a price, so the gift is also paid** (Aquinas). A reward is given
for work "as a price for it", and eternal life is merited by a work done in
grace. Romans 6:23 calls eternal life the gift of God; that is said of its first
cause, and merit is a subsequent cause. So the life the verse calls a gift is
also a payoff for the work. -/
@[solaFideDefs]
def aquinasPriceLine : Line Claim :=
  { name := "Merit a price, the gift a first cause (Aquinas, I-II q.114 a.1, a.3 ad 2)"
  , grounds := [p .rewardRenderedToMerits, p .romans6_23GiftIsEternalLife]
  , step :=
      ⋀ [p .rewardRenderedToMerits, p .romans6_23GiftIsEternalLife] ➝
        p .giftOfLifeIsAlsoAPayoff
  , delivers := p .giftOfLifeIsAlsoAPayoff
  , inference := some aquinasPriceSource }

open Testimony.Semantics in
/-- **The fault Aquinas's step commits: it reads the gift as what Paul sets it
against.** Romans 6:23 says "the payoff (ὀψώνιον) of sin is death, but (δέ) the
gift (χάρισμα) of God is eternal life". The step concludes that the gift is also
a payoff for work. Paul's own words in the verse set the two apart, and the
Vulgate Aquinas read keeps them apart (*stipendia ... gratia autem*). So the step
carries into Paul's verse a sense its own words exclude. The check finds it from
the Greek, and the claim is rated `refuted`. -/
def aquinasPriceLine.expected : List (Finding Claim) :=
  [.againstContrast [.isAlso .charisma Meanings.SolaFide.romansGift .opsonion
    Meanings.SolaFide.romansPayoff]]

/-- **Aquinas on merit, as a position of its own**: the merit of a work done in
grace (`aquinasMeritLine`), and what he makes of Romans 6:23 by his own account of
merit (`aquinasPriceLine`). -/
@[solaFideDefs]
def aquinasOnMerit : ArgumentPackage Claim :=
  { name := "The reward is rendered to works done in grace as merits"
  , cite := baseCite
  , premises :=
      aquinasMeritLine.grounds ++ [p .romans6_23GiftIsEternalLife] ++
        [aquinasMeritLine.step, aquinasPriceLine.step]
  , conclusion := p .rewardRenderedToMerits
  , conclusionLabel := "the reward is rendered to works done in grace as merits"
  , inferences := [aquinasMeritSource, aquinasPriceSource] }

/-- **What Romans 6:23 reads against Aquinas**: the verse sets the gift against
the payoff, so the reading that makes the gift also a payoff is refuted by the
verse itself (`Testimony.Corpus.Greek.payoffAgainstGift`). -/
def romansSetsTheGiftApart : Refutation Claim :=
  { claim := .giftOfLifeIsAlsoAPayoff
  , reads := "Romans 6:23 sets the gift (χάρισμα) of God against the payoff (ὀψώνιον) " ++
      "of sin, with \"but\" (δέ)"
  , reading :=
      { primary := .scripture [{ ref := .verse ⟨.romans, 6, 23⟩ }]
      , supporting := [.work calvinInstitutes (.sectionRef "III.xiv.21")]
      , tradition := .christianHistoricalGrammatical
      , confidence := .consensus } }

/-- **Calvin, against Trent's premise that the reward is given to merits.** He
argues from texts, from the count of Paul's words and from his reading of Romans
6:23, by a step of his own: the reward is the inheritance, the inheritance is of
adoption, and the life God gives is His gift, which Paul sets against a payoff.
Every claim he states outright is a text, a count of the text or a reading of
it. So it is an argument under all three standards, as Westminster's is. -/
def calvinAdoptionAssessment : Assessment Claim where
  dissenter := "Calvin, on Colossians 3:24 and Romans 6:23"
  against := "Trent: the reward is rendered to merits (ch. 16, canon 32)"
  dissent :=
    { claim := p .rewardRenderedToMerits
    , position := calvinOnReward }
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **Aquinas, against Calvin's step.** He grants the reward texts, the
inheritance by adoption, Colossians 3:24, Paul's inheritance verses and the
words of Romans 6:23, and argues from Romans 8:17 and John 4:14 that a work done
in grace merits eternal life. But by his own account a reward is given for work
"as a price for it" (a.1), so the life Romans 6:23 calls God's gift is, on his
reading, also a payoff for the work. The verse itself sets the gift against the
payoff, so his position cannot be held together with what the verse says: the
checks find it inconsistent, and it cannot grant Calvin's reading of the verse
either. -/
def aquinasOnAdoptionAssessment : Assessment Claim where
  dissenter := "Aquinas, I-II q.114 a.1, a.3"
  against := calvinAdoptionLine.name
  dissent :=
    { claim := notP .rewardRenderedToMerits
    , grounds := calvinAdoptionLine.grounds
    , position := aquinasOnMerit
    , refuted := [romansSetsTheGiftApart] }
  findings :=
    { consistent := false, denies := true, grants := false, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **Aquinas, against Calvin's reading of Romans 6:23.** The same position: what
he holds of merit makes the gift also a payoff, and the verse sets the two apart.
So this dissent fails the same way, as inconsistent with what the verse says. -/
def aquinasOnTheGiftAssessment : Assessment Claim where
  dissenter := "Aquinas, I-II q.114 a.1, a.3"
  against := "Calvin: the gift of Romans 6:23 is not a payoff (Institutes III.xiv.21)"
  dissent :=
    { claim := p .giftOfLifeIsNoPayoff
    , position := aquinasOnMerit
    , refuted := [romansSetsTheGiftApart] }
  findings :=
    { consistent := false, denies := true, grants := false, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **Calvin's step, with the objection to it**: Aquinas's, the strongest known,
because it grants the inheritance by adoption and argues merit from it. -/
def adoptionStep : RatedStep Claim where
  step := calvinAdoptionLine.name
  support := calvinAdoptionSource
  register := [aquinasOnAdoptionAssessment]
  strongest := some 0

/-- **Calvin's reading of Romans 6:23, with the objection to it**: Aquinas's, the
only one cited. -/
def giftPremise : RatedStep Claim where
  step := "Calvin: the gift of Romans 6:23 is not a payoff (Institutes III.xiv.21)"
  support := (baseCite .giftOfLifeIsNoPayoff).source
  register := [aquinasOnTheGiftAssessment]
  strongest := some 0

/-- **Trent's premise that the reward is given to merits, with both objections
entered**: Westminster's and Calvin's from the inheritance and the gift. -/
def meritPremiseWithAdoption : RatedStep Claim where
  step := meritPremise.step
  support := meritPremise.support
  register := [westminsterAssessment, calvinAdoptionAssessment]
  strongest := some 0

open Testimony.Semantics in
/-- **Aquinas reads the gift of Romans 6:23 as what Paul sets it against.** Paul
writes "the payoff (ὀψώνιον) of sin is death, but (δέ) the gift (χάρισμα) of God
is eternal life", and the build finds the "but" between the two words in the
Greek. Aquinas's step from his account of merit concludes that the gift is also
a payoff for work. The check names that as reading a word as what its author, in
the same verse, sets it against, and finds it in the step's conclusion and in no
other claim of the step. So his reading of the verse is rated `refuted`, from the
Greek and not from anyone's say-so. The Vulgate he read keeps the same contrast,
*stipendia ... gratia autem*, so the Latin does not excuse the reading. -/
theorem aquinas_reads_the_gift_as_a_payoff :
    (HasMeanings.means Claim.giftOfLifeIsAlsoAPayoff).againstContrast = true ∧
      (HasMeanings.means Claim.giftOfLifeIsNoPayoff).againstContrast = false ∧
      (HasMeanings.means Claim.romans6_23GiftIsEternalLife).againstContrast = false ∧
      (aquinasPriceLine.asMove?.map Move.againstContrasts) =
        some [.isAlso .charisma Meanings.SolaFide.romansGift .opsonion
          Meanings.SolaFide.romansPayoff] := by
  decide +kernel

/-- **Calvin's step and his reading of Romans 6:23 stand against Aquinas, and
Trent's premise stays disputed.** Aquinas's objection to Calvin's step grants
its texts and argues merit from Romans 8:17 and John 4:14. But merit, as he
defines it, is a price paid for work, so his position makes the gift of Romans
6:23 also a payoff, and the verse sets the gift against the payoff. His position
cannot be held with the verse, so his objection fails every check that needs it
consistent, under every standard, and Calvin's step stands at its cited
`wellSupported`. His objection to Calvin's reading of the verse fails the same
way, and that reading stands at `wellSupported` too. Trent's premise that the
reward is rendered to merits is still `disputed`, by Westminster and by Calvin:
the Catholic side of the *Joint Declaration* takes "meritorious" to mean only
that a reward is promised, which makes no gift a payoff, so the verse alone does
not settle Trent's word as it settles Aquinas's definition. -/
@[headline]
theorem calvin_step_stands_against_aquinas :
    adoptionStep.ratings =
        [ (.evidence, .stands .wellSupported), (.tradition, .stands .wellSupported)
        , (.scriptural, .stands .wellSupported) ] ∧
      giftPremise.ratings =
        [ (.evidence, .stands .wellSupported), (.tradition, .stands .wellSupported)
        , (.scriptural, .stands .wellSupported) ] ∧
      meritPremiseWithAdoption.ratings =
        [ (.evidence, .disputedBy ["Westminster XVI.5, XVI.6",
            "Calvin, on Colossians 3:24 and Romans 6:23"])
        , (.tradition, .disputedBy ["Westminster XVI.5, XVI.6",
            "Calvin, on Colossians 3:24 and Romans 6:23"])
        , (.scriptural, .disputedBy ["Westminster XVI.5, XVI.6",
            "Calvin, on Colossians 3:24 and Romans 6:23"]) ] := by
  decide +kernel

#print axioms calvin_step_stands_against_aquinas

/-! ### The debate heard under each standard -/

/-- **The record for the debate over James.** Every position that objects to a
step of the other side is entered as an objection and assessed, whichever side
it is on, together with the steps they are rated against. From Trent's side:
its reading of James's word, canon 24, chapter 16 and the reading through Paul,
against the Reformed steps. From the Reformed side: the argument from James's
word, against the reading through Paul; the Reformed reconciliation, against
canon 24's step and chapter 16's, which it meets alike
(`harmony_assessed_alike`); and Westminster on the reward, against Trent's
premise that the reward is given to merits. So each standard hears or sets
aside both sides by one test.

Two kinds of position are not entered. The argument about James's faith objects
to no step of Trent's. Trent's Latin readings of Revelation 22:11 and Sirach
18:22, and the Greek of the two verses, are readings of texts that the texts
themselves answer. -/
def jamesRegister : Register jamesDispute where
  assessmentOf
    | .trentOnTheWord => some trentWordAssessment
    | .trentOnWorks => some canon24Assessment
    | .trentOnReward => some rewardAssessment
    | .renewalOnTheWord => some renewalAssessment
    | .lexical => some lexicalOnRenewalAssessment
    | .harmony => some harmonyOnCanon24Assessment
    | .westminsterOnReward => some westminsterAssessment
    | _ => none
  ownPosition i a h := by
    cases i <;> simp only [Option.some.injEq, reduceCtorEq] at h <;> subst h <;> rfl
  steps := [fruitStep, lexicalStep, canon24Step, rewardStep, renewalStep]

/-- The debate at each standard's ratings. Each position's weakest link is as
cited, with one exception: under the tradition standard the step about James's
word is weighed as `disputed`, which is what is worked out for it there. The
argument from James's word already rests on a premise rated `disputed`, so its
weakest link does not move. -/
declare_rerated jamesRegister rows 2
  /-- **Who defeats whom under each standard**: under every standard, as in the full
  debate. Every answer is worked out from the positions' premises with the
  ratings for that standard, and checked by machine. -/
  defeats fun
    | _ => jamesDispute.defeatsTable

/-- The debate heard under the evidence standard. -/
abbrev jamesUnderEvidence := jamesRegister.hearing .evidence

/-- The debate heard under the tradition standard. -/
abbrev jamesUnderTradition := jamesRegister.hearing .tradition

/-- **Who defeats whom under the evidence standard**: as in the full debate, among
the positions heard. -/
theorem jamesUnderEvidence_defeats :
    ∀ i j, jamesUnderEvidence.defeats i j ↔ (i.1, j.1) ∈ jamesRegister.defeatsTable .evidence :=
  fun i j => jamesRegister_defeats .evidence i.1 j.1

/-- **Who defeats whom under the tradition standard**: as in the full debate, among
the positions heard. -/
theorem jamesUnderTradition_defeats :
    ∀ i j, jamesUnderTradition.defeats i j ↔
      (i.1, j.1) ∈ jamesRegister.defeatsTable .tradition :=
  fun i j => jamesRegister_defeats .tradition i.1 j.1

/-- How the debate is settled under the evidence standard. Every position that
rests at some premise on a council's, a confession's or a theologian's word, and
objects to a step of the other side, is set aside. That is each of Trent's
readings of James 2:24 and of the reward texts, and the reading through Paul; and
on the Reformed side the argument from James's word, which rests on Calvin, and
the Reformed reconciliation, which rests on Westminster and Calvin. What is left
is the argument about James's faith, Westminster's answer on the reward, the
Greek of both verses and Trent's Latin readings of them. The first four are
accepted, and the Latin readings fall to the Greek. -/
declare_verdict underEvidenceSettled for jamesUnderEvidence using (jamesRegister.under .evidence) :
    .groundedExactly
      [Witness.listSub _ [.faith, .revelationText, .sirachText, .westminsterOnReward]]
      (Witness.Table.sub _
        [ (.trentOnRevelation, .revelationText), (.trentOnSirach, .sirachText) ])

/-- How the debate is settled under the tradition standard. The argument about
James's faith and the Greek of both verses are accepted first. The argument from
James's word and the reading through Paul defeat each other. So do the Reformed
reconciliation and each of Trent's readings of what works do. Only Trent's
reading of the word is not heard. -/
declare_verdict underTraditionSettled for jamesUnderTradition
    using (jamesRegister.under .tradition) :
    .groundedExactly
      [Witness.listSub _ [.faith, .revelationText, .sirachText]]
      (Witness.Table.sub _
        [ (.lexical, .renewalOnTheWord), (.renewalOnTheWord, .lexical)
        , (.trentOnRevelation, .revelationText), (.trentOnSirach, .sirachText)
        , (.harmony, .trentOnWorks), (.trentOnWorks, .harmony)
        , (.trentOnReward, .harmony), (.westminsterOnReward, .trentOnReward) ])

/-- The reading through Paul holds that James's "justified" means the increase of
justice. -/
theorem renewal_holds_increase :
    Entails (jamesDispute.node .renewalOnTheWord).premises (p .jamesJustifyDenotesIncrease) := by
  establish [solaFideDefs, jamesDispute]

/-- Why the reading through Paul can be defended under the tradition standard: it
answers the argument from James's word, because the two are rated alike. -/
declare_verdict renewalHeard for jamesUnderTradition using (jamesRegister.under .tradition) :
    .credulous ⟨.renewalOnTheWord, by decide⟩
      (Witness.listSub _ [.faith, .renewalOnTheWord, .revelationText, .sirachText])

/-- Why the argument from James's word can be defended there: it answers the reading
through Paul. -/
declare_verdict lexicalHeard for jamesUnderTradition using (jamesRegister.under .tradition) :
    .credulous ⟨.lexical, by decide⟩
      (Witness.listSub _ [.lexical, .faith, .revelationText, .sirachText])

/-- **Which readings of James's "by works" each standard hears.** Under the
evidence standard, and under the Scripture standard, which here asks the same,
none of them: Trent's reading of the word, canon 24, the reading through Paul,
the argument from James's word and the Reformed reconciliation are all set
aside. Each rests at some premise on a reader's word. Every one of them needs
James to keep "justify" and "works" in one sense through 2:21–25, which is
Calvin's reading, and Trent's. The argument from James's word needs Calvin's
word besides, that James uses "justify" as it is used outside Paul; the
reconciliation needs Westminster's and Calvin's, that the fruit texts share
their terms. Under the tradition standard all of them are heard but Trent's
reading of the word, which merely states its answer. -/
theorem james_readings_heard :
    (∀ i, i ∈ [JamesParty.trentOnTheWord, .trentOnWorks, .trentOnReward, .renewalOnTheWord,
        .lexical, .harmony] → ¬ jamesRegister.admits .evidence i ∧
          ¬ jamesRegister.admits .scriptural i) ∧
      (∀ i, i ∈ [JamesParty.trentOnWorks, .trentOnReward, .renewalOnTheWord, .lexical,
        .harmony] → jamesRegister.admits .tradition i) ∧
      ¬ jamesRegister.admits .tradition .trentOnTheWord := by
  decide

/-- **What James's "justified" means depends on the standard.**

Under the evidence standard the question is not heard at all. Both readings of
the word are set aside by the same test. The reading through Paul rests on
Trent's word that James's "justified" (δικαιόω) is Paul's. The argument from
James's word rests on Calvin's word that James uses it as it is used outside
Paul. And both rest on Calvin's and Trent's shared reading that James keeps his
words in one sense through 2:21–25. So neither is forced, and neither is
accepted: what is accepted is the argument about James's faith, Westminster's
answer on the reward and the Greek of both verses.

Under the tradition standard both are heard, as in the full debate, and whether
James's word means the increase of justice is contested. Each side can be
defended, and neither is forced.

Under the tradition standard the verdict and the rating agree. Under the evidence
standard they do not line up: the step about James's word stands there at
`wellSupported` (`lexical_step_ratings`), because no objection the standard
admits brings it down, but the argument that takes the step is not heard,
because two of its own premises rest on Calvin's word.

As the readings are written down here, each takes a reader's word at a premise
the evidence standard does not admit. An argument from evidence alone that
settled the word would change that. -/
@[headline]
theorem james_word_turns_on_the_standard :
    grounded jamesUnderEvidence.defeats =
        Solver.toSet
          (Witness.listSub _ [.faith, .revelationText, .sirachText, .westminsterOnReward]) ∧
      ¬ jamesRegister.admits .evidence .lexical ∧
      ¬ jamesRegister.admits .evidence .renewalOnTheWord ∧
      Nonempty (Contested jamesUnderTradition (p .jamesJustifyDenotesIncrease)) :=
  ⟨underEvidenceSettled.holds, by decide, by decide,
    ⟨{ holder := ⟨.renewalOnTheWord, by decide⟩
       denier := ⟨.lexical, by decide⟩
       holds := renewal_holds_increase
       denies := lexical_denies_increase
       holderDefensible := renewalHeard.holds
       denierDefensible := lexicalHeard.holds }⟩⟩

#print axioms james_word_turns_on_the_standard

/-- **Under the tradition standard, what is forced is the argument about James's
faith and the Greek of the two verses**, and no more. -/
theorem under_tradition_forces :
    grounded jamesUnderTradition.defeats =
      Solver.toSet (Witness.listSub _ [.faith, .revelationText, .sirachText]) :=
  underTraditionSettled.holds

/-- Trent's reading of the reward texts denies that works are fruit and not ground. -/
theorem trentOnReward_denies_fruit :
    Entails (jamesDispute.node .trentOnReward).premises (∼ p .worksAreFruitNotGround) := by
  establish [solaFideDefs, jamesDispute]

/-- Why the Reformed reconciliation can be defended under the tradition standard: it
answers canon 24 and chapter 16. -/
declare_verdict harmonyHeard for jamesUnderTradition using (jamesRegister.under .tradition) :
    .credulous ⟨.harmony, by decide⟩
      (Witness.listSub _ [.lexical, .faith, .harmony, .revelationText, .sirachText])

/-- Why chapter 16's reading of the reward texts can be defended there: it answers
the Reformed reconciliation. -/
declare_verdict rewardHeard for jamesUnderTradition using (jamesRegister.under .tradition) :
    .credulous ⟨.trentOnReward, by decide⟩
      (Witness.listSub _
        [.lexical, .faith, .trentOnWorks, .trentOnReward, .revelationText, .sirachText])

/-- **Whether works are fruit and not ground depends on whether a council's or a
confession's word counts.**

Under the evidence standard the question is not heard. The Reformed
reconciliation derives "fruit, not ground" from Westminster's proof texts, but it
needs Ephesians 2:8–10 and James 2:18 to share "faith" and "works", and only
Westminster (XVI.2) and Calvin (on James 2:18) are cited for that. Canon 24 rests
on the council's word that works cause the increase, and chapter 16 on its word
that the reward is given to merits. So all three are set aside. What is
accepted on the reward is Westminster's answer, which argues from its proof texts
alone that the reward is of grace and not rendered to merits. That is not the
claim that works are fruit and not ground.

Under the tradition standard all three are heard, the step is weighed at
`disputed`, and the question is contested. The reconciliation and chapter 16's
reading of the reward texts can each be defended, and neither is forced. There
the verdict and the rating agree. Under the evidence standard the step stands at
`wellSupported` (`fruit_step_ratings`) while the reconciliation that takes it is
not heard, because the premise that the fruit texts share their terms is one of
the step's own grounds, and it rests on Westminster's and Calvin's word. -/
@[headline]
theorem fruit_turns_on_the_standard :
    grounded jamesUnderEvidence.defeats =
        Solver.toSet
          (Witness.listSub _ [.faith, .revelationText, .sirachText, .westminsterOnReward]) ∧
      ¬ jamesRegister.admits .evidence .harmony ∧
      Nonempty (Contested jamesUnderTradition (p .worksAreFruitNotGround)) :=
  ⟨underEvidenceSettled.holds, by decide,
    ⟨{ holder := ⟨.harmony, by decide⟩
       denier := ⟨.trentOnReward, by decide⟩
       holds := harmony_holds_fruit
       denies := trentOnReward_denies_fruit
       holderDefensible := harmonyHeard.holds
       denierDefensible := rewardHeard.holds }⟩⟩

#print axioms fruit_turns_on_the_standard

end TestimonyArguments.SolaFide
