import TestimonyArguments.Trinity.Atoms
import TestimonyArguments.Works
import Testimony.Variants.Units

/-!
# TestimonyArguments.Trinity.Sources — citation and classification for every atom

Every claim must name a source, or the encoding will not build (`cite`). Each
reading is cited to a source that holds it. Each step's rating is cited to a
reader who accepts the claims it starts from (its grounds) and still denies
where it ends, or says that no such reader was found after a search for one.
-/

namespace TestimonyArguments.Trinity

open Testimony

open Testimony Testimony.Bib Testimony.Logic

/-- A text, as Scripture states it. -/
private def text (refs : List ScriptureCitation) : Source :=
  { primary := .scripture refs
  , tradition := .christianHistoricalGrammatical
  , confidence := .consensus }

/-- LST §3, "The Triune God". The renderer adds the section sign. -/
def lstOnTheTriuneGod : Locus := .sectionRef "3, The Triune God"

/-- Aquinas on whether the Spirit proceeds from the Son. -/
def aquinasOnTheSon : Locus := .sectionRef "I, q. 36, a. 2"

/-- Florence's definition of the procession. -/
def florenceOnTheProcession : Locus := .sectionRef "Florence, Session 6 (1439), Laetentur caeli"

/-! ### Ratings for inference steps -/

