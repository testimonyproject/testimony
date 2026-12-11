import Testimony.Semantics.Meaning
import TestimonyArguments.SolaFide.Sources
import Testimony.Corpus.Greek

/-!
# TestimonyArguments.Meanings.SolaFide — what each sola fide claim says

**A draft**, and the first argument given meanings. `means` is total over the
argument's atoms, as `cite` is: a new atom cannot be left without
one. Each meaning says what the atom's docstring says, in the vocabulary of
`Testimony.Semantics.Vocabulary`, and no more. Where the vocabulary cannot yet say
it, the meaning is `opaque`, and `unanalysed` counts those.

Three things the labelling made visible, which the atom names alone did not:

- **Textual and interpretive claims about one passage are now told apart by
  their form.** Luke 7:47 `says` that her sins are forgiven, for she loved
  much; the Reformed claim is what the passage `teaches` — that her love is the
  evidence of forgiveness, not its ground.
- **The disputed readings are found, not listed.** `contested` is computed from
  the meanings alone: every word given two senses at one place. It finds the
  readings the argument disputes — δικαιόω ("justify") in Paul, the believing of John 6:29,
  doing the will in Matthew 7, keeping the commandments in Matthew 19, the water
  of John 3:5, the fire of Matthew 3:11 — and nothing else.
- **`james2_24Compatible` is a claim about senses.** It denies that James 2:24
  uses "justify" and "faith" in Paul's senses. An argument that sets James 2:24
  against Paul assumes the opposite, whether it says so or not; that is what
  `Testimony.Semantics.Discourse` checks.

Every query below is the generic one, `HasMeanings`, asked of this argument.
-/

namespace TestimonyArguments.Meanings.SolaFide

open Testimony

open Testimony Testimony.Semantics Testimony.Semantics.Notation
open TestimonyArguments.SolaFide (Claim)






/-- Ephesians 2:8–9. -/
@[nolint defsWithUnderscore] abbrev eph2_8_9 : PassageRange := rg .ephesians 2 8 2 9
/-- Romans 3:28. -/
@[nolint defsWithUnderscore] abbrev rom3_28 : PassageRange := vs .romans 3 28
/-- Galatians 2:16. -/
@[nolint defsWithUnderscore] abbrev gal2_16 : PassageRange := vs .galatians 2 16
/-- Romans 4:4–5. -/
@[nolint defsWithUnderscore] abbrev rom4_4_5 : PassageRange := rg .romans 4 4 4 5
/-- Galatians 5:6. -/
@[nolint defsWithUnderscore] abbrev gal5_6 : PassageRange := vs .galatians 5 6

open Testimony.Corpus.Greek in
greek_word galatiansWorking from GAL 5 6 "ἐνεργέω"

open Testimony.Corpus.Greek in
greek_word romansPayoff from ROM 6 23 "ὀψώνιον"

open Testimony.Corpus.Greek in
greek_word romansGift from ROM 6 23 "χάρισμα"

open Testimony.Corpus.Greek in
greek_word romansLife from ROM 6 23 "ζωή"
/-- Romans 11:6. -/
@[nolint defsWithUnderscore] abbrev rom11_6 : PassageRange := vs .romans 11 6
/-- Romans 4:6–8. -/
@[nolint defsWithUnderscore] abbrev rom4_6_8 : PassageRange := rg .romans 4 6 4 8
/-- Titus 3:5. -/
@[nolint defsWithUnderscore] abbrev titus3_5 : PassageRange := vs .titus 3 5
/-- Titus 3:5–7. -/
@[nolint defsWithUnderscore] abbrev titus3_5_7 : PassageRange := rg .titus 3 5 3 7
/-- Romans 1:16–17. -/
@[nolint defsWithUnderscore] abbrev rom1_16_17 : PassageRange := rg .romans 1 16 1 17
/-- Acts 13:39. -/
@[nolint defsWithUnderscore] abbrev acts13_39 : PassageRange := vs .acts 13 39
/-- Acts 15:9–11. -/
@[nolint defsWithUnderscore] abbrev acts15_9_11 : PassageRange := rg .acts 15 9 15 11
/-- Luke 7:50. -/
@[nolint defsWithUnderscore] abbrev luke7_50 : PassageRange := vs .luke 7 50
/-- Luke 7:41–47: the parable of the two debtors, and the verse it explains. -/
@[nolint defsWithUnderscore] abbrev luke7_41_47 : PassageRange := rg .luke 7 41 7 47
/-- Luke 18:9–14. -/
@[nolint defsWithUnderscore] abbrev luke18_9_14 : PassageRange := rg .luke 18 9 18 14
/-- James 2:14–26. -/
@[nolint defsWithUnderscore] abbrev james2_14_26 : PassageRange := rg .james 2 14 2 26
/-- James 2:24. -/
@[nolint defsWithUnderscore] abbrev james2_24 : PassageRange := vs .james 2 24
/-- John 6:29. -/
@[nolint defsWithUnderscore] abbrev john6_29 : PassageRange := vs .john 6 29

/-- John 3:36. -/
@[nolint defsWithUnderscore] abbrev john3_36 : PassageRange := vs .john 3 36

/-- John 3:16. -/
@[nolint defsWithUnderscore] abbrev john3_16 : PassageRange := vs .john 3 16

/-- John 3:18a, "whoever believes in him is not condemned": the verse's first six words, anchored
in the Greek by its one πιστεύω ("believe") (`Testimony.Corpus.Greek.johnThreeEighteenA`). -/
@[nolint defsWithUnderscore] abbrev john3_18a : PassageRange :=
  Testimony.Corpus.Greek.johnThreeEighteenA
/-- John 3:5. -/
@[nolint defsWithUnderscore] abbrev john3_5 : PassageRange := vs .john 3 5
/-- Matthew 3:11. -/
@[nolint defsWithUnderscore] abbrev matt3_11 : PassageRange := vs .matthew 3 11
/-- Matthew 7:21. -/
@[nolint defsWithUnderscore] abbrev matt7_21 : PassageRange := vs .matthew 7 21
/-- Matthew 19:17. -/
@[nolint defsWithUnderscore] abbrev matt19_17 : PassageRange := vs .matthew 19 17
/-- James 2:21–25. -/
@[nolint defsWithUnderscore] abbrev james2_21_25 : PassageRange := rg .james 2 21 2 25
/-- Revelation 22:11. -/
@[nolint defsWithUnderscore] abbrev rev22_11 : PassageRange := vs .revelation 22 11
/-- Sirach 18:22. -/
@[nolint defsWithUnderscore] abbrev sir18_22 : PassageRange := vs .sirach 18 22
/-- The letter to the Galatians, as a whole. -/
abbrev galatians : PassageRange := rg .galatians 1 1 6 18

/-- Paul's doctrine, in the sense the Reformation gave the phrase: faith the
only means by which justification is received. -/
abbrev faithAlone : Content := rl .soleInstrumentOf (cn .faith) (cn .justification)

/-- Matthew 4:17. -/
@[nolint defsWithUnderscore] abbrev matt4_17 : PassageRange := vs .matthew 4 17

/-- The tax collector of Luke 18:13, who stood far off and prayed for mercy: the
same particular, by the same name, as in the canonical witness argument, so the
two arguments' claims about him meet. -/
abbrev taxCollector : Term := pt "the tax collector of Luke 18:13, who prayed for mercy" .agent

