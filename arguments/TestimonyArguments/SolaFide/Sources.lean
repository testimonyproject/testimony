import TestimonyArguments.SolaFide.Atoms
import Testimony.Logic.Package
import TestimonyArguments.Works
import Testimony.Variants.Units

/-!
# TestimonyArguments.SolaFide.Sources — a source for every claim

Every claim in the argument is given a source here: a passage of Scripture, or a
work and the place in it. Each also has a rating that says how well supported it
is among the sources cited.

The claims are shared by all the positions. The *source* for a disputed reading
is not, because each side of a disagreement is cited to its own scholars. The
Reformed and the New Perspective part over what Paul's "works of the law" (ἔργα
νόμου) means. Dunn and Hays part over "faith of Christ" (πίστις Χριστοῦ). The
apocalyptic reading parts from both.

So there are several lists of sources and not one. `baseCite` gives the default
source for every claim. `reformedCite`, `newPerspectiveCite`,
`subjectiveGenitiveCite`, `apocalypticCite` and `lawObservantLukeCite` each
replace the one claim where that position parts from the default, and
`criticalAuthorshipCite` replaces the four claims about who wrote the disputed
letters. The disagreement between positions therefore shows up as a difference
in the list of sources each one prints.
-/

namespace TestimonyArguments.SolaFide

open Testimony

open Testimony Testimony.Bib Testimony.Logic Testimony.Scripture

/-! ### How the steps are rated

When positions are weighed against each other, the steps a position takes are
weighed as well as its premises. A step is rated `disputed` when a cited source
accepts its starting points and denies its conclusion. These are the ratings the
positions in the debate carry. -/

