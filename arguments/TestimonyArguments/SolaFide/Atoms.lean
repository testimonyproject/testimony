import TestimonyArguments.Attr
import Testimony.Logic.Notation
import Testimony.Scripture

/-!
# TestimonyArguments.SolaFide.Atoms — the claims

Every claim the chapters use is listed here once, with the number every formula
calls it by: the verses, the disputed readings of them, who wrote the disputed
letters, what the rival positions hold, the premises that answer James, and the
three parts of the conclusion. The table gives each claim's kind, who holds it
and how firmly, and the sources that carry it. Behind the table, each claim's
own description, and the reasoning for each source and rating, are kept for a
reader who wants to check one.
-/

namespace TestimonyArguments.SolaFide

open Testimony

open Testimony Testimony.Bib Testimony.Logic Testimony.Scripture

/-- The atomic claims this argument is built from. -/
inductive Claim
  /-- Ephesians 2:8–9 teaches that salvation is by grace through faith, not of
  works, so that no one may boast. -/
  | ephesians2_8_9
  /-- Romans 3:28 teaches that a person is justified by faith apart from works
  of the law. -/
  | romans3_28
  /-- Galatians 2:16 teaches that no one is justified by works of the law. -/
  | galatians2_16
  /-- Romans 4:4–5 contrasts wages owed to a worker with a gift reckoned to one
  who does not work but believes. -/
  | romans4_4_5
  /-- Titus 3:5 teaches that God saved us not by works done in righteousness. -/
  | titus3_5
  /-- Paul's "works of the law" (ἔργα νόμου) means human works in general, and not
  only the practices that marked Jews off from gentiles. **The first disputed
  reading in Paul's strand.** -/
  | worksOfLawMeansWorksGenerally
  /-- "Faith of Christ" (πίστις Χριστοῦ) in Galatians 2:16, and at Romans 3:22 and
  Philippians 3:9, means our faith *in* Christ, and not Christ's own
  faithfulness. Grammarians call the first an objective genitive and the second
  a subjective one. **The second disputed reading in Paul's strand.** It is what
  makes the believer's faith, and not only the exclusion of works, part of what
  Galatians 2:16 says. -/
  | pistisChristouObjective
  /-- Galatians is written against requiring believers to be circumcised, in
  addition to believing, as a condition of justification (Galatians 2:3–5,
  5:2–4). -/
  | galatiansOpposesCircumcisionAsRequirement
  /-- Acts 15:9–11 — at the Jerusalem council, answering the demand that
  gentile believers be circumcised and keep the law of Moses (15:1, 15:5), Peter
  says that God cleansed their hearts by faith, and that "we believe that we
  will be saved through the grace of the Lord Jesus, just as they will". -/
  | acts15_9_11
  /-- The yoke Peter refuses at Acts 15:10, one "that neither our fathers nor we
  have been able to bear", is the law as a whole taken as a condition of
  salvation, and not only Israel's marks of belonging. **The disputed reading in
  Peter's strand.** -/
  | acts15YokeIsLawAsCondition
  /-- Acts 15:20–21 and 21:20–24. The council's decree lays on gentile believers
  part of what the law of Moses requires, and the Jewish believers in Jerusalem
  are "all zealous for the law". This is Jervell's reason for reading Luke as
  holding to the law. -/
  | lukeKeepsTheLaw
  /-- Ephesians was written by Paul. -/
  | ephesiansIsPauline
  /-- Titus was written by Paul. -/
  | titusIsPauline
  /-- Romans was written by Paul. The letter opens with his name (1:1), and
  nearly every reader, Fitzmyer and Moo among them, takes it as his. The claim is
  rated `disputed` all the same, because Nina Livesey (*The Letters of Paul in
  their Roman Literary Context*, 2024) grants that the letter names Paul and reads
  it as written in his name in the second century. It is what lets a reading of
  Paul's usage as a whole bear on a verse of Romans. -/
  | romansIsPauline
  /-- Galatians was written by Paul. The letter opens with his name (1:1); Moo
  writes that his authorship "has been acknowledged and never seriously
  challenged" (*Galatians*, p. 1). It was challenged, by Rudolf Steck in 1888 and
  by Livesey in 2024, so the claim is rated `disputed`, as `romansIsPauline` is.
  It lets a reading of Paul's usage bear on a verse of Galatians. -/
  | galatiansIsPauline
  /-- 1 Peter was written by the apostle Peter. -/
  | firstPeterIsPetrine
  /-- 2 Peter was written by the apostle Peter. -/
  | secondPeterIsPetrine
  /-- "The righteousness of God" (δικαιοσύνη θεοῦ) in Romans names God's act of
  rescuing the world in Christ, and not a standing given to those who meet the
  condition of faith. The apocalyptic reading (Martyn, Campbell). -/
  | righteousnessOfGodIsDeliverance
  /-- Luke 7:50 — Jesus tells the woman who anointed Him, "your faith has saved
  you", immediately after declaring her sins forgiven. -/
  | luke7_50FaithHasSavedYou
  /-- "Saved" (σῴζω) at Luke 7:50 means saved from sin, and not healed of an
  illness. **The reading of the word that Luke's strand needs.** -/
  | sozoIsSoteriological
  /-- Luke 7:47, "her sins, which are many, are forgiven—for she loved much": her
  love is the evidence of her forgiveness, not its cause. The rest of the verse
  ("he who is forgiven little, loves little") and the parable of the two debtors
  (7:41–43) put the forgiveness first and the love after it. This is the
  Reformed answer to reading 7:47 as salvation by love. -/
  | luke7_47LoveIsEvidence
  /-- James 2:14–26 is aimed at a barren faith, mere assent, which "even the demons"
  have (2:19), and not at Paul's teaching on justification. -/
  | james2TargetsDeadFaith
  /-- Good works are the fruit and evidence of saving faith, not a ground of
  justification. -/
  | worksAreFruitNotGround
  /-- James 2:24 does not contradict Paul: the two use "justify" and "faith" in
  different senses. -/
  | james2_24Compatible
  /-- James 2:24: "You see that a person is justified by works and not by faith
  alone." This is what the verse says, in its own words. What its "justified"
  and "faith" mean is the question `james2_24Compatible` answers. -/
  | james2_24NotByFaithAlone
  /-- Scripture does not contradict itself. -/
  | scriptureSelfConsistent
  /-- Justification is by faith alone. -/
  | justificationByFaithAlone
  /-- Faith is sufficient: whoever believes is saved. This is weaker than faith
  alone. It says that faith saves, not that nothing else is a condition. It is
  all that Luke 7:50 and Peter at Jerusalem say. -/
  | faithIsSufficient
  /-- Salvation is by grace: a gift, not wages owed. **First part of the
  conclusion.** -/
  | salvationByGrace
  /-- Salvation is not by works: no work, however done, is its ground. **Second part
  of the conclusion**, and the one Trent denies, because it holds good works done
  in grace to be "a cause of the increase" of justification, and not "merely the
  fruits and signs of Justification obtained" (Session VI, canon 24). -/
  | salvationNotByWorks
  /-- Salvation is received through faith: faith is the means by which it is
  received. **Third part of the conclusion**, and the one the apocalyptic
  reading does not reach. -/
  | salvationThroughFaith
  /-- Justification is a verdict and nothing more ("forensic only"): God pardons,
  and counts Christ's righteousness to the believer. It is not righteousness
  poured into the person. This is the Reformed account of what justification
  *is*. Trent denies it, condemning justification "by the sole imputation of the
  justice of Christ, or by the sole remission of sins, to the exclusion of the
  grace and the charity" poured into the heart (Session VI, canon 11). The Finnish
  reading of Luther denies it too, because in faith Christ Himself is present and
  is the believer's righteousness (Mannermaa, *Christ Present in Faith*). -/
  | justificationIsForensicOnly
  /-- Judaism in Paul's day held that one enters the covenant by grace and stays in
  it by obedience. Sanders named this *covenantal nomism*. -/
  | secondTempleCovenantalNomism
  /-- Works done in grace merit an increase of justification. Trent's claim. -/
  | worksMeritIncreaseOfJustification
  /-- Justification is "not remission of sins merely, but also the sanctification
  and renewal of the inward man". **Trent's definition of what justification
  is.** Its objection to "not by works" follows from it. -/
  | justificationIncludesSanctification
  /-- Justification and sanctification cannot be separated and are not the same
  thing. Justification is God's pardon and acceptance. Sanctification is the
  renewal that follows. **The Reformed distinction**, which Trent's definition
  denies, because for the council justification is itself "the sanctification
  and renewal of the inward man" (Session VI, ch. 7). -/
  | justificationDistinctFromSanctification
  /-- The inward renewal of the justified grows as they do good works in grace. Both
  sides accept this. Trent calls the growth an increase of justification, and
  the Reformed call it sanctification. -/
  | renewalGrowsThroughGoodWorks
  /-- John 6:28–29 — asked what they must do to be doing the works of God, Jesus
  answers: "This is the work of God, that you believe in him whom he has sent."
  -/
  | john6_29WorkIsBelieving
  /-- John 3:16–18, 3:36, 5:24 and 20:31 — eternal life, and passing out of
  judgement, through believing in the Son. -/
  | johnLifeThroughBelieving
  /-- John 3:36 — "The one who believes in the Son has eternal life. The one who
  rejects the Son will not see life, but God's wrath remains on him." The opposite
  of believing is put, in Greek, as not obeying (ὁ ἀπειθῶν, "rejects" in the NET,
  "does not obey" in the LSB). Every reader here
  grants the wording. -/
  | john3_36WhoeverDoesNotObey
  /-- The obedience John 3:36 sets beside believing, and the doing of the
  Father's will in Matthew 7:21, are sanctification: the inward and outward life
  of good works that follows faith as its fruit and evidence. They are
  necessary, and they are not the ground or basis of justification. **The
  Reformed answer to Chrysostom.** -/
  | obedienceIsSanctification
  /-- The believing of John 6:29 is trust in Christ, which brings nothing to God and
  receives righteousness from Him. Calvin calls it a "passive work". **The
  disputed reading in John's strand.** -/
  | johannineBelievingIsTrust
  /-- The believing of John 6:29, believing *in* him as the goal one moves toward,
  is faith made alive by love ("formed by charity"), the source of good works.
  Aquinas's reading, and the rival to Calvin's. Trent describes justifying faith
  the same way (Session VI, ch. 7). -/
  | johannineBelievingIsFormedByCharity
  /-- Galatians 3:11–12 — no one is justified before God by the law; and the law
  is not of faith, for "the one who does them shall live by them". -/
  | gal3_11_12LawIsNotOfFaith
  /-- Love of God and neighbour is what the law commands (Deuteronomy 6:5; the two
  great commandments). Both sides accept this: Luther argues from it, and
  Aquinas would not deny it. -/
  | lawCommandsCharity
  /-- Galatians 1:6–9 says that whoever preaches a gospel contrary to the one
  received — even an angel from heaven — is accursed. -/
  | galatians1_6_9
  /-- 1 Corinthians 15:3 says that Christ died for our sins in accordance with the
  Scriptures: the gospel Paul received and delivered, "of first importance". -/
  | firstCorinthians15_3
  /-- Galatians 2:21 says that if righteousness were through the law, then Christ
  died for no purpose. -/
  | galatians2_21
  /-- Galatians 5:2–4 says that if you accept circumcision, Christ will be of no
  advantage to you; you who would be justified by the law are severed from
  Christ. -/
  | galatians5_2_4
  /-- Romans 8:33–34 says: it is God who justifies — who is to condemn? -/
  | romans8_33_34
  /-- In Paul, "justify" (δικαιόω) is a courtroom word: to declare righteous, to
  give a verdict. Its opposite is to condemn, as in Deuteronomy 25:1 and Romans
  8:33–34. **The premise about the word.** It says what the word means, and no
  more: that it does not *also* mean to make a person good is what the line on
  Paul's word argues from it, and is not part of it. -/
  | dikaioIsForensic
  /-- Paul has words of his own for renewal: "renewal" (ἀνακαίνωσις ("renewing"); Titus 3:5,
  Romans 12:2) and "sanctification" (ἁγιασμός; Romans 6:19, 22). He sets them
  beside "justify" and not inside it: "the washing of the new birth and the
  renewing of the Holy Spirit … since we have been justified by his grace" (Titus
  3:5–7); "you
  were washed, you were sanctified, you were justified" (1 Corinthians 6:11). -/
  | paulNamesRenewalOtherwise
  /-- A word adds to a passage the least meaning its context requires. One use of it
  does not carry everything the word can mean elsewhere, or everything the
  doctrine it is used for contains. This is Joos's rule of least meaning, and
  the mistake it guards against is what Barr called "illegitimate totality
  transfer". Silva applies both to the words of the New Testament. **The rule
  for reading a word.** -/
  | leastMeaning
  /-- Paul's word "justify" (δικαιόω) itself means the renewal of the inward person,
  and not only the verdict: to be justified, in Paul's sense of the word, is to
  be made inwardly just. This is Trent's definition, **read as a claim about
  Paul's word**. -/
  | paulsJustifyDenotesRenewal
  /-- When God justifies, He also renews. Pardon and the renewal of the inward
  person are given together and are not to be separated. This is Trent's
  definition, **read as a claim about what God does**. Stated this way, it is
  what the *Joint Declaration* confesses and what Calvin grants. -/
  | justifyingGraceRenews
  /-- Augustine explains Paul's "being justified" as "being made righteous": "by
  Him, of course, who justifies the ungodly man, that he may become a godly one"
  (*On the Spirit and the Letter* 26.45). The Latin West read "justify"
  (*iustificare*) that way after him. This is a claim about what Augustine wrote
  and what the tradition received, not about what Paul meant. -/
  | augustineReadsJustifyAsMakeRighteous
  /-- Aquinas, writing in the Latin West eight centuries after Augustine, takes
  justification as a change in the one justified: "justification implies a
  transmutation from the state of injustice to the aforesaid state of justice"
  (*Summa theologiae* I–II q. 113 a. 1). So the Latin West read "justify"
  (*iustificare*) as "make righteous", in words of its own and not only
  Augustine's. A claim about what the tradition held, recorded from one of its
  own teachers, not about what Paul meant. -/
  | latinWestReadJustifyAsAChange
  /-- Romans 4:6–8 says that David speaks of the blessing of the one to whom God
  counts righteousness apart from works: "Blessed are those whose lawless deeds
  are forgiven, and whose sins are covered; blessed is the man against whom the
  Lord will not count his sin." -/
  | romans4_6_8
  /-- "Count" (λογίζομαι) in Romans 4:3–11 is the language of an account: to credit
  something to someone. The worker's pay "is not credited due to grace but
  due to obligation" (4:4); the one who does not work has faith "credited as
  righteousness" (4:5). -/
  | logizomaiIsReckoning
  /-- In Romans 4:6–8 Paul explains "God counts righteousness apart from works" by
  the psalm he quotes: lawless deeds forgiven, sins covered, sin not counted. So
  the righteousness counted to the ungodly is described, in Paul's own argument,
  as sin not counted. -/
  | countedRighteousnessIsSinNotCounted
  /-- Christ's death for our sins is the whole ground of justification. Nothing
  added to it completes it, and to add a ground is to preach another gospel.
  **Paul's gospel, as Galatians is read here.** -/
  | christsWorkIsTheWholeGround
  /-- Luke 18:9–14 — the Pharisee lists his fasting and his tithes; the tax
  collector stands far off, beats his breast, and prays "God, be merciful to me,
  a sinner"; and Jesus says that he, "rather than the other", went down to his
  house justified. -/
  | luke18_9_14TaxCollectorJustified
  /-- "Justified" (δεδικαιωμένος) at Luke 18:14 is God's verdict: the tax collector
  goes home accepted as righteous before God. This is what the word means in
  Jesus' own parable, whatever else God gives with the verdict. -/
  | luke18JustifiedIsVerdict
  /-- The tax collector brings no works that merit anything, only a humble and
  contrite plea for mercy. The Pharisee's works (18:11–12) do not justify him.
  The tax collector's humility is in the text, and this claim does not deny it:
  it says what he brings, not what his humility is. -/
  | taxCollectorBringsNoWorks
  /-- Matthew 7:21–23. Not everyone who says "Lord, Lord" enters the kingdom, but
  the one who does the will of the Father. To those who prophesied and did
  mighty works in his name: "I never knew you". The test at the judgement is
  doing the Father's will, not profession or mighty works. The passage does not
  mention faith. -/
  | matthew7_21_23DoingTheWill
  /-- **The Catholic reading of Matthew 7:21–23**: the passage condemns
  professing without obeying, and doing the Father's will is a condition of
  entering the kingdom in its own right, not only the fruit of faith. -/
  | matthew7ObedienceIsAGround
  /-- **The Reformed reading of Matthew 7:21–23**: to do the Father's will
  includes believing in Christ, and "I never knew you" means He never counted
  them His own — no union with Him by faith, whatever they did in His name. -/
  | matthew7DoingIncludesBelieving
  /-- Matthew 19:16–22 — asked what good deed he must do to have eternal life,
  Jesus tells the young man "If you would enter life, keep the commandments";
  told to sell what he has and follow, he goes away sorrowful. Trent quotes
  19:17 (Session VI, ch. 7). -/
  | matthew19_17KeepTheCommandments
  /-- **The Catholic reading of Matthew 19:17**: keeping the commandments is the
  way to life — "God's commandments show man the path of life and they lead to
  it" (*Veritatis Splendor* 12) — possible only by grace. -/
  | matthew19CommandmentsAreTheWayToLife
  /-- **The Reformed reading of Matthew 19:17**: Christ answers on the law's own
  terms, what the righteousness of works requires, so that the young man, seeing
  he has not kept it, may turn to faith. Calvin: "this reply of Christ is
  legal". -/
  | matthew19LawExposesInability
  -- Baptism. Each sense of the word is its own atom — water, the Spirit, and
  -- "fire" — so that no argument can pass from one to another unnoticed.
  /-- **Water.** Christ commands baptism with water: "baptizing them in the name
  of the Father and the Son and the Holy Spirit" (Matthew 28:19); "Repent, and
  each one of you be baptized" (Acts 2:38). His ordinance, not a commandment of men. -/
  | baptismCommandedByChrist
  /-- Water baptism is the instrumental cause of justification: "the
  instrumental cause is the sacrament of baptism, which is the sacrament of
  faith" (Trent, Session VI, ch. 7). Trent's claim, as a claim about what
  justifies. -/
  | baptismIsInstrumentalCause
  /-- The washing itself is necessary for salvation: desire for baptism may
  justify, but whoever dies without the water is not saved — not the
  catechumen who dies desiring it. Feeney's reading: "It is now: Baptism of
  Water, or damnation!" -/
  | waterItselfNecessaryForSalvation
  /-- Justification "cannot be effected, without the laver of regeneration, or
  the desire thereof" (Trent, Session VI, ch. 4). Trent's own qualification. -/
  | baptismOrItsDesire
  /-- Where only the desire for baptism is present, it "brings about the fruits
  of Baptism without being a sacrament" (Catechism 1258): what justifies then
  is not the washing. Rome's own teaching. -/
  | desireBringsFruitsWithoutTheSacrament
  /-- Luke 23:43 — to the thief on the cross, unbaptised, "Truly, I say to you,
  today you will be with me in paradise". -/
  | luke23_43ThiefPromisedParadise
  /-- The thief's case bears on salvation under the Gospel, and not only on the time
  before baptism was commanded. The argument from the thief needs this.
  Augustine holds it, and Aquinas quotes him. A reader who holds that the
  washing itself is necessary for salvation must deny it. -/
  | thiefBearsOnTheGospel
  /-- **The Spirit.** Acts 8:14–17 — the Samaritans, baptized in Jesus' name,
  receive the Spirit afterwards, when Peter and John lay hands on them. -/
  | acts8WaterThenSpirit
  /-- Acts 10:44–48 — the Spirit falls on Cornelius's household while Peter is
  still speaking, and they are baptized afterwards. -/
  | acts10SpiritThenWater
  /-- God is not bound to water baptism: He gives the Spirit before it and after it.
  "God has bound salvation to the sacrament of Baptism, but he himself is not
  bound by his sacraments" (Catechism 1257). Both sides accept this. -/
  | godNotBoundToWater
  /-- John 3:5 — "unless one is born of water and the Spirit, he cannot enter the
  kingdom of God". -/
  | john3_5WaterAndSpirit
  /-- John 3:5 requires water baptism for entry into the kingdom. Trent: whoever
  "wrests, to some sort of metaphor" these words is anathema (Session VII, On
  Baptism, canon 2). -/
  | john3_5RequiresWaterBaptism
  /-- The water of John 3:5 is baptismal water. -/
  | john3_5WaterIsBaptism
  /-- The water of John 3:5 is natural birth — the waters of the womb — set
  beside birth from the Spirit. -/
  | john3_5WaterIsNaturalBirth
  /-- The water of John 3:5 is the cleansing promised in Ezekiel 36:25–27 — clean
  water sprinkled, and a new spirit put within — and not Christian baptism. -/
  | john3_5WaterIsEzekielsCleansing
  /-- The water of John 3:5 is the Spirit's own cleansing: "water and Spirit" name
  one thing. Calvin: "this water is the Spirit who cleanseth us anew". -/
  | john3_5WaterIsTheSpiritsCleansing
  /-- **Fire.** Matthew 3:11 (Luke 3:16) — "he will baptize you with the Holy
  Spirit and fire". What the fire is, the text does not say. -/
  | matthew3_11SpiritAndFire
  /-- The fire of Matthew 3:11 is judgment: the chaff burned with unquenchable
  fire (3:12). -/
  | fireIsJudgment
  /-- The fire of Matthew 3:11 is purification: the Spirit takes away our
  pollution as fire purifies gold. -/
  | fireIsPurification
  /-- The fire of Matthew 3:11 is Pentecost: "tongues spreading out like a fire"
  (Acts 2:3). -/
  | fireIsPentecost
  -- James, and the increase of justification. See `SolaFide.James`.
  /-- James 2:14–26 — faith that has no works cannot save (2:14); "faith, if
  it does not have works, is dead being by itself" (2:17); "faith without works is
  dead" (2:26). What the text says. -/
  | james2FaithWithoutWorksIsDead
  /-- James 2:21–25 — Abraham "justified by works when he offered Isaac his
  son" (Genesis 22), by which the Scripture (Genesis 15:6), spoken years before,
  was "fulfilled" (2:23); Rahab "justified by works" when she received the
  messengers (2:25). What the text says. -/
  | james2JustifiedByWorks
  /-- Outside Paul, "justify" (δικαιόω) declares, acquits or vindicates. The judges
  "shall exonerate the innocent but condemn the guilty" (Deuteronomy 25:1), where
  the Greek Old Testament has δικαιόω ("justify") for "exonerate". "Wisdom is
  vindicated by her deeds" (Matthew 11:19; "vindicated" translates δικαιόω
  ("justify"), and "deeds" translates ἔργα ("works"), the word James uses for
  "works"): shown to be in the right by what she does. It does
  not mean making a person inwardly righteous. **The premise about the word, for
  James.** -/
  | dikaioIsDeclarativeOutsidePaul
  /-- James's "justified by works" (δικαιόω ("justify"); 2:21, 24, 25) means the increase of the
  justice already received: being made more just. **The Catholic reading of
  James's word**, which is Trent's (Session VI, ch. 10). On it, James 2:24
  teaches the increase of justification. -/
  | jamesJustifyDenotesIncrease
  /-- The "faith alone" that James 2:24 denies justifies is the faith of 2:14–26:
  faith apart from works, which James calls dead (2:17, 2:26). -/
  | jamesFaithAloneIsDeadFaith
  /-- The faith the Reformers say alone justifies is "no dead faith, but worketh
  by love": "the alone instrument of justification: yet is it not alone in the
  person justified" (Westminster XI.2). What the formula *sola fide* means, in
  its framers' words. -/
  | reformedFaithIsNoDeadFaith
  /-- "Faith" in James 2:24's "not by faith alone" is not the faith of the
  Reformers' *sola fide*: the phrase James denies is not the formula they
  affirm. -/
  | jamesFaithIsNotReformedFaith
  /-- Scripture teaches that the justice received increases by good works — an
  **increase of justification** (Trent, Session VI, ch. 10; canon 24). -/
  | scriptureTeachesIncreaseOfJustification
  /-- Good works done in grace are a cause of the increase of justification, and not
  merely its fruits and signs (Trent, Session VI, canon 24). **The Catholic
  reading of what works do.** It is a claim about God's verdict, not about a
  word. -/
  | worksCauseIncreaseOfJustification
  /-- The text of Revelation 22:11 — what its inspired author wrote — says "He that
  is just, let him be justified still" (the Vulgate's *iustificetur adhuc*).
  Trent's "as it is written" (Session VI, ch. 10), read as a claim about the
  inspired text. -/
  | rev22_11BeJustifiedStill
  /-- The Greek text of Revelation 22:11, as the critical editions print it, says
  "let the righteous still do righteousness" (δικαιοσύνην ποιησάτω ἔτι): it has
  no "be justified". -/
  | rev22_11GreekDoRighteousness
  /-- The text of Sirach 18:22 — what its inspired author wrote — says "Be not
  afraid to be justified even to death" (the Vulgate's verse). Trent's "as it is
  written", read as a claim about the inspired text. -/
  | sir18_22BeJustifiedToDeath
  /-- Sirach 18:22, in the Greek, is about paying a vow promptly. It says "let
  nothing hinder you from paying a vow in due time, and do not wait until death
  to be justified" (καὶ μὴ μείνῃς ἕως θανάτου δικαιωθῆναι), which the Catholic
  Church's own translation renders "do not wait until death to fulfill them". It
  has the verb "to be justified", where the Vulgate has "be not afraid" and "pray
  always". -/
  | sir18_22GreekIsAVow
  /-- The original text, "written by the inspired author himself, has more authority
  and greater weight than any even the very best translation" (Pius XII, *Divino
  Afflante Spiritu* §16). So a reading the original lacks is not the inspired
  author's word. Westminster says the same of the originals, which are
  "authentical" and to which the Church is "finally to appeal" (I.8). **The
  principle about texts.** -/
  | originalTextDecides
  /-- The Vulgate, "in the sense in which the Church has understood and
  understands it", is "free from any error whatsoever in matters of faith and
  morals", and "may be quoted safely and without fear of error in disputations";
  its authenticity is "not ... primarily ... critical, but rather ... juridical"
  (*Divino Afflante Spiritu* §21, on Trent's Session IV). -/
  | vulgateFreeFromDoctrinalError
  /-- Trent's "as it is written" at Revelation 22:11 and Sirach 18:22 quotes the
  Vulgate as the Church's approved text: a reading free from error in faith, to
  be used in teaching, rather than as what the inspired authors wrote.
  This is Trent's citation, **read as Pius XII reads Trent's decree on the
  Vulgate**. -/
  | trentQuotesTheVulgateJuridically
  /-- A doctrine taught from the Vulgate is to be confirmed from the original
  texts: its authority "by no means prevents — nay rather today it almost
  demands — ... the corroboration and confirmation of this same doctrine by the
  original texts" (*Divino Afflante Spiritu* §22). -/
  | doctrineToBeConfirmedFromOriginals
  /-- Revelation 22:11 and Sirach 18:22 confirm, from the original texts, the
  increase of justification Trent quotes them for. -/
  | latinTextsConfirmedFromOriginals
  -- The Westminster Assembly's proof texts for works as fruit (XVI.2, XVI.5).
  /-- Ephesians 2:10 — "we are his creative work, having been created in Christ Jesus
  for good works that God prepared beforehand so we can do them", following "it
  is not from works, so that no one can boast" (2:9). -/
  | ephesians2_10CreatedForGoodWorks
  /-- James 2:18, 22 — "I will show you my faith by my works"; "faith was active
  along with his works, and faith was completed by his works". -/
  | james2_18ShowFaithByWorks
  /-- Romans 6:22 — "the fruit you get leads to sanctification and its end,
  eternal life". -/
  | romans6_22FruitToSanctification
  /-- Luke 17:10 — "when you have done all that you were commanded, say, 'We are
  unworthy servants; we have only done what was our duty.'" -/
  | luke17_10UnworthyServants
  -- The texts Trent cites for the reward of good works (Session VI, ch. 16).
  /-- 1 Corinthians 15:58, Hebrews 6:10, Hebrews 10:35 and 2 Timothy 4:8 — "in
  the Lord your labor is not in vain"; "God is not unjust so as to overlook your
  work"; "your confidence, which has a great reward"; "the crown of
  righteousness, which the Lord, the righteous judge, will award to me". -/
  | rewardTextsPromiseReward
  /-- James's "justify" (δικαιόω) has the sense Paul's has. The "justified" of James
  2:24 is the justification of Romans and Galatians, and not a second use of the
  word meaning "shown to be right". -/
  | jamesUsesDikaioAsPaul
  /-- The reward God renders to the good works of the justified is rendered to
  them as merits: by those works they "have truly merited eternal life" (Trent,
  Session VI, ch. 16; canon 32). -/
  | rewardRenderedToMerits
  /-- Romans 8:17, Galatians 4:7 and Titus 3:7 — "if children, then heirs"; "if you
  are a son, then you are also an heir through God"; "since we have been justified
  by his grace, we become heirs with the confident expectation of eternal life". -/
  | inheritanceBySonship
  /-- Colossians 3:24 — "you will receive your inheritance from the Lord as the
  reward". -/
  | colossians3_24InheritanceTheReward
  /-- In the eighteen verses where Paul uses a word for inheritance, the word for
  "works" never stands; "law" stands in three, each time set against the
  promise. -/
  | paulsInheritanceVersesNameNoWorks
  /-- John 4:14 — "the water that I will give him will become in him a fountain of
  water springing up to eternal life". -/
  | john4_14FountainToEternalLife
  /-- Romans 6:23 — "the payoff (ὀψώνιον) of sin is death, but (δέ) the gift
  (χάρισμα) of God is eternal life". -/
  | romans6_23GiftIsEternalLife
  /-- The gift of eternal life in Romans 6:23 is also a payoff for work: eternal
  life is given to works done in grace "as a price" for them, merited
  condignly (Aquinas, I-II q.114 a.1, a.3). -/
  | giftOfLifeIsAlsoAPayoff
  /-- The gift of eternal life in Romans 6:23 is not a payoff: "death is due to the
  deserts of men, but life was treasured up solely in the mercy of God" (Calvin,
  *Institutes* III.xiv.21). -/
  | giftOfLifeIsNoPayoff
  /-- 1 Peter 2:5 — "a holy priesthood, to offer spiritual sacrifices acceptable to
  God through Jesus Christ". -/
  | firstPeter2_5AcceptableThroughChrist
  -- Whether justification has degrees: a verdict, and Trent's increase.
  /-- Justification admits of more and less: the justified "increase in that
  justice which they have received ... and are still further justified"
  (Trent, Session VI, ch. 10). **What Trent's increase of justification
  requires.** -/
  | justificationHasDegrees
  /-- Deuteronomy 25:1 and Proverbs 17:15 — "the judges decide between them,
  acquitting the innocent and condemning the guilty"; "He who justifies the
  wicked and he who condemns the righteous are both alike an abomination to the
  LORD". -/
  | deut25_1JudgesAcquitOrCondemn
  /-- A verdict acquits or condemns, and has no degrees: one is not more or less
  acquitted. **The courtroom reading of "justify"**, applied to the verdict
  itself. -/
  | verdictAdmitsNoDegrees
  -- Abraham, counted righteous: Genesis 15, and the reading tied to Genesis 22.
  /-- Genesis 15:6 — "And he believed the LORD, and he counted it to him as
  righteousness." -/
  | gen15_6AbramBelieved
  /-- Genesis 15:12, 17 — "a deep sleep fell on Abram"; "a smoking fire pot and a
  flaming torch passed between these pieces". Only the fire and the torch pass
  between the pieces; Abram is asleep. -/
  | gen15_17GodAlonePasses
  /-- Romans 4:10 — "How then was it counted to him? Was it before or after he
  had been circumcised? It was not after, but before he was circumcised." -/
  | romans4_10BeforeCircumcision
  /-- The covenant of Genesis 15 binds God alone: He alone passes between the
  pieces, as one who swears an oath on his own life (compare Jeremiah 34:18), and
  "he swore by himself" (Hebrews 6:13). **The Reformed reading of the
  ritual.** -/
  | gen15CovenantIsGodsOathAlone
  /-- Abraham was counted righteous on believing, and nothing he did was a
  condition of it. **The Reformed conclusion from Genesis 15.** -/
  | abrahamCountedRighteousWithoutWorks
  /-- Genesis 22:16–18 and 26:5 — "because you have done this and have not
  withheld your son"; "because Abraham obeyed my voice and kept my charge, my
  commandments, my statutes, and my laws". -/
  | gen22_16BecauseYouObeyed
  /-- 1 Maccabees 2:52 and Sirach 44:20, in the NABRE — "Was not Abraham found
  faithful in trial, and it was credited to him as righteousness?"; "when tested
  was found loyal". Two Jewish writings of the second century before Christ,
  which tie the counting of Genesis 15:6 to Abraham's testing in Genesis 22. -/
  | abrahamFoundFaithfulWhenTested
  /-- A royal grant in the ancient Near East was "a reward for loyalty and good
  deeds already performed" (Weinfeld). -/
  | grantRewardsPastLoyalty
  /-- The grant God made to Abraham rewarded his obedience: "because you have
  obeyed me" (Genesis 22:18; 26:5). **Weinfeld's reading of Abraham's
  covenant.** -/
  | abrahamsGrantRewardsHisObedience
  /-- The righteousness counted to Abraham at Genesis 15:6 was credited for his
  faithfulness when he was tested in Genesis 22. **The reading 1 Maccabees 2:52
  gives Genesis 15:6.** -/
  | countingWasForTheTesting
  /-- The blessing sworn in Genesis 22:16–18 was augmented because of Abraham's
  obedience: "Contingent upon his obedience, every aspect of the earlier promises
  to Abraham is now 'augmented and guaranteed'" (Kuruvilla). -/
  | aqedahBlessingAugmentedForObedience
  /-- The covenant oath of Genesis 22:16–18, to bless the nations through
  Abraham's seed, was merited by the binding of Isaac (Hahn). -/
  | aqedahOathMeritedByObedience
  /-- Titus 3:5–7 uses "justified" (δικαιόω) in the sense Paul's letters give it:
  "being justified by his grace" is the verdict sense, set beside "the washing
  of regeneration and renewal of the Holy Spirit". The line on Paul's word
  draws on Titus 3:5–7 for Paul's usage, and so needs this. -/
  | titus3_7UsesDikaioAsPaul
  /-- "Count" (λογίζομαι) keeps one sense through Romans 4:3–11: the same in 4:4–5,
  where faith is "counted as righteousness", and in 4:6–8, where the Lord "will
  not count his sin". Paul joins Genesis 15:6 and Psalm 32:2 by the word they share, and his
  explanation of the one by the other needs the word to keep its sense. -/
  | romans4CountKeepsItsSense
  /-- Paul's "justify" (δικαιόω) and "works of the law" (ἔργα νόμου) keep one
  sense between Romans 3:28 and Galatians 2:16, and as Paul uses them
  generally. The Pauline strand sets the two verses together and reads the
  phrase as Paul's usage, so it needs this. -/
  | paulsWordsKeepTheirSense
  /-- The Latin *iustificare*, as the Latin West read it ("to be made just"),
  bears the sense of Paul's Greek δικαιόω ("justify"). Trent's reading of Paul's word goes
  from Augustine's Latin gloss to the Greek, and so needs this. -/
  | latinWordBearsPaulsSense
  /-- "Works" (ἔργα) keeps one sense from Romans 4:4–5, the one who works and the
  one who does not, to 4:6–8, righteousness "apart from works". -/
  | romans4WorksKeepsItsSense
  /-- "Believe" (πιστεύω) keeps one sense between John 6:29, "that you believe in
  him whom he has sent", and "whoever believes in him" in John 3:16 and 3:18. All
  three have the same Greek construction, "believe into" (πιστεύειν εἰς). The
  claim is not made of 3:18's "believed in the name", which Origen reads as a
  lesser faith than believing in him. -/
  | johnBelievingKeepsItsSense
  /-- James uses "justify" (δικαιόω) in 2:21–25 in the sense it has outside Paul,
  to declare, acquit or vindicate, as at Matthew 11:19 and Deuteronomy 25:1. -/
  | jamesUsesDikaioAsOutsidePaul
  /-- Through James 2:21–25, "justify" (δικαιόω) and "works" (ἔργα) keep one
  sense: in 2:24 as in Abraham's case and Rahab's (2:21, 25). The word
  "justify" occurs in James only in these verses. -/
  | jamesKeepsHisWordsThroughTheParagraph
  /-- "Faith" and "works" in James 2:18, "I will show you my faith by my works",
  are the faith of Ephesians 2:8 and the works of 2:9–10: the works excluded as
  the ground, and the good works God prepared, one word for one kind of deed. -/
  | fruitTextsShareFaithAndWorks
  /-- Augustine gives both senses of "being justified": "being made righteous",
  and, as a second way of taking it, "deemed, or reckoned as just" (*On the
  Spirit and the Letter* 26.45). A claim about what Augustine wrote. -/
  | augustineGivesBothSenses
  /-- Romans 5:19 says: "through the obedience of the one man the many will be
  made righteous" (δίκαιοι κατασταθήσονται). The word is the adjective "righteous"
  (δίκαιος), with the verb "appoint" or "constitute" (καθίστημι), and not the verb
  "justify". A claim about the text, not about what "made righteous" means. -/
  | romans5_19ManyMadeRighteous
  /-- In Romans 5:19, "made righteous" means made righteous within: the many "will
  really be righteous", as Ziesler, who reads the verb "justify" otherwise, holds,
  and Fitzmyer with him. A reading of the verse, which Hodge and Calvin deny.
  Hodge's reason is the verb: καθίστημι ("constitute" or "make") "never, in the New Testament, means
  to make, in the sense of effecting, or causing a person or thing, to be in its
  character or nature other than it was before" (*Romans*, p. 271). Calvin's is
  that we could not be made righteous by Christ's obedience "were it not that we
  are deemed righteous in the sight of God in him and not in ourselves"
  (*Institutes* III.xi.4). -/
  | romans5_19MadeInwardlyRighteous
  /-- The adjective "righteous" (δίκαιος) in Romans 5:19 bears on Paul's verb
  "justify" (δικαιόω): what "made righteous" means there is what the verb means
  in Paul. Fitzmyer's reading needs this, since 5:19 has the adjective and not
  the verb, and it is what Ziesler denies, because the word in 5:19 is
  "righteous" (δίκαιοι) and not "justify" (*The Meaning of Righteousness in
  Paul*, p. 199). -/
  | romans5_19BearsOnTheVerb
  /-- God's verdict is effective: in declaring the sinner righteous, God makes him
  righteous. "Not only a forensic effect, but as forensic also an 'effective'
  meaning" (Kertelge, quoted by Fitzmyer). A claim about what God's declaration
  does. -/
  | godsVerdictIsEffective
  /-- Romans 1:16–17: the gospel is God's power for salvation to everyone who
  believes, for in it God's righteousness is revealed, "from faith to faith", as
  it is written, "the righteous by faith will live". -/
  | romans1_16_17
  /-- Acts 13:39: by Jesus everyone who believes is justified from everything
  from which the law of Moses could not justify. Paul preaching at Pisidian
  Antioch, as Luke reports him. -/
  | acts13_39
  /-- 1 Corinthians 13:2: though one has all faith, so as to remove mountains, and
  has not love, he is nothing. -/
  | firstCorinthians13_2
  /-- Galatians 2:4–5: Paul did not yield to the false brothers for a moment,
  "so that the truth of the gospel would remain" with the Galatians. -/
  | galatians2_4_5
  /-- Galatians 5:6: in Christ Jesus neither circumcision nor uncircumcision
  counts for anything, but faith working through love. -/
  | galatians5_6
  /-- The faith that justifies is faith formed by love (*fides caritate
  formata*): faith justifies as love gives it life, and not without it. The
  schoolmen's reading of Galatians 5:6, which the Confutation of 1530 holds and
  Luther denies. -/
  | justifyingFaithIsFormedByCharity
  /-- Titus 2:14: Christ gave Himself for us to redeem us and to purify for
  Himself a people of His own, zealous for good works. -/
  | titus2_14
  /-- Philippians 3:8–9: Paul counts everything loss, to be found in Christ, not
  having a righteousness of his own from the law, but the righteousness from God
  that comes through faith in Christ. -/
  | philippians3_8_9
  /-- Before God the believer rests on the righteousness of Christ, given and
  counted to him, and not on the righteousness worked in him, which is begun and
  imperfect. The double righteousness of Regensburg (1541) and Contarini. -/
  | restsOnChristsImputedRighteousness
  /-- "Faith" (πίστις) keeps one sense between Romans 3:28 and Ephesians 2:8–9.
  The *Apology* sets the two verses together as one argument for faith alone, so
  it needs this. -/
  | faithKeepsItsSenseInRomansAndEphesians
  /-- "Works" (ἔργα) keeps one sense between Romans 4:4–5 and Romans 11:6.
  Zwingli sets the two together as one argument that salvation is not of works,
  so he needs this. -/
  | worksKeepsItsSenseInRomans4And11
  /-- The Regensburg article's own words, May 1541: "the justifying faith is that
  faith which is efficacious through love" (col. 200). A claim about what the
  article says, before it is read either way. -/
  | faithEfficaciousThroughLove
  /-- The justified have a righteousness of their own, inherent in them, by which
  they begin to be righteous, beside Christ's righteousness given to them.
  Contarini's "double righteousness" (1541). -/
  | justifiedHaveAnInherentRighteousness
  /-- Romans 5:5: God's love has been poured into our hearts through the Holy
  Spirit. -/
  | romans5_5
  /-- 2 Peter 1:4: that through His promises we may become participants of the
  divine nature. -/
  | secondPeter1_4
  /-- Romans 6:17–18: those who were slaves of sin have become obedient from the
  heart, and, set free from sin, have become enslaved to righteousness. -/
  | romans6_17_18
  /-- 1 Corinthians 7:22: whoever was free when called is a slave belonging to
  Christ. -/
  | firstCorinthians7_22
  /-- 1 Timothy 1:5: the aim of the instruction is love that comes from a pure
  heart, a good conscience, and sincere faith. -/
  | firstTimothy1_5
  /-- Galatians 5:22: the fruit of the Spirit is love. -/
  | galatians5_22
  /-- Romans 3:10: "There is no one who is righteous, not even one." -/
  | romans3_10
  /-- Psalm 143:2: "no one living is righteous before you." -/
  | psalm143_2
  /-- Before Trent, readers of Paul in the East and the West wrote that the
  ungodly are justified by faith alone: Hilary of Poitiers ("faith alone
  justifies"), Basil of Caesarea, Ambrosiaster ("justified by faith alone, a gift
  of God"), Chrysostom, Origen in Rufinus's Latin, Bernard of Clairvaux and
  Thomas Aquinas. A claim about what they wrote, not about what they meant by it. -/
  | fathersWroteFaithAlone
  /-- God justifies the ungodly by faith alone, as a gift, and no work that comes
  before faith earns it. -/
  | justifiedByFaithWithoutPriorWorks
  /-- Galatians 5:6 says that in Christ Jesus neither circumcision nor
  uncircumcision carries any weight, "the only thing that matters is faith working through
  love". -/
  | galatians5_6FaithWorkingThroughLove
  /-- Romans 11:6 says that if the remnant is chosen by grace, "it is no longer on
  the basis of works; otherwise grace would no longer be grace". -/
  | romans11_6NoLongerOfWorks
  /-- James 2:17 and 2:26 say that faith without works is dead. -/
  | james2_17FaithWithoutWorksIsDead
  /-- The faith that justifies is faith formed by charity: in Galatians 5:6 the
  faith that counts is the faith that works through love. -/
  | faithFormedByCharityJustifies
  /-- The love of Galatians 5:6 is the fruit of faith, not a second thing that
  justifies with it. -/
  | loveIsTheFruitOfFaith
  /-- The Abraham whom Paul says was not justified by works (Romans 4:1–5) was
  already a believer, doing good works from faith. -/
  | abrahamOfRomans4WasABeliever
  /-- The works Paul excludes from justification are works done without grace,
  before faith, by the will's own strength, and not works done from faith. -/
  | paulExcludesOnlyWorksWithoutGrace
  /-- "Works" (ἔργα) in Romans 4:4–5 has the sense Paul gives the word wherever he
  excludes works from justification: there the Apostle himself explains what he
  means by it. -/
  | romans4_4ExplainsPaulsWorks
  /-- "Work" in John 6:29, where believing is "the work of God", has the sense
  Paul gives "works" when he excludes works from justification. -/
  | john6_29WorkIsPaulsWorks
  /-- In Galatians 5:6 the participle ἐνεργουμένη, "working", is passive: faith is
  the one worked on, made to work. -/
  | energoumeneIsPassive
  /-- In Galatians 5:6 the participle ἐνεργουμένη, "working", is middle: faith is
  the one at work. -/
  | energoumeneIsMiddle
  /-- In Galatians 5:6 love moves faith: faith works because, and as, love moves
  it, as the soul gives the body its life and moves it. -/
  | loveMovesFaith
  /-- In Galatians 5:6 faith works through love as its means: faith is the one at
  work, and love is how it works. -/
  | faithWorksThroughLove
  /-- Matthew 12:32 says that whoever speaks against the Holy Spirit "will not be
  forgiven, either in this age or in the age to come". -/
  | matthew12_32NotForgivenInTheAgeToCome
  /-- The souls of the penitent who die before they have made satisfaction for
  their sins are cleansed after death by cleansing pains, before the judgment:
  the doctrine of purgatory. -/
  | soulsAreCleansedAfterDeath
  /-- 2 Samuel 12:13–14 says that the Lord forgave David's sin, and that the son
  born to him would nonetheless die. -/
  | secondSamuel12_13_14ForgivenYetPunished
  /-- Sin turns the sinner from God, the unchangeable good, and also, inordinately,
  to a changeable good, and the second turning, being finite, incurs a debt of
  punishment that is not eternal. -/
  | sinTurnsToAMutableGood
  /-- When God forgives the guilt of sin, a debt of temporal punishment may
  remain. -/
  | temporalDebtRemainsAfterForgiveness
  /-- Christ shed far more of His blood than the one drop that, by its union with
  the Word, would have sufficed to redeem the whole human race. -/
  | christsMeritSuperabounds
  /-- The treasure from which the pope grants indulgences, remitting temporal
  punishment, is the merits of Christ and of the saints. -/
  | treasuryIsMeritsOfChristAndSaints
  /-- The merits of Christ and the saints always work grace for the inner man, and
  the cross, death and hell for the outward man, even without the pope. -/
  | christsMeritsWorkGraceWithoutThePope
  /-- Matthew 4:17 says that Jesus began to preach "Repent, for the kingdom of
  heaven is near!" (μετανοεῖτε, "repent"). -/
  | matthew4_17Repent
  /-- The Greek μετανοέω, "repent", as Matthew 4:17 uses it, means a change of
  mind and heart, a "coming to one's senses", not an act done. -/
  | metanoiaIsAChangeOfHeart
  /-- The repentance Jesus calls for in Matthew 4:17 is the sacramental penance of
  confession and satisfaction that the priests administer. -/
  | matthew4_17MeansSacramentalPenance
  /-- The church prayed and made offerings for the dead from the early third
  century. -/
  | earlyChurchPrayedForTheDead
  /-- Augustine left it an open question whether some believers pass through a
  cleansing fire after death. -/
  | augustineLeftTheFireOpen
  /-- Gregory the Great was the first to write that a cleansing fire before the
  judgment "must be believed", and he set it among accounts of souls seen and
  heard after death. -/
  | gregoryTaughtItFromVisions
  /-- In whatever state a person leaves this life, in that state he is presented in
  judgment before God, as the texts on the day of salvation and the grave say
  (John 12:35; Isaiah 49:8 with 2 Corinthians 6:2; Ecclesiastes 9:10). The rule
  Gregory states before his exception. -/
  | stateAtDeathIsTheStateAtJudgment
  /-- Only little and very small sins are cleansed after death, such as daily idle
  talk and immoderate laughter, and not the greater sins. Gregory's limit. -/
  | onlyLightSinsArePurgedAfterDeath
  /-- None is cleansed after death, even of the least sins, unless in his lifetime
  he deserved by good works to find that favour there. Gregory's condition. -/
  | purgingAfterDeathWasMeritedInLife
  /-- Gregory the Great held that "before the day of judgment there is a Purgatory
  fire for certain small sins" (*Dialogues* IV.39): what Gregory held, in his own
  words, so that a line which attributes the view to him can be checked against
  it. -/
  | gregoryHeldAFireBeforeJudgment
  /-- The doctrine of purgatory belongs to the church's faith from the beginning,
  held at first in vaguer forms and stated more fully as time went on. -/
  | purgatoryIsAncientTeaching
deriving DecidableEq, Repr

end TestimonyArguments.SolaFide
