import TestimonyArguments.Meanings.SolaFide
import Testimony.Semantics.Rebuttal

/-!
# Answers to Bellarmine on Galatians 5:6 and to Aquinas on Romans 6:23, each checked

Paul writes that "in Christ Jesus neither circumcision nor uncircumcision carries
any weight—the only thing that matters is faith working through love" (Galatians
5:6). Bellarmine
read the verse as love moving faith: faith "is driven and moved … by love", as
the body is moved by the soul (*De justificatione* II.4, p. 218), and the Rheims
New Testament of 1582 says the same in its note on the verse. Two answers are
given to that reading in this chapter. Each is stated below as a rebuttal: the
reading, who reads it so, and the reason it is wrong, and the build checks that
the reason rules the reading out. Whether each reason is true is a separate
question, and its rating answers it.

Paul also writes that "the payoff of sin is death, but the gift of God is eternal
life" (Romans 6:23). Aquinas, defining merit as a price paid for work, reads the
gift as also a payoff for the works done in grace. Two answers are given to that
reading too: the verse's own contrast, and Calvin's reading of it.
-/

namespace TestimonyArguments.SolaFide

open Testimony.Semantics

/-- **Bellarmine reads love as what works faith in Galatians 5:6, and Paul never
uses the verb so.** The verse's word for "working" (ἐνεργουμένη) is a form of
ἐνεργέω ("work"). Wherever else in Paul's letters the spelling makes that verb
active, the one at work is God, the Spirit, the evil spirit or believers, and
never love. So reading love as the one at work in this verse reads the verb
against its author's own usage. The library reads that from the Greek text of
Paul's letters when it builds, and the claim that love moves faith is rated
`refuted` on it (`loveMovesFaith`). -/
def loveMovesFaithAgainstPaulsUsage : Rebuttal Claim :=
  { reading := .loveMovesFaith, readBy := "Bellarmine", grounds := .againstUsage }

/-- **Bellarmine reads love as moving faith, and Calvin's reading rules that
out.** Calvin reads the verse the other way round: faith works through love, as
its means (`faithWorksThroughLove`). What works through a means moves it, and
what moves a thing is not moved by it in the same respect
(`Testimony.Ontology.Relations.meansIsMoved`, `movingRunsOneWay`). So the two
readings cannot both be held, and the build checks that they cannot. Which of
the two is right is the dispute's question, decided by the ratings of the two
claims and the steps that use them. -/
def loveMovesFaithExcludedByCalvin : Rebuttal Claim :=
  { reading := .loveMovesFaith, readBy := "Bellarmine"
  , grounds := .excludedBy .faithWorksThroughLove }

/-- **Aquinas reads the gift of Romans 6:23 as also a payoff, and the verse sets
the two apart.** Paul writes "the payoff (ὀψώνιον) of sin is death, but (δέ) the
gift (χάρισμα) of God is eternal life". Aquinas defines a reward as something
given for work "as a price for it" (*Summa* I-II q.114 a.1), holds that eternal
life is merited by works done in grace (a.3), and takes the verse's "gift" of the
first cause alone, with merit a subsequent cause (a.3, ad 2). So on his reading
the gift is also a payoff. The verse's "but" sets the one against the other, and
the build reads that from the Greek, so the reading makes the word the very thing
its author sets it against (`giftOfLifeIsAlsoAPayoff`, rated `refuted`). -/
def giftReadAsAPayoff : Rebuttal Claim :=
  { reading := .giftOfLifeIsAlsoAPayoff, readBy := "Aquinas", grounds := .againstContrast }

/-- **Aquinas reads the gift as also a payoff, and Calvin's reading rules that
out.** Calvin reads the verse as setting the two apart: "death is due to the
deserts of men, but ... life was treasured up solely in the mercy of God"
(*Institutes* III.xiv.21; `giftOfLifeIsNoPayoff`). The one reading denies the
other in so many words, and the build checks that they cannot both be held. -/
def payoffExcludedByCalvin : Rebuttal Claim :=
  { reading := .giftOfLifeIsAlsoAPayoff, readBy := "Aquinas"
  , grounds := .excludedBy .giftOfLifeIsNoPayoff }

end TestimonyArguments.SolaFide
