import TestimonyArguments.SolaFide
import TestimonyArguments.Meanings.SolaFide
import Testimony.Checks.Aif
import Testimony.Checks.Conditions
import Testimony.Checks.Fallacies
import Testimony.Checks.Prose
import Testimony.Checks.Ontology
import Testimony.Checks.Postulates
import Testimony.Checks.Readers
import Testimony.Checks.Rebuttals
import Testimony.Checks.Readings
import Testimony.Checks.Refutations
import Testimony.Checks.Standings

/-!
# TestimonyArguments.Checks.SolaFide — the library's checks, over one argument

The checks `TestimonyArguments.Checks` describes, run under this argument's
namespace alone, each report pinned here, beside no other argument's. A pull
request that changes this argument changes this file, and no pull request on
another argument does, so two of them never conflict over a pinned count.
-/

namespace TestimonyArguments.Checks.SolaFide

open Lean in
/-- This argument's namespace, and the unfold set its proofs name
(`TestimonyArguments.Attr`). -/
def unfoldSet : List (Name × Name) :=
  [(`TestimonyArguments.SolaFide, `solaFideDefs)]

/-- **Every source this argument cites each claim to**, in the base citations and
in each chapter's own, for the fallacy checks. A claim can be cited to more than
one reader, because each chapter's positions cite it to their own: that Paul's
"works" keeps its sense through Romans 4 is Moo's reading at 4:4 in the base
citations and Chemnitz's in the *Examen* where the Reformers answer Trent. A premise
saying a word keeps its sense between two places counts as argued when any of them
argues it at both (`Testimony.Source.arguesSameness`). -/
instance sources : Testimony.Semantics.HasSources TestimonyArguments.SolaFide.Claim where
  sources c := open TestimonyArguments.SolaFide in
    [baseCite, beforeTrentCite, reformationCite, reformersAnswerCite, councilCite,
      reformedCite, newPerspectiveCite, subjectiveGenitiveCite, lawObservantLukeCite,
      criticalAuthorshipCite, criticsCite, tridentineCite, finnishCite,
      apocalypticCite].map fun f => (f c).source

/-- info: every argument has meanings and pinned joins: 1 claim types -/
#guard_msgs in
#check_meanings under TestimonyArguments.SolaFide

/--
info: the shared ontology, in every argument:
Sola fide
  joins: 9, with no definition: 6
  not a ground: held by 5, used of a text or voice by 14; derives nothing
  the only means: held by 4, used of a text or voice by 15; derives:
    justificationByFaithAlone excludes baptismIsInstrumentalCause
  the whole ground: held by 4, used of a text or voice by 6; derives nothing
  a means is moved by its user: held by 2, used of a text or voice by 0; derives:
    loveMovesFaith excludes faithWorksThroughLove
  moving runs one way: held by 1, used of a text or voice by 0; derives:
    loveMovesFaith excludes faithWorksThroughLove
  the same sense, both ways: stated or denied by 15; derives nothing
  one word, one voice: stated by 2; derives:
    energoumeneIsPassive excludes energoumeneIsMiddle
  a necessary alternative: held by 1, used of a text or voice by 0; derives nothing
-/
#guard_msgs in
#check_ontology under TestimonyArguments.SolaFide

