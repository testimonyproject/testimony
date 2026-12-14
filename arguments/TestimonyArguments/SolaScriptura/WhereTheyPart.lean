import TestimonyArguments.SolaScriptura.Packages
import Testimony.Logic.Positions

/-!
# TestimonyArguments.SolaScriptura.WhereTheyPart — where the positions part, row by row

Every party to this dispute grants that Scripture is infallible. The Council of
Trent, the First Vatican Council, the Orthodox and the Reformers all say so.
They part over whether anything else is an infallible rule beside it. Rome
names two candidates, and the Orthodox a third. Unwritten tradition might be a
second source of revelation alongside Scripture, which is Trent's decree as
Oberman and Mathison read it. The magisterium, the Church's teaching office,
might interpret Scripture without error, which is Vatican I's. Or the mind of
the Church might, as it is expressed in the consensus of the Fathers and in
councils the whole Church has received, which is the Orthodox answer that
Georges Florovsky and Timothy Ware give.

So this chapter sets each position's rule as a test over the same four claims.
Every way the four could stand is a row, and each position's tests allow some
rows and strike the rest. Two positions agree exactly where they allow the same
rows. One is narrower than another when every row it allows, the other allows
too. They overlap when each allows a row the other strikes, and they cannot be
held together at all when no row passes both. The library checks each of these
by computer when it is built, and each is a fact of logic, not a count of rows.
A narrower position entails every test of the wider one. A row one side allows
and the other strikes is a reading on which the first side's rules do not give
the second's. Two sides with no row in common have no reading on which both
hold.

The four claims are these. Scripture is the sole infallible rule of faith.
Tradition is a source of revelation alongside Scripture, coordinate with it.
The magisterium is an infallible interpreter of Scripture. The mind of the
Church infallibly interprets Scripture.

Three tests every position holds. If tradition is a source of revelation
alongside Scripture, Scripture is not the sole rule. If the magisterium
interprets it infallibly, Scripture is not the sole infallible rule, "whatever
is said about sources". And if the mind of the Church does, the same follows.
Each is the step of a line in the chapter on the claim and the positions on
tradition, and each is rated `wellSupported`, because no reader was found who
grants its ground and denies what follows. The Reformers deny the grounds and
not the steps. Rome and the Orthodox draw the steps themselves. The Confession
of Dositheus (Jerusalem, 1672) says that the Church's witness is "not of
inferior authority to that of the Divine Scriptures".

