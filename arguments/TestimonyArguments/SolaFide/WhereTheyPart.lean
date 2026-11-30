import TestimonyArguments.SolaFide.Baptism
import TestimonyArguments.SolaFide.TrentAnswers

/-!
# TestimonyArguments.SolaFide.WhereTheyPart — where the positions part, row by row

Two of the questions this argument keeps returning to are about a few plain
facts of one person. Was the thief on the cross baptised? Did he believe? Was
he saved? And of any believer: did he have charity when he first believed, or
only afterwards? Each side answers with rules, and a rule can be checked against
every way the facts could stand.

So this chapter sets each side's rules as tests over the same facts. Every way
the facts could stand is a row, and each side's tests allow some rows and strike
the rest. Two sides agree exactly where they allow the same rows. One is
narrower than another when every row it allows, the other allows too. They
overlap when each allows a row the other strikes, and they cannot be held
together at all when no row passes both. Each of those is a fact of logic, not a
count of rows: a narrower position entails every test of the wider one, a row
one side allows and the other strikes is a reading on which the first side's
rules do not give the second's, and two sides with no row in common have no
reading on which both hold. The library checks each of these by computer when
it is built.

The tests are written from each side's own words, cited, and each says what it
says in its holder's direction: Trent's "no one is justified without the laver
of regeneration, or the desire thereof" is a rule about whoever is justified,
not about whoever is baptised.

## The thief and baptism

One of the criminals crucified with Jesus said, "Jesus, remember me when you
come in your kingdom" (Luke 23:42), and Jesus answered, "I tell you the truth,
today you will be with me in paradise" (23:43). Nothing in Luke says he was
baptised, and nothing says whether he wished to be. Paul joins the mouth to the
heart: "with the heart one believes and thus has righteousness and with the
mouth one confesses and thus has salvation" (Romans 10:10), and "no one can say,
'Jesus is Lord,' except by the Holy Spirit" (1 Corinthians 12:3).

Six things are asked of one person: does he confess Christ, believe, desire
baptism, have the water, stand justified, and stand saved? That makes 64 rows.
Three tests every side here holds. No one is justified without faith: "without
faith it is impossible to please him" (Hebrews 11:6), which Trent takes as its
own (Session VI, ch. 8) and Westminster too (XI.2). Whoever confesses believes,
from Romans 10:10 and 1 Corinthians 12:3. And whoever is justified, and dies so,
is saved; that test is proposed here, because the table asks of a man who dies
as he stands.

Four positions add their own tests. The Council of Trent: justification "cannot
be effected, without the laver of regeneration, or the desire thereof" (Session
VI, ch. 4). Rome today holds Trent's rule and adds the Catechism's: for
catechumens who die before baptism, their desire for it, with repentance and
charity, "assures them the salvation that they were not able to receive through
the sacrament" (1259). Leonard Feeney held Trent's rule and denied that anyone
is saved without the water itself: "It is now: Baptism of Water, or damnation!"
Westminster holds that faith is "the alone instrument of justification" (XI.2),
and that grace and salvation "are not so inseparably annexed unto" baptism
"as that no person can be regenerated, or saved, without it" (XXVIII.5), so it
adds no test that ties being justified or saved to the water.
-/

namespace TestimonyArguments.SolaFide

open Testimony Testimony.Bib Testimony.Logic

/-- The six things asked of one person in the table of the thief and baptism. -/
inductive ThiefQuestion
  /-- He confesses Christ with his mouth. -/
  | confesses
  /-- He believes. -/
  | believes
  /-- He desires baptism. -/
  | desires
  /-- He is baptised with water. -/
  | baptised
  /-- He is justified. -/
  | justified
  /-- He is saved. -/
  | saved
  deriving DecidableEq, Repr

/-- No one is justified without faith (Hebrews 11:6), which Trent and
Westminster both teach. -/
def noOneJustifiedWithoutFaith : Source :=
  { primary := .scripture [{ ref := .verse ⟨.hebrews, 11, 6⟩ }]
  , supporting :=
      [ .work trentSessionVI (.sectionRef "ch. 8"), .work waterworthTrent (.page 36)
      , .work westminsterConfession (.sectionRef "XI.2") ]
  , tradition := .christianHistoricalGrammatical
  , confidence := .consensus }