/-- The Pharisee of Luke 18:11–12, who listed his fasting and his tithes. -/
abbrev pharisee : Term := pt "the Pharisee of Luke 18:11–12, who listed his works" .agent

/-- **Purgatory, as the Council of Florence defines it**: the cleansing after
death is how the penitent who die owing temporal punishment have it remitted. -/
abbrev purgatory : Content :=
  rl .instrumentOf (cn .cleansingAfterDeath) (cn .remissionOfTemporalPunishment)

/-- **What Galatians 5:6 says, in its own words**: faith (πίστις), love (ἀγάπη) and
the verb of working (ἐνεργέω, "work") all stand in the verse. Nothing more, because what
the verse means is what the chapter on faith and charity disputes: whether the
participle ἐνεργουμένη ("working") is passive or middle, and whether love moves
faith or faith works through love, are claims of their own. Two atoms cite the
verse, and both are given this meaning, so they are one statement under two
names (`HasJoins.sameStatements`). -/
def galatiansFiveSixSays : Statement :=
  .also (.occurs .pistis gal5_6) (.also (.occurs .agape gal5_6) (.occurs .energeo gal5_6))

/-- **What each sola fide atom asserts.** Total, so no atom is left without a
meaning; `opaque` where the vocabulary cannot yet say it. -/
def means : Claim → Statement
  | .ephesians2_8_9 =>
    .says eph2_8_9 <| .both (rl .groundOf (cn .grace) (wd .sozo eph2_8_9)) <|
      .both (rl .instrumentOf (wd .pistis eph2_8_9) (wd .sozo eph2_8_9))
        (rl .excludedFrom (wd .erga eph2_8_9) (wd .sozo eph2_8_9))
  | .romans3_28 =>
    .says rom3_28 <| .both (rl .instrumentOf (wd .pistis rom3_28) (wd .dikaioo rom3_28))
      (rl .excludedFrom (wd .ergaNomou rom3_28) (wd .dikaioo rom3_28))
  | .galatians2_16 => .says gal2_16 (rl .excludedFrom (wd .ergaNomou gal2_16) (wd .dikaioo gal2_16))
  | .romans4_4_5 =>
    .says rom4_4_5 <| .both (rl .instrumentOf (wd .pisteuo rom4_4_5) (wd .logizomai rom4_4_5))
      (rl .excludedFrom (wd .erga rom4_4_5) (wd .logizomai rom4_4_5))
  | .titus3_5 => .says titus3_5 (rl .excludedFrom (wd .erga titus3_5) (wd .sozo titus3_5))
  | .worksOfLawMeansWorksGenerally => .means .ergaNomou (.usage .paul) .worksInGeneral
  | .pistisChristouObjective =>
    .also (.means .pistisChristou (.passage gal2_16) .faithInChrist) <|
      .also (.means .pistisChristou (.passage (vs .romans 3 22)) .faithInChrist)
        (.means .pistisChristou (.passage (vs .philippians 3 9)) .faithInChrist)
  | .galatiansOpposesCircumcisionAsRequirement =>
    .opposes galatians (rl .necessaryFor (cn .circumcision) (cn .justification))
  | .acts15_9_11 =>
    .says acts15_9_11 <| .both (rl .instrumentOf (wd .pistis acts15_9_11) (cn .cleansing))
      (rl .groundOf (cn .grace) (wd .sozo acts15_9_11))
  | .acts15YokeIsLawAsCondition => .means .zygos (.passage (vs .acts 15 10)) .lawAsCondition
  | .lukeKeepsTheLaw =>
    .opaque "Acts 15:20–21 and 21:20–24: the decree, and Jerusalem's zeal for the law"
  | .ephesiansIsPauline => .wrote .paul .ephesians
  | .titusIsPauline => .wrote .paul .titus
  | .romansIsPauline => .wrote .paul .romans
  | .galatiansIsPauline => .wrote .paul .galatians
  | .firstPeterIsPetrine => .wrote .peter .firstPeter
  | .secondPeterIsPetrine => .wrote .peter .secondPeter
  | .righteousnessOfGodIsDeliverance =>
    .also (.means .dikaiosyneTheou (.usage .paul) .deliverance)
      (.denied (.means .dikaiosyneTheou (.usage .paul) .statusGranted))
  | .luke7_50FaithHasSavedYou =>
    .says luke7_50 <| .both (rl .instrumentOf (wd .pistis luke7_50) (wd .sozo luke7_50))
      (rl .precedes (cn .forgiveness) (wd .sozo luke7_50))
  | .sozoIsSoteriological => .means .sozo (.passage luke7_50) .salvation
  | .luke7_47LoveIsEvidence =>
    .teaches luke7_41_47 <| .both (rl .fruitOf (cn .charity) (cn .forgiveness))
      (.not (rl .groundOf (cn .charity) (cn .forgiveness)))
  | .james2TargetsDeadFaith =>
    .also (.means .pistis (.passage james2_14_26) .mereAssent)
      (.denied (.opposes james2_14_26 faithAlone))
  | .worksAreFruitNotGround =>
    .holds <| .both (rl .fruitOf (cn .works) (cn .faith))
      (rl .excludedFrom (cn .works) (cn .justification))
  | .james2_24Compatible =>
    .also (.denied (.sameSense .dikaioo (.passage james2_24) (.usage .paul)))
      (.denied (.sameSense .pistis (.passage james2_24) (.usage .paul)))
  | .james2_24NotByFaithAlone =>
    .says james2_24 <| .both (rl .saidBy (wd .erga james2_24) (wd .dikaioo james2_24))
      (.not (rl .soleInstrumentOf (wd .pistis james2_24) (wd .dikaioo james2_24)))
  | .scriptureSelfConsistent => .principle .scriptureSelfConsistent
  | .justificationByFaithAlone => .holds faithAlone
  | .faithIsSufficient => .holds (rl .sufficientFor (cn .faith) (cn .salvation))
  | .salvationByGrace => .holds (rl .groundOf (cn .grace) (cn .salvation))
  | .salvationNotByWorks => .holds (rl .excludedFrom (cn .works) (cn .salvation))
  | .salvationThroughFaith => .holds (rl .instrumentOf (cn .faith) (cn .salvation))
  | .justificationIsForensicOnly =>
    .holds <| .both (rl .includes (cn .justification) (cn .forgiveness))
      (.not (rl .includes (cn .justification) (cn .sanctification)))
  | .secondTempleCovenantalNomism =>
    .heldBy .secondTempleJudaism <| .both (rl .groundOf (cn .grace) (cn .covenant))
      (rl .instrumentOf (cn .works) (cn .covenant))
  | .worksMeritIncreaseOfJustification =>
    .holds (rl .merits (cn .worksOfFaith) (cn .increaseOfJustification))
  | .justificationIncludesSanctification =>
    .holds <| .both (rl .includes (cn .justification) (cn .forgiveness))
      (rl .includes (cn .justification) (cn .sanctification))
  | .justificationDistinctFromSanctification =>
    .holds <| .both (rl .inseparableFrom (cn .justification) (cn .sanctification))
      (rl .distinctFrom (cn .justification) (cn .sanctification))
  | .renewalGrowsThroughGoodWorks =>
    .holds (rl .growsThrough (cn .sanctification) (cn .worksOfFaith))
  | .john6_29WorkIsBelieving =>
    .says (rg .john 6 28 6 29) (rl .includes (wd .erga john6_29) (wd .pisteuo john6_29))
  | .johnLifeThroughBelieving =>
    .says (rg .john 3 16 3 18) (.both (rl .instrumentOf (wd .pisteuo john3_16) (cn .eternalLife))
      (rl .instrumentOf (wd .pisteuo john3_18a) (cn .eternalLife)))
  | .obedienceIsSanctification =>
    -- Read for Matthew 7:21's doing the will; John 3:36's "does not obey" is read by
    -- Ridderbos and Carson as unbelief, which a term cannot yet say (#465).
    .holds <| .both (rl .isA (wd .doingTheWill matt7_21) (cn .sanctification))
      (rl .fruitOf (cn .sanctification) (cn .faith))
  | .john3_36WhoeverDoesNotObey =>
    .says john3_36 <| .both (rl .sufficientFor (wd .pisteuo john3_36) (cn .eternalLife))
      (.not (rl .consistentWith (wd .apeitheo john3_36) (cn .eternalLife)))
  | .johannineBelievingIsTrust => .means .pisteuo (.passage john6_29) .trust
  | .johannineBelievingIsFormedByCharity => .means .pisteuo (.passage john6_29) .formedFaith
  | .gal3_11_12LawIsNotOfFaith =>
    .says (rg .galatians 3 11 3 12) <|
      .both (rl .excludedFrom (cn .law) (wd .dikaioo (vs .galatians 3 11)))
        (rl .distinctFrom (cn .law) (cn .faith))
  | .lawCommandsCharity => .says (vs .deuteronomy 6 5) (rl .includes (cn .law) (cn .charity))
  | .galatians1_6_9 =>
    .opaque "Galatians 1:6–9: whoever preaches a contrary gospel is accursed"
  | .firstCorinthians15_3 =>
    .says (vs .firstCorinthians 15 3) (rl .includes (cn .gospel) (cn .christsDeath))
  | .galatians2_21 =>
    .says (vs .galatians 2 21) <| .not <| .both (rl .groundOf (cn .law) (cn .justification))
      (rl .groundOf (cn .christsDeath) (cn .justification))
  | .galatians5_2_4 =>
    .says (rg .galatians 5 2 5 4) <| .not <|
      .both (rl .groundOf (cn .law) (wd .dikaioo (vs .galatians 5 4)))
        (rl .groundOf (cn .christsDeath) (wd .dikaioo (vs .galatians 5 4)))
  | .romans8_33_34 =>
    .says (rg .romans 8 33 8 34) (rl .agentOf (cn .god) (wd .dikaioo (vs .romans 8 33)))
  | .dikaioIsForensic => .means .dikaioo (.usage .paul) .verdict
  | .paulNamesRenewalOtherwise =>
    .also (.occurs .anakainosis titus3_5) <| .also (.occurs .hagiasmos (vs .romans 6 19))
      (.says titus3_5_7 (rl .distinctFrom (wd .anakainosis titus3_5_7) (wd .dikaioo titus3_5_7)))
  | .leastMeaning => .principle .leastMeaning
  | .paulsJustifyDenotesRenewal => .means .dikaioo (.usage .paul) .makeRighteous
  | .justifyingGraceRenews =>
    .holds (rl .inseparableFrom (cn .forgiveness) (cn .sanctification))
  | .augustineReadsJustifyAsMakeRighteous =>
    .also (.glosses .augustine .dikaioo .makeRighteous)
      (.glosses .latinWest .iustificare .makeRighteous)
  | .latinWestReadJustifyAsAChange => .glosses .latinWest .iustificare .makeRighteous
  | .romans4_6_8 =>
    .says rom4_6_8 <| .both (rl .excludedFrom (wd .erga rom4_6_8) (wd .logizomai rom4_6_8))
      (rl .includes (wd .logizomai rom4_6_8) (cn .forgiveness))
  | .logizomaiIsReckoning => .means .logizomai (.passage (rg .romans 4 3 4 11)) .reckoning
  | .countedRighteousnessIsSinNotCounted =>
    .teaches rom4_6_8 (rl .includes (wd .logizomai rom4_6_8) (cn .forgiveness))
  | .christsWorkIsTheWholeGround =>
    .holds (rl .soleGroundOf (cn .christsDeath) (cn .justification))
  | .luke18_9_14TaxCollectorJustified =>
    .says luke18_9_14 <| .both (rl .isA taxCollector (wd .dikaioo (vs .luke 18
    14))) (.not (rl .isA pharisee (wd .dikaioo (vs .luke 18 14))))
  | .luke18JustifiedIsVerdict => .means .dikaioo (.passage (vs .luke 18 14)) .verdict
  | .taxCollectorBringsNoWorks =>
    .teaches luke18_9_14 (rl .excludedFrom (cn .works) (wd .dikaioo (vs .luke 18 14)))
  | .matthew7_21_23DoingTheWill =>
    .says (rg .matthew 7 21 7 23) (rl .necessaryFor (wd .doingTheWill matt7_21) (cn .eternalLife))
  | .matthew7ObedienceIsAGround => .means .doingTheWill (.passage matt7_21) .groundOfEntry
  | .matthew7DoingIncludesBelieving =>
    .means .doingTheWill (.passage matt7_21) .includesBelieving
  | .matthew19_17KeepTheCommandments =>
    .says (rg .matthew 19 16 19 22)
      (rl .necessaryFor (wd .keepingTheCommandments matt19_17) (cn .eternalLife))
  | .matthew19CommandmentsAreTheWayToLife =>
    .means .keepingTheCommandments (.passage matt19_17) .groundOfEntry
  | .matthew19LawExposesInability =>
    .means .keepingTheCommandments (.passage matt19_17) .lawsOwnTerms
  | .baptismCommandedByChrist =>
    .opaque "Matthew 28:19, Acts 2:38: Christ commands baptism with water"
  | .baptismIsInstrumentalCause =>
    .holds (rl .instrumentOf (cn .baptism) (cn .justification))
  | .waterItselfNecessaryForSalvation =>
    .holds <| .both (rl .necessaryFor (cn .baptism) (cn .salvation))
      (.not (rl .sufficientFor (cn .desireForBaptism) (cn .salvation)))
  | .baptismOrItsDesire =>
    .holds (rl .necessaryFor (alt (cn .baptism) (cn .desireForBaptism)) (cn .justification))
  | .desireBringsFruitsWithoutTheSacrament =>
    .holds <| .both (rl .sufficientFor (cn .desireForBaptism) (cn .justification))
      (.not (rl .necessaryFor (cn .baptism) (cn .justification)))
  | .luke23_43ThiefPromisedParadise =>
    .opaque "Luke 23:43: the unbaptised thief promised paradise"
  | .thiefBearsOnTheGospel =>
    .opaque "The thief's case bears on salvation under the Gospel"
  | .acts8WaterThenSpirit => .says (rg .acts 8 14 8 17) (rl .precedes (cn .baptism) (cn .spirit))
  | .acts10SpiritThenWater => .says (rg .acts 10 44 10 48) (rl .precedes (cn .spirit) (cn .baptism))
  | .godNotBoundToWater => .holds (.not (rl .boundTo (cn .spirit) (cn .baptism)))
  | .john3_5WaterAndSpirit =>
    .says john3_5 <| .both (rl .necessaryFor (wd .hydor john3_5) (cn .eternalLife))
      (rl .necessaryFor (cn .spirit) (cn .eternalLife))
  | .john3_5RequiresWaterBaptism =>
    .teaches john3_5 (rl .necessaryFor (cn .baptism) (cn .eternalLife))
  | .john3_5WaterIsBaptism => .means .hydor (.passage john3_5) .baptismalWater
  | .john3_5WaterIsNaturalBirth => .means .hydor (.passage john3_5) .naturalBirth
  | .john3_5WaterIsEzekielsCleansing => .means .hydor (.passage john3_5) .ezekielsCleansing
  | .john3_5WaterIsTheSpiritsCleansing => .means .hydor (.passage john3_5) .spiritsCleansing
  | .matthew3_11SpiritAndFire => .occurs .pyr matt3_11
  | .fireIsJudgment => .means .pyr (.passage matt3_11) .judgment
  | .fireIsPurification => .means .pyr (.passage matt3_11) .purification
  | .fireIsPentecost => .means .pyr (.passage matt3_11) .pentecost
  | .james2FaithWithoutWorksIsDead =>
    .says james2_14_26 (.not (rl .sufficientFor (wd .pistis james2_14_26) (wd .sozo james2_14_26)))
  | .james2JustifiedByWorks =>
    .says james2_21_25 (rl .saidBy (wd .erga james2_21_25) (wd .dikaioo james2_21_25))
  | .dikaioIsDeclarativeOutsidePaul =>
    .also (.means .dikaioo (.passage (vs .matthew 11 19)) .showRighteous)
      (.means .dikaioo (.passage (vs .deuteronomy 25 1)) .verdict)
  | .jamesJustifyDenotesIncrease => .means .dikaioo (.usage .james) .makeRighteous
  | .jamesFaithAloneIsDeadFaith => .means .pistis (.passage james2_24) .mereAssent
  | .reformedFaithIsNoDeadFaith => .denied (.means .pistis (.usage .reformed) .mereAssent)
  | .jamesFaithIsNotReformedFaith =>
    .denied (.sameSense .pistis (.passage james2_24) (.usage .reformed))
  | .scriptureTeachesIncreaseOfJustification =>
    .holds (rl .growsThrough (cn .justification) (cn .worksOfFaith))
  | .worksCauseIncreaseOfJustification =>
    .holds (rl .groundOf (cn .worksOfFaith) (cn .increaseOfJustification))
  | .rev22_11BeJustifiedStill => .occurs .dikaioo rev22_11
  | .rev22_11GreekDoRighteousness => .denied (.occurs .dikaioo rev22_11)
  | .sir18_22BeJustifiedToDeath =>
    .says sir18_22 (rl .growsThrough (wd .dikaioo sir18_22) (cn .worksOfFaith))
  | .sir18_22GreekIsAVow =>
    .denied (.says sir18_22 (rl .growsThrough (wd .dikaioo sir18_22) (cn .worksOfFaith)))
  | .ephesians2_10CreatedForGoodWorks =>
    .says (rg .ephesians 2 8 2 10) (rl .fruitOf (wd .erga (vs .ephesians 2 10)) (cn .grace))
  | .james2_18ShowFaithByWorks =>
    .says (rg .james 2 18 2 22)
      (rl .fruitOf (wd .erga (vs .james 2 18)) (wd .pistis (vs .james 2 18)))
  | .romans6_22FruitToSanctification =>
    .says (vs .romans 6 22) (rl .growsThrough (cn .sanctification) (cn .worksOfFaith))
  | .luke17_10UnworthyServants =>
    .says (vs .luke 17 10) (.not (rl .merits (cn .works) (cn .eternalLife)))
  | .vulgateFreeFromDoctrinalError =>
    .opaque "The Vulgate is free from error in faith and morals; its authenticity is juridical"
  | .trentQuotesTheVulgateJuridically =>
    .opaque "Trent quotes the Vulgate's two verses as juridically authentic"
  | .doctrineToBeConfirmedFromOriginals =>
    .opaque "A doctrine taught from the Vulgate is to be confirmed from the originals"
  | .latinTextsConfirmedFromOriginals =>
    .opaque "Revelation 22:11 and Sirach 18:22 confirm the increase from the originals"
  | .originalTextDecides =>
    .opaque "What the original text does not say, a translation does not establish"
  | .jamesUsesDikaioAsPaul =>
    .also (.sameSense .dikaioo (.passage james2_24) (.usage .paul)) <|
      .also (.sameSense .dikaioo (.passage james2_21_25) (.usage .paul))
        (.sameSense .dikaioo (.usage .james) (.usage .paul))
  | .firstPeter2_5AcceptableThroughChrist =>
    .opaque "Spiritual sacrifices are acceptable to God through Jesus Christ (1 Pet 2:5)"
  | .rewardRenderedToMerits => .holds (rl .merits (cn .works) (cn .eternalLife))
  | .rewardTextsPromiseReward =>
    .opaque "God rewards the labor of believers (1 Cor 15:58; Heb 6:10; 10:35; 2 Tim 4:8)"
  | .inheritanceBySonship =>
    .opaque "The justified are heirs of eternal life as children (Rom 8:17; Gal 4:7; Tit 3:7)"
  | .colossians3_24InheritanceTheReward =>
    .opaque "The inheritance is received from the Lord as the reward (Col 3:24)"
  | .paulsInheritanceVersesNameNoWorks =>
    .opaque "Where Paul speaks of inheritance, works are never named; law only against promise"
  | .john4_14FountainToEternalLife =>
    .opaque "The water Christ gives becomes a fountain springing up to eternal life (John 4:14)"
  | .romans6_23GiftIsEternalLife => .isAlso .charisma romansGift .zoe romansLife
  | .giftOfLifeIsAlsoAPayoff => .isAlso .charisma romansGift .opsonion romansPayoff
  | .giftOfLifeIsNoPayoff => .denied (.isAlso .charisma romansGift .opsonion romansPayoff)
  | .justificationHasDegrees =>
    .opaque "Justification has degrees: the justified are still further justified"
  | .deut25_1JudgesAcquitOrCondemn =>
    .opaque "Judges acquit the innocent and condemn the guilty (Deut 25:1; Prov 17:15)"
  | .verdictAdmitsNoDegrees => .opaque "A verdict acquits or condemns, and has no degrees"
  | .gen15_6AbramBelieved =>
    .opaque "Abram believed the LORD, and he counted it to him as righteousness (Gen 15:6)"
  | .gen15_17GodAlonePasses =>
    .opaque "Abram asleep, a fire pot and a torch pass between the pieces (Gen 15:12, 17)"
  | .romans4_10BeforeCircumcision =>
    .says (vs .romans 4 10) (rl .precedes (wd .logizomai (vs .romans 4 10)) (cn .circumcision))
  | .gen15CovenantIsGodsOathAlone =>
    .opaque "The covenant of Genesis 15 binds God alone, by an oath on himself"
  | .abrahamCountedRighteousWithoutWorks =>
    .opaque "Abraham was counted righteous on believing, with no work as a condition"
  | .gen22_16BecauseYouObeyed =>
    .opaque "Abraham is blessed because he obeyed (Gen 22:16–18; 26:5)"
  | .grantRewardsPastLoyalty =>
    .opaque "A royal grant rewarded loyalty already shown (Weinfeld)"
  | .abrahamsGrantRewardsHisObedience =>
    .opaque "The grant to Abraham rewarded his obedience (Gen 22:18; 26:5)"
  | .aqedahBlessingAugmentedForObedience =>
    .opaque "The blessing of Gen 22:16–18 was augmented because of Abraham's obedience"
  | .aqedahOathMeritedByObedience =>
    .opaque "The oath of Gen 22:16–18 was merited by the binding of Isaac (Hahn)"
  | .titus3_7UsesDikaioAsPaul => .sameSense .dikaioo (.passage titus3_5_7) (.usage .paul)
  | .romans4CountKeepsItsSense =>
    .also (.sameSense .logizomai (.passage rom4_4_5) (.passage rom4_6_8)) <|
      .also (.sameSense .logizomai (.passage rom4_4_5) (.passage (rg .romans 4 3 4 11)))
        (.sameSense .logizomai (.passage rom4_6_8) (.passage (rg .romans 4 3 4 11)))
  | .paulsWordsKeepTheirSense =>
    .also (.sameSense .dikaioo (.passage rom3_28) (.passage gal2_16)) <|
      .also (.sameSense .ergaNomou (.passage rom3_28) (.passage gal2_16)) <|
        .also (.sameSense .ergaNomou (.passage rom3_28) (.usage .paul))
          (.sameSense .ergaNomou (.passage gal2_16) (.usage .paul))
  | .latinWordBearsPaulsSense => .bears .iustificare (.usage .latinWest) .dikaioo (.usage .paul)
  | .romans4WorksKeepsItsSense => .sameSense .erga (.passage rom4_4_5) (.passage rom4_6_8)
  | .johnBelievingKeepsItsSense =>
    .also (.sameSense .pisteuo (.passage john6_29) (.passage john3_16)) <|
      .also (.sameSense .pisteuo (.passage john6_29) (.passage john3_18a))
        (.sameSense .pisteuo (.passage john3_16) (.passage john3_18a))
  | .jamesUsesDikaioAsOutsidePaul =>
    .also (.sameSense .dikaioo (.passage james2_21_25) (.passage (vs .matthew 11 19))) <|
      .also (.sameSense .dikaioo (.passage james2_21_25) (.passage (vs .deuteronomy 25 1))) <|
        .also (.sameSense .dikaioo (.usage .james) (.passage (vs .matthew 11 19)))
          (.sameSense .dikaioo (.usage .james) (.passage (vs .deuteronomy 25 1)))
  | .jamesKeepsHisWordsThroughTheParagraph =>
    .also (.sameSense .erga (.passage james2_24) (.passage james2_21_25)) <|
      .also (.sameSense .dikaioo (.passage james2_24) (.passage james2_21_25)) <|
        .also (.sameSense .dikaioo (.passage james2_24) (.usage .james))
          (.sameSense .dikaioo (.passage james2_21_25) (.usage .james))
  | .fruitTextsShareFaithAndWorks =>
    .also (.sameSense .pistis (.passage eph2_8_9) (.passage (vs .james 2 18))) <|
      .also (.sameSense .erga (.passage eph2_8_9) (.passage (vs .ephesians 2 10))) <|
        .also (.sameSense .erga (.passage eph2_8_9) (.passage (vs .james 2 18)))
          (.sameSense .erga (.passage (vs .ephesians 2 10)) (.passage (vs .james 2 18)))
  | .augustineGivesBothSenses =>
    .also (.glosses .augustine .dikaioo .makeRighteous) (.glosses .augustine .dikaioo .verdict)
  | .romans5_19ManyMadeRighteous =>
    .occurs .dikaios (vs .romans 5 19)
  | .romans5_19MadeInwardlyRighteous =>
    .means .dikaios (.passage (vs .romans 5 19)) .makeRighteous
  | .romans5_19BearsOnTheVerb =>
    .bears .dikaios (.passage (vs .romans 5 19)) .dikaioo (.usage .paul)
  | .godsVerdictIsEffective => .holds (rl .effects (cn .justification) (cn .sanctification))
  | .romans1_16_17 => .says rom1_16_17 (rl .instrumentOf (wd .pistis rom1_16_17) (cn .salvation))
  | .acts13_39 => .says acts13_39 (rl .instrumentOf (wd .pisteuo acts13_39) (wd .dikaioo acts13_39))
  | .firstCorinthians13_2 => .opaque "1 Corinthians 13:2: all faith without love is nothing"
  | .galatians2_4_5 => .opaque "Galatians 2:4-5: that the truth of the gospel would remain"
  | .galatians5_6 => galatiansFiveSixSays
  | .justifyingFaithIsFormedByCharity =>
    .holds <| .both (rl .formOf (cn .charity) (cn .faith))
      (rl .necessaryFor (cn .charity) (cn .justification))
  | .titus2_14 => .opaque "Titus 2:14: a people zealous for good works"
  | .philippians3_8_9 => .opaque "Philippians 3:8-9: not a righteousness of my own"
  | .restsOnChristsImputedRighteousness =>
    .opaque "before God the believer rests on Christ's righteousness given, not his own"
  | .faithKeepsItsSenseInRomansAndEphesians =>
    .sameSense .pistis (.passage rom3_28) (.passage eph2_8_9)
  | .worksKeepsItsSenseInRomans4And11 => .sameSense .erga (.passage rom4_4_5) (.passage rom11_6)
  | .faithEfficaciousThroughLove =>
    .opaque "the article's words: the justifying faith is efficacious through love"
  | .justifiedHaveAnInherentRighteousness =>
    .opaque "the justified have a righteousness of their own, inherent in them"
  | .romans5_5 => .opaque "Romans 5:5: God's love poured into our hearts"
  | .secondPeter1_4 => .opaque "2 Peter 1:4: participants of the divine nature"
  | .romans6_17_18 => .opaque "Romans 6:17-18: enslaved to righteousness"
  | .firstCorinthians7_22 => .opaque "1 Corinthians 7:22: a slave belonging to Christ"
  | .firstTimothy1_5 => .says (vs .firstTimothy 1 5) (rl .saidBy (cn .faith) (cn .charity))
  | .galatians5_22 => .says (vs .galatians 5 22) (rl .fruitOf (cn .charity) (cn .spirit))
  | .romans3_10 => .opaque "Romans 3:10: no one is righteous, not even one"
  | .psalm143_2 => .opaque "Psalm 143:2: no one living is righteous before you"
  | .fathersWroteFaithAlone =>
    .opaque "Hilary, Basil, Ambrosiaster, Chrysostom, Origen, Bernard, Aquinas: faith alone"
  | .justifiedByFaithWithoutPriorWorks =>
    .opaque "the ungodly are justified by faith alone, as a gift, no prior work earning it"
  | .galatians5_6FaithWorkingThroughLove => galatiansFiveSixSays
  | .romans11_6NoLongerOfWorks =>
    .says rom11_6 (rl .excludedFrom (wd .erga rom11_6) (cn .grace))
  | .james2_17FaithWithoutWorksIsDead => .occurs .pistis (vs .james 2 17)
  | .faithFormedByCharityJustifies => .means .pistis (.passage gal5_6) .formedFaith
  | .loveIsTheFruitOfFaith => .teaches gal5_6 (rl .fruitOf (cn .charity) (cn .faith))
  | .abrahamOfRomans4WasABeliever =>
    .opaque "the Abraham of Romans 4:1–5 already believed and did good works from faith"
  | .paulExcludesOnlyWorksWithoutGrace => .means .erga (.usage .paul) .worksWithoutGrace
  | .romans4_4ExplainsPaulsWorks => .sameSense .erga (.passage rom4_4_5) (.usage .paul)
  | .john6_29WorkIsPaulsWorks => .sameSense .erga (.passage john6_29) (.usage .paul)
  | .energoumeneIsPassive => .parses .energeo galatiansWorking .passive
  | .energoumeneIsMiddle => .parses .energeo galatiansWorking .middle
  | .loveMovesFaith =>
    .also (.holds (rl .moves (wd .agape gal5_6) (wd .pistis gal5_6)))
      (.worksBy .energeo galatiansWorking "ἀγάπη")
  | .faithWorksThroughLove => .holds (rl .worksThrough (wd .pistis gal5_6) (wd .agape gal5_6))
  | .countingWasForTheTesting =>
    .opaque "What was counted at Gen 15:6 was credited for his faithfulness when tested"
  | .abrahamFoundFaithfulWhenTested =>
    .opaque "Abraham found faithful in trial, and it was credited to him (1 Macc 2:52)"
  | .matthew12_32NotForgivenInTheAgeToCome =>
    .opaque "Matthew 12:32: not forgiven, either in this age or in the age to come"
  | .soulsAreCleansedAfterDeath => .holds purgatory
  | .secondSamuel12_13_14ForgivenYetPunished =>
    .opaque "2 Samuel 12:13-14: the Lord forgave David's sin, yet his son would die"
  | .sinTurnsToAMutableGood =>
    .holds (rl .groundOf (cn .turningToAMutableGood) (cn .temporalPunishment))
  | .temporalDebtRemainsAfterForgiveness =>
    .holds (.not (rl .inseparableFrom (cn .forgiveness) (cn .remissionOfTemporalPunishment)))
  | .christsMeritSuperabounds => .holds (rl .isA (cn .meritsOfChrist) (cn .superabundance))
  | .treasuryIsMeritsOfChristAndSaints =>
    .holds <| .both (rl .partOf (cn .meritsOfChrist) (cn .treasuryOfTheChurch))
      (rl .partOf (cn .meritsOfTheSaints) (cn .treasuryOfTheChurch))
  | .christsMeritsWorkGraceWithoutThePope =>
    .holds <| .both (rl .effects (cn .meritsOfChrist) (cn .grace)) <|
      .both (rl .effects (cn .meritsOfTheSaints) (cn .grace))
        (.not (rl .boundTo (cn .grace) (cn .pope)))
  | .matthew4_17Repent => .occurs .metanoeo matt4_17
  | .metanoiaIsAChangeOfHeart => .means .metanoeo (.passage matt4_17) .changeOfMind
  | .matthew4_17MeansSacramentalPenance =>
    .means .metanoeo (.passage matt4_17) .sacramentalPenance
  | .earlyChurchPrayedForTheDead => .opaque "the early church made offerings for the dead"
  | .augustineLeftTheFireOpen =>
    .also (.denied (.heldBy .augustine purgatory)) (.denied (.heldBy .augustine (.not purgatory)))
  | .gregoryTaughtItFromVisions => .heldBy .gregoryTheGreat purgatory
  | .stateAtDeathIsTheStateAtJudgment =>
    .opaque "in whatever state a person leaves this life, so is he presented in judgment"
  | .onlyLightSinsArePurgedAfterDeath =>
    .opaque "only little and very small sins are cleansed after death"
  | .purgingAfterDeathWasMeritedInLife =>
    .opaque "none is cleansed after death who did not merit it by good works in life"
  | .gregoryHeldAFireBeforeJudgment => .heldBy .gregoryTheGreat purgatory
  | .purgatoryIsAncientTeaching => .heldBy .earlyChurch purgatory

/-- Every sola fide atom, in declaration order. -/
def all : List Claim :=
  [ .ephesians2_8_9, .romans3_28, .galatians2_16, .romans4_4_5, .titus3_5
  , .worksOfLawMeansWorksGenerally, .pistisChristouObjective
  , .galatiansOpposesCircumcisionAsRequirement, .acts15_9_11, .acts15YokeIsLawAsCondition
  , .lukeKeepsTheLaw, .ephesiansIsPauline, .titusIsPauline, .romansIsPauline
  , .galatiansIsPauline, .firstPeterIsPetrine
  , .secondPeterIsPetrine, .righteousnessOfGodIsDeliverance, .luke7_50FaithHasSavedYou
  , .sozoIsSoteriological, .luke7_47LoveIsEvidence, .james2TargetsDeadFaith
  , .worksAreFruitNotGround, .james2_24Compatible, .james2_24NotByFaithAlone
  , .scriptureSelfConsistent
  , .justificationByFaithAlone, .faithIsSufficient, .salvationByGrace
  , .salvationNotByWorks, .salvationThroughFaith, .justificationIsForensicOnly
  , .secondTempleCovenantalNomism, .worksMeritIncreaseOfJustification
  , .justificationIncludesSanctification, .justificationDistinctFromSanctification
  , .renewalGrowsThroughGoodWorks, .john6_29WorkIsBelieving, .johnLifeThroughBelieving
  , .john3_36WhoeverDoesNotObey, .obedienceIsSanctification
  , .johannineBelievingIsTrust, .johannineBelievingIsFormedByCharity
  , .gal3_11_12LawIsNotOfFaith, .lawCommandsCharity, .galatians1_6_9
  , .firstCorinthians15_3, .galatians2_21, .galatians5_2_4, .romans8_33_34
  , .dikaioIsForensic, .paulNamesRenewalOtherwise, .leastMeaning
  , .paulsJustifyDenotesRenewal, .justifyingGraceRenews
  , .augustineReadsJustifyAsMakeRighteous, .latinWestReadJustifyAsAChange
  , .romans4_6_8, .logizomaiIsReckoning
  , .countedRighteousnessIsSinNotCounted, .christsWorkIsTheWholeGround
  , .luke18_9_14TaxCollectorJustified, .luke18JustifiedIsVerdict
  , .taxCollectorBringsNoWorks, .matthew7_21_23DoingTheWill, .matthew7ObedienceIsAGround
  , .matthew7DoingIncludesBelieving, .matthew19_17KeepTheCommandments
  , .matthew19CommandmentsAreTheWayToLife, .matthew19LawExposesInability
  , .baptismCommandedByChrist, .baptismIsInstrumentalCause
  , .waterItselfNecessaryForSalvation, .baptismOrItsDesire
  , .desireBringsFruitsWithoutTheSacrament, .luke23_43ThiefPromisedParadise
  , .thiefBearsOnTheGospel, .acts8WaterThenSpirit, .acts10SpiritThenWater
  , .godNotBoundToWater, .john3_5WaterAndSpirit, .john3_5RequiresWaterBaptism
  , .john3_5WaterIsBaptism, .john3_5WaterIsNaturalBirth, .john3_5WaterIsEzekielsCleansing
  , .john3_5WaterIsTheSpiritsCleansing, .matthew3_11SpiritAndFire, .fireIsJudgment
  , .fireIsPurification, .fireIsPentecost, .james2FaithWithoutWorksIsDead
  , .james2JustifiedByWorks, .dikaioIsDeclarativeOutsidePaul, .jamesJustifyDenotesIncrease
  , .jamesFaithAloneIsDeadFaith, .reformedFaithIsNoDeadFaith, .jamesFaithIsNotReformedFaith
  , .scriptureTeachesIncreaseOfJustification, .worksCauseIncreaseOfJustification
  , .rev22_11BeJustifiedStill, .rev22_11GreekDoRighteousness, .sir18_22BeJustifiedToDeath
  , .sir18_22GreekIsAVow, .originalTextDecides, .vulgateFreeFromDoctrinalError
  , .trentQuotesTheVulgateJuridically, .doctrineToBeConfirmedFromOriginals
  , .latinTextsConfirmedFromOriginals, .ephesians2_10CreatedForGoodWorks
  , .james2_18ShowFaithByWorks, .romans6_22FruitToSanctification, .luke17_10UnworthyServants
  , .rewardTextsPromiseReward, .jamesUsesDikaioAsPaul
  , .rewardRenderedToMerits, .firstPeter2_5AcceptableThroughChrist
  , .inheritanceBySonship, .colossians3_24InheritanceTheReward
  , .paulsInheritanceVersesNameNoWorks, .john4_14FountainToEternalLife
  , .romans6_23GiftIsEternalLife, .giftOfLifeIsAlsoAPayoff, .giftOfLifeIsNoPayoff
  , .justificationHasDegrees, .deut25_1JudgesAcquitOrCondemn, .verdictAdmitsNoDegrees
  , .gen15_6AbramBelieved, .gen15_17GodAlonePasses, .romans4_10BeforeCircumcision
  , .gen15CovenantIsGodsOathAlone, .abrahamCountedRighteousWithoutWorks
  , .gen22_16BecauseYouObeyed, .abrahamFoundFaithfulWhenTested, .grantRewardsPastLoyalty
  , .abrahamsGrantRewardsHisObedience, .countingWasForTheTesting
  , .aqedahBlessingAugmentedForObedience, .aqedahOathMeritedByObedience
  , .titus3_7UsesDikaioAsPaul, .romans4CountKeepsItsSense, .augustineGivesBothSenses
  , .paulsWordsKeepTheirSense, .latinWordBearsPaulsSense, .romans4WorksKeepsItsSense
  , .johnBelievingKeepsItsSense, .jamesUsesDikaioAsOutsidePaul
  , .jamesKeepsHisWordsThroughTheParagraph, .fruitTextsShareFaithAndWorks
  , .romans5_19ManyMadeRighteous, .romans5_19MadeInwardlyRighteous
  , .romans5_19BearsOnTheVerb, .godsVerdictIsEffective, .fathersWroteFaithAlone
  , .justifiedByFaithWithoutPriorWorks, .romans1_16_17
  , .acts13_39, .firstCorinthians13_2, .galatians2_4_5, .galatians5_6
  , .justifyingFaithIsFormedByCharity, .titus2_14, .philippians3_8_9
  , .restsOnChristsImputedRighteousness, .faithKeepsItsSenseInRomansAndEphesians
  , .worksKeepsItsSenseInRomans4And11, .faithEfficaciousThroughLove
  , .justifiedHaveAnInherentRighteousness, .romans5_5, .secondPeter1_4, .romans6_17_18
  , .firstCorinthians7_22, .firstTimothy1_5, .galatians5_22, .romans3_10, .psalm143_2
  , .galatians5_6FaithWorkingThroughLove
  , .romans11_6NoLongerOfWorks, .james2_17FaithWithoutWorksIsDead
  , .faithFormedByCharityJustifies, .loveIsTheFruitOfFaith, .abrahamOfRomans4WasABeliever
  , .paulExcludesOnlyWorksWithoutGrace, .romans4_4ExplainsPaulsWorks
  , .john6_29WorkIsPaulsWorks, .energoumeneIsPassive, .energoumeneIsMiddle, .loveMovesFaith
  , .faithWorksThroughLove, .matthew12_32NotForgivenInTheAgeToCome, .soulsAreCleansedAfterDeath
  , .secondSamuel12_13_14ForgivenYetPunished, .sinTurnsToAMutableGood
  , .temporalDebtRemainsAfterForgiveness, .christsMeritSuperabounds
  , .treasuryIsMeritsOfChristAndSaints, .christsMeritsWorkGraceWithoutThePope
  , .matthew4_17Repent, .metanoiaIsAChangeOfHeart, .matthew4_17MeansSacramentalPenance
  , .earlyChurchPrayedForTheDead, .augustineLeftTheFireOpen, .gregoryTaughtItFromVisions
  , .stateAtDeathIsTheStateAtJudgment, .onlyLightSinsArePurgedAfterDeath
  , .purgingAfterDeathWasMeritedInLife, .gregoryHeldAFireBeforeJudgment
  , .purgatoryIsAncientTeaching ]

/-- `all` has every atom. -/
theorem all_complete : ∀ a, a ∈ all := by intro a; cases a <;> decide

/-- `all` has no repeats. -/
theorem all_nodup : all.Nodup := by decide +kernel

/-- What each sola fide atom says. -/
instance meanings : HasMeanings Claim where
  argument := "Sola fide"
  all := all
  means := means
  complete := all_complete

/-- **A hundred and fifty-five of the two hundred and seven are analysed.** The
fifty-two that are not each wait on something the grammar of meanings cannot yet
say: one person or one event as the subject of a claim (Abraham believing, the
thief promised paradise, the tax collector going home justified), a degree or a
"no one" (Romans 3:10), a text's authority (the Vulgate's), a command, a curse, a
reward, an inheritance by sonship or a reward named as one, a time ("in the age
to come"), a practice, the words of the Reformation chapter (a form, an
efficacy, an inherence and a resting on), and three of Gregory the Great's
premises for a fire after death: a person judged in the
state he dies in (a time and a state), light sins as against grave ones (a
measure), and a favour earned in life (merit). The record that Gregory held a
fire before judgment has a meaning, and so does Aquinas's record that the Latin
West read *iustificare* as "make righteous". Trent's "without the laver of
regeneration, or the desire thereof" is read as one alternative held necessary
(`Term.either`), which says nothing of baptism or its desire alone. John 3:36 is
read as the verse says it, believing enough for eternal life and refusing the Son
inconsistent with it, and the Reformed reading of the obedience Matthew 7:21 asks
is read as sanctification, the fruit of faith. -/
theorem coverage_now : HasMeanings.coverage (α := Claim) = (155, 207) := by decide +kernel

