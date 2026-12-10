import TestimonyArguments.SolaFide

/-!
# TestimonyArguments.Articles.Gregory594 — Gregory the Great on a fire after death

Gregory, bishop of Rome from 590 to 604, wrote four books of *Dialogues* in 593
and 594. In the fourth his deacon Peter asks him "whether we ought to believe
that after death there is any fire of Purgatory" (*Dialogues* IV.39, in Edmund
Gardner's edition of 1911, p. 232). Chemnitz, the Lutheran, answering Trent in
1566, wrote that purgatory "is not ancient, but first revealed in Gregory's
time" (*Examen* III, p. 628, our translation), and the sola fide argument's chapter on what
forgiveness left unpaid tells the story from here. This module sets out
Gregory's answer as he gives it, so that a line which names him can cite what he
wrote, and not only what others say of him.

Gregory begins with texts about the day of salvation and the grave. "Walk while
you have the light, so that the darkness may not overtake you" (John 12:35,
NET). "Look, now is the acceptable time; look, now is the day of salvation!" (2
Corinthians 6:2, NET, quoting Isaiah 49:8). "There is neither work nor planning
nor knowledge nor wisdom in the grave, the place where you will eventually go"
(Ecclesiastes 9:10, NET). From them he draws a rule: "it is plain, that in such
state as a man departeth out of this life, in the same he is presented in
judgment before God" (p. 233).

Then he makes an exception, from Matthew 12:32. "But yet we must believe that
before the day of judgment there is a Purgatory fire for certain small sins:
because our Saviour saith, that he which speaketh blasphemy against the holy
Ghost, that it shall not be forgiven him, neither in this world, nor in the
world to come." The NET has the saying as "whoever speaks against the Holy
Spirit will not be forgiven, either in this age or in the age to come." Gregory
reads the denial as a grant: "Out of which sentence we learn, that some sins are
forgiven in this world, and some other may be pardoned in the next: for that
which is denied concerning one sin, is consequently understood to be granted
touching some other" (p. 233).

He sets two limits on it. The fire is "only concerning little and very small
sins, as for example daily idle talk, immoderate laughter, negligence in the
care of our family", and "ignorant errors in matters of no great weight" (pp.
233–234). And it is earned: "none can be there purged, no, not for the least
sins that be, unless in his lifetime he deserved by virtuous works to find such
favour in that place" (p. 234). Of 1 Corinthians 3:11–15, the builder saved "as
through fire", Gregory is careful. It "may be understood of the fire of
tribulation, which men suffer in this world", and if anyone takes it of
purgatory, the wood, hay and stubble are "little and very light sins" (p. 234).
So he does not rest the doctrine on Paul's text.

The chapters around this one are stories of souls seen after death. In IV.40 the
deacon Paschasius appears in the hot baths, purged there of a fault, because
"the plentiful alms which he bestowed in this life, obtained favour" (pp.
234–235). In IV.55 the monk Justus is "by the holy sacrifice delivered from his
pains" after thirty days of Masses (pp. 249–252). That setting is the ground of
Chemnitz's charge, and the line below keeps the two apart. It encodes the
argument Gregory gives from Scripture in IV.39, not the visions, and the claim
that Gregory "taught it from visions" stays where Chemnitz makes it.

Calvin answers him. He grants the saying of Matthew 12:32 and denies that it
bears on purgatory: the Lord "speaks of the guilt of sin", and Rome itself holds
that the guilt of the sins it purges was forgiven in this life (*Institutes*
III.5.7). So the step from the saying to a fire is rated `disputed`, and
Gregory's limits, the light sins and the merit, are rated `disputed` with it.
Calvin's reading is the rival, written down below as a reading of every claim:
it grants Gregory's rule, the saying and both limits, and denies the cleansing.
It holds every one of Gregory's grounds, so the grounds alone leave the
cleansing open, and Gregory's conclusion rests on his step from what is denied
of one sin to what is granted of another
(`gregorys_grounds_leave_the_fire_open`).

Gregory's argument holds together. Its premises can all be true at once, on the
reading the chapter already writes down for Luther in 1517, who held purgatory
with Gregory (`gregoryDialoguesCase_is_satisfiable`). Given those premises the
cleansing after death follows (`gregoryDialoguesCase_establishes`). That a
premise is true is what its rating weighs, and two of the four are `disputed`.
-/

namespace TestimonyArguments.Articles.Gregory594

open Testimony Testimony.Bib Testimony.Logic TestimonyArguments.SolaFide