/-- What is recorded of the thief: he confessed, and confessing comes from
believing (Luke 23:42; Romans 10:10; 1 Corinthians 12:3). -/
def theThiefConfessed : Source :=
  { primary := .scripture
      [ { ref := .verse ⟨.luke, 23, 42⟩ }, { ref := .verse ⟨.romans, 10, 10⟩ }
      , { ref := .verse ⟨.firstCorinthians, 12, 3⟩ } ]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- The test proposed here so the table closes: whoever is justified, and dies
so, is saved. -/
def justifiedAndSaved : Source :=
  { primary := .proposal
      "whoever is justified and dies so is saved; the table asks of one who dies as he stands"
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- Trent's rule: whoever is justified had the water or the desire for it. -/
def theLaverOrTheDesire : TableColumn ThiefQuestion :=
  { label := "④", words := "Whoever is justified had the water or the desire for it."
  , formula := p .justified ➝ (p .baptised ⋎ p .desires)
  , source := some trentReadsItsOwnClaim }

/-- The Council of Trent on baptism: its rule from Session VI, chapter 4. -/
def baptismPerTrent : Position ThiefQuestion :=
  { name := "Trent", holder := "the Council of Trent, Session VI, ch. 4"
  , tests := [theLaverOrTheDesire] }

/-- Rome today: Trent's rule, and the Catechism's on the desire. -/
def baptismPerRome : Position ThiefQuestion :=
  { name := "Rome today", holder := "Trent, with the Catechism of the Catholic Church, 1259"
  , tests :=
      [ theLaverOrTheDesire
      , { label := "⑤", words := "Whoever believes and desires baptism is saved."
        , formula := (p .believes ⋏ p .desires) ➝ p .saved
        , source := some catechismOnDesire } ] }

/-- Feeney: Trent's rule, and no one saved without the water. -/
def baptismPerFeeney : Position ThiefQuestion :=
  { name := "Feeney", holder := "Leonard Feeney, reading Trent"
  , tests :=
      [ theLaverOrTheDesire
      , { label := "⑥", words := "Whoever is saved was baptised with water."
        , formula := p .saved ➝ p .baptised, source := some feeneyReadsTrent } ] }

/-- Westminster: faith is "the alone instrument of justification" (XI.2). Rated
`disputed`, because Trent grants that no one is justified without faith and
denies that faith is enough (Session VI, canon 9). -/
def westminsterFaithAloneJustifies : Source :=
  { primary := .work westminsterConfession (.sectionRef "XI.2")
  , supporting := [.work westminsterConfession (.sectionRef "XXVIII.5")]
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- Westminster: whoever believes is justified, faith being enough. -/
def baptismPerWestminster : Position ThiefQuestion :=
  { name := "Westminster", holder := "the Westminster Confession, XI.2 and XXVIII.5"
  , tests :=
      [ { label := "⑦", words := "Whoever believes is justified."
        , formula := p .believes ➝ p .justified
        , source := some westminsterFaithAloneJustifies } ] }

/-- **The thief and baptism, as a table of positions.** The table below shows
the 32 rows that some position allows. A row's claims are its facts, and each
position's column says whether it allows the row. The thief is the rows where
he confesses and believes and has no water: rows 5 to 8 if he desired baptism,
and rows 13 to 16 if he did not.

Read the thief's rows across. Row 5 is the thief who desired baptism, justified
and saved: Trent, Rome today and Westminster all allow it, and Feeney strikes
it, because he was saved without the water. Row 13 is the thief with no desire
recorded, justified and saved, and only Westminster allows it, because every
Roman position holds Trent's rule that the justified had the water or the
desire. Feeney allows the thief only in rows 8 and 16, where he is not saved.

So the thief stands for Rome only if he is granted a desire Luke does not
record, and for Westminster whatever he desired, which is why the table leaves
his desire open and shows both cases.

How the four stand, pair by pair, is set out under the table. Rome today and
Feeney are each narrower than Trent, because each adds a rule to Trent's:
Rome's strikes the believer who desired baptism and is not saved (rows 4, 8, 36
and 40), and Feeney's strikes everyone saved without the water. Westminster
overlaps each of the three. It alone allows rows 13 and 45, the believer with
neither the water nor the desire, justified; and it strikes every row where a
believer is not justified, which none of the Roman positions strikes, since
none says faith is enough. -/
def thiefAndBaptism : PositionTable ThiefQuestion where
  claims :=
    [ ⟨.confesses, "Confesses", "C"⟩, ⟨.believes, "Believes", "B"⟩
    , ⟨.desires, "Desires baptism", "D"⟩, ⟨.baptised, "Baptised", "W"⟩
    , ⟨.justified, "Justified", "J"⟩, ⟨.saved, "Saved", "S"⟩ ]
  shared :=
    [ { label := "①", words := "Whoever is justified believes."
      , formula := p .justified ➝ p .believes, source := some noOneJustifiedWithoutFaith }
    , { label := "②", words := "Whoever confesses Christ believes."
      , formula := p .confesses ➝ p .believes, source := some theThiefConfessed }
    , { label := "③", words := "Whoever is justified, and dies so, is saved."
      , formula := p .justified ➝ p .saved, source := some justifiedAndSaved } ]
  positions := [baptismPerTrent, baptismPerRome, baptismPerFeeney, baptismPerWestminster]

/-- **How the four positions stand, checked by Lean.** This writes out the rows
each position allows and, for each of the six pairs, how they stand, the rows
both allow, and the rows each alone allows; the kernel reads every row of the
table against every test to check each entry. Trent is wider than Rome today
and than Feeney, and each pair with Westminster overlaps, as does Rome today
with Feeney. What each standing means in logic (an entailment one way and a
countermodel the other, or a shared model and a countermodel each way) follows
from the library's general theorem (`PositionTable.settles_sound`). -/
theorem thief_and_baptism_settled : thiefAndBaptism.Settles
    { allows :=
        [ ("Trent",
            [1, 3, 4, 5, 7, 8, 9, 11, 12, 15, 16, 33, 35, 36, 37, 39, 40, 41, 43, 44, 47, 48, 51,
             52, 55, 56, 59, 60, 63, 64])
        , ("Rome today",
            [1, 3, 5, 7, 9, 11, 12, 15, 16, 33, 35, 37, 39, 41, 43, 44, 47, 48, 51, 52, 55, 56, 59,
             60, 63, 64])
        , ("Feeney",
            [1, 3, 4, 8, 9, 11, 12, 16, 33, 35, 36, 40, 41, 43, 44, 48, 51, 52, 56, 59, 60, 64])
        , ("Westminster",
            [1, 5, 9, 13, 33, 37, 41, 45, 51, 52, 55, 56, 59, 60, 63, 64])
        ]
      pairs :=
        [ ⟨"Trent", "Rome today", .wider,
            [1, 3, 5, 7, 9, 11, 12, 15, 16, 33, 35, 37, 39, 41, 43, 44, 47, 48, 51, 52, 55, 56, 59,
             60, 63, 64],
            [4, 8, 36, 40],
            []⟩
        , ⟨"Trent", "Feeney", .wider,
            [1, 3, 4, 8, 9, 11, 12, 16, 33, 35, 36, 40, 41, 43, 44, 48, 51, 52, 56, 59, 60, 64],
            [5, 7, 15, 37, 39, 47, 55, 63],
            []⟩
        , ⟨"Trent", "Westminster", .overlapping,
            [1, 5, 9, 33, 37, 41, 51, 52, 55, 56, 59, 60, 63, 64],
            [3, 4, 7, 8, 11, 12, 15, 16, 35, 36, 39, 40, 43, 44, 47, 48],
            [13, 45]⟩
        , ⟨"Rome today", "Feeney", .overlapping,
            [1, 3, 9, 11, 12, 16, 33, 35, 41, 43, 44, 48, 51, 52, 56, 59, 60, 64],
            [5, 7, 15, 37, 39, 47, 55, 63],
            [4, 8, 36, 40]⟩
        , ⟨"Rome today", "Westminster", .overlapping,
            [1, 5, 9, 33, 37, 41, 51, 52, 55, 56, 59, 60, 63, 64],
            [3, 7, 11, 12, 15, 16, 35, 39, 43, 44, 47, 48],
            [13, 45]⟩
        , ⟨"Feeney", "Westminster", .overlapping,
            [1, 9, 33, 41, 51, 52, 56, 59, 60, 64],
            [3, 4, 8, 11, 12, 16, 35, 36, 40, 43, 44, 48],
            [5, 13, 37, 45, 55, 63]⟩
        ] } := by
  decide +kernel

/-- **Only Westminster allows the thief justified with no desire for
baptism.** Of the rows Westminster allows, Trent strikes exactly two: rows 13
and 45, a believer with neither the water nor the desire, justified and saved
(row 13 is the one who confesses). Every other row Westminster allows, Trent
allows too. -/
theorem only_westminster_justifies_without_the_desire :
    (thiefAndBaptism.pair baptismPerTrent baptismPerWestminster).onlySecond = [13, 45] := by
  decide +kernel

/-- **Westminster and Trent overlap.** They can be held together, at row 1, the
believer baptised, justified and saved; and each allows a row the other
strikes, so neither position's tests entail the other's. -/
theorem trent_and_westminster_overlap :
    thiefAndBaptism.standing baptismPerTrent baptismPerWestminster = .overlapping := by
  decide +kernel

/-- **So neither entails the other, and both can hold.** Trent's tests do not
entail Westminster's, Westminster's do not entail Trent's, and some reading
makes both true. This is what "overlapping" means, proved for this pair from
the table. -/
theorem trent_and_westminster_neither_entails :
    ¬ (∀ c ∈ thiefAndBaptism.testsOf baptismPerWestminster,
        Entails (thiefAndBaptism.premisesOf baptismPerTrent) c.formula) ∧
    ¬ (∀ c ∈ thiefAndBaptism.testsOf baptismPerTrent,
        Entails (thiefAndBaptism.premisesOf baptismPerWestminster) c.formula) ∧
    Satisfiable (thiefAndBaptism.premisesOf baptismPerTrent ++
      thiefAndBaptism.premisesOf baptismPerWestminster) := by
  have h := PositionTable.standing_sound thief_and_baptism_settled.1
    (p := baptismPerTrent) (q := baptismPerWestminster)
    (by simp [thiefAndBaptism]) (by simp [thiefAndBaptism])
  rw [trent_and_westminster_overlap] at h
  exact h

/-! ### Where they can stand together

How each pair stands says how much two positions share. A reader may ask
something plainer: is there any case all four would accept, and is there any
case about the thief himself that all of them would accept? Each answer below is
a row of the table, or the proof that there is none.
-/

/-- **All four share common ground.** Row 1 passes every position's tests: a
man who confesses Christ and believes, desires baptism and receives it, and is
justified and saved. Trent, Rome today, Feeney and Westminster all allow him, so
the four are not simply opposed. They agree about the ordinary believer who is
baptised, and part only over someone who lacks the water. -/
theorem all_four_share_ground :
    thiefAndBaptism.CommonGround
      [baptismPerTrent, baptismPerRome, baptismPerFeeney, baptismPerWestminster] 1 := by
  decide +kernel

/-- The question of the thief saved: he confesses, he has no water, and he is
saved. -/
def theThiefSaved : TableColumn ThiefQuestion :=
  { label := "Ⓐ", words := "He confesses Christ, has no water, and is saved."
  , formula := p .confesses ⋏ notP .baptised ⋏ p .saved }

/-- The question of the thief with no desire recorded: he confesses, he neither
desired baptism nor received it, and he is justified. -/
def theThiefWithoutTheDesire : TableColumn ThiefQuestion :=
  { label := "Ⓑ", words := "He confesses Christ, neither desired nor received baptism, and \
      is justified."
  , formula := p .confesses ⋏ notP .desires ⋏ notP .baptised ⋏ p .justified }

/-- **On the thief saved, the four have no common ground.** No row lets a man
who confesses Christ and has no water be saved under all four positions at once,
because Feeney holds that whoever is saved was baptised with water ("It is now:
Baptism of Water, or damnation!"), and the thief had none. Whatever else is
true, the four positions and Jesus's promise to the thief, read as his
salvation (Luke 23:43), cannot all be held. -/
theorem no_common_ground_on_the_thief_saved :
    thiefAndBaptism.NoCommonGround
      [baptismPerTrent, baptismPerRome, baptismPerFeeney, baptismPerWestminster]
      [theThiefSaved] := by
  decide +kernel

/-- **Without Feeney, three share the thief saved.** Row 5 is the thief who
confesses and believes, desired baptism without receiving it, and is justified
and saved. Trent, Rome today and Westminster all allow it: Trent because "the
laver of regeneration, or the desire thereof" suffices, Rome today because it
adds that such a believer is saved, and Westminster because whoever believes is
justified. So the three can agree that the thief was saved, provided he is
granted a desire for baptism. -/
theorem three_share_the_thief_saved :
    thiefAndBaptism.CommonGround [baptismPerTrent, baptismPerRome, baptismPerWestminster] 5
      [theThiefSaved] := by
  decide +kernel

/-- **On the thief with no desire, Trent and Westminster have no common
ground.** No row lets a man who confesses, neither desired nor received baptism,
and is justified pass both Trent's tests and Westminster's, because Trent holds
that no one is justified without the laver or the desire for it, and this man
had neither. Luke records no desire either way, so this is where the two part
over the thief: Westminster can hold him justified whatever he desired, and Trent
only if he desired baptism. -/
theorem trent_and_westminster_part_on_the_thief_without_desire :
    thiefAndBaptism.NoCommonGround [baptismPerTrent, baptismPerWestminster]
      [theThiefWithoutTheDesire] := by
  decide +kernel

/-! ## Faith and charity

The second table is the question of the chapter on faith working through love.
The Council of Trent: "faith, unless hope and charity be added thereto, neither
unites man perfectly with Christ, nor makes him a living member of His body"
(Session VI, ch. 7), and canon 9 condemns whoever says that "nothing else is
required to co-operate". John Calvin answered the decree the year it appeared:
"It is therefore faith alone which justifies, and yet the faith which justifies
is not alone" (*Antidote*, p. 152); love is "the fruit and effect of faith" (p.
119).

Four things are asked of one person: does he believe, does he have charity when
he first believes, does he have it afterwards, and is he justified? That makes
16 rows. Both sides hold that no one is justified without faith.
-/

/-- The four things asked of one person in the table of faith and charity. -/
inductive CharityQuestion
  /-- He believes. -/
  | believes
  /-- He has charity when he first believes. -/
  | charityAtFirst
  /-- He has charity afterwards. -/
  | charityAfter
  /-- He is justified. -/
  | justified
  deriving DecidableEq, Repr

/-- Calvin: faith alone justifies, "and yet the faith which justifies is not
alone" (*Antidote*, p. 152). -/
def calvinFaithAloneJustifies : Source :=
  { primary := .work calvinAntidoteWork (.page 152)
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- The Council of Trent on charity: Session VI, chapter 7 and canon 9. -/
def charityPerTrent : Position CharityQuestion :=
  { name := "Trent", holder := "the Council of Trent, Session VI, ch. 7 and canon 9"
  , tests :=
      [ { label := "②", words := "Whoever is justified has faith and charity from the first."
        , formula := p .justified ➝ (p .believes ⋏ p .charityAtFirst)
        , source := some trentCharityStep } ] }

/-- John Calvin on charity, answering Trent in his *Antidote*. -/
def charityPerCalvin : Position CharityQuestion :=
  { name := "Calvin", holder := "John Calvin, Antidote to the Council of Trent, 1547"
  , tests :=
      [ { label := "③", words := "Whoever believes is justified."
        , formula := p .believes ➝ p .justified
        , source := some calvinFaithAloneJustifies }
      , { label := "④", words := "Whoever believes comes to love afterwards."
        , formula := p .believes ➝ p .charityAfter
        , source := some calvinFruitStep } ] }

/-- **Faith and charity, as a table of positions.** The table shows the 11
rows that Trent or Calvin allows.

They part, on the side of being justified, at one row. Row 5 is the believer
with no charity yet, who comes to love afterwards, justified. Calvin allows it,
because whoever believes is justified and love follows; Trent strikes it,
because the justified have charity from the first. Both hold that whoever is
justified believes. The rule they divide over runs the other way, from
believing to being justified, and Trent does not hold it.

Trent alone allows the other rows where they part. Rows 2, 4, 6 and 8 are a
believer who is not justified, which Calvin's "whoever believes is justified"
strikes. Row 3 is a believer with charity at first and none afterwards,
justified, which Calvin's rule that love follows faith strikes. -/
def faithAndCharity : PositionTable CharityQuestion where
  claims :=
    [ ⟨.believes, "Believes", "B"⟩, ⟨.charityAtFirst, "Charity at first", "L"⟩
    , ⟨.charityAfter, "Charity after", "L′"⟩, ⟨.justified, "Justified", "J"⟩ ]
  shared :=
    [ { label := "①", words := "Whoever is justified believes."
      , formula := p .justified ➝ p .believes, source := some noOneJustifiedWithoutFaith } ]
  positions := [charityPerTrent, charityPerCalvin]

/-- **How Trent and Calvin stand, checked by Lean.** Trent allows ten rows and
Calvin six; they overlap, both allowing rows 1, 10, 12, 14 and 16, with Trent
alone allowing rows 2, 3, 4, 6 and 8 and Calvin alone row 5. The kernel checks
every entry against every row of the table. -/
theorem faith_and_charity_settled : faithAndCharity.Settles
    { allows :=
        [ ("Trent",
            [1, 2, 3, 4, 6, 8, 10, 12, 14, 16])
        , ("Calvin",
            [1, 5, 10, 12, 14, 16])
        ]
      pairs :=
        [ ⟨"Trent", "Calvin", .overlapping,
            [1, 10, 12, 14, 16],
            [2, 3, 4, 6, 8],
            [5]⟩
        ] } := by
  decide +kernel

/-- **Calvin alone allows row 5**, the believer with no charity at first,
justified, whose love comes after; and Trent alone allows rows 2, 3, 4, 6 and 8. -/
theorem where_trent_and_calvin_part :
    (faithAndCharity.pair charityPerTrent charityPerCalvin).onlySecond = [5] ∧
    (faithAndCharity.pair charityPerTrent charityPerCalvin).onlyFirst = [2, 3, 4, 6, 8] := by
  decide +kernel

/-- **Trent and Calvin share common ground.** Row 1 passes both positions'
tests: a believer with charity from the first and charity after, justified.
Both allow him, so they agree about the believer whose faith works through love
from the start. -/
theorem trent_and_calvin_share_ground :
    faithAndCharity.CommonGround [charityPerTrent, charityPerCalvin] 1 := by
  decide +kernel

/-- The question of faith before love: he believes, has no charity at first,
and is justified. -/
def faithBeforeCharity : TableColumn CharityQuestion :=
  { label := "Ⓒ", words := "He believes, has no charity at first, and is justified."
  , formula := p .believes ⋏ notP .charityAtFirst ⋏ p .justified }

/-- **On faith before love, Trent and Calvin have no common ground.** No row
lets a believer with no charity at first be justified under both positions,
because Trent holds that the justified have faith and charity together ("faith,
unless hope and charity be added thereto, neither unites man perfectly with
Christ"), and Calvin holds that faith alone justifies and love follows. This is
the question the chapter on faith working through love turns on. -/
theorem trent_and_calvin_part_on_faith_before_charity :
    faithAndCharity.NoCommonGround [charityPerTrent, charityPerCalvin] [faithBeforeCharity] := by
  decide +kernel

end TestimonyArguments.SolaFide