/-- **The step from the texts to a relation between the Spirit and the Son is
well supported.** LST draws it: the texts "establish a real relation of the
Spirit to both Father and Son". It was audited for a reader who grants the
texts and denies that the Spirit is related to the Son, and none was found. The
Eastern readers affirm the relation in their own terms. Photius grants that the
Spirit is the "Spirit of His Son" (Galatians 4:6), "because He is in the Son"
and of one substance with him. Staniloae writes that "in the East, it is not
denied that at the origin of the sending of the Spirit by the Son there is a
special eternal relationship between the Son and the Spirit". What they deny is
that the relation is one of origin, and the claim the step delivers does not
say that it is. -/
def onTheRelation : Source :=
  { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
  , supporting :=
      [ .work photiusMystagogy .whole, .work vischerSpiritOfGod (.page 178)
      , .work aquinasSumma aquinasOnTheSon ]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **The step from John 16:14 is rated `disputed`, conservatively.** Aquinas
holds it (reply to objection 1). The Eastern readers reject its conclusion by
denying a ground: that what the Spirit takes from the Son is his being, and not
what he declares. No reader was sought who grants that ground and still denies
the Filioque, so the step is not rated above the bottom. -/
def onTheReceiving : Source :=
  { primary := .work aquinasSumma aquinasOnTheSon
  , supporting := [.work photiusMystagogy .whole]
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- **The step from mission to origin is disputed.** Its grounds are that the
Son sends the Spirit, that the Spirit is named for him, and that the sending
rests on an eternal relation of the Spirit to the Son. Three readers grant all
three and deny that the Spirit is from the Son. Moltmann holds that "there must be an
inner-trinitarian basis for the temporal sending of the Spirit through Christ",
and that the Spirit "receives from the Father his own perfect divine existence
(hypostasis), and obtains from the Son his relational form". Bobrinskoy speaks
of the Spirit "resting on the Son from all eternity". Staniloae, following
Gregory of Cyprus: "though the Spirit's manifestation is by the Son, his coming
into existence is not by the Son". Aquinas reaches origin from the relation
because "there cannot be in God any relations opposed to each other, except
relations of origin" (I, q. 36, a. 2). He does not hold that every sending
shows origin: a person sent proceeds from the sender when the sender is
"designated as the principle of the person sent" (I, q. 43, a. 8). -/
def onTheMission : Source :=
  { primary := .work vischerSpiritOfGod (.pages 165 169)
  , supporting :=
      [ .work vischerSpiritOfGod (.page 144), .work vischerSpiritOfGod (.pages 183 184)
      , .work aquinasSumma (.sectionRef "I, q. 43, a. 8") ]
  , tradition := .easternOrthodox
  , confidence := .disputed }

/-- **The step from distinction is well supported, with the premise it needs
written in.** Aquinas argues that "if He were not from Him, He could in no wise
be personally distinguished from Him", because the persons are distinguished
"only by the relations" and only opposed relations distinguish. It was audited
for a reader who grants that, and that the Son is not from the Spirit, and
still denies the Filioque, and none was found. Its rejecters deny a ground.
Scotus denies that only opposed relations distinguish: a relation, he says,
"distinguishes not only from the opposite relation but also from any disparate
relation" (*Ordinatio* I, d. 11, q. 2), though he holds the Filioque on other
grounds. Gregory of Nazianzus names each person by "the very fact of being
Unbegotten or Begotten, or Proceeding" (*Oration* 31.9), which distinguishes the
Son and the Spirit by their relations to the Father. Neither Scotus nor Gregory
is yet in this library's bibliography, so the rating cites Aquinas alone. -/
def onTheOpposition : Source :=
  { primary := .work aquinasSumma aquinasOnTheSon
  , tradition := .romanCatholic
  , confidence := .wellSupported }

/-- **The Eastern step from John 15:26 is rated `disputed`, conservatively.**
Photius holds it. The Western readers reject its conclusion by denying a
ground: that the verse, naming the Father, names the whole of the Spirit's
source. Augustine asks why the Son said "he proceeds from the Father", and
answers, "so as not to imply, He proceeds not from me" (*Tractates on John*
99.8): he grants the verse and denies that it excludes the Son. The step has
not been audited for a reader who grants that ground and still holds the
Filioque, as the Western step from distinction was; until it is, it stays at
the bottom. -/
def onTheWords : Source :=
  { primary := .work photiusMystagogy .whole
  , supporting := [.work aquinasSumma aquinasOnTheSon]
  , tradition := .easternOrthodox
  , confidence := .disputed }

/-- **The Eastern step from the monarchy is disputed.** Florence denies its
ground as it stands: the Father is "the source and principle of all deity", but
the Spirit "has his essence and his subsistent being from the Father together
with the Son", and the Greek fathers' "through the Son" signifies the Son "as
cause". The Pontifical Council for Promoting Christian Unity (1995) grants the
ground almost word for word, the
Father "the sole Trinitarian Cause (Aitia) or principle (principium) of the Son
and the Holy Spirit", and still confesses the Father, "with the Son, the single
principle from which the Spirit proceeds". It does so by distinguishing two
senses of "proceed": the Greek ἐκπόρευσις ("procession"), origin from the Father alone, and
the Latin *processio*, which may be from the Son. -/
def onTheMonarchy : Source :=
  { primary := .work tannerDecrees florenceOnTheProcession
  , supporting := [.work pcpcuGreekAndLatinTraditions .whole, .work photiusMystagogy .whole]
  , tradition := .romanCatholic
  , confidence := .disputed }

/-! ### The order texts -/

/-- Augustine on John 14:28. -/
def augustineOnJohn14 : Locus := .sectionRef "On the Trinity I.7.14"

/-- Athanasius on John 14:28. -/
def athanasiusOnJohn14 : Locus := .sectionRef "Against the Arians I.13.58"

/-! ### Ratings for the steps over the order texts -/

/-- **The step from the order texts to a real order is well supported.** LST
draws it: the texts "establish real personal and mediatorial order". It was
audited for a reader who grants the texts and denies the order, and none was
found. The nearest is the Oneness writer David Bernard (*The Oneness of God*,
1983, ch. 8), who grants every text, and the sending, the obedience and the
final subjection, and reads "Father" and "Son" as the deity and the humanity of
one person: "The flesh was subject to the Spirit." The order as stated here does
not say whether Father and Son are two persons, so he grants it too. That they
are is LST's next question. -/
def onTheOrder : Source :=
  { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **The Arian step is well supported**: the reading it starts from already says
the Son is less in divinity, and no reader was found who grants the reading and
denies that. The dissent is from the reading, which is rated `disputed`. -/
def onTheArianReading : Source :=
  { primary := .work npnf1v3 augustineOnJohn14
  , supporting :=
      [ .work calvinJohn2 (.page 102)
      , .work npnf2v3 (.sectionRef "Theodoret, Ecclesiastical History I.4") ]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **Augustine's step is well supported**: his reading already says the Son is
equal in the form of God, and no reader was found who grants it and holds him
less in divinity. Gregory of Nazianzus grants the reading: "to say that he is
greater than the Son considered as man, is true indeed, but is no great thing"
(*Oration* 30.7). -/
def onTheTwoForms : Source :=
  { primary := .work npnf1v3 augustineOnJohn14
  , supporting := [.work npnfCyrilGregory (.sectionRef "Gregory of Nazianzus, Oration 30.7")]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **Athanasius's step is well supported, because his reading says "not in
greatness".** Readers who grant only that the Father is greater as the one the
Son is from, and still hold him greater in divinity, deny that clause. The
creed of Sirmium (357) says the Father is "greater in honour and dignity and
Godhead, and in the very name of Father, the Son Himself testifying, 'The Father
that sent Me is greater than I'" (Athanasius, *De Synodis* 28). Gregory of
Nazianzus reports opponents who, granting that "in respect of being the Cause
the Father is greater than the Son", "deduce the conclusion that He is greater by
Nature also", and calls the inference a fallacy (*Oration* 29.15). So the
dispute sits in the reading, which is rated `disputed`. -/
def onTheBegetter : Source :=
  { primary := .work npnf2v4 athanasiusOnJohn14
  , supporting :=
      [ .work npnf2v4 (.sectionRef "De Synodis 28")
      , .work npnfCyrilGregory (.sectionRef "Gregory of Nazianzus, Oration 29.15") ]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **Calvin's step is well supported**: no reader was found who grants that the
verse compares the Mediator's humbled state with his glory and holds that it
says the Son is less in divinity. -/
def onTheMediatorsState : Source :=
  { primary := .work calvinJohn2 (.pages 102 103)
  , tradition := .reformedProtestant
  , confidence := .wellSupported }

/-- **Calvin against the Fathers' reply**: reading the verse of the Mediator's
state, he denies that it speaks of the Son's human nature, and calls the
Fathers' reply "neither correct nor appropriate". Rated `wellSupported`: his
reading says that the comparison is of states, not natures, and no reader was
found who grants that and reads the verse of the human nature. -/
def onCalvinAgainstTheFathers : Source :=
  { primary := .work calvinJohn2 (.page 102)
  , tradition := .reformedProtestant
  , confidence := .wellSupported }

/-- **The step from the order to an eternal order of authority is well
supported**: its reading already says the order is the outworking of an eternal
relationship, and no reader was found who grants that and denies the
relationship. The dissent is from the reading. Augustine grants the order and
reads it otherwise: the Son "was not sent in virtue of some disparity of power or
substance … but in virtue of the Son being from the Father" (*On the Trinity*
IV.20.27, as Grudem quotes it, 2016). -/
def onTheEternalOrder : Source :=
  { primary := .work grudemDoctrinalDeviations (.page 40)
  , supporting := [.work grudemEts2016 .whole, .work wareFatherSonSpirit .whole]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **Giles's step is well supported**: no reader was found who grants both its
grounds and still affirms an eternal submission. Grudem grants the first, the
Son's equality in power: the Evangelical Theological Society, of which he was
president, confesses the persons "equal in power and glory", and he "zealously"
guards "against greater ontological power" for the Father (2016, I.A.4). He
denies the second, that eternal submission would deny that equality. Giles
concedes that the second is his reading: "I cannot see how anyone could
distinguish these terms" (2008, p. 327). So the dispute sits in the reading,
which is rated `disputed`. -/
def onEqualPower : Source :=
  { primary := .work gilesEtsTrinity (.page 327)
  , supporting := [.work gilesJesusAndTheFather .whole, .work grudemEts2016 .whole]
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-! ### Ratings for the steps over the deity and the persons -/

/-- **The step to the Word's deity is rated `disputed`**, because a reader grants
its grounds and denies where it ends. Anthony Buzzard, a biblical unitarian,
grants that in John 1:1 the Word has God's own nature, and more: "For John the
word was the one God Himself, not a second person" (2001, p. 19). What he denies
is that Jesus is that Word as a person who was God: "There was no Son of God
until the Messiah was conceived in history" (p. 17). So the step from the Word's
nature to "the Word who became flesh in Jesus is God" is where he parts from LST.
The Oneness writer David Bernard grants the grounds and draws the conclusion:
"Jesus is the one God" (ch. 4). The Witnesses deny the grounds. -/
def onTheWordsDeity : Source :=
  { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
  , supporting :=
      [ .work bernardOnenessOfGod (.sectionRef "ch. 4, Conclusion")
      , .work buzzardCaveatLector (.pages 17 19) ]
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- **The step to the Spirit's deity is well supported**: its reading already
says that Peter names the Spirit God, and no reader was found who grants that and
denies that the Spirit is God. Calvin draws the conclusion at Acts 5:4: "the
divinity of the Holy Ghost is manifestly proved by this form of speech". Bernard
draws it too, from "a comparison of Acts 5:3 with 5:4" (ch. 6). The Witnesses'
brochure does not discuss the verse; its denial that the spirit is God rests on
its reading of the spirit as God's force. -/
def onTheSpiritsDeity : Source :=
  { primary := .work calvinActs1 (.page 198)
  , supporting :=
      [ .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
      , .work bernardOnenessOfGod (.sectionRef "ch. 6, The Holy Ghost") ]
  , tradition := .reformedProtestant
  , confidence := .wellSupported }

/-- **The step to three persons is well supported**: its readings already say
that the Word was with God as one person with another, that the Spirit is a
person, and that three are named. No reader was found who grants all three and
denies that the three are persons. The Oneness and the Witnesses' dissent is from
the readings. -/
def onThePersons : Source :=
  { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **Drawing LST's confession together is rated `disputed`.** It does more than
join what the three lines deliver: it adds that the three persons are one God,
"not separate gods". Joseph Smith grants every ground, the one God of 1
Corinthians 8:4–6 included, and denies that: "these 3 constit[ute] 3 distinct
personages & 3 Gods", though "to us there is but one God pertaining to us"
(discourse of 16 June 1844, as Thomas Bullock reported it). -/
def onTheConfession : Source :=
  { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
  , supporting := [.work smithDiscourse1844 (.sectionRef "page [1]")]
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- **The Witnesses' step to a creature is well supported**: its readings already
say that the Word is "a god" and the first thing God made, and no reader was found
who grants both and denies that he is a creature. The brochure draws it: "Jesus
was created by God as the beginning of God's invisible creations" (p. 14). -/
def onTheCreature : Source :=
  { primary := .work watchtowerTrinity (.page 14)
  , tradition := .jehovahsWitness
  , confidence := .wellSupported }

/-- **That a creature is not God is well supported**: every party grants it. The
Witnesses hold the Son created, and so "not Almighty God" (p. 27). Augustine
holds the Word God, and so not made: "that by which all things were made could
not be made by itself" (*Tractates on John* I.11). -/
def onCreatureNotGod : Source :=
  { primary := .work watchtowerTrinity (.page 14)
  , supporting := [.work kibbeyLivingSystematicTheology lstOnTheTriuneGod]
  , tradition := .jehovahsWitness
  , confidence := .wellSupported }

/-- **The Witnesses' step from a force is well supported**: its reading already
says the spirit is God's force, personified where it speaks, and no reader was
found who grants that and holds it a person. The brochure: "nor does
personifying the holy spirit make it a spirit person" (p. 21). -/
def onTheForce : Source :=
  { primary := .work watchtowerTrinity (.pages 20 23)
  , tradition := .jehovahsWitness
  , confidence := .wellSupported }

/-- **That God's force is not God himself is rated `disputed`.** The brochure
draws it: the spirit "is not equal to God but is always at his disposition and
subordinate to him" (p. 23). But the Christadelphian Robert Roberts grants that
the Spirit is "an agency used by the Father in the accomplishment of His designs"
(p. 123), and personified (p. 174), and still holds it one with God: "The Father
and the Spirit are one", as light "is one with the body of the sun" (p. 122). -/
def onForceNotGod : Source :=
  { primary := .work watchtowerTrinity (.page 23)
  , supporting := [.work robertsChristendomAstray (.pages 122 123)]
  , tradition := .jehovahsWitness
  , confidence := .disputed }

/-- **The Oneness step is well supported**: its readings already say that the
Word is God's own thought, the glory was in his plan, and the one name is Jesus'.
No reader was found who grants all three and holds three persons. Bernard draws
it: the titles "identify one name and therefore one being" (ch. 6). -/
def onTheOneness : Source :=
  { primary := .work bernardOnenessOfGod (.sectionRef "ch. 6, Matthew 28:19")
  , tradition := .onenessPentecostal
  , confidence := .wellSupported }

/-! ### Ratings for the steps of the supplemented case and its replies -/

/-- **Tertullian's step from the two witnesses is well supported**: its reading
already says the two witnesses are two persons, and no reader was found who
grants that and holds the Son to be the Father. Bernard denies the reading, not
the step: for him the two are "the Father (the divine Spirit) and the man
Jesus". -/
def onTheTwoWitnesses : Source :=
  { primary := .work anf3 (.sectionRef "Against Praxeas 22")
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **Tertullian's step from the voices is well supported**, for the same reason:
the reading already counts "as many [Persons] as there are voices", and Bernard
denies the reading. -/
def onTheVoices : Source :=
  { primary := .work anf3 (.sectionRef "Against Praxeas 23")
  , tradition := .christianHistoricalGrammatical
  , confidence := .wellSupported }

/-- **Bernard's steps from the witnesses and the voice are well supported**: each
reading already says that one person is meant, and no reader was found who grants
it and still counts two. -/
def onBernardsReplies : Source :=
  { primary := .work bernardOnenessOfGod (.sectionRef "ch. 8, Two Witnesses")
  , supporting := [.work bernardOnenessOfGod (.sectionRef "ch. 8, The Voice from Heaven")]
  , tradition := .onenessPentecostal
  , confidence := .wellSupported }

/-- **Metzger's step is rated `disputed`.** Readers grant that the Word, as God
beside God, is a second god, and still hold him God. Origen: "although we may
call Him a second God, let men know that by the term second God we mean nothing
else than a virtue" (*Against Celsus* V.39). Justin: "there is … another God and
Lord subject to the Maker of all things", distinct "numerically, I mean, not
[distinct] in will" (*Dialogue with Trypho* 56). Metzger's own word is
"polytheists"; read so, Origen and Justin deny the reading rather than the step,
and the dispute is over what "a second god" means. -/
def onPolytheism : Source :=
  { primary := .work metzgerJehovahsWitnesses (.page 75)
  , supporting :=
      [.work anf4 (.sectionRef "Origen, Against Celsus V.39"),
       .work anf1 (.sectionRef "Justin, Dialogue with Trypho 56")]
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- **The Witnesses' step from the other "gods" is rated `disputed`.** Origen
grants that others are rightly called gods and that the Word is God among them,
and still calls him "a second God" (*Against Celsus* V.39), which is what the
step denies. -/
def onOtherGods : Source :=
  { primary := .work watchtowerTrinity (.page 28)
  , supporting :=
      [ .work watchtower1986Isaiah (.page 31)
      , .work anf4 (.sectionRef "Origen, Against Celsus V.39") ]
  , tradition := .jehovahsWitness
  , confidence := .disputed }

/-- **The step from Thomas's words is rated `disputed`.** Augustine reads them as
a confession: Thomas "saw and touched the man, and acknowledged the God whom he
neither saw nor touched" (*Tractates on John* 121.5); so does Metzger, who
answers that it "is not permissible to divide Thomas's exclamation" (1953, p. 71,
n. 13). The Witnesses grant the words and deny that they make Jesus God: "To
Thomas, Jesus was like 'a god'" (*Should You Believe in the Trinity?*, p. 29). -/
def onThomas : Source :=
  { primary := .work npnf1v7 (.sectionRef "Tractates on John 121.5")
  , supporting := [.work metzgerJehovahsWitnesses (.page 71)]
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- **The step from Hebrews 1:8 is rated `disputed`.** Calvin: whoever reads the
verse "cannot doubt but that the Messiah is called God". The New World
Translation renders it "God is your throne", and its study note gives the reason:
verse 9, "God, your God, anointed you", shows "the one addressed … is, not
Almighty God, but one of his worshippers". -/
def onTheThrone : Source :=
  { primary := .work calvinHebrews (.sectionRef "on Hebrews 1:8")
  , supporting := [.work nwt2013 .whole]
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- **The step from Titus 2:13 is rated `disputed`.** Granville Sharp's rule, that
one article over two nouns of a person joined by "and" names one person, makes
Christ "not only entitled God, but even the 'great God'" (1803, pp. 23–24), and
Metzger holds that the verse "must be translated … our great God and Savior
Jesus Christ" (1953, p. 79). The New World Translation reads two persons, "the
great God and of our Savior, Jesus Christ". -/
def onTheGreatGod : Source :=
  { primary := .work sharpRemarks (.pages 23 24)
  , supporting := [.work metzgerJehovahsWitnesses (.page 79), .work nwt2013 .whole]
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- **The step from Romans 9:5 is rated `disputed`.** Calvin: "the words most
evidently mean this, — Christ, who is from the Jews according to the flesh, is
God blessed for ever". The New World Translation puts a full stop after "flesh"
and reads a praise of the Father: "God, who is over all, be praised forever." -/
def onGodOverAll : Source :=
  { primary := .work calvinRomans (.sectionRef "on Romans 9:5")
  , supporting := [.work nwt2013 .whole]
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- **The step from Philippians 2:10–11 is rated `disputed`.** Calvin reads it with
Isaiah 45:23, where it is God who speaks: Paul's words mean "that everything may
be accomplished in him that God, by the prophet Isaiah, exclusively claims to
himself", and "adoration is here meant, which belongs peculiarly to God alone".
The Witnesses grant the verse and read the honour as given by God to one less
than he, "to the glory of God the Father" (New World Translation, study note on
2:9). -/
def onEveryKnee : Source :=
  { primary := .work calvinPhilippians (.sectionRef "on Philippians 2:9–10")
  , supporting := [.work calvinRomans (.sectionRef "on Romans 14:11"), .work nwt2013 .whole]
  , tradition := .reformedProtestant
  , confidence := .disputed }

/-- **Athanasius's step from "firstborn" is rated `disputed`.** Arius granted that
the Son is set over the rest of creation and still called him a creature: "a
perfect creature of God, but not as one of the creatures" (his letter to
Alexander, in Athanasius, *De Synodis* 16). Athanasius reports the same formula
(*Against the Arians* II.19), and his argument in II.62–63 is written against
it. -/
def onTheFirstborn : Source :=
  { primary := .work npnf2v4 (.sectionRef "Against the Arians II.62–63")
  , supporting := [.work npnf2v4 (.sectionRef "De Synodis 16")]
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- **The step from one essence to "not identity" is rated `disputed`.** Aquinas
grants Basil's reading, that "God" "signifies the divine essence as in Him Who
possesses it" (*Summa* I q.39 a.4), and still holds each person the one God
himself, because "in God essence is not really distinct from person" (I q.39
a.1). He denies that this makes the persons one: identity with the same thing
makes things identical with each other only "if the identity be real and
logical" (I q.28 a.3, reply 1). -/
def onOneEssence : Source :=
  { primary := .work npnf2v8 (.sectionRef "Letter 214, §4")
  , supporting := [.work aquinasSumma (.sectionRef "I, q. 39, a. 1 and 4")]
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- **The steps from identity are rated `disputed`.** Bernard draws one: "As God,
Jesus is one with the Father in the sense of identity with the Father". The
brochure draws the other, from "with" to "not the same". Aquinas grants their
ground, that each person is the one God himself, and denies both conclusions:
the Son is God, and another than the Father. Things identical with the same are
identical with each other, he answers, only "if the identity be real and
logical" (*Summa* I q.28 a.3, reply 1). So the dispute is over this step, from
"each is the one God" to "they are one person". -/
def onIdentity : Source :=
  { primary := .work bernardOnenessOfGod
      (.sectionRef "ch. 8, Are Jesus and the Father One in Purpose Only?")
  , supporting :=
      [.work watchtowerTrinity (.page 27), .work aquinasSumma (.sectionRef "I, q. 28, a. 3")]
  , tradition := .onenessPentecostal
  , confidence := .disputed }

/-! ### Citations -/

/-- Citation and classification for every atom. Total, so nothing is
uncited. -/
def cite : Claim → AtomMeta
  | .john15_26ProceedsFromTheFather =>
    { label := "John 15:26 — the Spirit of truth, who proceeds from the Father"
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 15, 26⟩ }] }
  | .sonSendsTheSpirit =>
    { label := "John 15:26; 16:7 — the Son sends the Spirit, from the Father"
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 15, 26⟩ }, { ref := .verse ⟨.john, 16, 7⟩ }] }
  | .spiritOfTheSon =>
    { label := "Galatians 4:6; Romans 8:9 — the Spirit of his Son, the Spirit of Christ"
    , kind := .textual
    , source :=
        text [{ ref := .verse ⟨.galatians, 4, 6⟩ }, { ref := .verse ⟨.romans, 8, 9⟩ }] }
  | .acts2_33SonPoursOutTheSpirit =>
    { label := "Acts 2:33 — the exalted Son receives the promised Spirit and pours him out"
    , kind := .textual
    , source := text [{ ref := .verse ⟨.acts, 2, 33⟩ }] }
  | .john16_14TakesWhatIsTheSons =>
    { label := "John 16:14 — the Spirit will take what is the Son's and declare it"
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 16, 14⟩ }] }
  | .spiritRelatedToBoth =>
    { label := "The Spirit is related to the Son as well as to the Father"
    , kind := .theological
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , supporting := [.work photiusMystagogy .whole, .work aquinasSumma aquinasOnTheSon]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .receivingIsOrigin =>
    { label := "In John 16:14 what the Spirit takes from the Son is his being, not only his word"
    , kind := .interpretive
    , source :=
        { primary := .work aquinasSumma aquinasOnTheSon
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .missionRevealsEternalRelation =>
    { label := "The Son's sending of the Spirit rests on an eternal relation of Spirit to Son"
    , kind := .theological
    , source :=
        { primary := .work aquinasSumma aquinasOnTheSon
        , supporting := [.work vischerSpiritOfGod (.page 165)]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .sonAndSpiritDistinct =>
    { label := "John 14:16 — the Son and the Spirit are two persons: \"another Advocate\""
    , kind := .theological
    , source :=
        { primary := .scripture [{ ref := .verse ⟨.john, 14, 16⟩ }]
        , supporting := [.work kibbeyLivingSystematicTheology lstOnTheTriuneGod]
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .distinctOnlyByOpposedRelations =>
    { label := "The divine persons are distinguished only by opposed relations of origin"
    , kind := .theological
    , source :=
        { primary := .work aquinasSumma aquinasOnTheSon
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .sonNotFromTheSpirit =>
    { label := "The Son is not from the Spirit: \"which no one says\""
    , kind := .theological
    , source :=
        { primary := .work aquinasSumma aquinasOnTheSon
        , tradition := .romanCatholic
        , confidence := .wellSupported } }
  | .john15_26SpeaksOfEternalOrigin =>
    { label := "John 15:26 \"proceeds\" speaks of the Spirit's eternal origin, not only of mission"
    , kind := .interpretive
    , source :=
        { primary := .work aquinasSumma aquinasOnTheSon
        , supporting := [.work photiusMystagogy .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .john15_26NamesTheWholeSource =>
    { label := "In John 15:26 Jesus names the Spirit's source, the Father, and no other"
    , kind := .interpretive
    , source :=
        { primary := .work photiusMystagogy .whole
        , supporting := [.work wareOrthodoxChurch .whole]
        , tradition := .easternOrthodox
        , confidence := .disputed } }
  | .monarchyOfTheFather =>
    { label := "The Father is the one cause of the Son and of the Spirit"
    , kind := .theological
    , source :=
        { primary := .work photiusMystagogy .whole
        , supporting := [.work wareOrthodoxChurch .whole]
        , tradition := .easternOrthodox
        , confidence := .disputed } }
  | .filioque =>
    { label := "The Spirit proceeds eternally from the Father and the Son"
    , kind := .theological
    , source :=
        { primary := .work tannerDecrees florenceOnTheProcession
        , supporting := [.work westminsterConfession (.sectionRef "II.3")]
        , tradition := .romanCatholic
        , confidence := .disputed } }
  | .sonDoesNothingOfHimself =>
    { label := "John 5:19, 30 — the Son does nothing on his own initiative, but the sender's will"
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 5, 19⟩ }, { ref := .verse ⟨.john, 5, 30⟩ }] }
  | .fatherIsGreater =>
    { label := "John 14:28 — \"the Father is greater than I am\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 14, 28⟩ }] }
  | .fatherIsGodOfTheRisenSon =>
    { label := "John 20:17 — the risen Jesus: \"my God and your God\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 20, 17⟩ }] }
  | .headOfChristIsGod =>
    { label := "1 Corinthians 11:3 — \"God is the head of Christ\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.firstCorinthians, 11, 3⟩ }] }
  | .sonSubjectAtTheEnd =>
    { label := "1 Corinthians 15:28 — \"the Son himself will also be subjected to him\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.firstCorinthians, 15, 28⟩ }] }
  | .sonInTheFormOfGod =>
    { label := "Philippians 2:6 — \"though he existed in the form of God\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.philippians, 2, 6⟩ }] }
  | .realOrder =>
    { label := "There is a real order of Father and Son in the work of salvation"
    , kind := .theological
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , tradition := .christianHistoricalGrammatical
        , confidence := .wellSupported } }
  | .greaterMeansLesserDivinity =>
    { label := "In John 14:28 \"greater\" means the Son is less in his divinity"
    , kind := .interpretive
    , source :=
        { primary := .work npnf2v4 (.sectionRef "De Synodis 28")
        , supporting := [.work npnf1v3 augustineOnJohn14, .work calvinJohn2 (.page 102)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .lessInTheFormOfAServant =>
    { label := "In John 14:28 the Son is less in the form of a servant, not in the form of God"
    , kind := .interpretive
    , source :=
        { primary := .work npnf1v3 augustineOnJohn14
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .greaterAsBegetter =>
    { label := "The Father is \"greater\" as the one the Son is begotten from"
    , kind := .interpretive
    , source :=
        { primary := .work npnf2v4 athanasiusOnJohn14
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .greaterAsMediatorsState =>
    { label := "In John 14:28 Christ compares his humbled state as Mediator with his glory"
    , kind := .interpretive
    , source :=
        { primary := .work calvinJohn2 (.pages 102 103)
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .orderIsEternal =>
    { label := "The sending and obeying are the outworking of an eternal authority and submission"
    , kind := .theological
    , source :=
        { primary := .work grudemDoctrinalDeviations (.page 40)
        , supporting := [.work grudemEts2016 .whole, .work wareFatherSonSpirit .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .sonEqualInPower =>
    { label := "The Son is equal to the Father in power: \"of one substance, power, and eternity\""
    , kind := .theological
    , source :=
        { primary := .work westminsterConfession (.sectionRef "II.3")
        , tradition := .reformedProtestant
        , confidence := .wellSupported } }
  | .subordinationDeniesEqualPower =>
    { label := "Eternal subordination in authority would deny the Son's equality in power"
    , kind := .theological
    , source :=
        { primary := .work gilesEtsTrinity (.page 323)
        , supporting := [.work gilesJesusAndTheFather .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .sonLesserInDivinity =>
    { label := "The Son is less than the Father in his divinity"
    , kind := .theological
    , source :=
        { primary := .work npnf2v3 (.sectionRef "Theodoret, Ecclesiastical History I.4")
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .eternalAuthorityAndSubmission =>
    { label := "There is an eternal relationship of authority and submission of Father and Son"
    , kind := .theological
    , source :=
        { primary := .work grudemEts2016 .whole
        , supporting := [.work wareFatherSonSpirit .whole]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }

  | .oneGod =>
    { label := "Deuteronomy 6:4; 1 Corinthians 8:4 — \"the LORD is one\"; \"no God but one\""
    , kind := .textual
    , source :=
        text [{ ref := .verse ⟨.deuteronomy, 6, 4⟩ }, { ref := .verse ⟨.firstCorinthians, 8, 4⟩ }] }
  | .wordWithGod =>
    { label := "John 1:1 — \"the Word was with God\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 1, 1⟩ }] }
  | .wordWasGod =>
    { label := "John 1:1 — \"and the Word was God\": God (θεός), without \"the\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 1, 1⟩ }] }
  | .allThingsThroughTheWord =>
    { label := "John 1:3 — \"all things were made through him\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 1, 3⟩ }] }
  | .thomasMyLordAndMyGod =>
    { label := "John 20:28 — \"Thomas replied to him, 'My Lord and my God!'\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 20, 28⟩ }] }
  | .lyingToTheSpirit =>
    { label := "Acts 5:3–4 — \"lie to the Holy Spirit … not to man but to God\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.acts, 5, 3⟩ }, { ref := .verse ⟨.acts, 5, 4⟩ }] }
  | .spiritSpeaksAsHimself =>
    { label := "Acts 13:2; Ephesians 4:30 — the Spirit says \"set apart for me\", and is grieved"
    , kind := .textual
    , source := text [{ ref := .verse ⟨.acts, 13, 2⟩ }, { ref := .verse ⟨.ephesians, 4, 30⟩ }] }
  | .gloryBeforeTheWorld =>
    { label := "John 17:5 — \"the glory I had with you before the world was created\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 17, 5⟩ }] }
  | .oneNameOfThree =>
    { label := "Matthew 28:19 — \"in the name of the Father and the Son and the Holy Spirit\""
    , kind := .textual
    , source :=
        { text [{ ref := .verse ⟨.matthew, 28, 19⟩, question := some .originality
                 , takes := [Variants.threefoldName] }] with
          confidence := .disputed } }
  | .firstbornOfAllCreation =>
    { label := "Colossians 1:15 — \"the firstborn over all creation\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.colossians, 1, 15⟩ }] }
  | .wordIsGodByNature =>
    { label := "In \"and the Word was God\" (John 1:1) the Word has the nature of the one God"
    , kind := .interpretive
    , source :=
        { primary := .work harnerAnarthrous .whole
        , supporting := [.work kibbeyLivingSystematicTheology lstOnTheTriuneGod]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .wordIsUnmade =>
    { label := "By John 1:3 the Word is not among the things made"
    , kind := .interpretive
    , source :=
        { primary := .work npnf1v7 (.sectionRef "Tractates on John I.11")
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .spiritLiedToIsGod =>
    { label := "In Acts 5:3–4 Peter names the Holy Spirit God"
    , kind := .interpretive
    , source :=
        { primary := .work calvinActs1 (.page 198)
        , tradition := .reformedProtestant
        , confidence := .disputed } }
  | .spiritIsAPerson =>
    { label := "The Spirit who speaks and is grieved is a person, not a force"
    , kind := .interpretive
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .wordIsAnotherWithGod =>
    { label := "\"With God\" (John 1:1; 17:5) is one person beside another, not a thought or plan"
    , kind := .interpretive
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , supporting := [.work watchtowerTrinity (.page 27)]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .threeNamedInOneName =>
    { label := "In Matthew 28:19 three are named, and the one name is theirs together"
    , kind := .interpretive
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .wordIsAGod =>
    { label := "In \"and the Word was God\" (John 1:1) God, without \"the\", means \"a god\""
    , kind := .interpretive
    , source :=
        { primary := .work watchtowerTrinity (.page 27)
        , supporting := [.work nwt2013 .whole]
        , tradition := .jehovahsWitness
        , confidence := .disputed } }
  | .firstbornIsFirstCreated =>
    { label := "\"Firstborn of all creation\" means the first thing God created"
    , kind := .interpretive
    , source :=
        { primary := .work watchtowerTrinity (.page 14)
        , tradition := .jehovahsWitness
        , confidence := .disputed } }
  | .spiritIsGodsForce =>
    { label := "The holy spirit is God's active force, personified, not a person"
    , kind := .interpretive
    , source :=
        { primary := .work watchtowerTrinity (.pages 20 23)
        , tradition := .jehovahsWitness
        , confidence := .disputed } }
  | .wordIsGodsThought =>
    { label := "The Word of John 1:1 is God's thought and self-expression, not a second person"
    , kind := .interpretive
    , source :=
        { primary := .work bernardOnenessOfGod (.sectionRef "ch. 4 and 8, on John 1:1")
        , tradition := .onenessPentecostal
        , confidence := .disputed } }
  | .gloryInGodsPlan =>
    { label := "The glory of John 17:5 was the Son's in God's plan before the world"
    , kind := .interpretive
    , source :=
        { primary := .work bernardOnenessOfGod (.sectionRef "ch. 8, The Preexistence of Jesus")
        , tradition := .onenessPentecostal
        , confidence := .disputed } }
  | .oneNameIsJesus =>
    { label := "The one \"name\" of Matthew 28:19 is Jesus; Father, Son and Spirit are titles"
    , kind := .interpretive
    , source :=
        { primary := .work bernardOnenessOfGod (.sectionRef "ch. 6, Matthew 28:19")
        , tradition := .onenessPentecostal
        , confidence := .disputed } }
  | .wordIsGod =>
    { label := "The Word who became flesh in Jesus is God, of God's nature and not created"
    , kind := .theological
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , supporting := [.work bernardOnenessOfGod (.sectionRef "ch. 4, Conclusion")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .spiritIsGod =>
    { label := "The Holy Spirit is God"
    , kind := .theological
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , supporting := [.work bernardOnenessOfGod (.sectionRef "ch. 6, The Holy Ghost")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .threePersons =>
    { label := "The Father, the Son and the Holy Spirit are three persons"
    , kind := .theological
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , supporting := [.work westminsterConfession (.sectionRef "II.3")]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .sonIsACreature =>
    { label := "The Son is a creature, the first of God's works, and not God"
    , kind := .theological
    , source :=
        { primary := .work watchtowerTrinity (.page 14)
        , tradition := .jehovahsWitness
        , confidence := .disputed } }
  | .triuneGod =>
    { label := "The Father, the Son and the Spirit are God: three persons, one God"
    , kind := .theological
    , source :=
        { primary := .work kibbeyLivingSystematicTheology lstOnTheTriuneGod
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }

  | .fatherIsGod =>
    { label := "1 Corinthians 8:6 — \"for us there is one God, the Father\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.firstCorinthians, 8, 6⟩ }] }
  | .twoWitnesses =>
    { label := "John 8:17–18 — \"the testimony of two people is true … and the Father\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 8, 17⟩ }, { ref := .verse ⟨.john, 8, 18⟩ }] }
  | .voiceFromHeaven =>
    { label := "Matthew 17:5; John 12:28 — the Father answers the Son from heaven"
    , kind := .textual
    , source := text [{ ref := .verse ⟨.matthew, 17, 5⟩ }, { ref := .verse ⟨.john, 12, 28⟩ }] }
  | .othersCalledGods =>
    { label := "John 10:34–35; Psalm 82:6 — \"I said, you are gods\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.john, 10, 34⟩ }, { ref := .verse ⟨.psalms, 82, 6⟩ }] }
  | .throneOGod =>
    { label := "Hebrews 1:8 — \"Your throne, O God, is forever and ever\""
    , kind := .textual
    , source :=
        { text [{ ref := .verse ⟨.hebrews, 1, 8⟩, question := some .originality
                 , takes := [Variants.yourKingdom] }] with
          confidence := .disputed } }
  | .greatGodAndSavior =>
    { label := "Titus 2:13 — \"our great God and Savior Jesus Christ\""
    , kind := .textual
    , source := text [{ ref := .verse ⟨.titus, 2, 13⟩ }] }
  | .godOverAll =>
    { label := "Romans 9:5 — \"the Christ, who is God over all, blessed forever\""
    , kind := .textual
    , source :=
        { text [{ ref := .verse ⟨.romans, 9, 5⟩, question := some .originality
                 , takes := [Variants.commaGodOverAll] }] with
          confidence := .disputed } }
  | .everyKneeToJesus =>
    { label := "Philippians 2:10–11, from Isaiah 45:23 — every knee bows at the name of Jesus"
    , kind := .textual
    , source :=
        text [{ ref := .verse ⟨.philippians, 2, 10⟩ }, { ref := .verse ⟨.isaiah, 45, 23⟩ }] }
  | .twoWitnessesAreTwoPersons =>
    { label := "The two witnesses of John 8:17–18 are two persons, the Son and the Father"
    , kind := .interpretive
    , source :=
        { primary := .work anf3 (.sectionRef "Against Praxeas 22")
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .voicesAreTwoPersons =>
    { label := "The Son asking on earth and the Father answering from heaven are two persons"
    , kind := .interpretive
    , source :=
        { primary := .work anf3 (.sectionRef "Against Praxeas 23")
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .twoWitnessesAreSpiritAndMan =>
    { label := "The two witnesses are the divine Spirit and the man Jesus, of one person"
    , kind := .interpretive
    , source :=
        { primary := .work bernardOnenessOfGod (.sectionRef "ch. 8, Two Witnesses")
        , tradition := .onenessPentecostal
        , confidence := .disputed } }
  | .voiceIsAManifestation =>
    { label := "The voice from heaven is a manifestation of the one Spirit, not a person"
    , kind := .interpretive
    , source :=
        { primary := .work bernardOnenessOfGod (.sectionRef "ch. 8, The Voice from Heaven")
        , tradition := .onenessPentecostal
        , confidence := .disputed } }
  | .aSecondGodIsPolytheism =>
    { label := "A Word who is \"a god\" beside the one God would be a second god"
    , kind := .interpretive
    , source :=
        { primary := .work metzgerJehovahsWitnesses (.page 75)
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .othersRightlyCalledGods =>
    { label := "Scripture rightly calls others \"gods\", so the Word can be \"a god\""
    , kind := .interpretive
    , source :=
        { primary := .work watchtowerTrinity (.page 28)
        , supporting := [.work watchtower1986Isaiah (.page 31)]
        , tradition := .jehovahsWitness
        , confidence := .disputed } }
  | .firstbornIsOverCreation =>
    { label := "\"Firstborn of all creation\" sets the Son over creation, not among it"
    , kind := .interpretive
    , source :=
        { primary := .work npnf2v4 (.sectionRef "Against the Arians II.62–63")
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .isGodAsOneEssence =>
    { label := "\"Is God\" says each has the one divine essence, not that each is the same person"
    , kind := .theological
    , source :=
        { primary := .work npnf2v8 (.sectionRef "Letter 214, §4")
        , supporting :=
            [ .work npnf2v8 (.sectionRef "Letter 236, §6")
            , .work npnf2v14 (.sectionRef "The Creed of Nicaea")
            , .work anf3 (.sectionRef "Against Praxeas 25") ]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }
  | .isGodAsIdentity =>
    { label := "\"Is God\" says someone is the one God himself, the same one"
    , kind := .theological
    , source :=
        { primary := .work bernardOnenessOfGod
            (.sectionRef "ch. 8, Are Jesus and the Father One in Purpose Only?")
        , supporting := [.work watchtowerTrinity (.page 27)]
        , tradition := .onenessPentecostal
        , confidence := .disputed } }
  | .sonIsAnotherThanTheFather =>
    { label := "The Son is a person other than the Father, not the Father himself"
    , kind := .theological
    , source :=
        { primary := .work anf3 (.sectionRef "Against Praxeas 22")
        , supporting := [.work kibbeyLivingSystematicTheology lstOnTheTriuneGod]
        , tradition := .christianHistoricalGrammatical
        , confidence := .disputed } }

end TestimonyArguments.Trinity