/-- **The disputed readings, found from the meanings alone**: δικαιόω ("justify") in Paul;
the believing of John 6:29; doing the will in Matthew 7; keeping the
commandments in Matthew 19; the water of John 3:5, four ways; the fire of
Matthew 3:11, three ways. Fifteen readings at six places; each pair is counted
in both orders, so twenty-six ordered pairs. -/
theorem contested_length : (HasMeanings.contested (α := Claim)).length = 28 := by decide

/-- **Thirty claims turn on δικαιόω ("justify")**: six Pauline texts that use it
or name renewal beside it; the forensic reading of Paul's word, the renewal
reading, Augustine's gloss, and the two senses he gives; that Titus 3:5–7 uses
it in Paul's sense; that Romans 5:19's "righteous" bears on it; that it keeps
one sense in Romans 3:28 and Galatians 2:16; that the Latin *iustificare* bears
its sense; the verdict the tax collector of Luke 18 bringing no works, and that
he, not the Pharisee, went home justified; James 2:21–25, James 2:24, and
whether 2:24 is compatible with Paul; the word outside Paul, Trent's reading of
James's word, the claim that James's word is Paul's, the claim that it is the
word as used outside Paul, and that it keeps one sense through James 2:21–25;
Revelation 22:11 and Sirach 18:22, each in the Latin and in the Greek; and Acts
13:39, where everyone who believes is justified. -/
theorem about_dikaioo : (HasMeanings.about (α := Claim) .dikaioo).length = 30 := by decide

