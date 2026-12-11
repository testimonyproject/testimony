import Testimony.Semantics.Meaning

/-!
# Testimony.Semantics.Rebuttal — "this reading is wrong, because …", checked

A reader of the library meets one sentence more often than any other: *X reads
this text so, and that is wrong, because …*. Said in prose, it is an opinion
about an opinion. Nothing holds the reason to the reading it answers: the
reason may be true and still not touch the reading, and a later change to
either can leave the sentence standing over nothing.

A **rebuttal** says it in a form the build checks. It names the reading, as the
argument's own claim with its recorded meaning; who reads it so; and the reason
it is wrong, which is one of four kinds:

- **another claim, whose meaning rules the reading out**: the reason is a claim
  of the argument, with its own meaning and its own citation, and the two
  meanings, read under the shared ontology's definitions, cannot both be held
  (`Testimony.Ontology.Ontology.excludeEachOther`);
- **the author's own usage of a word**: the reading names, as the one at work in
  a verb, what the author never names as at work in it, wherever the spelling of
  another use makes it active (`Statement.againstUsage`, read from the Greek
  text at build);
- **the spelling of a word**: the reading puts a Greek word in a voice its
  spelling rules out (`Statement.misreads`); or
- **the verse's own contrast**: the reading makes a word the very thing the same
  verse sets it against, as "the gift" of Romans 6:23 read as also "the payoff"
  (`Statement.againstContrast`, the contrast read from the Greek at build).

The build fails unless the reason does what the rebuttal says it does. Whether
the reason is *true* is another question, and this module does not answer it:
a reason that is a claim carries its own citation and rating, and a reason from
the Greek text is as good as the text and the parsing the library reads. So a
rebuttal shows that the one rules out the other, and the reason's rating says
how far a reader should trust the one.
-/

namespace Testimony.Semantics

/-- **Why a reading is wrong**: the kind of reason a rebuttal gives. -/
inductive Grounds (α : Type)
  /-- Another claim of the argument, whose meaning rules the reading's out. -/
  | excludedBy (reason : α)
  /-- The author's usage: the reading names as at work in a verb what the
  author never names as at work in it. -/
  | againstUsage
  /-- The spelling: the reading puts a Greek word in a voice its spelling rules
  out. -/
  | misreadsTheGreek
  /-- The verse's own contrast: the reading makes a word the very thing the same
  verse sets it against. -/
  | againstContrast
deriving DecidableEq, Repr

namespace Grounds

variable {α : Type} [HasMeanings α]

/-- **Whether the reason does what it is said to do** to the reading `a`: the
reason's meaning excludes the reading's, under the shared ontology; or the
reading is against the author's usage; or it misreads the Greek; or it makes a
word what the same verse sets it against. -/
def rules (g : Grounds α) (a : α) : Bool :=
  match g with
  | .excludedBy r =>
    Ontology.excludeEachOther Testimony.Ontology.shared (HasMeanings.means a)
      (HasMeanings.means r)
  | .againstUsage => (HasMeanings.means a).againstUsage
  | .misreadsTheGreek => (HasMeanings.means a).misreads
  | .againstContrast => (HasMeanings.means a).againstContrast

omit [HasMeanings α] in
/-- The claim given as the reason, if the reason is a claim. -/
def reason : Grounds α → Option α
  | .excludedBy r => some r
  | _ => none

omit [HasMeanings α] in
/-- Why the reading is wrong, in words for a reader, when the reason is not a claim. -/
def why : Grounds α → String
  | .excludedBy _ => "another claim rules it out"
  | .againstUsage => "it names, as at work in the verb, what the author never names as at work \
      in it wherever the spelling of another use makes the verb active"
  | .misreadsTheGreek => "it puts the Greek word in a voice its spelling rules out"
  | .againstContrast => "it makes the word the very thing the same verse sets it against"

/-- The reason in a few words, for a report. -/
def describe [Repr α] : Grounds α → String
  | .excludedBy r => "excluded by " ++ ((reprStr r).splitOn ".").getLast!
  | .againstUsage => "against the author's usage"
  | .misreadsTheGreek => "a voice the spelling rules out"
  | .againstContrast => "against the verse's own contrast"

end Grounds

/-- **A rebuttal**: a reading of a text, who reads it so, and why it is wrong,
with the build's check that the reason rules the reading out. The rebuttal's
docstring is what the page says: "X reads this as …; this is wrong because …". -/
structure Rebuttal (α : Type) [HasMeanings α] where
  /-- The reading, as the argument's own claim. -/
  reading : α
  /-- Who reads it so: the voice the claim is cited to. -/
  readBy : String
  /-- Why it is wrong. -/
  grounds : Grounds α
  /-- The reason rules the reading out: checked by the kernel when the rebuttal
  is written. -/
  rules : grounds.rules reading = true := by decide +kernel

namespace Rebuttal

variable {α : Type} [HasMeanings α]

/-- **What a rebuttal over another claim proves**: under the shared ontology,
the reading's meaning and the reason's cannot both be held. -/
theorem excludes {r : Rebuttal α} {x : α} (h : r.grounds = .excludedBy x) :
    Ontology.excludeEachOther Testimony.Ontology.shared (HasMeanings.means r.reading)
      (HasMeanings.means x) = true := by
  have := r.rules
  rw [h] at this
  exact this

/-- **What a rebuttal from the author's usage proves**: the reading names, as at
work in a verb, what the author never names as at work in it. -/
theorem againstUsage {r : Rebuttal α} (h : r.grounds = .againstUsage) :
    (HasMeanings.means r.reading).againstUsage = true := by
  have := r.rules
  rw [h] at this
  exact this

/-- **What a rebuttal from the spelling proves**: the reading puts a Greek word
in a voice its spelling rules out. -/
theorem misreads {r : Rebuttal α} (h : r.grounds = .misreadsTheGreek) :
    (HasMeanings.means r.reading).misreads = true := by
  have := r.rules
  rw [h] at this
  exact this

/-- **What a rebuttal from the verse's contrast proves**: the reading makes a
word the thing the same verse sets it against. -/
theorem againstContrast {r : Rebuttal α} (h : r.grounds = .againstContrast) :
    (HasMeanings.means r.reading).againstContrast = true := by
  have := r.rules
  rw [h] at this
  exact this

/-- **A rebuttal, for a report**: who reads what, and why it is wrong. -/
def report [Repr α] (r : Rebuttal α) : String :=
  r.readBy ++ ": " ++ ((reprStr r.reading).splitOn ".").getLast! ++ ", " ++ r.grounds.describe

end Rebuttal

end Testimony.Semantics