Five positions add their own tests. Norman Geisler, who holds what Mathison
calls Tradition 0, and the Reformers, who hold Tradition I, both say that
Scripture is the sole infallible rule. Trent says that tradition is a source
alongside it: the Council receives "with an equal affection of piety, and
reverence, all the books both of the Old and of the New Testament", "as also
the said traditions, as well those appertaining to faith as to morals"
(Session IV, 1546, in Waterworth's translation). Vatican I says that the Roman
pontiff, defining a doctrine of faith or morals, has "that infallibility which
the divine Redeemer willed his church to enjoy" (*Pastor Aeternus*, ch. 4). The Orthodox say, with
Florovsky, that the mind of the Church interprets Scripture infallibly, and
that tradition adds nothing to Scripture as a second source.
-/

namespace TestimonyArguments.SolaScriptura

open Testimony Testimony.Bib Testimony.Logic

/-- Geisler: Scripture is the sole infallible rule, and creeds inform without
binding (his review of Mathison, pp. 120–121). -/
def geislerHoldsTheSoleRule : Source :=
  { primary := .work geislerReviewMathison (.pages 120 121)
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- Florovsky: tradition adds nothing to Scripture as a second source; the mind
of the Church is its interpreter. Rated `disputed`, because Trent, as Oberman
and Mathison read Session IV, holds tradition a coordinate source. -/
def florovskyDeniesTwoSources : Source :=
  { primary := .work florovskyBibleChurchTradition .whole
  , supporting := [.work wareOrthodoxChurch .whole]
  , tradition := .easternOrthodox
  , confidence := .disputed }

/-- The test every position's rival draws: Scripture is the sole infallible
rule of faith. -/
def theSoleRuleTest (label : String) (source : Source) : TableColumn Claim :=
  { label := label, words := "Scripture is the sole infallible rule of faith."
  , formula := p .scriptureIsSoleInfallibleRule, source := some source }

/-- **Tradition 0**, as Norman Geisler holds it: Scripture is the sole
infallible rule, and creeds inform without binding. -/
def ruleOfFaithPerTradition0 : Position Claim :=
  { name := "Tradition 0", holder := "Norman Geisler, reviewing Mathison, pp. 120–121"
  , tests := [theSoleRuleTest "④" geislerHoldsTheSoleRule] }

/-- **Tradition I**, the Reformers' position as Mathison states it: Scripture is
the sole infallible rule, and tradition has real but fallible authority under
it. -/
def ruleOfFaithPerTradition1 : Position Claim :=
  { name := "Tradition I"
  , holder := "John Calvin, Institutes I.vii–ix, as Mathison states Tradition I"
  , tests := [theSoleRuleTest "⑤" (cite .scriptureIsSoleInfallibleRule).source] }

/-- **Trent**, Tradition II: tradition is a source of revelation alongside
Scripture. -/
def ruleOfFaithPerTrent : Position Claim :=
  { name := "Trent", holder := "the Council of Trent, Session IV (1546)"
  , tests :=
      [ { label := "⑥", words := "Tradition is a source of revelation alongside Scripture."
        , formula := p .traditionIsCoordinateSourceOfRevelation
        , source := some (cite .traditionIsCoordinateSourceOfRevelation).source } ] }

/-- **Vatican I**, Tradition III: the magisterium is an infallible interpreter
of Scripture. -/
def ruleOfFaithPerVaticanI : Position Claim :=
  { name := "Vatican I", holder := "the First Vatican Council, Pastor Aeternus, ch. 4 (1870)"
  , tests :=
      [ { label := "⑦", words := "The magisterium is an infallible interpreter of Scripture."
        , formula := p .magisteriumIsInfallible
        , source := some (cite .magisteriumIsInfallible).source } ] }

/-- **The Orthodox**: the mind of the Church interprets Scripture infallibly,
and tradition is not a second source beside it. -/
def ruleOfFaithPerOrthodox : Position Claim :=
  { name := "Orthodox", holder := "Georges Florovsky and Timothy Ware"
  , tests :=
      [ { label := "⑧", words := "The mind of the Church infallibly interprets Scripture."
        , formula := p .churchMindIsInfallibleInterpreter
        , source := some (cite .churchMindIsInfallibleInterpreter).source }
      , { label := "⑨", words := "Tradition is not a source of revelation alongside Scripture."
        , formula := notP .traditionIsCoordinateSourceOfRevelation
        , source := some florovskyDeniesTwoSources } ] }

/-- **The rule of faith, as a table of positions.** The table below shows the
eight rows that some position allows. A row's claims are its facts, and each
position's column says whether it allows the row.

Row 8 is the Reformers' row. Scripture is the sole infallible rule, tradition is
no second source, and neither the magisterium nor the mind of the Church
interprets it infallibly. Tradition 0 and Tradition I allow it and nothing else,
because the three shared tests strike every row in which Scripture is the sole
rule and anything else is infallible too.

Rows 9 to 15 are the rows in which Scripture is not the sole rule. Trent allows
the four in which tradition is a second source (rows 9 to 12), and Vatican I the
four in which the magisterium is infallible (rows 9, 10, 13 and 14). The
Orthodox allow rows 13 and 15, in which the mind of the Church is infallible and
tradition is no second source.

How the five stand, pair by pair, is set out under the table. Tradition 0 and
Tradition I allow exactly the same row. On the rule of faith, Geisler's "solo
scriptura" and the Reformers' "sola scriptura" are the same position. Mathison
holds that they differ in principle, over the authority tradition carries under
Scripture, and that question is weighed in the chapter on the three objections.
Each Protestant position is apart from each of the other three, so no row passes
both. Trent and the Orthodox are apart too, because Trent holds tradition a
second source and Florovsky denies it. Trent and Vatican I overlap: both allow
rows 9 and 10, in which tradition is a second source and the magisterium is
infallible. Vatican I and the Orthodox overlap at row 13, in which the
magisterium and the mind of the Church are both infallible. The table allows
that row because no Orthodox test cited here rules on Rome's magisterium:
Florovsky and Ware are cited for the mind of the Church, and a test from Ware's
account of the papacy would strike row 13 for the Orthodox. -/
def ruleOfFaith : PositionTable Claim where
  claims :=
    [ ⟨.scriptureIsSoleInfallibleRule, "Scripture the sole infallible rule", "S"⟩
    , ⟨.traditionIsCoordinateSourceOfRevelation, "Tradition a second source", "T"⟩
    , ⟨.magisteriumIsInfallible, "Magisterium infallible", "M"⟩
    , ⟨.churchMindIsInfallibleInterpreter, "Mind of the Church infallible", "O"⟩ ]
  shared :=
    [ { label := "①"
      , words := "If tradition is a source of revelation alongside Scripture, Scripture is \
          not the sole rule."
      , formula := p .traditionIsCoordinateSourceOfRevelation ➝ notP .scriptureIsSoleInfallibleRule
      , source := some tridentineInference }
    , { label := "②"
      , words := "If the magisterium interprets Scripture infallibly, Scripture is not the \
          sole infallible rule."
      , formula := p .magisteriumIsInfallible ➝ notP .scriptureIsSoleInfallibleRule
      , source := some vaticanInference }
    , { label := "③"
      , words := "If the mind of the Church interprets Scripture infallibly, Scripture is not \
          the sole infallible rule."
      , formula := p .churchMindIsInfallibleInterpreter ➝ notP .scriptureIsSoleInfallibleRule
      , source := some orthodoxInference } ]
  positions :=
    [ ruleOfFaithPerTradition0, ruleOfFaithPerTradition1, ruleOfFaithPerTrent
    , ruleOfFaithPerVaticanI, ruleOfFaithPerOrthodox ]

/-- **How the five positions stand, checked by Lean.** This writes out the rows
each position allows and, for each of the ten pairs, how they stand, the rows
both allow, and the rows each alone allows. The kernel reads every row of the
table against every test to check each entry. Tradition 0 and Tradition I are
the same; each is apart from Trent, Vatican I and the Orthodox; Trent is apart
from the Orthodox; and Trent with Vatican I, and Vatican I with the Orthodox,
overlap. What each standing means in logic (an entailment both ways, no shared
model, or a shared model and a countermodel each way) follows from the library's
general theorem (`PositionTable.settles_sound`). -/
theorem rule_of_faith_settled : ruleOfFaith.Settles
    { allows :=
        [ ("Tradition 0", [8])
        , ("Tradition I", [8])
        , ("Trent", [9, 10, 11, 12])
        , ("Vatican I", [9, 10, 13, 14])
        , ("Orthodox", [13, 15])
        ]
      pairs :=
        [ ⟨"Tradition 0", "Tradition I", .same, [8], [], []⟩
        , ⟨"Tradition 0", "Trent", .apart, [], [8], [9, 10, 11, 12]⟩
        , ⟨"Tradition 0", "Vatican I", .apart, [], [8], [9, 10, 13, 14]⟩
        , ⟨"Tradition 0", "Orthodox", .apart, [], [8], [13, 15]⟩
        , ⟨"Tradition I", "Trent", .apart, [], [8], [9, 10, 11, 12]⟩
        , ⟨"Tradition I", "Vatican I", .apart, [], [8], [9, 10, 13, 14]⟩
        , ⟨"Tradition I", "Orthodox", .apart, [], [8], [13, 15]⟩
        , ⟨"Trent", "Vatican I", .overlapping, [9, 10], [11, 12], [13, 14]⟩
        , ⟨"Trent", "Orthodox", .apart, [], [9, 10, 11, 12], [13, 15]⟩
        , ⟨"Vatican I", "Orthodox", .overlapping, [13], [9, 10, 14], [15]⟩
        ] } := by
  decide +kernel

/-- **On the rule of faith, solo and sola scriptura are the same.** Geisler's
Tradition 0 and the Reformers' Tradition I allow exactly the same row, row 8, so
each entails every test of the other. They part, if they part, over the
authority tradition carries under Scripture, which this table does not ask. -/
theorem solo_and_sola_agree_on_the_rule :
    ruleOfFaith.standing ruleOfFaithPerTradition0 ruleOfFaithPerTradition1 = .same := by
  decide +kernel

/-- **The Reformers have no common ground with Rome or the Orthodox on the rule
of faith.** No row passes Tradition I's tests together with Trent's, none with
Vatican I's, and none with the Orthodox, because each of the three holds
something beside Scripture infallible, and every position grants that this
leaves Scripture not the sole rule. So the Reformers' rule and each rival's
cannot be held together, whatever else is true. -/
theorem reformers_part_from_each_rival :
    ruleOfFaith.NoCommonGround [ruleOfFaithPerTradition1, ruleOfFaithPerTrent] ∧
    ruleOfFaith.NoCommonGround [ruleOfFaithPerTradition1, ruleOfFaithPerVaticanI] ∧
    ruleOfFaith.NoCommonGround [ruleOfFaithPerTradition1, ruleOfFaithPerOrthodox] := by
  decide +kernel

/-- **Trent and Vatican I share common ground.** Row 10 passes both: tradition
is a source of revelation alongside Scripture, the magisterium interprets it
infallibly, and Scripture is not the sole rule. Rome holds both councils, and
the Second Vatican Council puts them together: "sacred tradition, Sacred
Scripture and the teaching authority of the Church … are so linked and joined
together that one cannot stand without the others" (*Dei Verbum* 10). -/
theorem trent_and_vatican_share_ground :
    ruleOfFaith.CommonGround [ruleOfFaithPerTrent, ruleOfFaithPerVaticanI] 10 := by
  decide +kernel

/-- **Trent and the Orthodox have no common ground.** No row passes both,
because Trent holds tradition a source of revelation alongside Scripture and
Florovsky holds that it is not. Rome and the Orthodox both deny that Scripture
is the sole infallible rule, and they deny it for reasons that cannot be held
together. -/
theorem trent_and_the_orthodox_part :
    ruleOfFaith.NoCommonGround [ruleOfFaithPerTrent, ruleOfFaithPerOrthodox] := by
  decide +kernel

end TestimonyArguments.SolaScriptura