/-- The sola fide exclusions, as the joins below list them. -/
def exclusionList : List (Claim × Claim) :=
    [ (.james2_24Compatible, .jamesUsesDikaioAsPaul)
    , (.justificationByFaithAlone, .baptismIsInstrumentalCause)
    , (.justificationIsForensicOnly, .justificationIncludesSanctification)
    , (.rev22_11BeJustifiedStill, .rev22_11GreekDoRighteousness)
    , (.sir18_22BeJustifiedToDeath, .sir18_22GreekIsAVow)
    , (.giftOfLifeIsAlsoAPayoff, .giftOfLifeIsNoPayoff)
    , (.energoumeneIsPassive, .energoumeneIsMiddle)
    , (.loveMovesFaith, .faithWorksThroughLove) ]

/-- The exclusions are exactly what the meanings contain. -/
theorem exclusionList_eq : exclusionList = HasMeanings.exclusions (α := Claim) := by
  decide +kernel

/-- The sola fide entailments, as the joins below list them. -/
def entailmentList : List (Claim × Claim) :=
    [ (.augustineReadsJustifyAsMakeRighteous, .latinWestReadJustifyAsAChange) ]

/-- **A record joined to the claim it records.** Augustine's reading of
"justify", which says that he and the Latin West after him read the word as
"make righteous", entails the record of the Latin West's reading in Aquinas's
own words; the record says less, since it says nothing of Augustine, so the
entailment runs one way. The entailments are exactly what the meanings contain. -/
theorem entailmentList_eq : entailmentList = HasMeanings.entailments (α := Claim) := by
  decide +kernel

