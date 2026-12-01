import TestimonyArguments.Meanings.SolaFide
import Testimony.Semantics.Rebuttal

/-!
# Two answers to Bellarmine on Galatians 5:6, each checked against his reading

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

end TestimonyArguments.SolaFide
