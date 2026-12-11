import Testimony.Semantics.MadeUp
import Testimony.Logic.Certificate
import Testimony.Logic.Notation
import Testimony.Checks.FallacyCases

/-!
# Testimony.Checks.MadeUpCases — a made-up sense, struck from a dissent

What the strike must catch and what it must pass over
(`Testimony.Semantics.MadeUp`). Two readers deny that Paul's verb "justify"
(δικαιόω) means a verdict and nothing more, each by saying it means to make
righteous. The first reads the verb off the adjective "righteous" (δίκαιοι) in
Romans 5:19, and states the bridge between them. The second reads it from a use
of the verb itself. The first dissent is struck and stops denying the claim; the
second is left whole and still denies it.
-/

namespace Testimony.Checks.MadeUpCases

open Testimony Testimony.Logic Testimony.Semantics Testimony.Semantics.Notation

/-- Romans 5:19. -/
@[nolint defsWithUnderscore] abbrev rom5_19 : PassageRange := vs .romans 5 19

/-- Romans 2:13, as the place of a use of the verb itself, for the case. -/
@[nolint defsWithUnderscore] abbrev rom2_13 : PassageRange := vs .romans 2 13

/-- The case's claims. -/
inductive Claim
  /-- In Romans 5:19 "righteous" means made righteous. -/
  | adjectiveRenews
  /-- The adjective in Romans 5:19 bears the sense Paul's verb has. -/
  | adjectiveBearsOnVerb
  /-- The verb itself, at one use, means to make righteous. -/
  | verbRenewsThere
  /-- Paul's verb "justify" means to make righteous. -/
  | verbRenews
deriving DecidableEq, Repr

/-- Every claim. -/
def all : List Claim := [.adjectiveRenews, .adjectiveBearsOnVerb, .verbRenewsThere, .verbRenews]

/-- What each claim means. -/
def means : Claim → Statement
  | .adjectiveRenews => .means .dikaios (.passage rom5_19) .makeRighteous
  | .adjectiveBearsOnVerb => .bears .dikaios (.passage rom5_19) .dikaioo (.usage .paul)
  | .verbRenewsThere => .means .dikaioo (.passage rom2_13) .makeRighteous
  | .verbRenews => .means .dikaioo (.usage .paul) .makeRighteous

/-- The case's meanings. -/
instance meanings : HasMeanings Claim :=
  { argument := "A made-up sense, struck", all, means
  , complete := by intro a; cases a <;> decide }

/-- The case joins no claims. -/
instance joins : HasJoins Claim where
  exclusions := []
  exclusions_pinned := by decide
  entailments := []
  entailments_pinned := by decide

/-- A citation for the case, the library's own. -/
def proposed : Source :=
  { primary := .proposal "a case for the strike of a made-up sense"
  , tradition := .christianHistoricalGrammatical
  , confidence := .disputed }

/-- Every claim, cited to the verse it reads, so that each standard admits it and
only the strike decides. -/
def cite (a : Claim) : AtomMeta :=
  { label := reprStr a, kind := .linguistic
  , source :=
      { primary := .scripture [{ ref := rom5_19 }]
      , tradition := .christianHistoricalGrammatical
      , confidence := .disputed } }

/-- **The verb read off its adjective**, the bridge stated: the adjective in 5:19
means made righteous, and bears on the verb; so the verb means that. -/
def offTheAdjective : Line Claim :=
  { name := "the verb, off the adjective in Romans 5:19"
  , grounds := [p .adjectiveRenews, p .adjectiveBearsOnVerb]
  , step := ⋀ [p .adjectiveRenews, p .adjectiveBearsOnVerb] ➝ p .verbRenews
  , delivers := p .verbRenews
  , inference := some proposed }

/-- **The verb read from a use of its own**: at one use it means to make
righteous; so in Paul it does. -/
def fromItsOwnUse : Line Claim :=
  { name := "the verb, from a use of its own"
  , grounds := [p .verbRenewsThere]
  , step := p .verbRenewsThere ➝ p .verbRenews
  , delivers := p .verbRenews
  , inference := some proposed }

/-- The strike finds the first line and passes over the second. -/
theorem made_up_cases :
    offTheAdjective.makesUpASense = true ∧ fromItsOwnUse.makesUpASense = false := by
  decide

/-- The reader who reads the verb off its adjective. -/
def adjectiveReader : ArgumentPackage Claim :=
  { name := "off the adjective", cite
  , premises := [p .adjectiveRenews, p .adjectiveBearsOnVerb, offTheAdjective.step]
  , conclusion := p .verbRenews, conclusionLabel := "the verb renews"
  , inferences := [proposed] }

/-- The reader who reads the verb from a use of its own. -/
def ownUseReader : ArgumentPackage Claim :=
  { name := "from its own use", cite
  , premises := [p .verbRenewsThere, fromItsOwnUse.step]
  , conclusion := p .verbRenews, conclusionLabel := "the verb renews"
  , inferences := [proposed] }

/-- The claim both dissent from: the verb does not mean to make righteous. -/
def notRenewal : Formula Claim := notP .verbRenews

/-- **Struck**: the dissent off the adjective loses its step, and with it its
denial. Consistent, it no longer denies the claim, so it is credible under no
standard. -/
def adjectiveAssessment : Assessment Claim where
  dissenter := "off the adjective"
  against := "the verb is a verdict and nothing more"
  dissent :=
    ({ claim := notRenewal, position := adjectiveReader } : Dissent Claim).strikingMadeUpSenses
  findings :=
    { consistent := true, denies := false, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- **Passed over**: the dissent from the verb's own use is left whole, and still
denies the claim by a step of its own. -/
def ownUseAssessment : Assessment Claim where
  dissenter := "from its own use"
  against := "the verb is a verdict and nothing more"
  dissent :=
    ({ claim := notRenewal, position := ownUseReader } : Dissent Claim).strikingMadeUpSenses
  findings :=
    { consistent := true, denies := true, grants := true, argued := true, bareDenial := false
    , unadmitted := [(.evidence, []), (.tradition, []), (.scriptural, [])] }
  checked := by horn_certify

/-- The strike, at work: the first dissent is credible under no standard, and the
second is. -/
theorem struck_and_passed_over :
    adjectiveAssessment.profile = [(.evidence, false), (.tradition, false), (.scriptural, false)] ∧
      ownUseAssessment.profile = [(.evidence, true), (.tradition, true), (.scriptural, true)] := by
  decide +kernel

end Testimony.Checks.MadeUpCases
