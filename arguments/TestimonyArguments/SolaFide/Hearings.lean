import TestimonyArguments.SolaFide.Dispute

/-!
# TestimonyArguments.SolaFide.Hearings — two narrower questions

The full debate hears the Reformers, Trent and several schools of modern
scholarship at once. The two hearings below each set some positions aside and
keep every defeat the full debate established. Nothing is argued again.

### What did the Reformation itself decide?

The sixteenth-century debate was between Rome and the Reformers, before anyone
had proposed a New Perspective on Paul or an apocalyptic reading of him. Heard
that way (`reformationAlone`), the apocalyptic reading, Sanders and his
critics, and Jervell are set aside. Aquinas and Luther, and Chrysostom and the
Reformed answer to him, are still heard, and modern scholars are still cited
for the premises of the positions that remain. One thing is forced, and only
one: what Paul's "justify" (δικαιόω) means (`reformation_settles_pauls_word`).
The arguments from the word step from the courtroom sense of the verb to "and it
means nothing more". Trent grants the first and denies the second, for the
justified "are not only reputed, but are truly called, and are, just" (Session
VI, ch. 7). But Trent reaches "renewal" from Augustine's Latin *iustificare*,
reading the Greek verb off a kindred word, and its modern defenders reach it from
the adjective of Romans 5:19 or from what God's verdict does. Each of those
steps gives the verb a sense its own uses do not show, and the build strikes it
from the dissent. So the step about the word is rated `wellSupported`, and
Romans 4, read for the word, defeats Trent's reading without being defeated in
return.

Trent's definition taken as a claim about what God does is not touched by
anything about the word. There too Trent and the Reformers tie: each defeats the
other, and the ratings, all `disputed`, cannot choose. Trent as it states its
definition can be held together with the arguments about the word
(`trent_defensible_with_pauls_word`). So the Reformation debate, heard alone,
settles what Paul's word means and leaves one question: what justification
*is*, which is the question of the chapter "What Trent means by justification"
(`whatTrentsDefinitionClaims`).

### If Trent were not heard, would Scripture establish sola fide?

Heard without Trent (`withoutTrent`), two things are forced: the meaning of
Paul's word; and Paul's gospel, that justification is not the renewal of the
inward person. *Faith alone* is not forced, from Paul, from Peter or from John,
and neither is Luke's "your faith has saved you", that faith suffices. Five
disagreements remain with Trent left out, though Aquinas, a Catholic reader, is
still heard: three in modern New Testament scholarship, and two older.

- Campbell's apocalyptic reading takes "faith of Christ" (πίστις Χριστοῦ) as
  Christ's own faithfulness, and meets Paul's case there.
- Sanders and Dunn read "works of the law" (ἔργα νόμου) as the marks of Israel.
  The critics answer them, and are answered in return.
- Jervell reads the yoke of Acts 15 as something other than the law as a
  condition of salvation, and meets Peter's case.
- Aquinas reads the believing of John 6:29 as faith formed by charity, and meets
  John's case. Luther answers him from Galatians 3, and is answered in return.
- Chrysostom reads John 3:36 and Matthew 7:21 as requiring a right life beside
  believing, and meets every case that concludes faith suffices, Luke's among
  them. The Reformed answer, that the obedience those texts require is
  sanctification, the fruit of faith, meets him and is met in return.

Four of these are questions about what a text says, and one, Sanders against
his critics, about what Judaism in Paul's day taught. Leaving Trent out does not
make them go away.

### Augustine, in both hearings

Augustine stays where the full debate has him. In the Reformation hearing,
his explanation is what Trent's reading of Paul's word rests on. Without Trent,
it goes out with that reading, since nothing else rests on it. In both he
remains the cited reader who accepts Romans 4:5–8 and reads it the other way.
He reads it from the Latin, so where his reading is a reading of Paul's Greek
verb the step is struck, and the step from Romans 4 is rated `wellSupported`.
A reader is not removed from these pages because he is judged mistaken. The
pages show where his reading fails, and where it does not.
-/

namespace TestimonyArguments.SolaFide

open Testimony

open Testimony Testimony.Logic Testimony.Logic.Framework

/-! ### The Reformation debate, heard alone -/

/-- The positions of the sixteenth-century debate: the four Reformed strands, Paul's
gospel, the two arguments about Paul's word, Trent as it states its definition
and Trent taken as a claim about Paul's word, the exchange over John 6:29
between Aquinas and Luther, and Chrysostom on John 3:36 with the Reformed
answer to him. Not heard: the apocalyptic reading, Sanders and his
critics, and Jervell. -/
declare_hearing reformationAlone := solaFideDispute
  except [Party.apocalyptic, .sanders, .critics, .jervell]