/--
info: the fallacy checks, over every argument's lines, each named with its reader:
Sola fide
  lines: 113, read: 75, Scripture's own: 0
  commit what they declare, as declared:
    aquinasPriceLine (Aquinas): against the verse's contrast: χάρισμα as also ὀψώνια (Rom 6:23)
    bellarmineFormedFaithLine (Bellarmine): reading against usage: ἀγάπη at work in ἐνεργουμένη
    bellarminePassiveLine (Bellarmine): reading against usage: ἀγάπη at work in ἐνεργουμένη
    rheimsFormLine (English College at Rheims): reading against usage: ἀγάπη at work in ἐνεργουμένη
    rheimsSoulLine (English College at Rheims): reading against usage: ἀγάπη at work in ἐνεργουμένη
  name as at work in a verb what its author never does:
    bellarmineFormedFaithLine (Bellarmine): ἀγάπη at work in ἐνεργουμένη;
        the author's: θεός, εἷς, πνεῦμα, ἀγαπητός
    bellarminePassiveLine (Bellarmine): ἀγάπη at work in ἐνεργουμένη;
        the author's: θεός, εἷς, πνεῦμα, ἀγαπητός
    rheimsFormLine (English College at Rheims): ἀγάπη at work in ἐνεργουμένη;
        the author's: θεός, εἷς, πνεῦμα, ἀγαπητός
    rheimsSoulLine (English College at Rheims): ἀγάπη at work in ἐνεργουμένη;
        the author's: θεός, εἷς, πνεῦμα, ἀγαπητός
  read a word as what its author, in the same verse, sets it against:
    aquinasPriceLine (Aquinas): χάρισμα as also ὀψώνια (Rom 6:23)
  attribute a view, against the argument's record:
    chemnitzAccretionLine (Chemnitz): gregoryTheGreat, borne out by gregoryHeldAFireBeforeJudgment
    hippoLine (Augustine): augustine, borne out by augustineGivesBothSenses;
        latinWest, borne out by latinWestReadJustifyAsAChange
    renewalLine (Augustine): augustine, borne out by augustineGivesBothSenses;
        latinWest, borne out by latinWestReadJustifyAsAChange
    sandersLine (Dunn): secondTempleJudaism, unrecorded
    trentWordLine (Trent): augustine, borne out by augustineGivesBothSenses;
        latinWest, borne out by latinWestReadJustifyAsAChange
  state that a word keeps its sense, argued by no reader they cite at both places:
    bellarmineFaithIsAWorkLine (Bellarmine): ergaNomou
    catholicJamesWordLine (Trent): erga, dikaioo
    catholicJamesWorksLine (Trent): erga, dikaioo
    jamesLexicalLine (Moo): dikaioo
    paulineLine (Calvin): dikaioo, ergaNomou
    paulineWithoutPistisChristou (Calvin): dikaioo, ergaNomou
    paulineWithoutWorksOfLaw (Calvin): dikaioo, ergaNomou
    renewalWordLine (Trent): dikaioo
  cite a voice for one reading, leaving out another the record has:
    hippoLine (Augustine): augustine, also verdict in augustineGivesBothSenses
    renewalLine (Augustine): augustine, also verdict in augustineGivesBothSenses
    trentWordLine (Trent): augustine, also verdict in augustineGivesBothSenses
  conclude a word's sense from no use or reading of the word:
    effectiveVerdictLine (Fitzmyer): dikaioo as makeRighteous
-/
#guard_msgs in
#check_fallacies under TestimonyArguments.SolaFide