/-- **Trent contests the step in every Reformed strand.** Trent accepts what each
strand reads: Romans 3:28 and Galatians 2:16, that Jesus' words save, that
salvation is through grace. It condemns the conclusion each draws, justification
by faith alone (Session VI, canon 9). -/
def trentAgainstFaithAlone : Source :=
  { primary := .work tannerDecrees (.sectionRef "Trent, Session VI (1547), canon 9")
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- Trent's own step, from merit to the denial of "not by works". Rated `consensus`:
both sides accept the step. It is the reason the Reformed deny merit. The
disagreement is over the premise, not the step. -/
def trentOnMerit : Source :=
  { primary := .work tannerDecrees
      (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 16")
  , tradition := .romanCatholic
  , confidence := .consensus }

/-- **Who draws the step from Luke 18 to "faith suffices".** Calvin, on 18:13–14:
the tax collector "trusts to a free pardon", and "relying on no merits of works,
obtained righteousness solely by imploring pardon, because he had no other ground
of hope than the pure mercy of God" (*Harmony*, vol. 2, pp. 206–207). He takes
the man's shame as part of that plea, "the cause of that shame which always
accompanies repentance". Stettler argues that in this parable Jesus taught
justification without works before Paul did (*Tyndale Bulletin* 66.2, 2015).

Rated `wellSupported` as support. Trent grants the parable and denies that the
plea was enough alone, because it requires the dispositions of Session VI, ch.
6, and condemns whoever says "nothing else is required to co-operate" (canon 9).
Whether that objection brings the step down is worked out under each standard
(`luke_eighteen_step_ratings`): it rests on Trent's definition, the council's own
word, so it counts under the tradition standard and not under the evidence or
the Scripture standard. Trent's own ch. 6 puts faith first, "conceiving faith by
hearing" and "confiding that God will be propitious to them for Christ's sake",
and the penitence after it, so the order of faith and contrition is not where
they part. -/
def luke18StepSource : Source :=
  { primary := .work calvinHarmony2 (.pages 206 207)
  , supporting :=
      [ .work stettlerJustificationByFaith .whole
      , .work waterworthTrent (.pages 33 34) ]
  , tradition := .reformedProtestant
  , confidence := .wellSupported }

/-- **Calvin contests the Catholic step from Matthew 7:21.** He accepts the text,
and that entry requires doing the Father's will. He denies that the doing is
more than the fruit of faith: "These words, therefore, do not exclude faith, but
presuppose it as the principle from which other good works flow." -/
def calvinAgainstObedienceAsGround : Source :=
  { primary := .work calvinHarmony1 (.pages 367 368)
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- **The Catechism contests the Reformed step from Matthew 7:21.** It accepts the
text and reads it the other way: "one enters the kingdom of heaven not by
speaking words, but by doing 'the will of my Father in heaven'" (§2826). -/
def catechismAgainstDoingAsBelieving : Source :=
  { primary := .work catechismCatholicChurch (.sectionRef "2826")
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- **Calvin contests the Catholic step from Matthew 19:17.** He accepts the text:
"we have no right, therefore, to deny that the keeping of the law is
righteousness". He denies that it is the way to life for any sinner: "this
passage was erroneously interpreted by some of the ancients, whom the Papists
have followed, as if Christ taught that, by keeping the law, we may merit
eternal life." Calvin is answering a claim to merit. The reading written down
here claims less, the way made possible by grace, and he denies that too, since
for him no sinner keeps the law. -/
def calvinAgainstTheCommandmentsAsTheWay : Source :=
  { primary := .work calvinHarmony2 (.page 394)
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- **John Paul II contests the Reformed step from Matthew 19:17.** He accepts the
text and reads it as the real path: Jesus "proposes them to us as the way and
condition of salvation" (*Veritatis Splendor* 12). -/
def veritatisSplendorAgainstTheLegalReply : Source :=
  { primary := .work veritatisSplendor (.sectionRef "12")
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- **Calvin contests Trent's step from John 3:5.** He accepts the verse and denies
that it requires water baptism: "I cannot bring myself to believe that Christ
speaks of baptism" (on John 3:5, 110). -/
def calvinAgainstBaptismInJohnThreeFive : Source :=
  { primary := .work calvinJohn (.page 110)
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- **The steps from each non-baptismal reading of John 3:5 are well supported.** If
the water is natural birth, or Ezekiel's cleansing and not baptism, or the
Spirit's own cleansing, the verse does not require water baptism. No reader was
found who holds one of these readings and still requires baptism from the verse.
Those who require it deny the reading: Trent condemns whoever "wrests, to some
sort of metaphor" the water of John 3:5 (Session VII, On Baptism, canon 2). -/
def readingsWithoutTheWater : Source :=
  { primary := .work oliverWaterJohn .whole
  , supporting := [.work calvinInstitutes (.sectionRef "IV.xvi.25")]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **The step from the thief is well supported.** Grant that he was promised
paradise unbaptised, and that his case bears on salvation under the Gospel, and
the washing itself is not necessary for salvation: "as in the thief, to whom the
material administration of the sacrament was necessarily wanting, the salvation
was complete" (Augustine, *On Baptism* IV.23.31). Aquinas quotes the passage
with approval (III q.66 a.11). Feeney denies the conclusion. How he answers the
thief could not be verified. -/
def augustineOnTheThief : Source :=
  { primary := .work npnfAugustineManichaeans (.sectionRef "On Baptism IV.23.31")
  , supporting := [.work aquinasSumma (.sectionRef "III q.66 a.11")]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **The step from the desire to the salvation it assures is well supported.** If
the desire for baptism brings about its fruits, the washing itself is not
necessary for salvation: the Catechism says it "assures them the salvation that
they were not able to receive through the sacrament" (1259). Feeney accepts that
the desire justifies and denies that it saves: "you cannot be justified unless
you want the water Jesus bequeathed us on the Mount of Olives; and you cannot be
saved until that water is poured on your head!" (*Bread of Life*, "Christmas and
Salvation"). So what he denies is the starting point, this saving fruit as the
Catechism states it, and not the step. -/
def catechismOnDesire : Source :=
  { primary := .work catechismCatholicChurch (.sectionRef "1259")
  , tradition := .romanCatholic
  , confidence := .wellSupported }

/-- **The Reformed step from the desire, as Westminster holds it.** Grace and
salvation "are not so inseparably annexed unto it, as that no person can be
regenerated, or saved, without it" (XXVIII.5), and faith is "the alone
instrument of justification" (XI.2). -/
def westminsterOnTheDesire : Source :=
  { primary := .work westminsterConfession (.sectionRef "XXVIII.5")
  , supporting := [.work westminsterConfession (.sectionRef "XI.2")]
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- **Aquinas contests the Reformed step from the desire.** He accepts that
Cornelius and others "receive grace and virtues through their faith in Christ
and their desire for Baptism". He denies that the sacrament is therefore not the
instrument: the desire is for the sacrament, and "when baptized, they receive a
yet greater fulness of grace and virtues" (III q.69 a.4 ad 2). -/
def aquinasOnTheDesire : Source :=
  { primary := .work aquinasSumma (.sectionRef "III q.69 a.4 ad 2")
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- **Where the Spirit comes before the water, and after it.** Both sides accept
that God is not bound to the water; the Catechism says God "himself is not bound
by his sacraments" (1257). Calvin's own sentence on Acts 10:47 goes further,
"the Spirit is not included in baptism", and that further claim is not what is
accepted here. -/
def calvinOnActsTen : Source :=
  { primary := .work calvinActs1 (.page 454)
  , supporting := [.work catechismCatholicChurch (.sectionRef "1257")]
  , tradition := .christianHistoricalGrammatical
  , confidence := .consensus }

/-- Where Melanchthon reads Luke 7:47 in the light of 7:50, in the *Apology of the
Augsburg Confession* (1531): the part of Article IV on love and the fulfilling
of the law, which the *Concordia Triglotta* heads Article III. The words quoted,
"For Christ interprets Himself [this very passage] when He adds: Thy faith hath
saved thee", are Bente and Dau's, on p. 163 of the 1921 printing, read on the
Internet Archive's scan; bookofconcord.org, which reproduces that translation,
numbers the paragraph 31, and Project Gutenberg's text of it (eBook #6744) has
the same words. -/
def melanchthonOnLuke7 : Locus :=
  .page 163

/-- The step in the apocalyptic reading: from Christ's own faithfulness and God's
act of rescue to the denial that faith is the condition. Rated `plausible`: no
source cited here accepts both starting points and still holds that faith is the
condition of justification. -/
def campbellOnDeliverance : Source :=
  { primary := .work campbellDeliveranceOfGod .whole
  , supporting := [.work martynGalatians .whole]
  , tradition := .criticalScholarship
  , confidence := .plausible }

/-- The Reformed reading of "works of the law" (ἔργα νόμου), cited to the tradition
that holds it and to those who defend it today against the New Perspective. It
is `disputed` because the New Perspective denies it: Dunn reads "works of the
law" as the practices that marked Israel off from gentiles, following Sanders'
account of Judaism as entry by grace and staying in by obedience (see
`newPerspectiveCite`). -/
def reformedWorksOfLawSource : Source :=
  { primary := .work calvinInstitutes (.sectionRef "III.xi.19")
  , supporting :=
      [ .work westerholmPerspectives .whole
      , .work dasPaulLawCovenant .whole
      , .work gathercoleWhereIsBoasting .whole
      , .work carsonVariegatedNomism1 .whole
      , .work piperFutureOfJustification .whole
        -- Where Paul sets grace against works with no law in view (Romans
        -- 4:4–5, 9:11–12, 11:6), and where he and James treat the law as a
        -- whole kept or broken entire (Galatians 3:10, 5:3; James 2:10).
        -- Romans is undisputed; this is why the premise leans on it rather
        -- than on Ephesians 2:9.
      , .scripture
          [ { ref := .range ⟨.romans, 9, 11, 9, 12⟩ }, { ref := .verse ⟨.romans, 11, 6⟩ }
          , { ref := .verse ⟨.galatians, 3, 10⟩ }, { ref := .verse ⟨.galatians, 5, 3⟩ }
          , { ref := .verse ⟨.james, 2, 10⟩ } ] ]
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- **What the fathers and schoolmen before Trent wrote of faith alone**, each
read in his own Latin or Greek, or in a published translation of it.
Ambrosiaster on Romans 3:24: "they are justified freely because, doing nothing
and giving nothing in return, they are justified by faith alone, a gift of God"
(*sola fide justificati sunt dono Dei*). Hilary on Matthew 8: "faith alone
justifies" (*fides enim sola justificat*). Basil, *On Humility* 3: justified "by
faith alone, the faith in Christ" (πίστει δὲ μόνῃ τῇ εἰς Χριστόν). Chrysostom on
Romans 3:27: God justified "without needing works, but looking for faith only".
Origen, in Rufinus's Latin, on Romans 3:28: faith alone suffices, as for the
thief on the cross, justified "without works of the law"; and at once, that one
who acts unjustly after justification "has scorned the grace of justification".
Bernard, on the Song of Songs: "being justified by faith alone, he shall have
peace with God" (22.8). Aquinas on 1 Timothy 1:8: in the law's moral precepts
"there is no hope of justification, but in faith alone" (*sed in sola fide*).
Chrysostom's and Bernard's words are their cited translators'; the other
renderings of the Latin and Greek are the library's own. -/
def fathersOnFaithAlone : Source :=
  { primary := .work ambrosiasterRomans (.sectionRef "on Romans 3:24")
  , supporting :=
      [ .work hilaryOnMatthew (.sectionRef "8.6")
      , .work basilHumility (.sectionRef "3")
      , .work chrysostomRomans (.sectionRef "Homily 7, on Romans 3:27")
      , .work origenRomansRufinus (.sectionRef "III, on Romans 3:27–28")
      , .work bernardSongOfSongs (.sectionRef "22.8")
      , .work aquinasFirstTimothy (.sectionRef "c. 1, lect. 3") ]
  , tradition := .christianHistoricalGrammatical
  , confidence := .consensus }

/-- The sources shared by every position: for the verses, and for the premises about
how to read them, whose wording none of the positions disputes. -/
def baseCite : Claim → AtomMeta
  | .ephesians2_8_9 =>
    { label := "Ephesians 2:8–9 teaches salvation by grace through faith, not of works"
    , kind := .textual
      -- What the text teaches does not depend on who wrote it; whether it is
      -- evidence of *Paul's* usage does. See `ephesiansIsPauline`.
    , source :=
        let s := scriptureWithCalvin [{ ref := .range ⟨.ephesians, 2, 8, 2, 9⟩ }] "III.xi.7"
        { s with
          supporting :=
            s.supporting ++ [.work lincolnEphesians (.adLoc ⟨.ephesians, 2, 9⟩)] } }
  | .romans3_28 =>
    { label := "Romans 3:28 teaches justification by faith apart from works of the law"
    , kind := .textual
      -- A Catholic exegete reads the verse the same way; the text is shared
      -- ground, and what divides the positions is elsewhere.
    , source :=
        let s := scriptureWithCalvin [{ ref := .verse ⟨.romans, 3, 28⟩ }] "III.xi.19"
        { s with supporting := s.supporting ++ [.work fitzmyerRomans (.adLoc ⟨.romans, 3, 28⟩)] } }
  | .galatians2_16 =>
    { label := "Galatians 2:16 teaches that no one is justified by works of the law"
    , kind := .textual
    , source :=
        let s := scriptureWithCalvin [{ ref := .verse ⟨.galatians, 2, 16⟩ }] "III.xi.19"
        { s with
          supporting := s.supporting ++ [.work martynGalatians (.adLoc ⟨.galatians, 2, 16⟩)] } }
  | .pistisChristouObjective =>
    { label := "In Galatians 2:16 ‘faith of Christ’ (πίστις Χριστοῦ) means our faith in Christ"
    , kind := .linguistic
      -- Dunn holds the objective genitive and the New Perspective together,
      -- which is why this premise and `worksOfLawMeansWorksGenerally` are
      -- independent: the genitive dispute does not follow the Old/New line.
    , source :=
        { primary := .work dunnOnceMorePistisChristou .whole
        , supporting :=
            [ .work matlockDetheologizing .whole
            , .scripture
                [ { ref := .verse ⟨.galatians, 2, 16⟩ }, { ref := .verse ⟨.romans, 3, 22⟩ }
                , { ref := .verse ⟨.philippians, 3, 9⟩ } ] ]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | .galatiansOpposesCircumcisionAsRequirement =>
    { label := "Galatians opposes requiring circumcision, besides faith, for justification"
    , kind := .interpretive
      -- Common ground: the Reformed reading, the New Perspective and the
      -- apocalyptic reading all take the Teachers in Galatia to have demanded
      -- circumcision. They divide over *why* Paul refuses it.
    , source :=
        { primary :=
            .scripture
              [ { ref := .range ⟨.galatians, 2, 3, 2, 5⟩ }
              , { ref := .range ⟨.galatians, 5, 2, 5, 4⟩ } ]
        , supporting :=
            [ .work martynGalatians (.adLoc ⟨.galatians, 5, 2⟩)
            , .work mooGalatians (.adLoc ⟨.galatians, 5, 2⟩)
              -- Luke reports the same demand, refused at Jerusalem by Peter and
              -- James (Acts 15:1, 15:5, 15:19).
            , .scripture
                [ { ref := .verse ⟨.acts, 15, 1⟩ }, { ref := .verse ⟨.acts, 15, 5⟩ }
                , { ref := .verse ⟨.acts, 15, 19⟩ } ]
            , .work bruceActs (.adLoc ⟨.acts, 15, 1⟩) ]
        , tradition := .criticalScholarship
        , confidence := .wellSupported } }
  | .acts15_9_11 =>
    { label := "Acts 15:9–11 — Peter: hearts cleansed by faith; saved through grace"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.acts, 15, 9, 15, 11⟩ }]
        , supporting := [.work bruceActs (.adLoc ⟨.acts, 15, 9⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .acts15YokeIsLawAsCondition =>
    { label := "The yoke refused at Acts 15:10 is the whole law as a condition of salvation"
    , kind := .interpretive
      -- Galatians 5:1 calls the same thing a "yoke of slavery". James 2:10,
      -- like Galatians 3:10 and 5:3, treats the law as a whole that is kept
      -- or broken entire, which is why the yoke is the whole law.
    , source :=
        { primary := .work bruceActs (.adLoc ⟨.acts, 15, 10⟩)
        , supporting :=
            [ .scripture
                [ { ref := .verse ⟨.acts, 15, 10⟩ }, { ref := .verse ⟨.galatians, 5, 1⟩ }
                , { ref := .verse ⟨.james, 2, 10⟩ } ]
            , .work dasPaulLawCovenant .whole ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .lukeKeepsTheLaw =>
    { label := "Acts 15:20–21, 21:20–24: Jewish believers keep the law; gentiles keep part"
    , kind := .interpretive
    , source :=
        { primary :=
            .scripture
              [ { ref := .range ⟨.acts, 15, 20, 15, 21⟩ }
              , { ref := .range ⟨.acts, 21, 20, 21, 24⟩ } ]
        , supporting := [.work jervellLukePeopleOfGod .whole]
        , tradition := .criticalScholarship
        , confidence := .wellSupported } }
  | .ephesiansIsPauline =>
    { label := "Ephesians was written by Paul"
    , kind := .historical
    , source :=
        { primary := .work hoehnerEphesians .whole
        , supporting := [.scripture [{ ref := .verse ⟨.ephesians, 1, 1⟩ }]]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .titusIsPauline =>
    { label := "Titus was written by Paul"
    , kind := .historical
    , source :=
        { primary := .work mouncePastorals .whole
        , supporting := [.scripture [{ ref := .verse ⟨.titus, 1, 1⟩ }]]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .romansIsPauline =>
    { label := "Romans was written by Paul"
    , kind := .historical
    , source :=
        { primary := .work fitzmyerRomans .whole
        , supporting :=
            [.scripture [{ ref := .verse ⟨.romans, 1, 1⟩ }], .work mooRomans .whole]
        , tradition := .christianHistoricalGrammatical
        -- `disputed`, as `ephesiansIsPauline` is: Livesey, *The Letters of Paul in
        -- their Roman Literary Context* (Cambridge, 2024; doi 10.1017/9781009487061),
        -- grants that 1:1 names Paul and reads the letter as a second-century
        -- composition in his name. So for Galatians below.
        , confidence := .disputed } }
  | .galatiansIsPauline =>
    { label := "Galatians was written by Paul"
    , kind := .historical
    , source :=
        { primary := .work mooGalatians (.page 1)
        , supporting :=
            [.scripture [{ ref := .verse ⟨.galatians, 1, 1⟩ }], .work martynGalatians .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .firstPeterIsPetrine =>
    { label := "1 Peter was written by the apostle Peter"
    , kind := .historical
    , source :=
        { primary := .work jobesFirstPeter .whole
        , supporting :=
            [ .work schreinerPeterJude .whole
            , .scripture [{ ref := .verse ⟨.firstPeter, 1, 1⟩ }] ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .secondPeterIsPetrine =>
    { label := "2 Peter was written by the apostle Peter"
    , kind := .historical
    , source :=
        { primary := .work schreinerPeterJude .whole
        , supporting := [.scripture [{ ref := .verse ⟨.secondPeter, 1, 1⟩ }]]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .righteousnessOfGodIsDeliverance =>
    { label := "‘The righteousness of God’ (δικαιοσύνη θεοῦ) names God's act of rescue in Christ"
    , kind := .interpretive
    , source :=
        { primary := .work campbellDeliveranceOfGod .whole
        , supporting :=
            [ .work martynGalatians .whole
            , .scripture [{ ref := .range ⟨.romans, 3, 21, 3, 26⟩ }] ]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | .romans4_4_5 =>
    { label := "Romans 4:4–5 contrasts wages owed with a gift reckoned to the one who believes"
    , kind := .textual
    , source := scriptureWithCalvin [{ ref := .range ⟨.romans, 4, 4, 4, 5⟩ }] "III.xi.18" }
  | .titus3_5 =>
    { label := "Titus 3:5 teaches that God saved us not by works done in righteousness"
    , kind := .textual
      -- As Ephesians 2:8–9: see `titusIsPauline`.
    , source := scriptureWithCalvin [{ ref := .verse ⟨.titus, 3, 5⟩ }] "III.xiv.5" }
  | .luke7_50FaithHasSavedYou =>
    { label := "Luke 7:50 — Jesus says ‘your faith has saved you’ after declaring sins forgiven"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse luke7_50 }]
        , supporting := [.work marshallLuke (.adLoc luke7_50)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .sozoIsSoteriological =>
    { label := "‘Saved’ (σῴζω) at Luke 7:50 means saved from sin, not healed"
    , kind := .linguistic
      -- Melanchthon reads 7:50 as the remission of sins received by faith: "the
      -- remission of sins is properly received by faith, although love,
      -- confession, and other good fruits ought to follow". Padilla reads the
      -- saying the same way — the episode is about "soteriology", and "Jesus's
      -- love, demonstrated in forgiveness, is received by faith" (pp. 54–55).
      -- Neither argues the word against the healing sense. Marshall does, in
      -- his note on 7:50 (issue #88): elsewhere in Luke the formula refers "at
      -- least primarily" to healing, and it is used here "in a case where
      -- physical healing is not involved". His note was read in the Eerdmans
      -- e-book through Google Books' search, not on the printed page, so he is
      -- cited by verse and not by page, and stays a supporting source.
      --
      -- Rated `wellSupported`, not `disputed`: no source has been found that
      -- *argues* the healing sense at 7:50 (Crossref and the open web, September
      -- and November 2026). One classification the other way is on record:
      -- Thayer's lexicon (`thayerLexicon`, s.v. σῴζω, sense 1 a) lists Luke 7:50
      -- among the uses meaning "to make well, heal, restore to health", adding
      -- "others understand this as including spiritual healing". It gives no
      -- argument, so it does not make the premise `disputed`: a rating moves
      -- only with a cited argument, never with a bare listing (Dean, November
      -- 2026, library-wide). Read on biblehub.com, which does not name the
      -- printing it reproduces, so no page is given.
      -- The formula means "made you well" at 8:48, 17:19 and 18:42, which is why
      -- the premise is not `consensus`. A cited argument for healing here would
      -- lower it, and would enter `Dispute.lean` as a party.
    , source :=
        { primary := .work concordiaTriglotta melanchthonOnLuke7
        , supporting :=
            [ .work padillaNarrativeCriticism (.pages 54 55)
            , .scripture [{ ref := .range luke7_47to50 }]
            , .work marshallLuke (.adLoc luke7_50) ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .luke7_47LoveIsEvidence =>
    { label := "Luke 7:47 — her love is the evidence of her forgiveness, not its ground"
    , kind := .interpretive
      -- "For" (ὅτι) in 7:47a can give the cause ("forgiven because she loved")
      -- or the evidence ("forgiven, as her great love shows"). Marshall argues
      -- the second from the Greek and from the context (issue #88): ὅτι means
      -- "as is evidenced by the fact that", a sense he documents from Luke 1:22,
      -- 6:21 and 13:2, and the causal reading "is contrary to the context",
      -- namely the parable of 7:41–43, 7:47b and 7:50. Padilla reads it the same
      -- way from the parable: her actions "stem from the fact that she loves
      -- much because she has been forgiven much" (p. 54). So does Melanchthon:
      -- "Christ interprets Himself when He adds: Thy faith hath saved thee", so
      -- the woman did not merit "the remission of sins" by "that work of love".
      -- Marshall's note was read in the Eerdmans e-book through Google Books'
      -- search, not on the printed page, so he is cited by verse.
      --
      -- Rated `disputed`. It was `plausible` until Marshall was read. He names
      -- the scholars who hold the causal reading — Wellhausen, Creed, and "most
      -- RC commentators", Lagrange, Spicq and Schürmann among them — and they
      -- grant the text and deny this reading of it, which is what `disputed`
      -- means here. None of them is cited from his own work yet; Kilgallen,
      -- "Forgiveness of Sins (Luke 7:36-50)", NovT 40 (1998) 105–116, is still
      -- unread. Lowering the rating moves no verdict: Luke's case already
      -- rested on a step rated `disputed`.
    , source :=
        { primary := .work marshallLuke (.adLoc luke7_47)
        , supporting :=
            [ .work padillaNarrativeCriticism (.pages 54 54)
            , .work concordiaTriglotta melanchthonOnLuke7
            , .scripture [{ ref := .range luke7_41to43 }, { ref := .verse luke7_47 }]
            , .scripture [{ ref := .range luke7_47to50 }] ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .james2TargetsDeadFaith =>
    { label := "James 2:14–26 targets a barren faith — mere assent — not Paul's doctrine"
    , kind := .interpretive
    , source :=
        { primary := .work mooJames (.adLoc james2_14)
        , supporting :=
            [ .work johnsonJames (.adLoc james2_24)
            , .scripture [{ ref := .verse james2_19 }] ]
        , tradition := .reformedProtestant
        , confidence := .wellSupported } }
  | .worksAreFruitNotGround =>
    { label :=
        "Good works are the fruit and evidence of saving faith, not its ground"
    , kind := .theological
    , source :=
      -- `disputed`: once weighed against Trent, the rating decides who prevails,
      -- so it was audited. Trent anathematises exactly this — that good works
      -- "are merely the fruits and signs of Justification obtained, but not a
      -- cause of the increase thereof" (Session VI, canon 24). It was
      -- `wellSupported` while no party denied it. The Assembly's own proof texts
      -- are cited with it (XVI.2, XVI.5); `fruitLine` reads them as a step.
        { primary := .work westminsterConfession (.sectionRef "XI.2; XVI.2; XVI.5")
        , supporting :=
            [ .work calvinInstitutes (.sectionRef "III.xvi.1")
            , .scripture
                [ { ref := .range ⟨.james, 2, 18, 2, 22⟩ }, { ref := .verse ⟨.ephesians, 2, 10⟩ }
                , { ref := .verse ⟨.romans, 6, 22⟩ }, { ref := .verse ⟨.luke, 17, 10⟩ } ] ]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .james2_24Compatible =>
    { label := "James 2:24 is compatible with Paul, using ‘justify’ in a different sense"
    , kind := .interpretive
      -- No longer assumed: derived from `james2TargetsDeadFaith` and
      -- `worksAreFruitNotGround` via `jamesHarmonisation`.
    , source :=
        { primary := .scripture [{ ref := .verse james2_24 }]
        , supporting :=
            [ .work mooJames (.adLoc james2_24)
            , .work calvinInstitutes (.sectionRef "III.xvii.11") ]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .james2FaithWithoutWorksIsDead =>
    { label := "James 2:14–26: faith without works cannot save, and is dead (2:17, 2:26)"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.james, 2, 14, 2, 26⟩ }]
        , supporting := [.work mooJames (.adLoc james2_14), .work johnsonJames (.adLoc james2_14)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .james2JustifiedByWorks =>
    { label := "James 2:21–25: Abraham justified by works at Genesis 22, fulfilling Genesis " ++
        "15:6; Rahab justified by works"
    , kind := .textual
    , source :=
        { primary :=
            .scripture
              [ { ref := .range ⟨.james, 2, 21, 2, 25⟩ }, { ref := .verse ⟨.genesis, 15, 6⟩ }
              , { ref := .range ⟨.genesis, 22, 9, 22, 12⟩ } ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .dikaioIsDeclarativeOutsidePaul =>
    { label := "Outside Paul, ‘justify’ (δικαιόω) declares or vindicates; it does not mean " ++
        "making righteous"
    , kind := .linguistic
    , source :=
      -- `wellSupported`, not `consensus`, as with Paul's word: the lexicon's
      -- senses are declarative, and the texts plain — wisdom is "vindicated by
      -- her deeds" (Matt 11:19, NET; the Greek is δικαιόω and ἔργα), shown to be
      -- in the right. The Latin tradition
      -- after Augustine, which reads the verb as "make righteous", denies it.
        { primary := .work bdag (.sectionRef "s.v. δικαιόω")
        , supporting :=
            [ .scripture
                [ { ref := .verse ⟨.deuteronomy, 25, 1⟩ }, { ref := .verse ⟨.matthew, 11, 19⟩ }
                , { ref := .verse ⟨.luke, 7, 35⟩ } ]
            , .work netBible (.adLoc ⟨.matthew, 11, 19⟩) ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .jamesJustifyDenotesIncrease =>
    { label := "James's ‘justified’ (δικαιόω) means the increase of the justice received"
    , kind := .linguistic
    , source :=
        { primary := .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 10")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .jamesFaithAloneIsDeadFaith =>
    { label := "The faith alone that James 2:24 denies justifies is the dead faith of 2:14–26"
    , kind := .interpretive
    , source :=
        { primary := .scripture [{ ref := .range ⟨.james, 2, 14, 2, 26⟩ }]
      -- `wellSupported`: James's own words join the two (2:17, 2:26), and Trent
      -- reads them so — faith "unless hope and charity be added thereto" is the
      -- faith of which "it is most truly said, that Faith without works is
      -- dead" (Session VI, ch. 7). No reader was found who denies it.
        , supporting :=
            [ .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 7")
            , .work mooJames (.adLoc james2_24) ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .reformedFaithIsNoDeadFaith =>
    { label := "The faith the Reformers say alone justifies is no dead faith, but works by love"
    , kind := .historical
    , source :=
      -- `consensus` as a claim about what the formula means: its framers'
      -- confession says so, "no dead faith, but worketh by love" (XI.2).
        { primary := .work westminsterConfession (.sectionRef "XI.2")
        , supporting := [.work calvinInstitutes (.sectionRef "III.xvi.1")]
        , tradition := .reformedProtestant
        , confidence := .consensus } }
  | .jamesFaithIsNotReformedFaith =>
    { label := "The faith James 2:24 denies justifies is not the faith of the Reformers' formula"
    , kind := .interpretive
    , source :=
        { primary := .work mooJames (.adLoc james2_24)
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .scriptureTeachesIncreaseOfJustification =>
    { label := "Scripture teaches an increase of justification by good works"
    , kind := .theological
    , source :=
        { primary := .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 10")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .worksCauseIncreaseOfJustification =>
    { label := "Good works are a cause of the increase of justification, not merely its fruits"
    , kind := .theological
    , source :=
        { primary := .work tannerDecrees (.sectionRef "Trent, Session VI (1547), canon 24")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .rev22_11BeJustifiedStill =>
    { label := "Revelation 22:11 says: he that is just, let him be justified still"
    , kind := .textual
    , source :=
        { primary := .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 10")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .rev22_11GreekDoRighteousness =>
    { label := "The Greek of Revelation 22:11 says: let the righteous still do righteousness"
    , kind := .textual
    , source :=
      -- `consensus`: SBLGNT prints δικαιοσύνην ποιησάτω and marks no variation
      -- there among the editions it compares, the Byzantine Majority Text
      -- included; the Catholic Church's own translation renders it "The
      -- righteous must still do right". "Be justified still" is the Vulgate's
      -- *iustificetur adhuc*, and it is also the reading of the printed Textus
      -- Receptus (Stephanus 1550, Scrivener 1894: δικαιωθήτω), which no modern
      -- critical edition follows here.
        { primary := .work sblgnt (.apparatus ⟨.revelation, 22, 11⟩)
        , supporting := [.work nabre (.sectionRef "Revelation 22:11")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .sir18_22BeJustifiedToDeath =>
    { label := "Sirach 18:22 says: be not afraid to be justified even to death"
    , kind := .textual
    , source :=
        { primary := .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 10")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .sir18_22GreekIsAVow =>
    { label := "The Greek of Sirach 18:22 is about paying a vow: do not wait until death " ++
        "to be justified"
    , kind := .textual
    , source :=
      -- The Greek, in Swete's edition: "μὴ ἐμποδισθῇς τοῦ ἀποδοῦναι εὐχὴν
      -- εὐκαίρως, καὶ μὴ μείνῃς ἕως θανάτου δικαιωθῆναι". It has the verb
      -- δικαιόω, as the Latin does: this page once said it did not, and that
      -- was wrong. What differs is the rest of the verse. The Greek is about
      -- paying a vow, and says "do not wait until death"; the Vulgate says
      -- "Non impediaris orare semper, et ne verearis usque ad mortem
      -- justificari": "pray always", and "be not afraid ... even to death".
      -- The Catholic Church's own translation renders the Greek clause "do not
      -- wait until death to fulfill them", taking "be justified" of the vow.
      -- `wellSupported`: the wording is the edition's; how δικαιωθῆναι is to
      -- be understood here is not settled by this premise.
        { primary := .work sweteSeptuagint (.adLoc ⟨.sirach, 18, 22⟩)
        , supporting := [.work nabre (.sectionRef "Sirach 18:22")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .originalTextDecides =>
    { label := "The original text, written by the inspired author, outweighs any translation: " ++
        "a reading it lacks is not his word"
    , kind := .linguistic
      -- `consensus`: both sides say it. Pius XII: the original text, "written by
      -- the inspired author himself, has more authority and greater weight than
      -- any even the very best translation" (§16). Westminster: the originals are
      -- "authentical", and "in all controversies of religion, the church is
      -- finally to appeal unto them" (I.8). What it does not say: that a
      -- translation's reading is doctrinal error. Pius XII denies that of the
      -- Vulgate (§21; see `vulgateFreeFromDoctrinalError`).
    , source :=
        { primary := .work divinoAfflanteSpiritu (.sectionRef "§16")
        , supporting := [.work westminsterConfession (.sectionRef "I.8")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .vulgateFreeFromDoctrinalError =>
    { label := "The Vulgate, as the Church understands it, is free from error in faith and " ++
        "morals: its authenticity is juridical"
    , kind := .theological
      -- `disputed`: Rome's teaching on its own Vulgate (Pius XII, §21, on Trent's
      -- Session IV), which the Reformed confessions do not hold.
    , source :=
        { primary := .work divinoAfflanteSpiritu (.sectionRef "§21")
        , supporting := [.work tannerDecrees (.sectionRef "Trent, Session IV (1546)")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .trentQuotesTheVulgateJuridically =>
    { label := "Trent quotes the Vulgate's Revelation 22:11 and Sirach 18:22 as juridically " ++
        "authentic, not as the inspired authors' words"
    , kind := .interpretive
      -- `disputed`: Pius XII's reading of Trent's decree on the Vulgate (§§20–21),
      -- applied to the two texts. Trent says "as it is written", and does not
      -- say which.
    , source :=
        { primary := .work divinoAfflanteSpiritu (.sectionRef "§§20–21")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .doctrineToBeConfirmedFromOriginals =>
    { label := "A doctrine taught from the Vulgate is to be confirmed from the original texts"
    , kind := .theological
    , source :=
        { primary := .work divinoAfflanteSpiritu (.sectionRef "§22")
        , supporting := [.work westminsterConfession (.sectionRef "I.8")]
        , tradition := .romanCatholic
        , confidence := .wellSupported } }
  | .latinTextsConfirmedFromOriginals =>
    { label := "Revelation 22:11 and Sirach 18:22 confirm the increase of justification from " ++
        "the original texts"
    , kind := .textual
    , source :=
        { primary := .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 10")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .ephesians2_10CreatedForGoodWorks =>
    { label := "Ephesians 2:10: created in Christ Jesus for good works, after 'not a result " ++
        "of works'"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.ephesians, 2, 8, 2, 10⟩ }]
        , supporting := [.work westminsterConfession (.sectionRef "XVI.2")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .james2_18ShowFaithByWorks =>
    { label := "James 2:18, 22: I will show you my faith by my works; faith completed by works"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.james, 2, 18, 2, 22⟩ }]
        , supporting := [.work westminsterConfession (.sectionRef "XVI.2")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans6_22FruitToSanctification =>
    { label := "Romans 6:22: the fruit you get leads to sanctification, and its end is " ++
        "eternal life"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.romans, 6, 22⟩ }]
        , supporting := [.work westminsterConfession (.sectionRef "XVI.2")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .luke17_10UnworthyServants =>
    { label := "Luke 17:10: having done all that was commanded, we are unworthy servants"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.luke, 17, 10⟩ }]
        , supporting := [.work westminsterConfession (.sectionRef "XVI.5")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .firstPeter2_5AcceptableThroughChrist =>
    { label := "1 Peter 2:5: spiritual sacrifices acceptable to God through Jesus Christ"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.firstPeter, 2, 5⟩ }]
        , supporting := [.work westminsterConfession (.sectionRef "XVI.6")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .justificationHasDegrees =>
    { label := "Justification has degrees: the justified are still further justified"
    , kind := .theological
      -- Waterworth, p. 37: the justified "increase in that justice which they
      -- have received through the grace of Christ, and are still further
      -- justified"; canon 24 (p. 47) condemns whoever says the justice received
      -- "is not preserved and also increased before God through good works".
    , source :=
        { primary := .work waterworthTrent (.page 37)
        , supporting := [.work waterworthTrent (.page 47)]
        , tradition := .romanCatholic
        , confidence := .wellSupported } }
  | .deut25_1JudgesAcquitOrCondemn =>
    { label := "Deuteronomy 25:1, Proverbs 17:15: judges acquit the innocent and " ++
        "condemn the guilty"
    , kind := .textual
    , source :=
        { primary := .scripture
            [ { ref := .verse ⟨.deuteronomy, 25, 1⟩ }, { ref := .verse ⟨.proverbs, 17, 15⟩ } ]
        , supporting := [.work netBible (.adLoc ⟨.deuteronomy, 25, 1⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .verdictAdmitsNoDegrees =>
    { label := "A verdict acquits or condemns, and has no degrees"
    , kind := .interpretive
      -- Buchanan, p. 251 (read on the page image): justification is "an act,
      -- too, which is completed at once, and not a work which is gradually
      -- accomplished by successive acts", "just such as is consequent on the
      -- sentence of a judge". Calvin, *Antidote*, p. 116: "I maintain that it is
      -- one, and simple, and is wholly included in the gratuitous acceptance of
      -- God." Turretin XVI.x.11 (Latin, 1847): "nec recipiat magis et minus".
    , source :=
        { primary := .work buchananJustification (.page 251)
        , supporting :=
            [ .work calvinAntidote (.page 116)
            , .work turretinInstitutes2 (.sectionRef "Topic XVI, q. 10") ]
        , tradition := .reformedProtestant
        , confidence := .wellSupported } }
  | .gen15_6AbramBelieved =>
    { label := "Genesis 15:6: Abram believed the Lord, and the Lord credited it as " ++
        "righteousness to him"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.genesis, 15, 6⟩ }]
        , supporting := [.work netBible (.adLoc ⟨.genesis, 15, 6⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .gen15_17GodAlonePasses =>
    { label := "Genesis 15:12, 17: Abram asleep; a fire pot and a torch pass between " ++
        "the pieces"
    , kind := .textual
    , source :=
        { primary := .scripture
            [ { ref := .verse ⟨.genesis, 15, 12⟩ }, { ref := .verse ⟨.genesis, 15, 17⟩ } ]
        , supporting := [.work netBible (.adLoc ⟨.genesis, 15, 17⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans4_10BeforeCircumcision =>
    { label := "Romans 4:10: righteousness was counted to Abraham before he was circumcised"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.romans, 4, 10⟩ }]
        , supporting := [.work netBible (.adLoc ⟨.romans, 4, 10⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .gen15CovenantIsGodsOathAlone =>
    { label := "The covenant of Genesis 15 binds God alone, by an oath on himself"
    , kind := .interpretive
      -- Jeremiah 34:18 shows the rite: those who broke a covenant become "like
      -- the calf that they cut in two and passed between its parts". Hebrews
      -- 6:13: "he swore by himself". Kline, Robertson and Wenham read Genesis
      -- 15 so, and Weinfeld classes the covenant with Abraham as a royal grant;
      -- none of the four has been read here, so each is cited as a whole.
    , source :=
        { primary := .scripture
            [ { ref := .verse ⟨.jeremiah, 34, 18⟩ }
            , { ref := .range ⟨.hebrews, 6, 13, 6, 18⟩ } ]
        , supporting :=
            [ .work robertsonChristOfTheCovenants .whole, .work klineKingdomPrologue .whole
            , .work wenhamGenesis1 .whole, .work weinfeldCovenantOfGrant .whole ]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .abrahamCountedRighteousWithoutWorks =>
    { label := "Abraham was counted righteous on believing, with no work as a condition"
    , kind := .theological
    , source :=
        { primary := .scripture [{ ref := .range ⟨.romans, 4, 3, 4, 5⟩ }]
        , supporting := [.work calvinInstitutes (.sectionRef "III.xi.18")]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .gen22_16BecauseYouObeyed =>
    { label := "Genesis 22:16–18, 26:5: blessed because Abraham obeyed"
    , kind := .textual
    , source :=
        { primary := .scripture
            [ { ref := .range ⟨.genesis, 22, 16, 22, 18⟩ }, { ref := .verse ⟨.genesis, 26, 5⟩ } ]
        , supporting := [.work netBible (.adLoc ⟨.genesis, 22, 16⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .abrahamFoundFaithfulWhenTested =>
    { label := "1 Maccabees 2:52, Sirach 44:20: Abraham found faithful in trial, and it " ++
        "was credited to him as righteousness"
    , kind := .textual
      -- NABRE 1 Macc 2:52: "Was not Abraham found faithful in trial, and it was
      -- credited to him as righteousness?", cross-referenced to "Gn 15:6;
      -- 22:1–18". Its note on Sirach 44:20, "when tested…loyal", reads it as
      -- "Abraham's willingness to sacrifice his son Isaac".
    , source :=
        { primary := .work nabre (.adLoc ⟨.firstMaccabees, 2, 52⟩)
        , supporting := [.work nabre (.adLoc ⟨.sirach, 44, 20⟩)]
        , tradition := .secondTempleJewish
        , confidence := .consensus } }
  | .grantRewardsPastLoyalty =>
    { label := "A royal grant rewarded loyalty already shown"
    , kind := .historical
      -- Weinfeld, p. 185: "while the grant is a reward for loyalty and good
      -- deeds already performed, the treaty is an inducement for future
      -- loyalty". Quoted as Knoppers (JAOS 116, 1996) quotes it; Weinfeld's
      -- own pages were not read. Knoppers argues that the dichotomy is
      -- overdrawn, so the claim is `disputed`.
    , source :=
        { primary := .work weinfeldCovenantOfGrant (.page 185)
        , supporting := [.work knoppersRoyalGrants (.page 672)]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | .abrahamsGrantRewardsHisObedience =>
    { label := "The grant to Abraham rewarded his obedience (Genesis 22:18; 26:5)"
    , kind := .interpretive
    , source :=
        { primary := .work weinfeldCovenantOfGrant .whole
        , supporting :=
            [ .scripture
                [{ ref := .verse ⟨.genesis, 22, 18⟩ }, { ref := .verse ⟨.genesis, 26, 5⟩ }] ]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | .aqedahBlessingAugmentedForObedience =>
    { label := "The blessing of Genesis 22:16–18 was augmented because of Abraham's obedience"
    , kind := .interpretive
      -- Kuruvilla, p. 507: "Contingent upon his obedience, every aspect of the
      -- earlier promises to Abraham is now 'augmented and guaranteed by the LORD
      -- unreservedly'"; p. 506 n. 58: "more like an unexpected bonus, which, of
      -- course, is what grace is all about". Calvin on 22:15 denies it: the
      -- promise "receives nothing more than confirmation".
    , source :=
        { primary := .work kuruvillaAqedah (.page 507)
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .titus3_7UsesDikaioAsPaul =>
    { label := "Titus 3:5–7 uses ‘justified’ (δικαιόω) in the sense of Paul's letters"
    , kind := .linguistic
      -- `plausible`: Ziesler, p. 162, over every use of the verb outside Romans
      -- and Galatians: "in each case the use is forensic", and Titus 3:7 and
      -- 1 Corinthians 6:11, "while forensic, also hint at moral renewal in the
      -- background". It does not need Paul to have written Titus
      -- (`titusIsPauline`, `disputed`): only that the verb keeps his sense.
    , source :=
        { primary := .work zieslerRighteousnessInPaul (.page 162)
        , supporting := [.scripture [{ ref := .range ⟨.titus, 3, 5, 3, 7⟩ }]]
        , tradition := .christianHistoricalGrammatical
        , confidence := .plausible } }
  | .romans4CountKeepsItsSense =>
    { label := "‘Count’ (λογίζομαι) keeps its sense from Romans 4:4–5 to 4:6–8"
    , kind := .linguistic
      -- `wellSupported`, on the evidence `logizomaiIsReckoning` cites: the
      -- lexicon and Moo read the verb through Romans 4:3–11 as crediting to an
      -- account, one sense across the passage, which is this claim.
    , source :=
        { primary := .work bdag (.sectionRef "s.v. λογίζομαι")
        , supporting := [.work mooRomans (.adLoc ⟨.romans, 4, 3⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .paulsWordsKeepTheirSense =>
    { label := "Paul’s ‘justify’ and ‘works of the law’ keep one sense in Romans 3:28, " ++
        "Galatians 2:16 and his usage"
    , kind := .linguistic
      -- Proposed: every reading of the two verses found takes the phrase one way
      -- in both, Dunn's and the Reformed alike, but no page stating it has been
      -- read. `disputed`: Barclay grants the verses and denies that "works"
      -- reaches as far in Galatians as in Romans, where it is "as if by some
      -- general theological principle (4:1–4)" (p. 11).
    , source :=
        { primary := .proposal ("the Pauline strand joins Romans 3:28 and Galatians 2:16 and " ++
            "reads 'works of the law' as Paul's usage, so it needs the words to keep one sense")
        , supporting := [.work barclayPaulAndTheLaw (.page 11)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .latinWordBearsPaulsSense =>
    { label := ("The Latin ‘iustificare’, read as ‘made just’, bears the sense of Paul’s \
        δικαιόω (“justify”)")
    , kind := .linguistic
      -- Trent reads Paul's word through the Latin (ch. 7–8), with Augustine's
      -- gloss. `disputed`: the Reformers read the same verses and deny that the
      -- Greek means "made just". Melanchthon: "to justify signifies, according
      -- to forensic usage, to acquit a guilty one and declare him righteous"
      -- (Apology IV, on Romans 5:1); Calvin: "To justify, therefore, is nothing
      -- else than to acquit from the charge of guilt" (Institutes III.xi.3).
    , source :=
        { primary := .work tannerDecrees
            (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 7–8")
        , supporting :=
            [ .work npnfAugustineAntiPelagian
                (.sectionRef "On the Spirit and the Letter, ch. 45 (26.45)") ]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .romans4WorksKeepsItsSense =>
    { label := "‘Works’ keeps its sense from Romans 4:4–5 to 4:6–8"
    , kind := .linguistic
      -- `plausible`: Moo reads the passage so, and no reader has been found who
      -- grants the verses and gives "works" two senses across them. The New
      -- Perspective commentaries (Dunn, WBC; Wright, NIB) are the likeliest to
      -- and have not been read, so it is not rated higher.
    , source :=
        { primary := .work mooRomans (.adLoc ⟨.romans, 4, 4⟩)
        , tradition := .christianHistoricalGrammatical
        , confidence := .plausible } }
  | .johnBelievingKeepsItsSense =>
    { label := "‘Believe’ keeps its sense between John 6:29 and ‘whoever believes in him’ in " ++
        "John 3:16 and 3:18"
    , kind := .linguistic
      -- The ground is in the Greek: both passages have πιστεύειν εἰς, "believe
      -- into" (`john_believing_into_in_both_passages`), and no edition in the
      -- SBLGNT's apparatus (WH, Tregelles, NA28, Robinson–Pierpont) varies the
      -- εἰς at 3:16, 3:18 or 6:29. Thayer lists all three under one sense
      -- (1.b.γ, p. 511); Moulton (pp. 67–68) gives the construction one
      -- meaning, "believe in", against the bare dative. Calvin on 6:29: "What is
      -- the import of the word believe, we have explained under the Third
      -- Chapter." Aquinas reads both as faith that tends toward him through
      -- charity (c. 3, lect. 3, n. 486; c. 6, n. 901); his dissent is over what
      -- the sense is (`johannineBelievingIsTrust`), not whether it is kept.
      -- `wellSupported`: no reader found grants the construction and gives 6:29
      -- another sense than 3:16 and 3:18a. Origen does split 3:18b, "in the
      -- name", from "in him" (Commentary on John X.28), which is why the claim
      -- is stated of "believes in him" only. Abbott allows "different shades of
      -- meaning" in different contexts (§1517), of 6:35 and 6:40, not of 6:29.
      -- Not `consensus`: BDAG, Bultmann, Schnackenburg and Brown are unread.
    , source :=
        { primary := .work thayerLexicon (.page 511)
        , supporting :=
            [ .work sblgnt (.sectionRef "John 3:16, 18; 6:29, with apparatus")
            , .work maculaGreek (.sectionRef "John 3:16–18; 6:29, lemmas")
            , .work moultonProlegomena (.pages 67 68)
            , .work calvinJohn (.adLoc ⟨.john, 6, 29⟩)
            , .work aquinasJohn (.sectionRef "c. 3, lect. 3, nn. 485–486; c. 6, n. 901") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .jamesUsesDikaioAsOutsidePaul =>
    { label := "James uses ‘justify’ in 2:21–25 as it is used outside Paul: to declare or " ++
        "vindicate"
    , kind := .linguistic
      -- Calvin gives "the two fold meaning, of the word justified. Paul means by
      -- it the gratuitous imputation of righteousness before the tribunal of
      -- God; and James, the manifestation of righteousness by the conduct". He
      -- does not cite Matthew 11:19 or Deuteronomy 25:1. `disputed`: Trent reads
      -- James 2:24 of the increase of justice received (ch. 10), the renewal
      -- reading (`jamesUsesDikaioAsPaul`).
    , source :=
        { primary := .work calvinCatholicEpistles (.adLoc ⟨.james, 2, 21⟩)
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .jamesKeepsHisWordsThroughTheParagraph =>
    { label := "‘Justify’ and ‘works’ keep one sense through James 2:21–25"
    , kind := .linguistic
      -- `wellSupported`: the rival readers agree. Calvin reads 2:21 of "the
      -- proof he gave of his justification" and 2:24 as "his righteousness is
      -- known and proved by its fruits"; Trent reads 2:24 as the increase of
      -- the justice of 2:21's Abraham (ch. 10). No reader found splits 2:24 from
      -- 2:21. Not `consensus` on two readers.
    , source :=
        { primary := .work calvinCatholicEpistles (.adLoc ⟨.james, 2, 24⟩)
        , supporting :=
            [.work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 10")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .fruitTextsShareFaithAndWorks =>
    { label := "The faith and works of James 2:18b are those of Ephesians 2:8–10"
    , kind := .linguistic
      -- Westminster sets the texts side by side as proofs (XVI.2), so it reads
      -- them alike. Calvin says the same of 2:18b's "my faith": "fruit ever
      -- comes from the living root of a good tree", though the faith James's
      -- opponent boasts of (2:14, 19) is "the empty name of faith". `plausible`:
      -- no reader has been read who denies it of 2:18b, but the harmonisers who
      -- set Paul's excluded works apart from James's (Moo, on 2:14–26) have not
      -- been read.
    , source :=
        { primary := .work westminsterConfession (.sectionRef "XVI.2")
        , supporting := [.work calvinCatholicEpistles (.adLoc ⟨.james, 2, 18⟩)]
        , tradition := .reformedProtestant
        , confidence := .plausible } }
  | .augustineGivesBothSenses =>
    { label := "Augustine gives both senses of ‘being justified’: made righteous, and deemed just"
    , kind := .historical
      -- `consensus`: what Augustine wrote, in the chapter Trent's line cites.
    , source :=
        { primary := .work npnfAugustineAntiPelagian
            (.sectionRef "On the Spirit and the Letter, ch. 45 (26.45)")
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans5_19ManyMadeRighteous =>
    { label := "Romans 5:19: through the obedience of the one the many will be made righteous"
    , kind := .textual
      -- `consensus`: the text. What "made righteous" means there is its own
      -- claim, `romans5_19MadeInwardlyRighteous`.
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.romans, 5, 19⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans5_19MadeInwardlyRighteous =>
    { label := "In Romans 5:19, ‘made righteous’ means made righteous within"
    , kind := .interpretive
      -- `disputed`. Ziesler, p. 199: "certainly something more than forensic",
      -- the many "will really be righteous"; Fitzmyer, pp. 118–19, the
      -- "effective sense". Hodge grants the verse and denies it: καθίστημι
      -- "never, in the New Testament, means to make, in the sense of effecting"
      -- (Romans, 1864, p. 271), so the many are "constituted legally righteous"
      -- (p. 272). So does Calvin: we are "made righteous 'by the obedience' of
      -- Christ" only because "we are deemed righteous in the sight of God in
      -- him" (Institutes III.xi.4, Beveridge).
    , source :=
        { primary := .work zieslerRighteousnessInPaul (.page 199)
        , supporting := [.work fitzmyerRomans (.pages 118 119)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .romans5_19BearsOnTheVerb =>
    { label := "Romans 5:19's ‘righteous’ (δίκαιος) bears on what Paul's verb ‘justify’ means"
    , kind := .linguistic
      -- `disputed`. Fitzmyer, pp. 118–19: "the effective sense seems to be
      -- supported by 5:19". Ziesler, p. 199, grants the verse and that the many
      -- "will really be righteous", and denies the bridge: the word there is the
      -- adjective, not the verb.
    , source :=
        { primary := .work fitzmyerRomans (.pages 118 119)
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .godsVerdictIsEffective =>
    { label := "God's verdict is effective: declaring the sinner righteous, it makes him righteous"
    , kind := .theological
      -- `disputed`. Fitzmyer, pp. 118–19, quoting Kertelge: declaring upright has
      -- "not only a forensic effect, but as forensic also an 'effective'
      -- meaning". Ziesler, p. 212, grants that the justified are also "made a new
      -- creature", the two moments "interdependent and inseparable", and holds
      -- that the renewal is not what the verb says (pp. 162–63).
    , source :=
        { primary := .work fitzmyerRomans (.pages 118 119)
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .romans1_16_17 =>
    { label := "Romans 1:16–17: the gospel is God's power for salvation to everyone who believes"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.romans, 1, 16, 1, 17⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .acts13_39 =>
    { label := "Acts 13:39: everyone who believes is justified by Jesus"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.acts, 13, 39⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .firstCorinthians13_2 =>
    { label := "1 Corinthians 13:2: all faith without love is nothing"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.firstCorinthians, 13, 2⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .galatians2_4_5 =>
    { label := "Galatians 2:4–5: Paul did not yield, so that the truth of the gospel would remain"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.galatians, 2, 4, 2, 5⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .galatians5_6 =>
    { label := "Galatians 5:6: what counts in Christ is faith working through love"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.galatians, 5, 6⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .justifyingFaithIsFormedByCharity =>
    { label := "The faith that justifies is faith formed by love"
    , kind := .theological
      -- The Confutation of 1530, to Article V: "not faith alone ... but faith
      -- which worketh by love" (Jacobs, p. 212).
    , source :=
        { primary := .work romanConfutation (.page 212)
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .titus2_14 =>
    { label := "Titus 2:14: Christ purifies a people zealous for good works"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.titus, 2, 14⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .philippians3_8_9 =>
    { label := "Philippians 3:8–9: not a righteousness of my own, but the righteousness from God"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.philippians, 3, 8, 3, 9⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .restsOnChristsImputedRighteousness =>
    { label := "Before God the believer rests on Christ's righteousness given, not on his own"
    , kind := .theological
      -- `disputed`: Trent grants the texts and anathematises justification "by
      -- the sole imputation of the justice of Christ" (Session VI, canon 11).
    , source :=
        { primary := .work contariniOnJustification (.page 592)
        , supporting := [.work regensburgArticleFive (.sectionRef "col. 200")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .faithKeepsItsSenseInRomansAndEphesians =>
    { label := "‘Faith’ keeps one sense in Romans 3:28 and Ephesians 2:8–9"
    , kind := .linguistic
      -- The Apology joins the two verses in one argument (IV.73, Triglot
      -- pp. 140–141), and so reads the word one way in both. No reader found
      -- grants both verses and denies that the word keeps its sense.
    , source :=
        { primary := .work melanchthonApology (.pages 140 141)
        , tradition := .reformedProtestant
        , confidence := .wellSupported } }
  | .worksKeepsItsSenseInRomans4And11 =>
    { label := "‘Works’ keeps one sense in Romans 4:4–5 and Romans 11:6"
    , kind := .linguistic
      -- Zwingli joins the two verses in one sentence (Heller, p. 137), and so
      -- reads the word one way in both. No reader found grants both verses and
      -- denies that the word keeps its sense.
    , source :=
        { primary := .work zwingliTrueAndFalseReligion (.page 137)
        , tradition := .reformedProtestant
        , confidence := .wellSupported } }
  | .faithEfficaciousThroughLove =>
    { label := "The Regensburg article: the justifying faith is efficacious through love"
    , kind := .theological
      -- The article's own words, which both sides' speakers accepted in May 1541.
      -- `disputed`: the Protestant estates asked in July that "efficacious" be
      -- explained or struck out, because some read it as faith with works (CR 4,
      -- col. 485).
    , source :=
        { primary := .work regensburgArticleFive (.sectionRef "col. 200")
        , supporting := [.work protestantsOnTheRegensburgBook (.sectionRef "col. 485")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .justifiedHaveAnInherentRighteousness =>
    { label := "The justified have a righteousness of their own, inherent in them"
    , kind := .theological
      -- Contarini, p. 591: "a double righteousness, one inherent in us, by which
      -- we begin to be righteous". The article says the justified "are called
      -- righteous on account of inherent righteousness, because we do what is
      -- righteous" (col. 200). `disputed`: see `noneRighteousLine`.
    , source :=
        { primary := .work contariniOnJustification (.page 591)
        , supporting := [.work regensburgArticleFive (.sectionRef "col. 200")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .romans5_5 =>
    { label := "Romans 5:5: God's love has been poured into our hearts through the Holy Spirit"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.romans, 5, 5⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .secondPeter1_4 =>
    { label := "2 Peter 1:4: participants of the divine nature"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.secondPeter, 1, 4⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans6_17_18 =>
    { label := "Romans 6:17–18: obedient from the heart, enslaved to righteousness"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.romans, 6, 17, 6, 18⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .firstCorinthians7_22 =>
    { label := "1 Corinthians 7:22: whoever was free when called is a slave belonging to Christ"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.firstCorinthians, 7, 22⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .firstTimothy1_5 =>
    { label := "1 Timothy 1:5: love that comes from sincere faith"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.firstTimothy, 1, 5⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .galatians5_22 =>
    { label := "Galatians 5:22: the fruit of the Spirit is love"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.galatians, 5, 22⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans3_10 =>
    { label := "Romans 3:10: there is no one who is righteous, not even one"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.romans, 3, 10⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .psalm143_2 =>
    { label := "Psalm 143:2: no one living is righteous before you"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.psalms, 143, 2⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .fathersWroteFaithAlone =>
    { label := "Before Trent, readers of Paul East and West wrote that the ungodly are " ++
        "justified by faith alone"
    , kind := .historical
      -- `consensus`: that they wrote it is read in their own Latin and Greek.
      -- What they meant by it is weighed with Trent's definition.
    , source := fathersOnFaithAlone }
  | .justifiedByFaithWithoutPriorWorks =>
    { label := "God justifies the ungodly by faith alone, as a gift, and no prior work earns it"
    , kind := .theological
    , source := { fathersOnFaithAlone with confidence := .wellSupported } }
  | .galatians5_6FaithWorkingThroughLove =>
    { label := "Galatians 5:6: in Christ only faith working through love counts for anything"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.galatians, 5, 6⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans11_6NoLongerOfWorks =>
    { label := "Romans 11:6: if by grace, it is no longer on the basis of works"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.romans, 11, 6⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .james2_17FaithWithoutWorksIsDead =>
    { label := "James 2:17, 26: faith without works is dead"
    , kind := .textual
    , source :=
        { primary := .scripture
            [{ ref := .verse ⟨.james, 2, 17⟩ }, { ref := .verse ⟨.james, 2, 26⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .faithFormedByCharityJustifies =>
    { label := "The faith that justifies is faith formed by charity (Galatians 5:6)"
    , kind := .interpretive
      -- Aquinas on 5:6: "faith, not unformed, but the kind that worketh by
      -- charity"; Bellarmine, II.4, p. 218: faith "formed, and as it were given
      -- life, by love". `disputed`: Calvin grants the verse and reads the love as
      -- faith's fruit (*Antidote*, p. 119).
    , source :=
        { primary := .work aquinasGalatians (.sectionRef "c. 5, lect. 2")
        , supporting := [.work bellarmineOpera6 (.pages 217 218)]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .loveIsTheFruitOfFaith =>
    { label := "The love of Galatians 5:6 is the fruit of faith"
    , kind := .interpretive
      -- Calvin, *Antidote*, p. 119: "if love is the fruit and effect of faith, who
      -- sees not that the informal faith which they have fabricated is a vain
      -- figment?" `disputed`: Aquinas and Bellarmine grant the verse and read the
      -- faith as formed by the love.
    , source :=
        { primary := .work calvinAntidote (.page 119)
        , supporting := [.work calvinGalatians (.adLoc ⟨.galatians, 5, 6⟩)]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .abrahamOfRomans4WasABeliever =>
    { label := "The Abraham of Romans 4:1–5 was already a believer doing good works"
    , kind := .interpretive
      -- Calvin, *Antidote*, p. 123: "Let us observe that he is speaking of the holy
      -- Patriarch." Bellarmine grants it, answering Chemnitz: "Abraham at the time
      -- of which the Apostle speaks was indeed reborn, and did many good works
      -- from faith" (I.19, p. 194). No cited reader denies it.
    , source :=
        { primary := .work calvinAntidote (.page 123)
        , supporting := [.work bellarmineOpera6 (.page 194)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .paulExcludesOnlyWorksWithoutGrace =>
    { label := "The works Paul excludes are works done without grace, before faith"
    , kind := .interpretive
      -- Bellarmine, I.19, p. 193: the works opposed to faith are "the works which
      -- precede faith, and are done by the strength of free will alone".
      -- `disputed`: Calvin grants Romans 4:4–5 and that it is said of Abraham, a
      -- believer, and denies it (*Antidote*, p. 123).
    , source :=
        { primary := .work bellarmineOpera6 (.pages 192 194)
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .romans4_4ExplainsPaulsWorks =>
    { label := "Romans 4:4–5 explains what Paul means by the works he excludes"
    , kind := .linguistic
      -- Bellarmine, I.19, p. 193: "in this place the Apostle himself explains what
      -- ought to be understood by the works which are opposed to faith". Calvin
      -- reads Paul's works from the same verses (*Antidote*, p. 123), so both sides
      -- grant it.
    , source :=
        { primary := .work bellarmineOpera6 (.page 193)
        , supporting := [.work calvinAntidote (.page 123)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .john6_29WorkIsPaulsWorks =>
    { label := "The \"work\" of John 6:29 is a work in the sense of Paul's excluded works"
    , kind := .linguistic
      -- Bellarmine, I.16: believing is a work, "and is called by this name in the
      -- Gospel", with Augustine, *On the Predestination of the Saints* 7, that faith
      -- is not set apart from works as though it were not a work. `disputed`:
      -- Calvin grants that John 6:29 calls believing a work and denies it is one
      -- in that sense, for faith is "a passive work, to which no reward can be
      -- paid" (on John 6:29).
    , source :=
        { primary := .work bellarmineOpera6 (.sectionRef "De justificatione I.16")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .energoumeneIsPassive =>
    { label := ("Galatians 5:6: ἐνεργουμένη (“working” or “made operative”) is passive, faith \
        moved by love")
    , kind := .linguistic
      -- Bellarmine, II.4, p. 219: "Ubi illud (operatur) passive accipiendum est,
      -- non active. Est enim in Graeco ἐνεργουμένη, id est mota atque acta".
      -- Robinson, p. 246: "'faith is made operative through love'". `disputed`:
      -- the present middle and passive are spelled alike, so the letters settle
      -- nothing, and Lightfoot (pp. 204–205) and Burton (p. 281) read the middle.
    , source :=
        { primary := .work bellarmineOpera6 (.page 219)
        , supporting := [.work robinsonEphesians (.pages 245 246)]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .energoumeneIsMiddle =>
    { label := ("Galatians 5:6: ἐνεργουμένη (“working” or “made operative”) is middle, faith \
        the one at work")
    , kind := .linguistic
      -- Lightfoot, pp. 204–205: "the middle voice according to the general usage
      -- of St Paul … ἐνεργεῖσθαι is never passive in St Paul". Burton, p. 281:
      -- "middle, not passive". MACULA tags it V-PMP-NSF, present middle.
      -- `disputed`: Robinson, answering Lightfoot by name, reads it passive
      -- (pp. 245–246), and the present middle and passive are spelled alike.
    , source :=
        { primary := .work lightfootGalatians (.pages 204 205)
        , supporting :=
            [ .work burtonGalatians (.page 281)
            , .work maculaGreek (.sectionRef "Galatians 5:6, word 15") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .loveMovesFaith =>
    { label := "In Galatians 5:6 love moves faith, as the soul moves the body"
    , kind := .interpretive
      -- Bellarmine, II.4, p. 218: "fides, quae agitur, ac movetur … per
      -- dilectionem"; the Rheims New Testament (1582), on 5:6: "not as by an
      -- instrument, but as the body worketh by the soul". `refuted`, computed from
      -- Paul's own letters: it makes love the one at work in ἐνεργουμένη, and
      -- wherever Paul's spelling makes ἐνεργέω active the one at work is God,
      -- the Spirit, the evil spirit or believers, never love
      -- (`Testimony.Corpus.Greek.energeo_in_paul`); `#check_readers` holds the
      -- citation to that.
    , source :=
        { primary := .work bellarmineOpera6 (.page 218)
        , supporting := [.work rheimsNewTestament (.adLoc ⟨.galatians, 5, 6⟩)]
        , tradition := .romanCatholic
        , confidence := .refuted } }
  | .faithWorksThroughLove =>
    { label := "In Galatians 5:6 faith works through love as its means"
    , kind := .interpretive
      -- Burton, p. 281: διά "denotes not antecedent cause but mediate agency",
      -- made certain "not on grammatical grounds". `disputed`: the Rheims note
      -- grants that faith is what works and denies that charity is its
      -- instrument.
    , source :=
        { primary := .work burtonGalatians (.page 281)
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .aqedahOathMeritedByObedience =>
    { label := "The oath of Genesis 22:16–18 was merited by the binding of Isaac"
    , kind := .interpretive
      -- Hahn, p. 93: "the binding of Isaac ... merits from God a covenant oath to
      -- bless the ἔθνη through Abraham's 'seed'"; p. 94: the blessings "are
      -- raised to the level of legally binding covenant stipulations ratified by
      -- solemn oath". Calvin on 22:15 reads the oath as confirmation only.
    , source :=
        { primary := .work hahnCovenantOathAqedah (.page 93)
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .countingWasForTheTesting =>
    { label := "The righteousness counted at Genesis 15:6 was credited for Abraham's " ++
        "faithfulness when tested"
    , kind := .interpretive
      -- 1 Maccabees 2:52 (NABRE): "Was not Abraham found faithful in trial, and
      -- it was credited to him as righteousness?", cross-referenced to Genesis
      -- 15:6 and 22:1–18.
    , source :=
        { primary := .work nabre (.adLoc ⟨.firstMaccabees, 2, 52⟩)
        , tradition := .secondTempleJewish
        , confidence := .disputed } }
  | .rewardRenderedToMerits =>
    { label := "The reward God renders to the works of the justified is rendered to them " ++
        "as merits"
    , kind := .theological
      -- Trent states it in its own voice: eternal life is "a reward ... to be
      -- faithfully rendered to their good works and merits", and "we must
      -- believe" that the justified "have truly merited eternal life" (ch.
      -- 16); canon 32 anathematises its denial. The reward texts Trent quotes
      -- say "reward", not "merit". Dulles, defending Trent's teaching, grants
      -- that "the fact that a reward is promised does not make it merited",
      -- and grounds merit instead in what "justification makes us capable
      -- of". Aquinas argues it from the texts: eternal life is an inheritance
      -- due by adoption (Rom 8:17), and works done in grace merit it, the
      -- Spirit's water "a fountain of water springing up into life
      -- everlasting" (John 4:14; I-II q.114 a.3; `aquinasMeritLine`).
      -- `disputed`: Westminster holds the reward to be of
      -- grace, given to works accepted in Christ (XVI.5, XVI.6). In the Joint
      -- Declaration, Catholics say that by "meritorious" they mean that "a
      -- reward in heaven is promised to these works" (§38).
    , source :=
        { primary := .work tannerDecrees
            (.sectionRef "Trent, Session VI (1547), ch. 16; canon 32")
        , supporting := [.work dullesTwoLanguages .whole]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .jamesUsesDikaioAsPaul =>
    { label := "James's ‘justify’ (δικαιόω) has the sense Paul's has: the justification of " ++
        "Romans and Galatians"
    , kind := .linguistic
      -- Trent reads it so: chapter 10 quotes James 2:24 for the increase of
      -- "that justice received through the grace of Christ", the justice of
      -- chapter 7, which it reads from Paul. No exegete's statement of the
      -- claim has been verified, so it rests here on Trent's word alone.
      -- `disputed`: the lexical case reads James's use as the declarative
      -- sense the word has outside Paul (`dikaioIsDeclarativeOutsidePaul`).
    , source :=
        { primary := .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 10")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .rewardTextsPromiseReward =>
    { label := "1 Cor 15:58; Heb 6:10; 10:35; 2 Tim 4:8: God rewards the labor of believers"
    , kind := .textual
      -- That God rewards it is common ground: Trent quotes these texts for it
      -- (ch. 16), and Westminster grants that God is "pleased to accept and
      -- reward" the good works of believers (XVI.6). What the reward makes of
      -- the works is the dispute, and it is a step, not this premise.
    , source :=
        { primary :=
            .scripture
              [ { ref := .verse ⟨.firstCorinthians, 15, 58⟩ }, { ref := .verse ⟨.hebrews, 6, 10⟩ }
              , { ref := .verse ⟨.hebrews, 10, 35⟩ }, { ref := .verse ⟨.secondTimothy, 4, 8⟩ } ]
        , supporting :=
            [ .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 16")
            , .work westminsterConfession (.sectionRef "XVI.6") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .inheritanceBySonship =>
    { label := "Rom 8:17; Gal 4:7; Titus 3:7: the justified are heirs, as children, of " ++
        "eternal life"
    , kind := .textual
      -- Common ground: Aquinas grants that the inheritance "is due by right of
      -- adoption", citing Romans 8:17 (I-II q.114 a.3), and Trent's ch. 7 says
      -- the justified become "an heir according to hope of life everlasting",
      -- the words of Titus 3:7. Calvin argues from it that the reward is of
      -- grace. What the inheritance makes of the works is the dispute.
    , source :=
        { primary :=
            .scripture
              [ { ref := .verse ⟨.romans, 8, 17⟩ }, { ref := .verse ⟨.galatians, 4, 7⟩ }
              , { ref := .verse ⟨.titus, 3, 7⟩ } ]
        , supporting :=
            [ .work tannerDecrees (.sectionRef "Trent, Session VI (1547), ch. 7")
            , .work aquinasSumma (.sectionRef "I-II q.114 a.3") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .colossians3_24InheritanceTheReward =>
    { label := "Colossians 3:24: the inheritance is received from the Lord as the reward"
    , kind := .textual
      -- NET: "you will receive your inheritance from the Lord as the reward". The
      -- Greek is "the reward of the inheritance" (τὴν ἀνταπόδοσιν τῆς
      -- κληρονομίας). Both sides read the inheritance as the reward; Calvin takes
      -- it that "the very thing that is bestowed in reward of works is freely
      -- given to us by God, for inheritance comes from adoption".
    , source :=
        { primary := .scripture [ { ref := .verse ⟨.colossians, 3, 24⟩ } ]
        , supporting := [.work calvinPhilippians (.adLoc ⟨.colossians, 3, 24⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .paulsInheritanceVersesNameNoWorks =>
    { label := "In Paul's eighteen verses on inheritance, ‘works’ is never named, and " ++
        "‘law’ only against the promise"
    , kind := .linguistic
      -- Computed from the SBL Greek text (`paul_inheritance_usage`): Paul uses
      -- κληρονομία ("inheritance"), κληρονόμος ("heir"), κληρονομέω ("inherit")
      -- and συγκληρονόμος twenty-one times, in eighteen verses. ἔργον ("work")
      -- stands in none of them. νόμος ("law") stands in three, Romans 4:13, 4:14
      -- and Galatians 3:18, and ἐπαγγελία ("promise") in each of those three.
      -- `consensus`: it is a count of the text, not a reading of it.
    , source :=
        { primary := .work maculaGreek (.sectionRef "Paul's letters, κληρονομ- words")
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .john4_14FountainToEternalLife =>
    { label := "John 4:14: the water Christ gives becomes a fountain springing up to " ++
        "eternal life"
    , kind := .textual
      -- Trent quotes it for merit (Session VI, ch. 16), and Aquinas for the worth
      -- of a work done in grace (I-II q.114 a.3). The words are common ground;
      -- what they make of works is the dispute.
    , source :=
        { primary := .scripture [ { ref := .verse ⟨.john, 4, 14⟩ } ]
        , supporting := [.work aquinasSumma (.sectionRef "I-II q.114 a.3")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans6_23GiftIsEternalLife =>
    { label := "Romans 6:23: the payoff of sin is death, but the gift of God is eternal life"
    , kind := .textual
      -- NET. The Greek sets the two words against each other with δέ ("but"):
      -- τὰ ὀψώνια τῆς ἁμαρτίας θάνατος, τὸ δὲ χάρισμα τοῦ θεοῦ ζωὴ αἰώνιος. The
      -- Vulgate keeps the contrast: *stipendia ... peccati mors, gratia autem
      -- Dei vita aeterna*. Aquinas and Calvin both quote the verse.
    , source :=
        { primary := .scripture [ { ref := .verse ⟨.romans, 6, 23⟩ } ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .giftOfLifeIsAlsoAPayoff =>
    { label := "The gift of eternal life in Romans 6:23 is also a payoff for work, merited " ++
        "condignly"
    , kind := .interpretive
      -- Aquinas. A reward "means something given anyone in return for work or
      -- toil, as a price for it" (I-II q.114 a.1); a work done in grace "is
      -- meritorious of life everlasting condignly" (a.3). Against a.3 he sets
      -- the gloss on Romans 6:23, "He might have truly said: 'The wages of
      -- justice, life everlasting'; but He preferred to say 'The grace of God,
      -- life everlasting'", and answers that the verse is "to be understood of
      -- the first cause of our reaching everlasting life, viz. God's mercy. But
      -- our merit is a subsequent cause" (ad 2). So the life the verse calls a
      -- gift is, on his reading, also paid for the work. `refuted`, computed
      -- from the Greek: the verse sets the gift (χάρισμα) against the payoff
      -- (ὀψώνιον) with δέ ("but"), and a reading that makes the one also the
      -- other reads it as what Paul sets it against
      -- (`Testimony.Corpus.Greek.payoffAgainstGift`); `#check_readers` holds the
      -- citation to that.
    , source :=
        { primary := .work aquinasSumma (.sectionRef "I-II q.114 a.3, ad 2")
        , supporting := [.work aquinasSumma (.sectionRef "I-II q.114 a.1")]
        , tradition := .romanCatholic
        , confidence := .refuted } }
  | .giftOfLifeIsNoPayoff =>
    { label := "The gift of eternal life in Romans 6:23 is not a payoff"
    , kind := .interpretive
      -- Calvin, Institutes III.xiv.21, on Romans 6:23: "Why, as he contrasts
      -- life with death, does he not also contrast righteousness with sin? ...
      -- the Apostle employed the comparison to express the fact, that death is
      -- due to the deserts of men, but that life was treasured up solely in the
      -- mercy of God." The verse's own words set the gift against the payoff
      -- with δέ ("but"), and the Vulgate's *gratia autem* keeps it.
      -- `wellSupported`: the one cited reader who denies it, Aquinas, does so by
      -- reading the gift as also a payoff, which the verse's Greek refutes
      -- (`giftOfLifeIsAlsoAPayoff`), and his dissent is computed in
      -- `aquinasOnTheGiftAssessment`.
    , source :=
        { primary := .work calvinInstitutes (.sectionRef "III.xiv.21")
        , supporting := [.scripture [ { ref := .verse ⟨.romans, 6, 23⟩ } ]]
        , tradition := .reformedProtestant
        , confidence := .wellSupported } }
  | .james2_24NotByFaithAlone =>
    { label := "James 2:24 says a person is justified by works and not by faith alone"
    , kind := .textual
      -- What the verse says is common ground: Moo, who reads it with Paul,
      -- and Johnson, who reads it otherwise, quote the same words.
    , source :=
        { primary := .scripture [{ ref := .verse james2_24 }]
        , supporting :=
            [ .work mooJames (.adLoc james2_24), .work johnsonJames (.adLoc james2_24) ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .scriptureSelfConsistent =>
    { label := "Scripture does not contradict itself"
    , kind := .theological
      -- 2 Peter 3:15–16 counts Paul's letters among "the other Scriptures",
      -- one apostolic writer reading another as consistent with scripture.
    , source :=
        { calvinHolds "I.vii" with
          supporting :=
            [ .scripture [{ ref := .range ⟨.secondPeter, 3, 15, 3, 16⟩ }]
            , .work schreinerPeterJude (.adLoc ⟨.secondPeter, 3, 16⟩) ] } }
  | .justificationByFaithAlone =>
    { label := "Justification is by faith alone"
    , kind := .theological
      -- Mannermaa's Luther affirms this too, while denying that justification
      -- is forensic only; see `justificationIsForensicOnly` and `finnishCite`.
      -- Nor is it a Reformation coinage: Clement of Rome, "not by works ... but
      -- by that faith" (1 Clement 32.4); Hilary, "faith alone justifies" (on
      -- Matthew 9); Basil, "justified by faith in Christ alone" (Homily 20).
    , source :=
        { calvinHolds "III.xi.1" with
          supporting :=
            [ .work schreinerFaithAlone .whole
            , .work mannermaaChristPresentInFaith .whole
            , .work anf1 (.sectionRef "1 Clement 32.4")
            , .work hilaryOnMatthew (.sectionRef "8.6")
            , .work basilAsceticalWorks (.sectionRef "Homily 20, Of Humility") ] } }
  | .faithIsSufficient =>
    { label := "Faith is sufficient: whoever believes is saved"
    , kind := .theological
      -- Trent denies it: faith is the beginning of justification, not the
      -- whole of it (Session VI, ch. 8, canon 9).
    , source :=
        { primary :=
            .scripture [{ ref := .verse luke7_50 }, { ref := .range ⟨.acts, 15, 9, 15, 11⟩ }]
        , supporting := [.work schreinerFaithAlone .whole]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .salvationByGrace =>
    { label := "Salvation is by grace, a gift and not wages owed"
    , kind := .theological
      -- 1 Peter 1:18–19: ransomed "not with perishable things" but by Christ's
      -- blood.
    , source :=
        { calvinHolds "III.xi–xviii" with
          supporting :=
            [ .scripture [{ ref := .range ⟨.firstPeter, 1, 18, 1, 19⟩ }]
            , .work jobesFirstPeter (.adLoc ⟨.firstPeter, 1, 18⟩) ] } }
  | .salvationNotByWorks =>
    { label := "Salvation is not by works: no work is its ground"
    , kind := .theological
    , source :=
        { calvinHolds "III.xi–xviii" with
          supporting := [.work schreinerFaithAlone .whole] } }
  | .salvationThroughFaith =>
    { label := "Salvation is received through faith"
    , kind := .theological
      -- 1 Peter 1:5: believers are "guarded through faith for a salvation".
    , source :=
        { calvinHolds "III.xi–xviii" with
          supporting :=
            [ .scripture [{ ref := .range ⟨.firstPeter, 1, 3, 1, 5⟩ }]
            , .work jobesFirstPeter (.adLoc ⟨.firstPeter, 1, 5⟩) ] } }
  | .justificationIsForensicOnly =>
    { label := "Justification is a verdict only: pardon and righteousness counted, not poured in"
    , kind := .theological
      -- The Epistle to Diognetus, 9: "that the wickedness of many should be hid
      -- in a single righteous One, and that the righteousness of One should
      -- justify many transgressors" — the exchange, not the renewal.
      -- `disputed`, as Trent's definition is: Trent's canon 11 denies it in
      -- terms, condemning justification "by the sole imputation of the justice
      -- of Christ, or by the sole remission of sins", just as Westminster XI.1
      -- denies Trent's definition in terms.
    , source :=
        { primary := .work westminsterConfession (.sectionRef "XI.1")
        , supporting :=
            [ .work calvinInstitutes (.sectionRef "III.xi.2")
            , .work anf1 (.sectionRef "Epistle to Diognetus 9") ]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .secondTempleCovenantalNomism =>
    { label := "Second Temple Judaism: in by grace, staying in by works"
    , kind := .historical
    , source :=
        { primary := .work sandersPaulPalestinianJudaism .whole
        , tradition := .criticalScholarship
          -- Disputed by Gathercole and the *Variegated Nomism* volume; see
          -- `criticsCite`.
        , confidence := .disputed } }
  | .worksMeritIncreaseOfJustification =>
    { label := "Works performed in grace merit an increase of justification"
    , kind := .theological
    , source :=
        { primary := .work tannerDecrees
            (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 16")
        , tradition := .romanCatholic
        , confidence := .wellSupported } }
  | .justificationIncludesSanctification =>
    { label := "Justification is not remission of sins only, but renewal of the inward man"
    , kind := .theological
      -- `disputed`: Westminster XI.1 denies it in terms — God justifies "not by
      -- infusing righteousness into them, but by pardoning their sins".
    , source :=
        { primary := .work tannerDecrees
            (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 7")
        , supporting :=
            [.work tannerDecrees (.sectionRef "Trent, Session VI (1547), canon 11")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .justificationDistinctFromSanctification =>
    { label := "Justification and sanctification are inseparable but distinct"
    , kind := .theological
      -- `disputed`: Trent's canon 11 anathematises justification "by the sole
      -- imputation of the justice of Christ, or by the sole remission of sins".
      -- Calvin: as Christ cannot be divided, the two are inseparable, yet
      -- Scripture lists them separately, citing 1 Cor 1:30 (III.xi.6; in
      -- Beveridge's translation, "classes them separately").
      -- The Larger Catechism states the claim (Q. 77): sanctification is
      -- "inseparably joined with justification, yet they differ". Its proofs
      -- are cited with it: for "inseparably joined", 1 Cor 6:11 and 1:30; for
      -- the differences, Rom 4:6, 8 (righteousness imputed), Ezek 36:27 and
      -- Heb 9:13–14 (grace infused), Rom 3:24–25 (sin pardoned), Rom 6:6, 14
      -- (sin subdued). It was cited to Confession XIII.1, which does not state
      -- it, and to no text; holding the Reformed readings to Westminster's own
      -- rule found that (TestimonyArguments.Epistemologies).
    , source :=
        { primary := .work westminsterLargerCatechism (.sectionRef "Q. 77")
        , supporting :=
            [ .scripture
                [ { ref := .verse ⟨.firstCorinthians, 6, 11⟩ }
                , { ref := .verse ⟨.firstCorinthians, 1, 30⟩ }
                , { ref := .verse ⟨.romans, 4, 6⟩ }
                , { ref := .verse ⟨.romans, 4, 8⟩ }
                , { ref := .verse ⟨.ezekiel, 36, 27⟩ }
                , { ref := .range ⟨.hebrews, 9, 13, 9, 14⟩ }
                , { ref := .range ⟨.romans, 3, 24, 3, 25⟩ }
                , { ref := .verse ⟨.romans, 6, 6⟩ }
                , { ref := .verse ⟨.romans, 6, 14⟩ } ]
            , .work westminsterConfession (.sectionRef "XI.1")
            , .work calvinInstitutes (.sectionRef "III.xi.6") ]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .renewalGrowsThroughGoodWorks =>
    { label := "The inward renewal of the justified grows as they do good works in grace"
    , kind := .theological
      -- Common ground. Trent: the justified, "faith co-operating with good
      -- works, increase in that justice" (ch. 10). Westminster: the regenerate
      -- are "further sanctified, really and personally", "more and more"
      -- (XIII.1). They agree that the renewal grows and disagree about what to
      -- call it, which is where the dispute moves: to the definition.
    , source :=
        { primary := .work tannerDecrees
            (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 10")
        , supporting := [.work westminsterConfession (.sectionRef "XIII.1")]
        , tradition := .romanCatholic
        , confidence := .wellSupported } }
  | .john6_29WorkIsBelieving =>
    { label := "John 6:28–29 — the work God requires is that you believe in him whom he sent"
    , kind := .textual
      -- Shared ground: Calvin and Aquinas read the same verse, and divide over
      -- what its believing is.
    , source :=
        { primary := .scripture [{ ref := .range john6_28to29 }]
        , supporting :=
            [ .work calvinJohn (.adLoc john6_29)
            , .work aquinasJohn (.sectionRef "cap. 6, lect. 3, n. 901") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .johnLifeThroughBelieving =>
    { label := "John 3:16–18, 3:36, 5:24, 20:31 — eternal life through believing in the Son"
    , kind := .textual
    , source :=
        { primary :=
            .scripture
              [ { ref := .range john3_16to18 }, { ref := .verse john3_36 }
              , { ref := .verse john5_24 }, { ref := .verse john20_31 } ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .john3_36WhoeverDoesNotObey =>
    { label := "John 3:36 — whoever believes has life; whoever does not obey shall not see life"
    , kind := .textual
      -- The wording is common ground. What "does not obey" (ὁ ἀπειθῶν) amounts
      -- to is read one way by the sources cited. Westcott: "believeth not]
      -- disobeyeth (ὁ ἀπειθῶν). Disbelief is regarded in its activity" (p. 62).
      -- Calvin's comment takes the clause of "all who do not believe in
      -- Christ"; his translator notes that Calvin's French version gives "who
      -- disobeyeth the Son" as an alternative rendering. No source has been
      -- found that argues from the word that believing includes obeying.
    , source :=
        { primary := .scripture [{ ref := .verse john3_36 }]
        , supporting :=
            [ .work westcottJohn (.page 62)
            , .work calvinJohn (.adLoc john3_36) ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .obedienceIsSanctification =>
    { label := "The obedience of John 3:36 and Matthew 7:21 is sanctification, the fruit of faith"
    , kind := .interpretive
      -- The Reformed reading of what these texts require, in three parts.
      -- On John 3:36, Ridderbos: "'Disobeys' serves as a description of
      -- 'unbelief'"; Carson: "failure to trust him is as much disobedience as
      -- unbelief". On Matthew 7:21, Morris: "This is not salvation by works:
      -- the contrast is not between merit and grace, but between profession
      -- and way of life." On the place of works, Schreiner: they "aren't the
      -- basis for salvation ... They are the necessary evidence for and fruit
      -- of salvation" (p. 55); Hoekema: good works "must not be thought of as
      -- meritorious ... Yet they are necessary"; Murray: "It is living faith
      -- that justifies". Westminster XVI.2: good works "are the fruits and
      -- evidences of a true and lively faith". Note Schreiner's line exactly:
      -- works are necessary, and not the basis; he does not say they are no
      -- condition. The commentaries were read through e-book search, so they
      -- are cited by verse and not by page.
      --
      -- `disputed`. Chrysostom accepts both texts and reads the right life they
      -- require as a condition of salvation (Homily 31 on John). Among modern
      -- readers, Stanley holds that "Endurance is a condition for final
      -- salvation", and reads Matthew 7:21 so.
    , source :=
        { primary := .work ridderbosJohn (.adLoc john3_36)
        , supporting :=
            [ .work carsonJohn (.adLoc john3_36)
            , .work morrisMatthew (.adLoc ⟨.matthew, 7, 21⟩)
            , .work schreinerJustificationByWorks (.pages 55 55)
            , .work hoekemaSavedByGrace .whole
            , .work murrayRedemption .whole
            , .work westminsterConfession (.sectionRef "XVI.2")
            , .work westminsterConfession (.sectionRef "XIII.1")
            , .work calvinJohn (.adLoc john3_36) ]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .johannineBelievingIsTrust =>
    { label := "The believing of John 6:29 is trust, which brings nothing and receives Christ"
    , kind := .interpretive
      -- Calvin on 6:29: faith "brings nothing to God, but, on the contrary,
      -- places man before God as empty and poor, that he may be filled with
      -- Christ"; it is "a passive work, to which no reward can be paid".
      -- `disputed`: Aquinas grants the verse and reads its believing as faith
      -- living through charity (`johannineBelievingIsFormedByCharity`).
    , source :=
        { primary := .work calvinJohn (.adLoc john6_29)
        , supporting := [.scripture [{ ref := .range john6_28to29 }]]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .johannineBelievingIsFormedByCharity =>
    { label := "The believing of John 6:29 is faith living through charity, the source of works"
    , kind := .interpretive
      -- Aquinas on 6:29: Paul distinguishes faith "only from external works";
      -- to believe *in* God as one's end "is proper to faith living through the
      -- love of charity", and faith so living "is the principle of all our good
      -- works". Trent: faith, "unless hope and charity be added thereto, neither
      -- unites man perfectly with Christ" (Session VI, ch. 7). `disputed`:
      -- Calvin grants the verse and reads its believing as bare trust.
    , source :=
        { primary := .work aquinasJohn (.sectionRef "cap. 6, lect. 3, n. 901")
        , supporting :=
            [ .work tannerDecrees
                (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 7") ]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .gal3_11_12LawIsNotOfFaith =>
    { label := "Galatians 3:11–12 — none is justified by the law; the law is not of faith"
    , kind := .textual
      -- Shared ground: Aquinas and the Reformers both read the text; they
      -- divide over what counts as "the law" in it.
    , source :=
        { primary := .scripture [{ ref := .range gal3_11to12 }]
        , supporting := [.work lutherGalatians (.adLoc ⟨.galatians, 3, 11⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .lawCommandsCharity =>
    { label := "Love of God and neighbour is what the law commands"
    , kind := .textual
      -- Luther on Galatians 3:12: "Does not the Law command charity? … the Law
      -- commands nothing but charity", citing Deuteronomy 6:5, Exodus 20:6 and
      -- Matthew 22:40. The texts are not in dispute; what follows from them is.
    , source :=
        { primary :=
            .scripture
              [ { ref := .verse deut6_5 }, { ref := .range ⟨.matthew, 22, 37, 22, 40⟩ } ]
        , supporting := [.work lutherGalatians (.adLoc ⟨.galatians, 3, 12⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .galatians1_6_9 =>
    { label := "Galatians 1:6–9: whoever preaches a gospel contrary to the one received is accursed"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.galatians, 1, 6, 1, 9⟩ }]
        , supporting := [.work mooGalatians (.adLoc ⟨.galatians, 1, 6⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .firstCorinthians15_3 =>
    { label := "1 Corinthians 15:3: the gospel of first importance — Christ died for our sins"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.firstCorinthians, 15, 3⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .galatians2_21 =>
    { label := "Galatians 2:21: if righteousness were through the law, Christ died for no purpose"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.galatians, 2, 21⟩ }]
        , supporting := [.work mooGalatians (.adLoc ⟨.galatians, 2, 21⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .galatians5_2_4 =>
    { label := "Galatians 5:2–4: you who would be justified by the law are severed from Christ"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.galatians, 5, 2, 5, 4⟩ }]
        , supporting := [.work mooGalatians (.adLoc ⟨.galatians, 5, 2⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans8_33_34 =>
    { label := "Romans 8:33–34: it is God who justifies — who is to condemn?"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.romans, 8, 33, 8, 34⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .dikaioIsForensic =>
    { label := "In Paul, ‘justify’ (δικαιόω) is a verdict: to declare righteous"
    , kind := .linguistic
      -- `wellSupported`, not `consensus`. Held across traditions: the standard
      -- lexicon ("render a favorable verdict, vindicate"); Morris's lexical
      -- study, from its antithesis with condemnation; Moo; Irons's lexical
      -- examination; Wright, for whom the verdict confers a status, not a
      -- character; and Fitzmyer, a Catholic exegete, for whom the sinner hears
      -- "a verdict of 'not guilty'". VanLandingham dissents: "make righteous".
      -- The premise is the verdict sense only. That the word does not also
      -- mean renewal is the conclusion of the line on Paul's word
      -- (`lexicalLine`), argued from this and its other grounds, and was
      -- once part of this premise too, so that the line assumed its point
      -- against Trent (#223).
    , source :=
        { primary := .work bdag (.sectionRef "s.v. δικαιόω")
        , supporting :=
            [ .work morrisApostolicPreaching .whole
            , .work mooRomans (.sectionRef "p. 80")
            , .work ironsRighteousnessOfGod .whole
            , .work wrightJustification .whole
            , .work fitzmyerRomans (.adLoc ⟨.romans, 3, 24⟩) ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .christsWorkIsTheWholeGround =>
    { label := "Christ's death for our sins is the whole ground of justification; to add to it " ++
        "is another gospel"
    , kind := .interpretive
      -- `disputed`: Trent grants that Christ's passion merited justification
      -- (Session VI, ch. 7), and denies that nothing is added — good works done
      -- in grace truly merit its increase (canons 24, 32).
    , source :=
        { primary := .work westminsterConfession (.sectionRef "XI.1")
        , supporting :=
            [ .scripture [{ ref := .verse ⟨.galatians, 2, 21⟩ }]
            , .work mooGalatians (.adLoc ⟨.galatians, 2, 21⟩)
            , .work anf1 (.sectionRef "Epistle to Diognetus 9") ]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .luke18_9_14TaxCollectorJustified =>
    { label :=
        "Luke 18:9–14 — the tax collector pleads for mercy and goes home justified, " ++
        "rather than the Pharisee who listed his works"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range luke18_9to14 }]
        , supporting := [.work calvinHarmony2 (.pages 201 207)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .luke18JustifiedIsVerdict =>
    { label := "‘Justified’ at Luke 18:14 is God's verdict: accepted as righteous before God"
    , kind := .linguistic
      -- `wellSupported`: no reader was found who reads the word at 18:14 as
      -- an inner transformation. Calvin: "to stand before God as if we were
      -- righteous". Augustine and Trent's chapter 7 speak of the reality of
      -- justification, or of another text, not of this word here.
    , source :=
        { primary := .work calvinHarmony2 (.pages 206 207)
        , supporting := [.scripture [{ ref := .verse luke18_14 }]]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .taxCollectorBringsNoWorks =>
    { label :=
        "The tax collector brings no works that merit, only a humble and contrite " ++
        "plea for mercy"
    , kind := .interpretive
      -- `consensus`: granted on every side. Trent: none of the things that
      -- precede justification, "whether faith or works", merit it (ch. 8).
    , source :=
        { primary := .scripture [{ ref := .range luke18_9to14 }]
        , supporting :=
            [ .work calvinHarmony2 (.pages 206 207)
            , .work waterworthTrent (.page 36) ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .matthew7_21_23DoingTheWill =>
    { label :=
        "Matthew 7:21–23 — the criterion at the judgment is doing the Father's will, " ++
        "not profession or mighty works"
    , kind := .textual
      -- `wellSupported`: what the text says, granted by Calvin and by the
      -- Catechism alike. It names no faith, and says nothing of what the doing
      -- is — a ground, or a fruit.
    , source :=
        { primary := .scripture [{ ref := .range matthew7_21to23 }]
        , supporting :=
            [ .work calvinHarmony1 (.pages 367 368)
            , .work catechismCatholicChurch (.sectionRef "2826") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .matthew7ObedienceIsAGround =>
    { label :=
        "In Matthew 7:21–23, doing the Father's will is a condition of entering the " ++
        "kingdom in its own right, not only the fruit of faith"
    , kind := .interpretive
    , source :=
        { primary := .work catechismCatholicChurch (.sectionRef "2826")
        , supporting := [.work catechismCatholicChurch (.sectionRef "1821")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .matthew7DoingIncludesBelieving =>
    { label :=
        "In Matthew 7:21–23, doing the Father's will includes believing in Christ, " ++
        "and \"I never knew you\" means no union with him by faith"
    , kind := .interpretive
    , source :=
        { primary := .work calvinHarmony1 (.pages 367 368)
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .matthew19_17KeepTheCommandments =>
    { label := "Matthew 19:17 — \"If you would enter life, keep the commandments\""
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := Variants.matthewNineteenSeventeenB }]
        , supporting := [.work waterworthTrent (.page 35)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .matthew19CommandmentsAreTheWayToLife =>
    { label :=
        "In Matthew 19:17, keeping the commandments is the way to life, made " ++
        "possible by grace"
    , kind := .interpretive
    , source :=
        { primary := .work veritatisSplendor (.sectionRef "12")
        , supporting :=
            [ .work catechismCatholicChurch (.sectionRef "2052–2053")
            , .work waterworthTrent (.page 35) ]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .matthew19LawExposesInability =>
    { label :=
        "In Matthew 19:17, Christ answers on the law's own terms, so that the young " ++
        "man may see he has not kept it and turn to faith"
    , kind := .interpretive
    , source :=
        { primary := .work calvinHarmony2 (.pages 393 394)
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .baptismCommandedByChrist =>
    { label := "Christ commands baptism with water (Matthew 28:19; Acts 2:38)"
    , kind := .textual
    , source :=
        { primary :=
            .scripture
              [ { ref := .verse matthew28_19, question := some .originality
                , takes := [Variants.threefoldName] }
              , { ref := .verse acts2_38 } ]
        , supporting := [.work westminsterConfession (.sectionRef "XXVIII.1")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .baptismIsInstrumentalCause =>
    { label := "Water baptism is the instrumental cause of justification"
    , kind := .theological
      -- As a report of Trent, `consensus`; as a claim about what justifies,
      -- `disputed`: Westminster calls faith "the alone instrument" (XI.2).
    , source :=
        { primary := .work waterworthTrent (.pages 34 35)
        , supporting := [.work westminsterConfession (.sectionRef "XI.2")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .waterItselfNecessaryForSalvation =>
    { label := "The washing itself is necessary for salvation, though desire may justify"
    , kind := .theological
    , source :=
        { primary := .work feeneyBreadOfLife (.sectionRef "Christmas and Salvation")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .baptismOrItsDesire =>
    { label :=
        "Justification cannot be effected without the laver of regeneration, or the " ++
        "desire thereof"
    , kind := .textual
      -- `consensus` as what Trent says; Aquinas (III q.68 a.2), the Catechism
      -- (1258–1259) and Feeney himself grant that desire justifies.
    , source :=
        { primary := .work waterworthTrent (.page 32)
        , supporting := [.work aquinasSumma (.sectionRef "III q.68 a.2")]
        , tradition := .romanCatholic
        , confidence := .consensus } }
  | .desireBringsFruitsWithoutTheSacrament =>
    { label := "The desire for baptism brings about its fruits without being a sacrament"
    , kind := .theological
    , source :=
        { primary := .work catechismCatholicChurch (.sectionRef "1258")
        , supporting := [.work aquinasSumma (.sectionRef "III q.69 a.4 ad 2")]
        , tradition := .romanCatholic
        , confidence := .consensus } }
  | .luke23_43ThiefPromisedParadise =>
    { label := "Luke 23:43 — the thief, unbaptised, is promised paradise"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse luke23_43 }]
        , supporting := [.work npnfAugustineManichaeans (.sectionRef "On Baptism IV.23.31")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .thiefBearsOnTheGospel =>
    { label := "The thief's case bears on salvation under the Gospel"
    , kind := .interpretive
      -- `wellSupported`: every reader on record who addresses the thief holds
      -- it — Cyprian as Augustine reports him, Augustine, and Aquinas quoting
      -- Augustine with approval. Aquinas (III q.66 a.2) and Trent ("since the
      -- promulgation of the Gospel") date the obligation of baptism without
      -- mentioning the thief; reading them as denying this is an inference.
    , source :=
        { primary := .work npnfAugustineManichaeans (.sectionRef "On Baptism IV.22.30–23.31")
        , supporting := [.work aquinasSumma (.sectionRef "III q.66 a.11")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .acts8WaterThenSpirit =>
    { label := "Acts 8:14–17 — the Samaritans, baptized, receive the Spirit afterwards"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range acts8_14to17 }]
        , supporting := [.work calvinActs1 (.pages 338 339)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .acts10SpiritThenWater =>
    { label := "Acts 10:44–48 — the Spirit falls on Cornelius's household before baptism"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range acts10_44to48 }]
        , supporting := [.work calvinActs1 (.pages 453 454)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .godNotBoundToWater =>
    { label := "God is not bound to water baptism: he gives the Spirit before it and after it"
    , kind := .theological
      -- Common ground: the Catechism (1257) and Calvin on Acts 10:47 alike.
    , source :=
        { primary := .work catechismCatholicChurch (.sectionRef "1257")
        , supporting :=
            [ .work calvinActs1 (.page 454)
            , .work aquinasSumma (.sectionRef "III q.69 a.4 ad 2") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .john3_5WaterAndSpirit =>
    { label := "John 3:5 — unless one is born of water and the Spirit, he cannot enter the kingdom"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse john3_5 }]
        , supporting := [.work oliverWaterJohn .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .john3_5RequiresWaterBaptism =>
    { label := "John 3:5 requires water baptism for entry into the kingdom"
    , kind := .interpretive
    , source :=
        { primary := .work waterworthTrent (.page 56)
        , supporting := [.work catechismCatholicChurch (.sectionRef "1257")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .john3_5WaterIsBaptism =>
    { label := "The water of John 3:5 is baptismal water"
    , kind := .interpretive
      -- Trent, Session VII, On Baptism, canon 2; "Chrysostom, with whom the
      -- greater part of expounders agree", as Calvin reports (on John 3:5).
    , source :=
        { primary := .work waterworthTrent (.page 56)
        , supporting := [.work calvinJohn (.page 110)]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .john3_5WaterIsNaturalBirth =>
    { label := "The water of John 3:5 is natural birth"
    , kind := .interpretive
    , source :=
        { primary := .work oliverWaterJohn .whole
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | .john3_5WaterIsEzekielsCleansing =>
    { label := "The water of John 3:5 is the cleansing promised in Ezekiel 36:25–27, not baptism"
    , kind := .interpretive
    , source :=
        { primary := .work carsonBornOfWater .whole
        , supporting := [.work oliverWaterJohn .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .john3_5WaterIsTheSpiritsCleansing =>
    { label := "The water of John 3:5 is the Spirit's own cleansing: water and Spirit are one"
    , kind := .interpretive
    , source :=
        { primary := .work calvinJohn (.pages 110 111)
        , supporting := [.work calvinInstitutes (.sectionRef "IV.xvi.25")]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .matthew3_11SpiritAndFire =>
    { label := "Matthew 3:11 — he will baptize you with the Holy Spirit and fire"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse matthew3_11 }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .fireIsJudgment =>
    { label := "The fire of Matthew 3:11 is judgment: the chaff burned (3:12)"
    , kind := .interpretive
      -- Gregory Nazianzen: "the consuming of the chaff, and the heat of the
      -- Spirit" — judgment and the Spirit together.
    , source :=
        { primary := .work npnfCyrilGregory (.sectionRef "Gregory Nazianzen, Oration 39.15")
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .fireIsPurification =>
    { label := "The fire of Matthew 3:11 is purification: the Spirit purifies as fire purifies gold"
    , kind := .interpretive
    , source :=
        { primary := .work calvinHarmony1 (.page 199)
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .fireIsPentecost =>
    { label := "The fire of Matthew 3:11 is Pentecost's tongues as of fire (Acts 2:3)"
    , kind := .interpretive
    , source :=
        { primary := .work npnfCyrilGregory (.sectionRef "Cyril, Catechetical Lecture 17.8")
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .paulNamesRenewalOtherwise =>
    { label := "Paul names renewal with other words (‘renewing’, ἀνακαίνωσις; ‘sanctification’, \
        ἁγιασμός, “sanctification”) and sets them beside ‘justify’"
    , kind := .textual
      -- `consensus`: what the texts say, and no more. Trent itself builds its
      -- chapter 7 on Titus 3:5–7, where renewal and being justified are named
      -- side by side; whether they are one act is the question, not the words.
    , source :=
        { primary :=
            .scripture
              [ { ref := .range ⟨.titus, 3, 5, 3, 7⟩ }, { ref := .verse ⟨.romans, 12, 2⟩ }
              , { ref := .range ⟨.romans, 6, 19, 6, 22⟩ }
              , { ref := .verse ⟨.firstCorinthians, 6, 11⟩ } ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .leastMeaning =>
    { label := "A word contributes the least meaning its context requires; one occurrence " ++
        "does not carry the whole concept"
    , kind := .linguistic
      -- `wellSupported`, not `consensus`: a rule of method, which Joos states
      -- as an axiom for choosing among a word's possible meanings, and which
      -- yields where a context requires more. The lexicography it corrects —
      -- reading a doctrine into each occurrence of its word — is what Barr
      -- named illegitimate totality transfer.
    , source :=
        { primary := .work silvaBiblicalWords .whole
        , supporting := [.work joosSemanticAxiom .whole, .work barrSemantics .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .paulsJustifyDenotesRenewal =>
    { label := "Paul's word ‘justify’ means the renewal of the inward man, not only a verdict"
    , kind := .linguistic
      -- `disputed`: Trent reads "the Apostle's" words (ch. 8), and says the
      -- justified are "not only reputed, but are truly called, and are, just"
      -- (ch. 7); VanLandingham renders δικαιόω "make righteous". Against it
      -- stand the lexical premise and its authorities (`dikaioIsForensic`).
    , source :=
        { primary := .work tannerDecrees
            (.sectionRef "Trent, Session VI (1547), Decree on Justification, chs. 7–8")
        , supporting := [.work vanLandinghamJudgment .whole]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .justifyingGraceRenews =>
    { label := "When God justifies, he also renews: pardon and renewal are given together, " ++
        "not to be separated"
    , kind := .theological
      -- `wellSupported`: the *Joint Declaration* (§22) confesses it, Lutherans
      -- and Catholics together, and Calvin grants it: as Christ cannot be
      -- divided, justification and sanctification are inseparable (III.xi.6).
      -- What the Reformed deny is not this but that renewal is *part of*
      -- justification.
    , source :=
        { primary := .work jointDeclarationJustification (.sectionRef "§22")
        , supporting :=
            [ .work tannerDecrees
                (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 7")
            , .work calvinInstitutes (.sectionRef "III.xi.6")
            , .work gormanCruciformGod .whole ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .augustineReadsJustifyAsMakeRighteous =>
    { label := "Augustine explains \"being justified\" as \"being made righteous\", and the " ++
        "Latin West read iustificare so"
    , kind := .historical
      -- `consensus`: what Augustine wrote, and what the tradition received,
      -- is not in dispute. McGrath traces it; Trent, which declared the
      -- Vulgate "authentic" (Session IV), inherited it.
    , source :=
        { primary := .work npnfAugustineAntiPelagian
            (.sectionRef "On the Spirit and the Letter, ch. 45 (26.45)")
        , supporting :=
            [ .work mcgrathIustitiaDei .whole
            , .work tannerDecrees
                (.sectionRef "Trent, Session IV (1546), Decree on the Vulgate") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .latinWestReadJustifyAsAChange =>
    { label := "The Latin West read iustificare as making righteous: justification is a " ++
        "change from injustice to justice (Aquinas)"
    , kind := .historical
      -- `consensus`: Aquinas, I–II q. 113 a. 1, in the Dominican translation:
      -- "justification implies a transmutation from the state of injustice to
      -- the aforesaid state of justice". McGrath traces the reading through the
      -- medieval schools, and the Reformers grant that their opponents read the
      -- word so: Melanchthon sets "forensic usage" against it (Apology IV).
    , source :=
        { primary := .work aquinasSumma (.sectionRef "I–II q. 113 a. 1")
        , supporting := [.work mcgrathIustitiaDei .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .romans4_6_8 =>
    { label := "Romans 4:6–8: righteousness counted apart from works — sins forgiven, sin not " ++
        "counted"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.romans, 4, 6, 4, 8⟩ }]
        , supporting := [.work mooRomans (.adLoc ⟨.romans, 4, 6⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .logizomaiIsReckoning =>
    { label := "‘Count’ (λογίζομαι) in Romans 4:3–11 is the language of an account: credited to one"
    , kind := .linguistic
      -- `wellSupported`: the standard lexicon and the commentators read the
      -- verb in Romans 4 as crediting, and 4:4 sets it in the language of
      -- wages; no source cited here reads it otherwise.
    , source :=
        { primary := .work bdag (.sectionRef "s.v. λογίζομαι")
        , supporting := [.work mooRomans (.adLoc ⟨.romans, 4, 3⟩)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .countedRighteousnessIsSinNotCounted =>
    { label := "In Romans 4:6–8 Paul explains righteousness counted apart from works as sin not " ++
        "counted"
    , kind := .interpretive
    , source :=
        { primary := .work mooRomans (.adLoc ⟨.romans, 4, 6⟩)
        , supporting := [.scripture [{ ref := .range ⟨.romans, 4, 6, 4, 8⟩ }]]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .worksOfLawMeansWorksGenerally =>
    { label := "Paul's ‘works of the law’ (ἔργα νόμου) means human works in general"
    , kind := .linguistic
    , source := reformedWorksOfLawSource }
  | .matthew12_32NotForgivenInTheAgeToCome =>
    { label := "Matthew 12:32: not forgiven, either in this age or in the age to come"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.matthew, 12, 32⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .soulsAreCleansedAfterDeath =>
    { label := "The souls of penitents who die before making satisfaction are cleansed " ++
        "after death"
    , kind := .theological
      -- `disputed`: Calvin calls purgatory "the satisfaction for sin paid after
      -- death by the souls of the dead", and denies it (Institutes III.5.6).
    , source :=
        { primary := .work florenceLaetentur (.sectionRef "Session 6, on purgatory")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .secondSamuel12_13_14ForgivenYetPunished =>
    { label := "2 Samuel 12:13–14: the Lord forgave David's sin, yet his son would die"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .range ⟨.secondSamuel, 12, 13, 12, 14⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .sinTurnsToAMutableGood =>
    { label := "Sin turns from the unchangeable good and to a changeable good, and the " ++
        "second incurs a finite debt"
    , kind := .theological
    , source :=
        { primary := .work aquinasTertiaPars (.sectionRef "q. 86 a. 4")
        , tradition := .romanCatholic
        , confidence := .wellSupported } }
  | .temporalDebtRemainsAfterForgiveness =>
    { label := "When guilt is forgiven, a debt of temporal punishment may remain"
    , kind := .theological
      -- `disputed`: Calvin, "if we are freed from guilt by Christ, the
      -- punishment consequent upon guilt must cease with it" (III.4.30).
    , source :=
        { primary := .work aquinasTertiaPars (.sectionRef "q. 86 a. 4")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .christsMeritSuperabounds =>
    { label := "Christ shed more of His blood than the one drop that would have " ++
        "redeemed the human race"
    , kind := .theological
    , source :=
        { primary := .work clementUnigenitus (.sectionRef "Denzinger 550")
        , tradition := .romanCatholic
        , confidence := .wellSupported } }
  | .treasuryIsMeritsOfChristAndSaints =>
    { label := "The treasure of indulgences is the merits of Christ and the saints"
    , kind := .theological
      -- `disputed`: Luther's thesis 58 denies it in terms.
    , source :=
        { primary := .work clementUnigenitus (.sectionRef "Denzinger 551–552")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .christsMeritsWorkGraceWithoutThePope =>
    { label := "The merits of Christ and the saints work grace for the inner man " ++
        "without the pope"
    , kind := .theological
    , source :=
        { primary := .work lutherNinetyFiveTheses (.sectionRef "thesis 58; Works 1, p. 35")
        , tradition := .reformedProtestant
        , confidence := .wellSupported } }
  | .matthew4_17Repent =>
    { label := "Matthew 4:17: Jesus began to preach, Repent, for the kingdom of heaven " ++
        "is near"
    , kind := .textual
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.matthew, 4, 17⟩ }]
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .metanoiaIsAChangeOfHeart =>
    { label := "μετανοέω, ‘repent’, means a change of heart, not an act done"
    , kind := .linguistic
      -- `disputed`: the Rheims annotators, on Matthew 3:2, hold that the Greek
      -- word "must needes signifie, sorowful, payneful, and satisfactorie
      -- repentance".
    , source :=
        { primary := .work lutherToStaupitz (.sectionRef "Works 1, pp. 40–41")
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .matthew4_17MeansSacramentalPenance =>
    { label := "The repentance of Matthew 4:17 is the sacramental penance of " ++
        "confession and satisfaction"
    , kind := .interpretive
      -- The reading Luther's letter rejects, held by those who "had derived
      -- their idea from the Latin words poenitentiam agere" (p. 41).
    , source :=
        { primary := .work lutherToStaupitz (.sectionRef "Works 1, p. 41")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .earlyChurchPrayedForTheDead =>
    { label := "From the early third century the church made offerings for the dead"
    , kind := .historical
    , source :=
        { primary := .work tertullianDeCorona (.sectionRef "3; ANF 3, p. 94")
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .augustineLeftTheFireOpen =>
    { label := "Augustine left a cleansing fire after death an open question"
    , kind := .historical
    , source :=
        { primary := .work augustineEnchiridion (.sectionRef "69; NPNF1 3, p. 260")
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .gregoryTaughtItFromVisions =>
    { label := "Gregory first wrote that a cleansing fire must be believed, among " ++
        "accounts of souls seen after death"
    , kind := .historical
    , source :=
        { primary := .work gregoryDialogues (.sectionRef "IV.39; Gardner, pp. 232–234")
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .stateAtDeathIsTheStateAtJudgment =>
    { label := "In whatever state a person leaves this life, so is he presented in judgment"
    , kind := .theological
    , source :=
        -- Gregory: "in such state as a man departeth out of this life, in the same
        -- he is presented in judgment before God" (IV.39, p. 233), from John
        -- 12:35, Isaiah 49:8 with 2 Corinthians 6:2, and Ecclesiastes 9:10.
        { primary := .work gregoryDialogues (.sectionRef "IV.39; Gardner, p. 233")
        , supporting :=
            [ .scripture
                [ { ref := .verse ⟨.john, 12, 35⟩ }, { ref := .verse ⟨.isaiah, 49, 8⟩ }
                , { ref := .verse ⟨.secondCorinthians, 6, 2⟩ }
                , { ref := .verse ⟨.ecclesiastes, 9, 10⟩ } ] ]
        , tradition := .romanCatholic
        , confidence := .wellSupported } }
  | .onlyLightSinsArePurgedAfterDeath =>
    { label := "Only little and very small sins are cleansed after death"
    , kind := .theological
    , source :=
        -- "we have not to believe but only concerning little and very small sins",
        -- and 1 Corinthians 3 names "wood, hay, stubble, that is, little and very
        -- light sins" (IV.39, pp. 233–234). `disputed`: Calvin denies any
        -- cleansing after death (Institutes III.5.6).
        { primary := .work gregoryDialogues (.sectionRef "IV.39; Gardner, pp. 233–234")
        , supporting := [.scripture [{ ref := .range ⟨.firstCorinthians, 3, 11, 3, 15⟩ }]]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .purgingAfterDeathWasMeritedInLife =>
    { label := "None is cleansed after death who did not merit it by good works in life"
    , kind := .theological
    , source :=
        -- "none can be there purged, no, not for the least sins that be, unless in
        -- his lifetime he deserved by virtuous works to find such favour in that
        -- place" (IV.39, p. 234). `disputed`, as the cleansing it conditions.
        { primary := .work gregoryDialogues (.sectionRef "IV.39; Gardner, p. 234")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .gregoryHeldAFireBeforeJudgment =>
    { label := "Gregory held that a cleansing fire before the judgment must be believed"
    , kind := .historical
    , source :=
        -- Gregory's own words: "we must believe that before the day of judgment
        -- there is a Purgatory fire for certain small sins" (IV.39, p. 233); the
        -- Latin, "de quibusdam levibus culpis esse ante judicium purgatorius ignis
        -- credendus est" (PL 77, IV.39).
        { primary := .work gregoryDialogues (.sectionRef "IV.39; Gardner, p. 233")
        , tradition := .christianHistoricalGrammatical
        , confidence := .consensus } }
  | .purgatoryIsAncientTeaching =>
    { label := "Purgatory belongs to the faith from the beginning, stated more fully " ++
        "over time"
    , kind := .theological
      -- `disputed`: Chemnitz, "not ancient, but first revealed in Gregory's time".
    , source :=
        { primary := .work newmanDevelopment1878 (.sectionRef "Introduction §15, p. 22")
        , tradition := .romanCatholic
        , confidence := .disputed } }

/-- The Reformed sources for the disputed readings. -/
def reformedCite : Claim → AtomMeta
  | .worksOfLawMeansWorksGenerally =>
    { label := "Paul's ‘works of the law’ means human works in general, not boundary markers"
    , kind := .linguistic
    , source := reformedWorksOfLawSource }
  | c => baseCite c

/-- The New Perspective's source for its reading: "works of the law" (ἔργα νόμου)
means the practices that marked Israel off, so Paul is not speaking of human
effort in general. -/
def newPerspectiveCite : Claim → AtomMeta
  | .worksOfLawMeansWorksGenerally =>
    { label := "Paul's ‘works of the law’ means the Jewish boundary markers, not works in general"
    , kind := .linguistic
    , source :=
        { primary := .work dunnNewPerspective .whole
        , supporting :=
            [ .work sandersPaulPalestinianJudaism .whole
            , .work wrightWhatPaulSaid .whole
            , .work wrightJustification .whole ]
        , tradition := .criticalScholarship
          -- Disputed, as the Reformed reading is: Gathercole and the
          -- *Variegated Nomism* volume contest the account of Judaism it
          -- rests on.
        , confidence := .disputed } }
  | c => baseCite c

/-- Hays's reading: "faith of Christ" (πίστις Χριστοῦ) is Christ's own faithfulness.
Everything else as in `baseCite`. -/
def subjectiveGenitiveCite : Claim → AtomMeta
  | .pistisChristouObjective =>
    { label := "In Galatians 2:16 ‘faith of Christ’ (πίστις Χριστοῦ) means Christ's faithfulness"
    , kind := .linguistic
    , source :=
        { primary := .work haysFaithOfJesusChrist .whole
        , supporting := [.scripture [{ ref := .verse ⟨.galatians, 2, 16⟩ }]]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | c => baseCite c

/-- Jervell's reading of Luke and Acts: what Acts 15 does not lay on gentiles is
Israel's law as a mark of belonging, and the law is not refused as a means of
salvation. Everything else as in `baseCite`. -/
def lawObservantLukeCite : Claim → AtomMeta
  | .acts15YokeIsLawAsCondition =>
    { label := "The yoke of Acts 15:10 is Israel's law laid on gentiles, not the law as such"
    , kind := .interpretive
    , source :=
        { primary := .work jervellLukePeopleOfGod .whole
        , supporting := [.scripture [{ ref := .range ⟨.acts, 15, 19, 15, 21⟩ }]]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | c => baseCite c

/-- The critical view of authorship: Ephesians and Titus are not by Paul, and 1 and
2 Peter are not by Peter. Each claim is cited to a scholar who holds that view
of that letter, with Ehrman for the case across all four. Marshall's middle view
of the Pastoral letters, that they were written by Paul's circle after his death
without intent to deceive, is cited with the critical side, because it too
denies that Paul wrote Titus. -/
def criticalAuthorshipCite : Claim → AtomMeta
  | .ephesiansIsPauline =>
    { label := "Ephesians was written by a follower of Paul, not by Paul"
    , kind := .historical
    , source :=
        { primary := .work lincolnEphesians .whole
        , supporting := [.work ehrmanForgery .whole]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | .titusIsPauline =>
    { label := "Titus was written in Paul's name after his death"
    , kind := .historical
    , source :=
        { primary := .work dibeliusConzelmannPastorals .whole
        , supporting := [.work marshallPastorals .whole, .work ehrmanForgery .whole]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | .firstPeterIsPetrine =>
    { label := "1 Peter was written in Peter's name by another"
    , kind := .historical
    , source :=
        { primary := .work achtemeierFirstPeter .whole
        , supporting := [.work ehrmanForgery .whole]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | .secondPeterIsPetrine =>
    { label := "2 Peter is a testament written in Peter's name after his death"
    , kind := .historical
    , source :=
        { primary := .work bauckhamJude2Peter .whole
        , supporting := [.work ehrmanForgery .whole]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | c => baseCite c

/-- The critics of the New Perspective: Judaism in Paul's day was not uniformly "in
by grace, staying in by obedience", because final vindication according to works
was widely held. Gathercole is the main source, with the volume edited by
Carson, O'Brien and Seifrid in support. -/
def criticsCite : Claim → AtomMeta
  | .secondTempleCovenantalNomism =>
    { label := "Second Temple Judaism also held final vindication according to works"
    , kind := .historical
    , source :=
        { primary := .work gathercoleWhereIsBoasting .whole
        , supporting := [.work carsonVariegatedNomism1 .whole]
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | c => reformedCite c

/-- Trent's account of what justification is: "not remission of sins merely, but
also the sanctification and renewal of the inward man". Everything else as in
`baseCite`. -/
def tridentineCite : Claim → AtomMeta
  | .justificationIsForensicOnly =>
    { label := "Justification is not a verdict only: it renews the inward man"
    , kind := .theological
      -- `disputed`: Westminster XI.1 denies it in terms, as canon 11 denies the
      -- Reformed claim in terms.
    , source :=
        { primary := .work tannerDecrees
            (.sectionRef "Trent, Session VI (1547), Decree on Justification, ch. 7")
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | c => baseCite c

/-- The Finnish reading of Luther: justification is not a verdict only, because
Christ Himself is present in faith and is the believer's righteousness.
Everything else as in `reformedCite`. -/
def finnishCite : Claim → AtomMeta
  | .justificationIsForensicOnly =>
    { label := "Justification is not a verdict only: Christ is present in faith"
    , kind := .theological
    , source :=
        { primary := .work mannermaaChristPresentInFaith .whole
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | c => reformedCite c

/-- The apocalyptic reading: "faith of Christ" is Christ's own faithfulness. The
source recorded is Campbell's reason for reading it so. -/
def apocalypticCite : Claim → AtomMeta
  | .pistisChristouObjective =>
    { label := "‘Faith of Christ’ is Christ's own faithfulness, the means of God's rescue"
    , kind := .linguistic
    , source :=
        { primary := .work campbellDeliveranceOfGod .whole
        , supporting :=
            [ .work martynGalatians (.adLoc ⟨.galatians, 2, 16⟩)
            , .work haysFaithOfJesusChrist .whole ]
        , tradition := .criticalScholarship
        , confidence := .disputed } }
  | c => baseCite c

end TestimonyArguments.SolaFide