/-- **The sola fide joins**: each pair of claims whose meanings exclude each
other, read for what their words mean (`Testimony.Ontology.shared`). Every
credibility check holds `a → ¬b` for each, as background
(`Testimony.Logic.Dissent`), for a dissent on either side.

- That James 2:24 is compatible with Paul, which says James's δικαιόω ("justify") has not
  Paul's sense, excludes that it has.
- That faith is the only means by which justification is received excludes
  Trent's baptism as its instrumental cause: the only means of a thing is a
  means of it, and nothing else is (`Testimony.Ontology.Relations.onlyMeans`).
- That justification includes the remission of sins and *not* sanctification
  excludes that it includes both. The denial was always in the meaning; the
  meanings were read, before, only for denials of a whole claim.
- Trent's Latin Revelation 22:11 and Sirach 18:22 exclude the Greek of each,
  which says the word is not there.
- Aquinas's reading that the gift of Romans 6:23 is also a payoff excludes
  Calvin's that it is not: the one denies the other in so many words.
- That ἐνεργουμένη ("working" or "made operative") in Galatians 5:6 is passive excludes that it is
  middle: a word has one voice (`Testimony.Ontology.Voice.oneVoice`).
- That love moves faith in Galatians 5:6 excludes that faith works through love
  as its means: what works through a means moves it, and what moves a thing is
  not moved by it (`Testimony.Ontology.Relations.meansIsMoved`,
  `movingRunsOneWay`).

