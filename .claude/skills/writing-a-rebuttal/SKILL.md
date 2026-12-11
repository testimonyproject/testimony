---
name: writing-a-rebuttal
description: Use when a Testimony page says, or should say, that a reader's reading of a text is wrong and why — "Bellarmine reads love as moving faith; that is against Paul's usage" — to state it as a Rebuttal the build checks, rather than as prose. Covers the reading as a recorded meaning, the four kinds of reason, what the check proves and what stays a rating, and how the page says it.
---

# Writing a rebuttal

A sentence of the form *X reads this text so, and that is wrong, because R* is the commonest
sentence in an argument, and in prose nothing holds R to the reading it answers. A rebuttal
(`Testimony/Semantics/Rebuttal.lean`) does: it names the reading, who reads it so, and the
reason, and it cannot be declared unless the reason rules the reading out. The kernel checks that
when the declaration is written (`Rebuttal.rules`, by `decide +kernel`).

Sola fide's two rebuttals of Bellarmine on Galatians 5:6 are the worked example
(`arguments/TestimonyArguments/SolaFide/Rebuttals.lean`).

## 1 — The reading is a claim, with its meaning

The reading must be a claim of the argument, cited to the voice that reads so, with a meaning
(`encoding-meanings`). The rebuttal answers that meaning, not the label: if the meaning says less
than the voice said, the rebuttal answers less. Quote the voice in the claim's source, in its own
words, before writing the rebuttal.

## 2 — Choose the reason's kind

| The reason is | Grounds | The build checks |
|---|---|---|
| another claim, with its own meaning and citation | `.excludedBy r` | the two meanings exclude each other under the shared ontology's definitions |
| the author's own use of the word | `.againstUsage` | the reading names as at work in a verb what the author never names as at work in it, read from the Greek at build (`reading-the-original`) |
| the spelling of the word | `.misreadsTheGreek` | the reading puts a word in a voice its spelling rules out |
| the verse's own contrast | `.againstContrast` | the reading makes a word the thing the same verse sets it against ("but", ἀλλά or δέ, between them), read from the Greek at build (`greek_contrast`) |

If none fits, the reason is not yet something the library can check: say so in prose, with its
source, and do not declare a rebuttal. If the reason is a claim whose meaning does not exclude the
reading, the declaration fails; fix the meanings only if they misstate their claims, never to make
the rebuttal pass.

## 3 — What it proves, and what it does not

The rebuttal proves that the reason rules the reading out. Whether the reason is true is its
rating, from its cited readers (`supplementing-an-argument`, `rating-auditor`): an `.excludedBy`
reason rated `disputed` makes a rebuttal a reader may reject by rejecting the reason. Say so in
the docstring's sentence, not after it.

A rebuttal does not change a verdict. The dispute weighs the claims by their ratings; the
rebuttal states, checked, why one side calls the other wrong.

## 4 — How the page says it

The docstring is the page. Lead with the reading and the reason in one sentence: "**Bellarmine
reads love as what works faith in Galatians 5:6, and Paul never uses the verb so.**" Then quote
the text, give the reason in plain words, and name the claims in brackets after the sentence that
states them. Run `#check_rebuttals under <argument>` in its checks module and pin the report.

## Checklist

- [ ] The reading is a cited claim with a meaning that says what the voice said.
- [ ] The reason's kind chosen; for `.excludedBy`, the reason is a cited claim with a meaning.
- [ ] The declaration builds; nothing was changed in a meaning to make it build.
- [ ] The docstring states the reading, the reason, and the reason's rating where it matters.
- [ ] `#check_rebuttals` pinned in the argument's checks module.