/-- How the Reformation debate is settled as far as it can be, in two stages.
Nothing defeats Romans 4 read for Paul's word, so it comes first. It defeats
Trent taken as a claim about the word, the one attacker of the argument from
usage, which comes second. Every other position has an attacker it leaves
unanswered: each Reformed strand has Trent, and Trent has Paul's case, Luke's,
Peter's and Paul's gospel; Trent taken as a claim about the word has Romans 4;
Aquinas and Luther, and Chrysostom and the Reformed answer to him, have each
other. -/
declare_verdict reformationSettlesTheWord for reformationAlone :
    .groundedExactly [Witness.listSub _ [.romansOnTheWord], Witness.listSub _ [.lexical]]
      (Witness.Table.sub _
        [ (.pauline, .trent), (.dominical, .trent), (.apostolic, .trent)
        , (.trent, .pauline), (.gospel, .trent), (.trentOnPaulsWord, .romansOnTheWord)
        , (.johannine, .trent), (.aquinas, .luther), (.luther, .aquinas)
        , (.chrysostom, .pauline), (.sanctification, .trent) ])
  /-- **The Reformation debate, heard alone, settles what Paul's word means, and
  nothing else.** Heard as Rome and the Reformers alone, exactly two positions are
  forced: Romans 4 read for Paul's "justify" (δικαιόω), and the argument from how
  Paul uses the word. Both step from the courtroom sense of the verb to "and
  nothing more". Trent grants the first and denies the second, but every road it
  and its modern defenders take to "renewal" gives the verb a sense its own uses
  do not show, and those steps are struck. So the step is rated `wellSupported`,
  and Trent's reading of the word cannot be defended. Every other position is in a
  tie the debate cannot settle, and Trent as it states its definition can be held
  with the arguments about the word (`trent_defensible_with_pauls_word`). -/
  proves @[headline] reformation_settles_pauls_word

#print axioms reformation_settles_pauls_word

/-- Why Trent can be defended in the Reformation debate: it can be held with the
arguments about Paul's word, and it answers every position that attacks it. -/
declare_verdict trentStandsWithPaulsWord for reformationAlone :
    .credulous ⟨.trent, by decide⟩ (Witness.listSub _ [.trent, .lexical, .romansOnTheWord])
  /-- **Trent, as Trent states it, can be defended in the Reformation debate, together
  with the arguments about Paul's word.** A consistent set of positions that
  answers every attack holds Trent and both of those arguments.

  This is what the two ways of taking Trent's definition come to when weighed:
  accepting everything the word's meaning shows costs Trent nothing, so long as
  its definition is a claim about what God does. -/
  proves @[headline] trent_defensible_with_pauls_word

#print axioms trent_defensible_with_pauls_word

/-- Why sola fide is not forced in the Reformation debate: a set of positions that
can be defended includes Trent, and Trent defeats Paul's case. -/
declare_verdict reformationAnsweredByTrent for reformationAlone :
    .notSkeptical ⟨.pauline, by decide⟩ ⟨.trent, by decide⟩
      (Witness.listSub _ [.trent, .lexical, .romansOnTheWord])
  /-- **Nor is sola fide forced there.** Rome and the Reformers, heard alone, tie.
  Each Reformed strand and Trent defeat each other over Trent's definition, and
  every rating on both sides is `disputed`. What would decide it is the step from
  a verdict to "renewal is no part of justification", which is `disputed` in
  Galatians and again in Romans 4 (see `whatTrentsDefinitionClaims`). -/
  proves @[headline] sola_fide_not_forced_in_the_reformation_dispute

#print axioms sola_fide_not_forced_in_the_reformation_dispute

/-! ### The debate without Trent -/

/-- Every position but Trent's two: Trent as it states its definition, and Trent
taken as a claim about Paul's word. Augustine's explanation of "justify" goes
with the second, since that is what it rests on. -/
declare_hearing withoutTrent := solaFideDispute except [Party.trent, .trentOnPaulsWord]

/-- What is settled without Trent. Nothing defeats Paul's gospel or either
argument about Paul's word, so those three are accepted first, and nothing joins
them. Luke's case is defeated by Chrysostom, and Chrysostom by Luke's case. Paul's
case is defeated by the apocalyptic reading, Peter's by Jervell, John's by
Aquinas. Sanders is defeated by the critics and the critics by Sanders, the
apocalyptic reading by Paul's case, Jervell by Peter's case, Aquinas by Luther
and Luther by Aquinas, and the Reformed answer to Chrysostom by Chrysostom. -/
declare_verdict withoutTrentSettles for withoutTrent :
    .groundedExactly
      [Witness.listSub _ [.gospel, .lexical, .romansOnTheWord]]
      (Witness.Table.sub _
        [ (.pauline, .apocalyptic), (.apostolic, .jervell), (.apocalyptic, .pauline)
        , (.sanders, .critics), (.critics, .sanders), (.jervell, .apostolic)
        , (.johannine, .aquinas), (.aquinas, .luther), (.luther, .aquinas)
        , (.dominical, .chrysostom), (.chrysostom, .dominical)
        , (.sanctification, .chrysostom) ])
  /-- **Without Trent, two things are forced.** That justification is not the
  renewal of the inward person, from Paul's gospel. And that Paul's "justify"
  (δικαιόω) does not mean that renewal, argued two ways. With Trent not heard,
  nothing attacks either.

  Luke's "faith suffices" is no longer among them. Chrysostom, reading John 3:36
  and Matthew 7:21, concludes that believing is not enough without a right life,
  and so stands against it (`luke_not_forced_without_trent`). *Faith alone* and
  "faith suffices" are each left in a tie, as the results that follow show. -/
  proves @[headline] without_trent_pauls_gospel_and_word_prevail :
      grounded withoutTrent.defeats =
    Solver.toSet (Witness.listSub _ [.gospel, .lexical, .romansOnTheWord])