Augustine's reading of "justify" entails the record of the Latin West's reading
in Aquinas. Two pairs of atoms are each one statement under two names. The first
is `galatians5_6`, cited where the Reformation's voices argue from the verse, and
`galatians5_6FaithWorkingThroughLove`, cited in the chapter on faith and charity:
both say what Galatians 5:6 says in its own words. The second is Chemnitz's
claim that Gregory the Great taught purgatory from visions and the record of what
Gregory wrote in *Dialogues* IV.39: both mean that Gregory held it. They stay two
claims because they rest on different sources, Chemnitz's report and Gregory's
own words, and the fallacy checks need the second to bear out the first. Whoever
holds one of a pair holds the other, and every dispute holds that both ways. No other
claim's meaning entails another's. The atom type keeps these claims apart; their
meanings join them. The lists are proved to be exactly what the meanings contain.

Disputes hold them too, so every named reading a dispute is checked against
respects them: where a reading is otherwise silent on a pair, it denies the
claim its world does not hold — Paul's verb as renewal, the Latin of the two
verses, James's word as Paul's, baptism as the instrument, justification as
renewal, the gift of Romans 6:23 as a payoff, the passive of Galatians 5:6, love
as what moves faith — and holds the other. -/
instance joins : HasJoins Claim where
  exclusions := exclusionList
  exclusions_pinned := exclusionList_eq
  entailments := entailmentList
  entailments_pinned := entailmentList_eq
  sameStatements :=
    [ (.galatians5_6, .galatians5_6FaithWorkingThroughLove)
    , (.gregoryTaughtItFromVisions, .gregoryHeldAFireBeforeJudgment) ]

