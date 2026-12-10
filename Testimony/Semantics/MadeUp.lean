import Testimony.Semantics.Fallacy
import Testimony.Logic.Credibility

/-!
# Testimony.Semantics.MadeUp — a word's sense made up, struck from a dissent

A word in a text already has a sense where it stands, and its uses show it. A
reader who wants it to mean something else must show that from the word: from
how it is used, or from a reader of those uses. Two moves skip that, and the
fallacy checks find both (`Testimony.Semantics.Fallacy`):

- **a sense from elsewhere**: the move concludes what the word means at a place
  and no premise gives the word that sense at all, only a claim about something
  else, such as what God does when He justifies. Barr called reading a doctrine
  into each use of its word illegitimate totality transfer
  (`Move.sensesFromElsewhere`).
- **a sense read off a kindred word**: the move concludes what the word means
  from what another word of its family means, the adjective "righteous" for the
  verb "justify", or the Latin for the Greek, whether or not it states that the
  one bears on the other (`Move.shifts`). Barr called the first of these the root
  fallacy.

Both are reported wherever they occur. Here they are also charged, in one place:
a **dissent**. A dissent is a reader's argument against a step
(`Testimony.Logic.Credibility`), and it counts against the step's rating only if
it is credible. A step of the dissent that makes up a word's sense in either way
is struck from it (`Dissent.madeUp`), as a claim a text refutes is struck, and
the credibility checks run on what is left. A dissent that needed the made-up
sense to deny the step no longer denies it, and stops counting; one that denies
the step on other grounds still counts.

The rule is the same for every side. Every premise of the dissent's position is
read, and only what the check finds is struck, so a Protestant line that reads
Paul's verb off its adjective is struck as a Catholic one is.
-/

namespace Testimony.Logic

open Testimony.Semantics

variable {α : Type}

/-- **Whether a line's step makes up a word's sense.** Read as a move, its
conclusion says what a word means at a place, and either no premise gives the
word that sense (`Move.sensesFromElsewhere`) or the move reads the word there
off a kindred word, its bridge stated or not (`Move.shifts`). A step the
library cannot read as a move makes up nothing. -/
def Line.makesUpASense [HasMeanings α] [HasSources α] (l : Line α) : Bool :=
  match l.asMove? with
  | none => false
  | some m =>
    let places := (m.conclusion?.map Statement.sensePlaces).getD []
    !m.sensesFromElsewhere.isEmpty ||
      m.shifts.any fun (_, _, v, b, _) => places.contains (v, b)

namespace Dissent

variable [DecidableEq α] [HasMeanings α] [HasSources α]

/-- **Whether one of a position's premises is a step that makes up a word's
sense**: the premise, read as a line's step (`Line.makesUpASense`). -/
def makesUpASense (φ : Formula α) : Bool :=
  Line.makesUpASense
    { name := "", grounds := [], step := φ, delivers := φ, inference := none : Line α }

/-- **A dissent with every step that makes up a word's sense struck**: each
premise of the position that is such a step is struck (`madeUp`). Every premise
is read, so nothing is struck or spared by choice. -/
def strikingMadeUpSenses (d : Dissent α) : Dissent α :=
  { d with madeUp := d.position.premises.filter makesUpASense }

end Dissent

end Testimony.Logic