#print axioms without_trent_pauls_gospel_and_word_prevail

/-- Why Luke's case is not forced without Trent: a set of positions that can be
defended includes Chrysostom, who defeats it. -/
declare_verdict lukeAnsweredByChrysostom for withoutTrent :
    .notSkeptical ⟨.dominical, by decide⟩ ⟨.chrysostom, by decide⟩
      (Witness.listSub _
        [ .apocalyptic, .aquinas, .chrysostom, .critics, .gospel, .jervell, .lexical
        , .romansOnTheWord ])
  /-- **Without Trent, Luke's case is not forced either.** A consistent set of
  positions that answers every attack holds Chrysostom, and cannot hold Luke's case
  with it. Chrysostom reads "the one who rejects [does not obey] the Son will not
  see life" (John 3:36) and "the one who does the will of my Father" (Matthew 7:21) as
  requiring a right life beside believing. Luke's case reads "your faith has saved
  you" (Luke 7:50) as saying that faith sufficed.

  A reading of two other sayings of Jesus, rated `disputed`, ties
  with Luke's, and the tie runs both ways: Luke's case defeats Chrysostom in
  return, and no text of Luke's is contradicted.
  Chrysostom accepts every word of Luke 7:50; what he denies is the step from it
  to "faith suffices", because "if he lead not a right life, his faith will avail
  nothing towards his salvation" (*Homilies on John* 31). -/
  proves @[headline] luke_not_forced_without_trent

#print axioms luke_not_forced_without_trent

/-- Why Paul's case is not forced without Trent: a set of positions that can be
defended includes the apocalyptic reading, which defeats Paul's case over "faith
of Christ". -/
declare_verdict paulAnsweredByCampbell for withoutTrent :
    .notSkeptical ⟨.pauline, by decide⟩ ⟨.apocalyptic, by decide⟩
      (Witness.listSub _
        [.apocalyptic, .apostolic, .critics, .dominical, .gospel, .lexical, .romansOnTheWord])
  /-- **Without Trent, sola fide from Paul is still not forced.** A consistent set of
  positions that answers every attack holds Campbell's apocalyptic reading, on
  which "faith of Christ" (πίστις Χριστοῦ) is Christ's own faithfulness, and
  cannot hold Paul's case with it. What stands in the way is a question about
  Paul's Greek, not about Rome. -/
  proves @[headline] sola_fide_from_paul_not_forced_without_trent

#print axioms sola_fide_from_paul_not_forced_without_trent

/-- Why Peter's case is not forced without Trent: a set of positions that can be
defended includes Jervell, who defeats it over the yoke. -/
declare_verdict peterAnsweredByJervell for withoutTrent :
    .notSkeptical ⟨.apostolic, by decide⟩ ⟨.jervell, by decide⟩
      (Witness.listSub _
        [.critics, .dominical, .gospel, .jervell, .lexical, .pauline, .romansOnTheWord])
  /-- **Nor from Peter.** A consistent set of positions that answers every attack
  holds Jervell's reading of Acts 15, on which the yoke is not the law as a
  condition of salvation, and cannot hold Peter's case with it.

  So without Trent it is forced that faith suffices (Luke) and that justification
  is not renewal (Paul's gospel). *Faith alone* still depends on questions about
  what the texts say: "faith of Christ", "works of the law", the yoke, and, for
  John, what believing is (`sola_fide_from_john_not_forced_without_trent`). -/
  proves @[headline] sola_fide_from_peter_not_forced_without_trent

#print axioms sola_fide_from_peter_not_forced_without_trent

/-- Why John's case is not forced without Trent: a set of positions that can be
defended includes Aquinas, who defeats it over what believing is. -/
declare_verdict johnAnsweredByAquinas for withoutTrent :
    .notSkeptical ⟨.johannine, by decide⟩ ⟨.aquinas, by decide⟩
      (Witness.listSub _ [.aquinas, .dominical, .gospel, .lexical, .romansOnTheWord])
  /-- **Nor from John.** Remove both of Trent's parties from the hearing: its
  case, and its definition read as a claim about Paul's word. Aquinas remains, and
  Trent describes justifying faith as he does: the believing Jesus names in John
  6:29 is faith formed by charity, not bare trust. A reader can hold Aquinas's
  reading consistently and answer every objection raised here. John's case cannot
  be held with it.

  Without the Council, John 6:29 still does not compel faith
  alone, because what believing is remains contested, and John's case can be held
  just as consistently as Aquinas's reading. Luther's
  argument and Aquinas's each defeat the other, and neither is removed. -/
  proves @[headline] sola_fide_from_john_not_forced_without_trent

#print axioms sola_fide_from_john_not_forced_without_trent

end TestimonyArguments.SolaFide