/-- **Who draws the step to a fire after death, and limits it.** Gregory: "that
which is denied concerning one sin, is consequently understood to be granted
touching some other", so some sins "may be pardoned in the next" world, but
"only concerning little and very small sins", and only for one who "in his
lifetime ... deserved by virtuous works to find such favour in that place"
(*Dialogues* IV.39, Gardner, pp. 233–234). Rated `disputed`, because Calvin
grants the saying of Matthew 12:32 and denies that it bears on purgatory: "who
sees not that the Lord there speaks of the guilt of sin? But if this is so, what
has it to do with their purgatory, seeing they deny not that the guilt of those
sins, the punishment of which is there expiated, is forgiven in the present
life?" (*Institutes* III.5.7). -/
def gregoryDialoguesStep : Source :=
  { primary := .work gregoryDialogues (.sectionRef "IV.39; Gardner, pp. 233–234")
  , tradition := .romanCatholic
  , confidence := .disputed }

/-- Gregory's grounds in *Dialogues* IV.39: the rule that a person is judged in
the state he dies in, Matthew 12:32, and the two limits he sets on the
exception, light sins only and only for one who earned it in life. -/
@[solaFideDefs]
def gregoryGrounds : List (Formula Claim) :=
  [ p .stateAtDeathIsTheStateAtJudgment, p .matthew12_32NotForgivenInTheAgeToCome
  , p .onlyLightSinsArePurgedAfterDeath, p .purgingAfterDeathWasMeritedInLife ]

/-- **A fire before the judgment, for small sins (Gregory, *Dialogues* IV.39).**
A person is judged in the state he dies in. Yet "whoever speaks against the Holy
Spirit will not be forgiven, either in this age or in the age to come" (Matthew
12:32, NET), and what is denied of one sin is granted of another. So some light
sins are cleansed after death, for those who earned that favour by good works in
life. The rule stands for every grave sin, and the exception covers only light
sins in those who merited it, so the conclusion is drawn from the saying and
both limits together. -/
@[solaFideDefs]
def gregoryDialoguesLine : Line Claim :=
  { name := "A fire before the judgment, for small sins (Gregory, Dialogues IV.39)"
  , grounds := gregoryGrounds
  , step := ⋀ [ p .matthew12_32NotForgivenInTheAgeToCome
              , p .onlyLightSinsArePurgedAfterDeath
              , p .purgingAfterDeathWasMeritedInLife ] ➝ p .soulsAreCleansedAfterDeath
  , delivers := p .soulsAreCleansedAfterDeath
  , inference := some gregoryDialoguesStep }

/-- Gregory's argument in *Dialogues* IV.39, as a position: souls are cleansed
after death, of light sins, by those who earned it. -/
@[solaFideDefs]
def gregoryDialoguesCase : ArgumentPackage Claim :=
  gregoryDialoguesLine.asPackage baseCite "light sins are cleansed after death"

/-- Given his premises, Gregory's conclusion follows: souls are cleansed after
death. -/
theorem gregoryDialoguesCase_establishes : Establishes gregoryDialoguesCase := by
  establish [solaFideDefs]

/-- Gregory's premises can all be true together: the reading on which Luther in
1517 held purgatory with Gregory holds every one of them. -/
theorem gregoryDialoguesCase_is_satisfiable :
    Satisfiable gregoryDialoguesCase.premises := by
  satisfied_by lutherIn1517Reading [solaFideDefs]

/-- **Calvin's reading of Matthew 12:32.** Every claim as Luther held them in
1517, except that no soul is cleansed after death: the saying "speaks of the guilt
of sin", and the guilt of the sins purgatory is said to punish is forgiven in this
life (*Institutes* III.5.7). Gregory's rule, the saying and his two limits are
all granted. -/
def calvinOnTheSayingReading : Valuation Claim := fun a =>
  match a with
  | .soulsAreCleansedAfterDeath => False
  | _ => lutherIn1517Reading a

/-- **Gregory's grounds leave the fire open; his step decides it.** Granted that
a person is judged in the state he dies in, that the sin against the Spirit "will
not be forgiven, either in this age or in the age to come" (Matthew 12:32, NET),
and Gregory's two limits, souls may be cleansed after death or not. Gregory's own
reading has them cleansed, and Calvin's reading, which grants all four, has them
not. So the case rests on Gregory's step from what is denied of one sin to what is
granted of another, which is rated `disputed` because Calvin denies it. -/
theorem gregorys_grounds_leave_the_fire_open :
    Independent gregoryGrounds (p .soulsAreCleansedAfterDeath) := by
  leaves_open calvinOnTheSayingReading lutherIn1517Reading [solaFideDefs]

end TestimonyArguments.Articles.Gregory594