open Testimony.Logic in
/-- **The postulates, written out**: `a → ¬b` for each exclusion, `a → b` for
each entailment, and both ways for each statement under two names. Proofs over the
argument's packages unfold to this list, so a named reading must satisfy it. -/
@[solaFideDefs] theorem postulates_eq :
    (HasPostulates.postulates : List (Formula Claim)) =
      [ p .james2_24Compatible ➝ notP .jamesUsesDikaioAsPaul
      , p .justificationByFaithAlone ➝ notP .baptismIsInstrumentalCause
      , p .justificationIsForensicOnly ➝ notP .justificationIncludesSanctification
      , p .rev22_11BeJustifiedStill ➝ notP .rev22_11GreekDoRighteousness
      , p .sir18_22BeJustifiedToDeath ➝ notP .sir18_22GreekIsAVow
      , p .giftOfLifeIsAlsoAPayoff ➝ notP .giftOfLifeIsNoPayoff
      , p .energoumeneIsPassive ➝ notP .energoumeneIsMiddle
      , p .loveMovesFaith ➝ notP .faithWorksThroughLove
      , p .augustineReadsJustifyAsMakeRighteous ➝ p .latinWestReadJustifyAsAChange
      , p .galatians5_6 ➝ p .galatians5_6FaithWorkingThroughLove
      , p .galatians5_6FaithWorkingThroughLove ➝ p .galatians5_6
      , p .gregoryTaughtItFromVisions ➝ p .gregoryHeldAFireBeforeJudgment
      , p .gregoryHeldAFireBeforeJudgment ➝ p .gregoryTaughtItFromVisions ] :=
  rfl

attribute [solaFideDefs] Testimony.Logic.ArgumentPackage.held

end TestimonyArguments.Meanings.SolaFide