/--
info: rebuttals, each checked against the reading it answers: 4
  giftReadAsAPayoff (Aquinas: giftOfLifeIsAlsoAPayoff, against the verse's own contrast)
  loveMovesFaithAgainstPaulsUsage (Bellarmine: loveMovesFaith, against the author's usage)
  loveMovesFaithExcludedByCalvin (Bellarmine: loveMovesFaith, excluded by faithWorksThroughLove)
  payoffExcludedByCalvin (Aquinas: giftOfLifeIsAlsoAPayoff, excluded by giftOfLifeIsNoPayoff)
-/
#guard_msgs in
#check_rebuttals under TestimonyArguments.SolaFide

/-- info: each sentence calling a need unstated, borne out: 0 -/
#guard_msgs in
#check_prose under TestimonyArguments.SolaFide

/-- info: every package has a model with its postulates: 140, and 0 undecided -/
#guard_msgs in
#check_postulates under TestimonyArguments.SolaFide

/--
info: every reading and step has a reader or is marked proposed: 140 packages, 113 lines
-/
#guard_msgs in
#check_readers under TestimonyArguments.SolaFide

/--
info: every claim resting where the copies differ takes a reading, rated no higher:
140 packages, 107 claims citing Scripture, 0 naming the edition they read
-/
#guard_msgs in
#check_readings under TestimonyArguments.SolaFide

/-- info: every non-entailment survives its postulates: 27, and 0 undecided -/
#guard_msgs in
#check_refutations_postulates under TestimonyArguments.SolaFide

/-- info: establish fails, as not Horn, on all 9 refuted packages -/
#guard_msgs in
#check_refutations under TestimonyArguments.SolaFide using unfoldSet

/--
info: every dispute, as an AIF graph meeting Definition 1.1:
beforeTrentDispute.finite: 6 I, 2 RA, 0 CA, 0 PA, 6 edges
faithAndCharityDispute.finite: 26 I, 13 RA, 12 CA, 7 PA, 81 edges
forgivenessDispute.finite: 12 I, 6 RA, 2 CA, 0 PA, 19 edges
historyDispute.finite: 5 I, 2 RA, 2 CA, 0 PA, 9 edges
jamesDispute.finite: 38 I, 13 RA, 11 CA, 4 PA, 83 edges
jesusWordsDispute.finite: 27 I, 11 RA, 6 CA, 1 PA, 45 edges
reformationDispute.finite: 41 I, 20 RA, 11 CA, 0 PA, 83 edges
reformersAnswerDispute.finite: 14 I, 5 RA, 9 CA, 0 PA, 37 edges
solaFideDispute.finite: 80 I, 36 RA, 42 CA, 1 PA, 198 edges
trentAnswersDispute.finite: 19 I, 7 RA, 2 CA, 0 PA, 26 edges
and 3 hearings, drawn with the disputes they restrict
-/
#guard_msgs in
#check_aif under TestimonyArguments.SolaFide

/--
info: every dispute, its lines' conditions stated:
beforeTrentDispute.finite:
  hidden premises: 0; lines not read: 1
faithAndCharityDispute.finite:
  hidden premises: 0; lines not read: 2
forgivenessDispute.finite:
  hidden premises: 0; lines not read: 2
historyDispute.finite:
  hidden premises: 0; lines not read: 1
jamesDispute.finite:
  hidden premises: 0; lines not read: 4
jesusWordsDispute.finite:
  hidden premises: 0; lines not read: 0
reformationDispute.finite:
  hidden premises: 0; lines not read: 11
reformersAnswerDispute.finite:
  hidden premises: 0; lines not read: 2
solaFideDispute.finite:
  hidden premises: 0; lines not read: 4
trentAnswersDispute.finite:
  hidden premises: 0; lines not read: 1
-/
#guard_msgs in
#check_conditions under TestimonyArguments.SolaFide

/--
info: every table of positions, and how each pair stands:
faithAndCharity, settled by faith_and_charity_settled:
Trent allows:
  1, 2, 3, 4, 6, 8, 10, 12, 14, 16
Calvin allows:
  1, 5, 10, 12, 14, 16
Trent is overlapping with Calvin.
only Trent:
  2, 3, 4, 6, 8
only Calvin:
  5
theCaseToday, settled by the_case_today_settled:
Trent allows:
  1, 4, 5, 6, 8, 12, 16
Sanders allows:
  1, 2, 4, 8, 12, 16
Craig allows:
  2, 12, 16
Ortlund allows:
  2, 4, 8, 12, 16
Trent is overlapping with Sanders.
only Trent:
  5, 6
only Sanders:
  2
Trent is overlapping with Craig.
only Trent:
  1, 4, 5, 6, 8
only Craig:
  2
Trent is overlapping with Ortlund.
only Trent:
  1, 5, 6
only Ortlund:
  2
Sanders is wider than Craig.
only Sanders:
  1, 4, 8
only Craig:
  none
Sanders is wider than Ortlund.
only Sanders:
  1
only Ortlund:
  none
Craig is narrower than Ortlund.
only Craig:
  none
only Ortlund:
  4, 8
thiefAndBaptism, settled by thief_and_baptism_settled:
Trent allows:
  1, 3, 4, 5, 7, 8, 9, 11, 12, 15, 16, 33
  35, 36, 37, 39, 40, 41, 43, 44, 47, 48, 51, 52
  55, 56, 59, 60, 63, 64
Rome today allows:
  1, 3, 5, 7, 9, 11, 12, 15, 16, 33, 35, 37
  39, 41, 43, 44, 47, 48, 51, 52, 55, 56, 59, 60
  63, 64
Feeney allows:
  1, 3, 4, 8, 9, 11, 12, 16, 33, 35, 36, 40
  41, 43, 44, 48, 51, 52, 56, 59, 60, 64
Westminster allows:
  1, 5, 9, 13, 33, 37, 41, 45, 51, 52, 55, 56
  59, 60, 63, 64
Trent is wider than Rome today.
only Trent:
  4, 8, 36, 40
only Rome today:
  none
Trent is wider than Feeney.
only Trent:
  5, 7, 15, 37, 39, 47, 55, 63
only Feeney:
  none
Trent is overlapping with Westminster.
only Trent:
  3, 4, 7, 8, 11, 12, 15, 16, 35, 36, 39, 40
  43, 44, 47, 48
only Westminster:
  13, 45
Rome today is overlapping with Feeney.
only Rome today:
  5, 7, 15, 37, 39, 47, 55, 63
only Feeney:
  4, 8, 36, 40
Rome today is overlapping with Westminster.
only Rome today:
  3, 7, 11, 12, 15, 16, 35, 39, 43, 44, 47, 48
only Westminster:
  13, 45
Feeney is overlapping with Westminster.
only Feeney:
  3, 4, 8, 11, 12, 16, 35, 36, 40, 43, 44, 48
only Westminster:
  5, 13, 37, 45, 55, 63
-/
#guard_msgs in
#check_standings under TestimonyArguments.SolaFide

end TestimonyArguments.Checks.SolaFide
