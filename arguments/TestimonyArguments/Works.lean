import Testimony.Bib.Registry

/-!
# TestimonyArguments.Works — what the arguments cite

The works the arguments cite that the library itself does not. Every entry was
checked against a public catalogue (Open Library, Crossref) before being
committed, as the library's are (`Testimony.Bib.Works`), and **no identifier in
this file was written from memory.** Where an identifier could not be tied to a
specific printing, the field is `none` and the entry renders as unverified —
which is the rule working, not failing.

An argument may also cite the library's entries, which it imports; the
bibliography the documentation publishes is the two registries together
(`bibliography`). The module ends with `derive_bib_registry`, which must stay in
this file: the attribute's local state is what the command reads.
-/

namespace TestimonyArguments

open Testimony.Bib

/-- Raymond Brown's study of the infancy narratives — the standard critical
treatment, and the source for the multiple-attestation premise in
`BornOfAVirgin`. -/
@[bib_entry] def brownBirthMessiah : BibEntry := .book
  { core :=
      { key := "brown-birth-messiah-1993"
      , contributors := { authors := [.person "Raymond E." "Brown"] }
      , title := "The Birth of the Messiah"
      , subtitle := some
          "A Commentary on the Infancy Narratives in the Gospels of Matthew and Luke"
      , year := some { value := 1993 }
      , identifiers := [.isbn "9780385472029"] }
  , publisher := "Doubleday"
  , place := some "New York"
  , edition := some "new updated edition"
  , series := some "Anchor Bible Reference Library" }

/-- Biblia Hebraica Stuttgartensia, the standard critical edition of the Hebrew
Bible. Unverified for the same reason as `ubs5`. -/
@[bib_entry] def bhs : BibEntry := .criticalEdition
  { core :=
      { key := "bhs-1997"
      , role := .text
      , contributors := { editors := [.person "Karl" "Elliger", .person "Wilhelm" "Rudolph"] }
      , title := "Biblia Hebraica Stuttgartensia"
      , year := some { value := 1997 } }
  , publisher := "Deutsche Bibelgesellschaft"
  , place := some "Stuttgart"
  , edition := some "5th edition"
  , siglum := some "BHS" }

/-- Dunn's collected essays on the New Perspective. The source for the rival
reading of ἔργα νόμου ("works of the law") as covenant boundary markers. -/
@[bib_entry] def dunnNewPerspective : BibEntry := .book
  { core :=
      { key := "dunn-new-perspective-2005"
      , contributors := { authors := [.person "James D. G." "Dunn"] }
      , title := "The New Perspective on Paul"
      , year := some { value := 2005 }
      , identifiers := [.isbn "9783161486777"] }
  , publisher := "Mohr Siebeck"
  , place := some "Tübingen"
  , series := some "Wissenschaftliche Untersuchungen zum Neuen Testament" }

/-- Wright's popular statement of the New Perspective's account of
justification. -/
@[bib_entry] def wrightWhatPaulSaid : BibEntry := .book
  { core :=
      { key := "wright-what-paul-said-1997"
      , contributors := { authors := [.person "N. T." "Wright"] }
      , title := "What Saint Paul Really Said"
      , subtitle := some "Was Paul of Tarsus the Real Founder of Christianity?"
      , year := some { value := 1997 }
      , identifiers := [.isbn "9780802844453"] }
  , publisher := "Wm. B. Eerdmans"
  , place := some "Grand Rapids" }

/-- Tanner's critical edition of the conciliar decrees — the citable text of
Trent's Decree on Justification, used by the `tridentine` package. -/
@[bib_entry] def tannerDecrees : BibEntry := .book
  { core :=
      { key := "tanner-decrees-1990"
      , role := .authority
      , contributors := { editors := [.person "Norman P." "Tanner"] }
      , title := "Decrees of the Ecumenical Councils"
      , year := some { value := 1990 }
      , identifiers := [.isbn "9780878404902"] }
  , publisher := "Georgetown University Press"
  , place := some "Washington, DC"
  , totalVolumes := some 2 }

/-- The Sixth Session of the Council of Trent, with its decree on justification and
its canons, which dates what Trent decided on justification: the session was
"celebrated on the thirteenth day of the month of January, 1547", as Waterworth's
translation heads it (Hanover College transcription, read 2026-11-22). Cited
through Tanner's edition. -/
@[bib_entry] def trentSessionVI : BibEntry := .ancientWork
  { core :=
      { key := "trent-session-vi-1547"
      , role := .authority
      , contributors := { authors := [.corporate "Council of Trent"] }
      , title := "The Sixth Session: Decree on Justification" }
  , composed := some { value := 1547 }
  , editionUsed := some "tanner-decrees-1990" }

/-- Marshall's NIGTC commentary on Luke — a commentary on the Greek text, which
is what an argument about the sense of σῴζω ("save" or "healed") needs. -/
@[bib_entry] def marshallLuke : BibEntry := .book
  { core :=
      { key := "marshall-luke-1978"
      , contributors := { authors := [.person "I. Howard" "Marshall"] }
      , title := "The Gospel of Luke"
      , subtitle := some "A Commentary on the Greek Text"
      , year := some { value := 1978 }
      , identifiers := [.isbn "9780802835123"] }
  , publisher := "Wm. B. Eerdmans"
  , place := some "Grand Rapids"
  , series := some "New International Greek Testament Commentary" }

/-- Padilla's narrative-critical reading of Luke 7:36–50: the woman "loves much
because she has been forgiven much" (p. 54), and the passage is "about how
Jesus's love, demonstrated in forgiveness, is received by faith" (p. 55). The
modern exegete for the dominical strand's reading of 7:47 and 7:50. Checked
against the publisher's own copy of the issue; the journal registers no DOI. -/
@[bib_entry] def padillaNarrativeCriticism : BibEntry := .article
  { core :=
      { key := "padilla-narrative-criticism-2021"
      , contributors := { authors := [.person "Osvaldo" "Padilla"] }
      , title := "Narrative Criticism in the Gospels and Acts"
      , year := some { value := 2021 }
      , identifiers :=
          [ .url "https://www.sebts.edu/wp-content/uploads/2023/06/Issue-12.2.pdf"
                 (some "2026-09-24") ] }
  , journal := "Southeastern Theological Review"
  , volume := some "12"
  , issue := some "2"
  , pages := some (35, 55) }

/-- Calvin's commentary on John, for 6:29: faith is "a passive work, to which no
reward can be paid", which "bestows on man no other righteousness than that which
he receives from Christ". The Reformed reading of the Johannine strand's hinge.
The 1847 Calvin Translation Society edition, as scanned by the Internet Archive
and transcribed by the Christian Classics Ethereal Library. -/
@[bib_entry] def calvinJohn : BibEntry := .book
  { core :=
      { key := "calvin-commentary-john-1847"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "William" "Pringle"] }
      , title := "Commentary on the Gospel According to John"
      , year := some { value := 1847 }
      , identifiers :=
          [ .url "https://archive.org/details/commentaryongosp01calvuoft"
                 (some "2026-09-24") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "1" }

/-- Westcott's commentary on John, for his note on "believeth not" at 3:36: the
Greek is "disobeyeth" (ὁ ἀπειθῶν, "rejects"), and "Disbelief is regarded in its activity"
(p. 62). The edition read is the 1892 printing scanned at the Internet Archive,
which Open Library records as OL7171440M. It carries no ISBN. -/
@[bib_entry] def westcottJohn : BibEntry := .book
  { core :=
      { key := "westcott-john-1892"
      , role := .witness
      , contributors := { authors := [.person "Brooke Foss" "Westcott"] }
      , title := "The Gospel According to St. John"
      , subtitle := some "The Authorised Version with Introduction and Notes"
      , year := some { value := 1892 }
      , identifiers :=
          [ .url "https://archive.org/details/gospelaccordingt00westuoft"
                 (some "2026-11-09") ] }
  , publisher := "John Murray"
  , place := some "London" }

/-- Stettler's article: Paul did not invent justification without works, because
Jesus taught it first, in narrative form, in the parable of the Pharisee and the
tax collector (Luke 18:9–14), and the formulas Paul quotes in Galatians 2:16 and
Romans 3:28 may have been framed from that parable. Known from the article's
abstract and the Tübingen repository's record; the identifiers were checked
against Crossref. -/
@[bib_entry] def stettlerJustificationByFaith : BibEntry := .article
  { core :=
      { key := "stettler-did-paul-invent-justification-2015"
      , contributors := { authors := [.person "Hanna" "Stettler"] }
      , title := "Did Paul Invent Justification by Faith?"
      , year := some { value := 2015 }
      , identifiers := [.doi "10.53751/001c.29395"] }
  , journal := "Tyndale Bulletin"
  , volume := some "66"
  , issue := some "2"
  , pages := some (161, 196) }

/-- Schreiner's article on James and Paul: "the works necessary for justification
aren't the basis for salvation and in that sense don't contribute to salvation.
They are the necessary evidence for and fruit of salvation" (p. 55). Read in the
seminary's own PDF of the issue; Crossref finds no DOI. -/
@[bib_entry] def schreinerJustificationByWorks : BibEntry := .article
  { core :=
      { key := "schreiner-justification-by-works-2015"
      , contributors := { authors := [.person "Thomas R." "Schreiner"] }
      , title := "Justification by Works and Sola Fide"
      , year := some { value := 2015 }
      , identifiers :=
          [ .url ("https://equip.sbts.edu/wp-content/uploads/sites/5/2016/05/" ++
                  "Justification-by-Works-and-Sola-Fide.pdf")
                 (some "2026-11-10") ] }
  , journal := "The Southern Baptist Journal of Theology"
  , volume := some "19"
  , issue := some "4"
  , pages := some (39, 58) }

/-- Carson's commentary on John, for 3:36: "whoever disobeys the Son (that is what
the verb means...)", and "failure to trust him is as much disobedience as
unbelief". Read through the e-book's search; cited by verse, not page. -/
@[bib_entry] def carsonJohn : BibEntry := .book
  { core :=
      { key := "carson-john-1991"
      , contributors := { authors := [.person "D. A." "Carson"] }
      , title := "The Gospel according to John"
      , year := some { value := 1991 }
      , identifiers := [.isbn "9780802836830"] }
  , publisher := "Wm. B. Eerdmans"
  , series := some "Pillar New Testament Commentary" }

/-- Ridderbos's commentary on John, for 3:36: "'Disobeys' serves as a description
of 'unbelief'". Read through the e-book's search; cited by verse, not page. The
translator's name is not given, because the catalogue record does not show it. -/
@[bib_entry] def ridderbosJohn : BibEntry := .book
  { core :=
      { key := "ridderbos-john-1997"
      , contributors := { authors := [.person "Herman" "Ridderbos"] }
      , title := "The Gospel of John"
      , subtitle := some "A Theological Commentary"
      , year := some { value := 1997 }
      , identifiers := [.isbn "9780802804532"] }
  , publisher := "Wm. B. Eerdmans" }

/-- Morris's commentary on Matthew, for 7:21: "This is not salvation by works: the
contrast is not between merit and grace, but between profession and way of life."
Read through the e-book's search; cited by verse, not page. -/
@[bib_entry] def morrisMatthew : BibEntry := .book
  { core :=
      { key := "morris-matthew-1992"
      , contributors := { authors := [.person "Leon" "Morris"] }
      , title := "The Gospel according to Matthew"
      , year := some { value := 1992 }
      , identifiers := [.isbn "9780802836960"] }
  , publisher := "Wm. B. Eerdmans"
  , series := some "Pillar New Testament Commentary" }

/-- Hoekema on sanctification: good works "must not be thought of as meritorious
... Yet they are necessary", the fruit of salvation (Ephesians 2:10); and the
ground of justification is not "the imperfect obedience of faith". Read through
the e-book's search; cited as a whole. The year is the catalogued printing. -/
@[bib_entry] def hoekemaSavedByGrace : BibEntry := .book
  { core :=
      { key := "hoekema-saved-by-grace-1994"
      , contributors := { authors := [.person "Anthony A." "Hoekema"] }
      , title := "Saved by Grace"
      , year := some { value := 1994 }
      , identifiers := [.isbn "9780802808578"] }
  , publisher := "Wm. B. Eerdmans" }

/-- Murray on justification: "It is living faith that justifies", for "faith
without works is dead". Read through the e-book's search; cited as a whole. The
year is the catalogued new edition. -/
@[bib_entry] def murrayRedemption : BibEntry := .book
  { core :=
      { key := "murray-redemption-1984"
      , contributors := { authors := [.person "John" "Murray"] }
      , title := "Redemption Accomplished and Applied"
      , year := some { value := 1984 }
      , identifiers := [.isbn "9780802811431"] }
  , publisher := "Wm. B. Eerdmans" }

/-- Stanley on works in the Synoptic Gospels: "Endurance is a condition for final
salvation", and works "a condition to final salvation". A modern reader who
takes the obedience of Matthew 7:21 as a condition, not only as evidence. Read
through the book's search; cited as a whole. -/
@[bib_entry] def stanleyDidJesusTeach : BibEntry := .book
  { core :=
      { key := "stanley-did-jesus-teach-2006"
      , contributors := { authors := [.person "Alan P." "Stanley"] }
      , title := "Did Jesus Teach Salvation by Works?"
      , subtitle := some "The Role of Works in Salvation in the Synoptic Gospels"
      , year := some { value := 2006 }
      , identifiers := [.isbn "9781597526807"] }
  , publisher := "Pickwick Publications"
  , series := some "Evangelical Theological Society Monograph Series" }

/-- Swete's edition of the Septuagint, volume 2, for the Greek of Sirach 18:22:
"μὴ ἐμποδισθῇς τοῦ ἀποδοῦναι εὐχὴν εὐκαίρως [let nothing hinder you from paying
a vow in due time], καὶ μὴ μείνῃς ἕως θανάτου δικαιωθῆναι [and do not wait until
death to be justified]". Read in the Internet Archive's scan, whose record gives the
publisher as Cambridge University Press and the set's dates as 1896–1905; no
year is given for the volume, because the record does not give one. -/
@[bib_entry] def sweteSeptuagint : BibEntry := .book
  { core :=
      { key := "swete-old-testament-in-greek"
      , contributors := { editors := [.person "Henry Barclay" "Swete"] }
      , title := "The Old Testament in Greek according to the Septuagint"
      , identifiers :=
          [ .url "https://archive.org/details/oldtestamentingr02swetuoft" (some "2026-11-10") ] }
  , publisher := "Cambridge University Press"
  , place := some "Cambridge"
  , volume := some "2" }

/-- The English Standard Version, the English Bible most of these pages quote.
First published by Crossway in 2001; quoted from the current text edition, which
the publisher gives as "ESV Text Edition: 2025". No ISBN is given, because the
catalogued ISBN is that of a 2001 printing. Crossway allows up to 500 verses to
be quoted without written permission, so long as they are not a whole book and
not a quarter or more of the work that quotes them, with the notice the entry's
note gives. -/
@[bib_entry] def esv : BibEntry := .book
  { core :=
      { key := "crossway-esv-2001"
      , contributors := {}
      , title := "The Holy Bible, English Standard Version"
      , year := some { value := 2001 }
      , note := some ("Quoted from ESV Text Edition: 2025. Scripture quotations " ++
          "from the ESV are from the ESV® Bible (The Holy Bible, English " ++
          "Standard Version®), © 2001 by Crossway, a publishing ministry of Good " ++
          "News Publishers. Used by permission. All rights reserved.")
      , identifiers := [.url "https://www.esv.org/" (some "2026-11-10")] }
  , publisher := "Crossway"
  , place := some "Wheaton, Illinois" }

/-- The Legacy Standard Bible, which the chapters on Scripture alone quote, and
the other pages where a quotation is marked LSB. A revision of the New American
Standard Bible by the Lockman Foundation, published in 2021 with Three Sixteen
Publishing; its Old Testament is made from Kittel's *Biblia Hebraica* and its
New from the 27th edition of Nestle–Aland, with the 28th in the General
Epistles (the translators' foreword). Read on the publisher's site, so no single
printing's ISBN is recorded. The publisher allows up to 1,000 verses to be
quoted without written permission, so long as they are not a whole book and not
half or more of the work that quotes them, with the notice the entry's note
gives, which on a web page must link to LSBible.org. -/
@[bib_entry] def lsb : BibEntry := .webPage
  { core :=
      { key := "lockman-lsb-2021"
      , role := .text
      , contributors := { authors := [.corporate "The Lockman Foundation"] }
      , title := "Legacy Standard Bible"
      , year := some { value := 2021 }
      , note := some ("Scripture quotations from the LSB are taken from the (LSB®) Legacy " ++
          "Standard Bible®, Copyright © 2021 by The Lockman Foundation. Used by " ++
          "permission. All rights reserved. Managed in partnership with Three Sixteen " ++
          "Publishing Inc. LSBible.org and 316publishing.com.")
      , identifiers := [.url "https://lsbible.org/" (some "2026-11-18")] }
  , site := some "LSBible.org" }

/-- The NET Bible, which the chapter "What Scripture says" of sola fide quotes,
each quotation marked (NET). Published by Biblical Studies Press, its second
edition in 2019; the text is read through Bible.org's own service
(labs.bible.org), so no single printing's ISBN is recorded. The publisher allows
the text to be quoted without written permission in a work given away free, so
long as each quotation is followed by "(NET)" and the work carries the notice
the entry's note gives (netbible.com/copyright, read 24 November 2026). -/
@[bib_entry] def netBible : BibEntry := .webPage
  { core :=
      { key := "bsp-net-bible-2019"
      , role := .text
      , contributors := { authors := [.corporate "Biblical Studies Press"] }
      , title := "The NET Bible"
      , year := some { value := 2019 }
      , note := some ("Scripture quoted by permission. Quotations designated (NET) are " ++
          "from the NET Bible® copyright ©1996, 2019 by Biblical Studies Press, L.L.C. " ++
          "http://netbible.com All rights reserved.")
      , identifiers := [.url "https://netbible.com/copyright" (some "2026-11-24")] }
  , site := some "netbible.com" }

/-- Calvin's *Antidote* to the decree on justification of Trent's sixth session,
written in 1547. Beveridge's translation numbers the decree's chapter on
the increase of justification XI ("Under the eleventh head"); in Trent's own
numbering it is chapter 10. Quoted from the Internet Archive's scan of the
1851 volume, whose title page gives the year (the scan's catalogue entry says
1844). -/
@[bib_entry] def calvinAntidote : BibEntry := .book
  { core :=
      { key := "calvin-antidote-trent-1851"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "Henry" "Beveridge"] }
      , title := "Acts of the Council of Trent, with the Antidote"
      , year := some { value := 1851 }
      , identifiers :=
          [ .url "https://archive.org/details/tractsrelatingto3calv" (some "2026-11-11") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , series := some "Tracts Relating to the Reformation"
  , volume := some "3" }

/-- Buchanan's Cunningham Lectures on justification. Justification is "an act ...
which is completed at once, and not a work which is gradually accomplished by
successive acts", and "there is no second Justification, properly so called"
(p. 251, read on the page image). -/
@[bib_entry] def buchananJustification : BibEntry := .book
  { core :=
      { key := "buchanan-justification-1867"
      , contributors := { authors := [.person "James" "Buchanan"] }
      , title := "The Doctrine of Justification: An Outline of Its History in the " ++
          "Church, and of Its Exposition from Scripture"
      , year := some { value := 1867 }
      , identifiers :=
          [ .url "https://archive.org/details/doctrineofjustif00buch" (some "2026-11-11") ] }
  , publisher := "T. & T. Clark"
  , place := some "Edinburgh" }

/-- Turretin's *Institutes*, volume 2, in Giger's translation. Topic XVI, question
10 is on the unity, perfection and certainty of justification. Justification is
perfect, so that in itself it neither grows nor shrinks: in the Latin of the
1847 Edinburgh edition (XVI.x.11), "expers quoad se incrementi et decrementi,
nec recipiat magis et minus". The English pages are not verified, so it is
cited by topic and question. -/
@[bib_entry] def turretinInstitutes2 : BibEntry := .book
  { core :=
      { key := "turretin-institutes-2-1993"
      , contributors :=
          { authors := [.person "Francis" "Turretin"]
          , editors := [.person "James T." "Dennison"]
          , translators := [.person "George Musgrave" "Giger"] }
      , title := "Institutes of Elenctic Theology: Eleventh Through Seventeenth Topics"
      , year := some { value := 1993 }
      , identifiers := [.isbn "9780875524528"] }
  , publisher := "P & R Publishing"
  , place := some "Phillipsburg, N.J."
  , volume := some "2" }

/-- Calvin's commentary on the Catholic Epistles, in John Owen's translation for
the Calvin Translation Society (Edinburgh, 1855; the title page of the scan at the
Internet Archive reads M.DCCC.LV). Cited by verse from the Christian Classics
Ethereal Library's text, which has no page numbers, and by page from the scan.
On James 2:23: "The imputation of righteousness which Moses mentions, preceded
more than thirty years the work by which they would have Abraham to have been
justified." On 2 Peter 2:21 (p. 411): "The faithful also do indeed sin; but as
they allow not dominion to sin, they do not fall away from the grace of God". -/
@[bib_entry] def calvinCatholicEpistles : BibEntry := .book
  { core :=
      { key := "calvin-commentaries-catholic-epistles"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "John" "Owen"] }
      , title := "Commentaries on the Catholic Epistles"
      , year := some { value := 1855 }
      , identifiers :=
          [ .url "https://www.ccel.org/ccel/calvin/calcom45.html" (some "2026-11-11")
          , .url "https://archive.org/details/commentariesonca00calvuoft"
                 (some "2026-11-15") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh" }

/-- Calvin's commentaries on the Catholic Epistles, first published in Latin at
Geneva in 1551, dated for the exchange on James's "justified". Read in Owen's
translation of 1855 (`calvinCatholicEpistles`), whose pages the library cites. -/
@[bib_entry] def calvinCatholicEpistlesWork : BibEntry := .ancientWork
  { core :=
      { key := "calvin-catholic-epistles-1551"
      , role := .witness
      , contributors := { authors := [.person "John" "Calvin"] }
      , title := "Commentaries on the Catholic Epistles" }
  , originalTitle := some "Commentarii in epistolas canonicas"
  , composed := some { value := 1551 }
  , editionUsed := some "calvin-commentaries-catholic-epistles" }

/-- Knoppers's critique of Weinfeld's division of covenants into grants and
treaties. He quotes Weinfeld, p. 185: "the grant is a reward for loyalty and good
deeds already performed, the treaty is an inducement for future loyalty" (p.
672). He answers that "Land grants are not predominantly unconditional" (p. 686),
and that "Continuing or future loyalty can be assumed or stipulated, even though
the basic promise may be unaffected by (dis)loyalty" (p. 696). Read in the
JSTOR text. -/
@[bib_entry] def knoppersRoyalGrants : BibEntry := .article
  { core :=
      { key := "knoppers-royal-grants-1996"
      , contributors := { authors := [.person "Gary N." "Knoppers"] }
      , title := "Ancient Near Eastern Royal Grants and the Davidic Covenant: A Parallel?"
      , year := some { value := 1996 }
      , identifiers := [.doi "10.2307/605439"] }
  , journal := "Journal of the American Oriental Society"
  , volume := some "116"
  , issue := some "4"
  , pages := some (670, 697) }

/-- Kuruvilla on Genesis 22: the blessing sworn there is "contingent upon his
obedience" (p. 507), an enhancement that is "more like an unexpected bonus,
which, of course, is what grace is all about" (p. 506 n. 58). He grants that
"faithlessness characterized Abraham's response to God" in the Hagar episode (p.
497), and answers Calvin's reading of 22:15 as confirmation only (p. 506). He
quotes Moberly (VT 38, 1988, 320–21) and Wenham. Read in the ETS PDF. -/
@[bib_entry] def kuruvillaAqedah : BibEntry := .article
  { core :=
      { key := "kuruvilla-aqedah-2012"
      , contributors := { authors := [.person "Abraham" "Kuruvilla"] }
      , title := "The Aqedah (Genesis 22): What Is the Author Doing with What He Is Saying?"
      , year := some { value := 2012 }
      , identifiers :=
          [ .url ("https://etsjets.org/wp-content/uploads/2012/10/files_JETS-PDFs_55_55-3_" ++
                  "JETS_55-3_489-508_Kuruvilla.pdf") (some "2026-11-11") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "55"
  , issue := some "3"
  , pages := some (489, 508) }

/-- Hahn on Galatians 3:15–18 and the binding of Isaac. The covenant Paul means
is "the Abrahamic covenant in its final form, as ratified most solemnly by God's
oath after the Aqedah (Gen 22:15-18)" (p. 92), and "the binding of Isaac ...
merits from God a covenant oath to bless the ἔθνη [the nations] through Abraham's 'seed'" (p.
93). He calls the oath "unilaterally" sworn (p. 95). Read in the scan on the
author's site, pp. 79 and 88–100; no DOI found. -/
@[bib_entry] def hahnCovenantOathAqedah : BibEntry := .article
  { core :=
      { key := "hahn-covenant-oath-aqedah-2005"
      , contributors := { authors := [.person "Scott W." "Hahn"] }
      , title := "Covenant, Oath, and the Aqedah: Διαθήκη in Galatians 3:15-18"
      , year := some { value := 2005 }
      , identifiers :=
          [ .url "https://scotthahn.com/s/CovenantOathAqedah.pdf" (some "2026-11-12") ] }
  , journal := "The Catholic Biblical Quarterly"
  , volume := some "67"
  , pages := some (79, 100) }

/-- Niehaus on the covenant with Abraham: one covenant, cut in Genesis 15, with
Genesis 17 and 22 as its later instruction. Abraham is "the father both of those
who, like him, would be justified by faith without circumcision (as in Genesis
15), and those who, like him, would be circumcised" (p. 260); the works "which
flowed from Abram's faith (and showed that his faith was real)" (p. 263). Read
in the ETS PDF; no DOI found. -/
@[bib_entry] def niehausAbrahamCovenant : BibEntry := .article
  { core :=
      { key := "niehaus-gods-covenant-abraham-2013"
      , contributors := { authors := [.person "Jeffrey J." "Niehaus"] }
      , title := "God's Covenant with Abraham"
      , year := some { value := 2013 }
      , identifiers :=
          [ .url ("https://etsjets.org/wp-content/uploads/2013/06/files_JETS-PDFs_56_56-2_" ++
                  "JETS_56-2_249-271_Niehaus.pdf") (some "2026-11-12") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "56"
  , issue := some "2"
  , pages := some (249, 271) }

/-- Kline on Genesis 15 as a covenant ratified by God's oath. Not read; cited as a
whole for the reading the commentators below share. -/
@[bib_entry] def klineKingdomPrologue : BibEntry := .book
  { core :=
      { key := "kline-kingdom-prologue-2006"
      , contributors := { authors := [.person "Meredith G." "Kline"] }
      , title := "Kingdom Prologue: Genesis Foundations for a Covenantal Worldview"
      , year := some { value := 2006 }
      , identifiers := [.isbn "9781597525640"] }
  , publisher := "Wipf and Stock" }

/-- Robertson on the covenants, Genesis 15 among them. Not read; cited as a
whole. -/
@[bib_entry] def robertsonChristOfTheCovenants : BibEntry := .book
  { core :=
      { key := "robertson-christ-covenants-1980"
      , contributors := { authors := [.person "O. Palmer" "Robertson"] }
      , title := "The Christ of the Covenants"
      , year := some { value := 1980 }
      , identifiers := [.isbn "0875524184"] }
  , publisher := "Presbyterian and Reformed" }

/-- Wenham's commentary on Genesis 1–15. Not read; cited as a whole. -/
@[bib_entry] def wenhamGenesis1 : BibEntry := .book
  { core :=
      { key := "wenham-genesis-1-15-1987"
      , contributors := { authors := [.person "Gordon J." "Wenham"] }
      , title := "Genesis 1–15"
      , year := some { value := 1987 }
      , identifiers := [.isbn "0849902002"] }
  , publisher := "Word Books"
  , place := some "Waco, Texas"
  , series := some "Word Biblical Commentary"
  , seriesNumber := some "1" }

/-- Weinfeld's comparison of the covenants with Abraham and David to the royal
grants of the ancient Near East. Volume, issue and DOI from Crossref; the last
page from the KEIBI index. Not read; cited as a whole. -/
@[bib_entry] def weinfeldCovenantOfGrant : BibEntry := .article
  { core :=
      { key := "weinfeld-covenant-of-grant-1970"
      , contributors := { authors := [.person "M." "Weinfeld"] }
      , title := "The Covenant of Grant in the Old Testament and in the Ancient Near East"
      , year := some { value := 1970 }
      , identifiers := [.doi "10.2307/598135"] }
  , journal := "Journal of the American Oriental Society"
  , volume := some "90"
  , issue := some "2"
  , pages := some (184, 203) }

/-- Luther's 1535 lectures on Galatians, for his answer to faith formed by
charity: at 3:11, "to speak of formed or unformed faith, a sort of double faith,
is contrary to the Scriptures"; at 3:12, "if the law requires charity, charity
is part of the Law and not of faith". Cited as the Project Gutenberg text of
Theodore Graebner's translation, which is the text that was read; the printed
edition behind it is not verified in a catalogue. -/
@[bib_entry] def lutherGalatians : BibEntry := .book
  { core :=
      { key := "luther-commentary-galatians-1998"
      , role := .witness
      , contributors :=
          { authors := [.person "Martin" "Luther"]
          , translators := [.person "Theodore" "Graebner"] }
      , title := "Commentary on the Epistle to the Galatians"
      , year := some { value := 1998 }
      , identifiers :=
          [ .url "https://www.gutenberg.org/ebooks/1549" (some "2026-09-25") ]
      , note := some "Project Gutenberg eBook #1549; lectures of 1535." }
  , publisher := "Project Gutenberg" }

/-- Aquinas's lectures on John, for 6:29 (cap. 6, lect. 3, n. 901): Paul
distinguishes faith "only from external works", and to believe *in* God as one's
end "is proper to faith living through the love of charity". The rival reading
of the Johannine strand's hinge. Cited by the Marietti paragraph numbers, which
this translation keeps; the passage was read in Larcher's translation. -/
@[bib_entry] def aquinasJohn : BibEntry := .book
  { core :=
      { key := "aquinas-commentary-john-2012"
      , role := .witness
      , contributors :=
          { authors := [.single "Thomas Aquinas"]
          , editors := [.person "Daniel A." "Keating", .person "Matthew" "Levering"]
          , translators := [.person "Fabian R." "Larcher", .person "James A." "Weisheipl"] }
      , title := "Commentary on the Gospel of John, Chapters 6–12"
      , year := some { value := 2012 }
      , identifiers := [.isbn "9780813217741"] }
  , publisher := "Catholic University of America Press" }

/-- Moo on James, for the reading that James's target is a barren faith rather
than Paul's doctrine of justification. -/
@[bib_entry] def mooJames : BibEntry := .book
  { core :=
      { key := "moo-james-2000"
      , contributors := { authors := [.person "Douglas J." "Moo"] }
      , title := "The Letter of James"
      , year := some { value := 2000 }
      , identifiers := [.isbn "9780851119779"] }
  , publisher := "Apollos"
  , place := some "Leicester"
  , series := some "Pillar New Testament Commentary" }

/-- Johnson's Anchor Bible commentary on James — the standard critical
treatment, and a check on reading James too readily as Paul's ally. -/
@[bib_entry] def johnsonJames : BibEntry := .book
  { core :=
      { key := "johnson-james-1995"
      , contributors := { authors := [.person "Luke Timothy" "Johnson"] }
      , title := "The Letter of James"
      , subtitle := some "A New Translation with Introduction and Commentary"
      , year := some { value := 1995 }
      , identifiers := [.isbn "9780385413602"] }
  , publisher := "Doubleday"
  , place := some "New York"
  , series := some "Anchor Bible" }

/-- The Westminster Confession of Faith, for the Reformed formulation that
saving faith is never alone. Public catalogues list only print-on-demand
reprints, with no scholarly edition to tie an identifier to, so this entry
carries none. Chapter XXXI, on synods and councils, is cited in the numbering of
1647 as Schaff prints it (*Creeds of Christendom*, volume 3), where the sections
the American revision numbers 2 and 3 are 3 and 4. -/
@[bib_entry] def westminsterConfession : BibEntry := .book
  { core :=
      { key := "westminster-confession-1647"
      , role := .authority
      , contributors := { authors := [.corporate "Westminster Assembly"] }
      , title := "The Westminster Confession of Faith"
      , year := some { value := 1647 }
      , note := some "Cited by chapter and section; no critical edition catalogued." }
  , publisher := "Westminster Assembly" }

/-- The Westminster Larger Catechism, which the Assembly finished with the Confession. Its
question 77, "Wherein do justification and sanctification differ?", says the two are
"inseparably joined" and yet "differ", with Scripture proofs printed clause by clause; cited by
question. -/
@[bib_entry] def westminsterLargerCatechism : BibEntry := .book
  { core :=
      { key := "westminster-larger-catechism-1647"
      , role := .authority
      , contributors := { authors := [.corporate "Westminster Assembly"] }
      , title := "The Larger Catechism"
      , year := some { value := 1647 }
      , note := some ("Cited by question; no critical edition catalogued. Scripture proofs as " ++
          "printed in the Orthodox Presbyterian Church's edition with proofs, read 2026-11-15.") }
  , publisher := "Westminster Assembly" }

/-- Miravalle's short Mariology, the source for reading Genesis 3:15 as the
protoevangelium, "the first reference to Jesus as the future Redeemer of the
world", and for the remark that it is "strange ... to talk about the 'seed' of a
woman rather than the seed of a man — already a hint of Mary's virginal
conception of Jesus!", in the chapter on the Immaculate Conception. The revised
edition of 2014, with a foreword by Michael Gaitley; Open Library gives Marian
Press as its publisher, the Library of Congress record Lighthouse Catholic Media,
Sycamore, Illinois. Read in the Internet Archive's scan through its full-text
search, without seeing the page images, so it is cited whole; ISBN verified at
Open Library.

The library once cited *Meet Mary* (Sophia, 2007) at pages 9–10 for this and
for the Micah strand. No text of that book could be reached to check either
claim, and the passages were found here and in *Introduction to Mary*, so it is
no longer cited. -/
@[bib_entry] def miravalleMeetYourMother : BibEntry := .book
  { core :=
      { key := "miravalle-meet-your-mother-2014"
      , contributors := { authors := [.person "Mark I." "Miravalle"] }
      , title := "Meet Your Mother"
      , subtitle := some "A Brief Introduction to Mary"
      , year := some { value := 2014 }
      , identifiers := [.isbn "9781596143067"] }
  , publisher := "Lighthouse Catholic Media"
  , place := some "Sycamore, IL"
  , edition := some "Revised edition" }

/-- Miravalle's survey of Marian doctrine, which collates the papal teaching the
`catholic` package in `BornOfAVirgin` appeals to. Open Library catalogues the
1993 Santa Barbara and 1997 printings, not the 2020 Goleta printing cited here;
the ISBN is carried across all three, so it is the catalogued identifier and the
year and place are not. -/
@[bib_entry] def miravalleIntroductionToMary : BibEntry := .book
  { core :=
      { key := "miravalle-introduction-mary-2020"
      , contributors := { authors := [.person "Mark I." "Miravalle"] }
      , title := "Introduction to Mary"
      , subtitle := some "The Heart of Marian Doctrine and Devotion"
      , year := some { value := 2020 }
      , identifiers := [.isbn "9781882972067"]
      , note := some
          ("ISBN is shared with the 1993 and 1997 Queenship printings; " ++
           "pagination cited is the 2020 printing's.") }
  , publisher := "Queenship Publishing"
  , place := some "Goleta, CA" }

/-- Rico and Gentry's linguistic monograph on Isaiah 7:14 — the hardest
sustained case that עַלְמָה ("virgin" or "young woman") denotes a young virgin and that παρθένος
("virgin" or "young woman") means virgin throughout Semitic Koine. Open Library records the three
2020 Wipf & Stock ISBNs without their bindings; the book's copyright page and the
publisher's page tie 9781498230162 to the paperback, 9781498230179 to the
hardcover and 9781498230186 to the ebook. Pages are cited from the paperback,
read in its Google Books preview, so that is the identifier recorded. -/
@[bib_entry] def ricoGentryInfantKing : BibEntry := .book
  { core :=
      { key := "rico-gentry-infant-king-2020"
      , contributors :=
          { authors := [.person "Christophe" "Rico", .person "Peter J." "Gentry"] }
      , title := "The Mother of the Infant King, Isaiah 7:14"
      , subtitle := some
          "'almâ and parthenos in the World of the Bible — A Linguistic Perspective"
      , year := some { value := 2020 }
      , identifiers := [.isbn "9781498230162"]
      , note := some
          ("Paperback; pages cited from it. Hardcover ISBN 9781498230179, " ++
           "ebook 9781498230186.") }
  , publisher := "Wipf & Stock"
  , place := some "Eugene, OR" }

/-- Walton's study of the name and sign of Isaiah 7:14. Cited for the rival
reading of the Septuagint: παρθένος ("virgin" or "young woman") had a broader sense before the New
Testament, "Therefore the LXX is not necessarily betraying an interpretation as
virgin by choosing this term" (293). Read from the society's scan of the
printed pages; JETS registers no DOIs, so the identifier is that scan. -/
@[bib_entry] def waltonWhatsInAName : BibEntry := .article
  { core :=
      { key := "walton-whats-in-a-name-1987"
      , contributors := { authors := [.person "John H." "Walton"] }
      , title := "Isa 7:14: What's in a Name?"
      , year := some { value := 1987 }
      , identifiers :=
          [ .url ("https://etsjets.org/wp-content/uploads/2010/08/" ++
                  "files_JETS-PDFs_30_30-3_30-3-pp289-306_JETS.pdf")
                 (some "2026-10-17") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "30"
  , issue := some "3"
  , pages := some (289, 306) }

/-- Bratcher's study of Isaiah 7:14 for translators. Cited on both sides of the
Septuagint dispute, as he stands: παρθένος ("virgin" or "young woman") "definitely means 'virgin' in
the LXX", Genesis 34:3 being an inexplicable exception (113); the translator meant a
young woman "at that time virgin" who would conceive "in the normal way" (115);
and עַלְמָה ("virgin" or "young woman") is "neutral, so far as virginity is concerned" (105), so the
Greek does not fix the Hebrew. Read in full from the United Bible Societies' copy;
verified at Crossref, DOI 10.1177/000608445800900301. -/
@[bib_entry] def bratcherStudyOfIsaiah : BibEntry := .article
  { core :=
      { key := "bratcher-study-of-isaiah-1958"
      , contributors := { authors := [.person "Robert G." "Bratcher"] }
      , title := "A Study of Isaiah 7:14"
      , subtitle := some
          ("Its Meaning and Use in the Masoretic Text, the Septuagint and the " ++
           "Gospel of Matthew")
      , year := some { value := 1958 }
      , identifiers := [.doi "10.1177/000608445800900301"] }
  , journal := "The Bible Translator"
  , volume := some "9"
  , issue := some "3"
  , pages := some (97, 126) }

/-- Meade's comment on his own post on the ancient versions of Isaiah 7:14: one of
two readers found who grant Rico and Gentry's evidence — Trypho's objection and
the revisers' νεᾶνις ("young woman" or "girl") — and deny their conclusion about the Septuagint's
παρθένος ("virgin" or "young woman"); Davidson is the other. An informal comment, which revises his
own earlier view in the same thread; cited for what it says, and the citations of it
say what it is. Read on the blog itself, where the comment is signed John Meade
and dated 9 January 2013, 8:39 pm. -/
@[bib_entry] def meadeAncientVersionsComment : BibEntry := .webPage
  { core :=
      { key := "meade-ancient-versions-comment-2013"
      , contributors := { authors := [.person "John" "Meade"] }
      , title := "Comment of 9 January 2013 on \"The Ancient Versions on Isaiah 7.14\""
      , year := some { value := 2013 }
      , identifiers :=
          [ .url ("https://septuagintstudies.wordpress.com/2009/05/16/" ++
                  "the-ancient-versions-on-isaiah-7-14/#comment-764")
                 (some "2026-10-21") ] }
  , site := some "LXX Studies" }

/-- The standard lexicon of ancient Greek (LSJ), ninth edition. Cited for what
the Septuagint's law calls τὰ παρθένια: "signs of virginity, LxxDe.22.15"; and
for παρθένος ("virgin" or "young woman") "of unmarried women who are not virgins" in classical Greek
(1339). Read in the 1940 printing; the 1968 Supplement (116) withdraws *Iliad* 2.514 from
that sense. Verified at Open Library, ISBN 0198642148: the 1968 reprint with the
Supplement, whose lexicon pages are the 1940 ones. -/
@[bib_entry] def liddellScottJones : BibEntry := .book
  { core :=
      { key := "liddell-scott-jones-lexicon-1940"
      , role := .text
      , contributors :=
          { authors := [.person "Henry George" "Liddell", .person "Robert" "Scott"]
          , editors := [.person "Henry Stuart" "Jones", .person "Roderick" "McKenzie"] }
      , title := "A Greek-English Lexicon"
      , year := some { value := 1940 }
      , identifiers := [.isbn "0198642148"]
      , note := some "Ninth edition; the ISBN is the 1968 reprint with Supplement." }
  , publisher := "Clarendon Press"
  , place := some "Oxford"
  , edition := some "9th" }

/-- The *Middle Liddell*: Liddell and Scott's abridgement of their lexicon for students,
founded on its seventh edition. Cited for the plain English of a word where it is shorter
than the great lexicon's: νεᾶνις, "a young woman, girl, maiden"; σπέρμα, "seed,
offspring"; the husband of a woman's maidenhood, her "first husband"; and παῖς, "a
child". Read in the Perseus Project's digitization, at Logeion, accessed 27 November 2026.
The 1889 printing carries no ISBN; Open Library lists it under Clarendon Press. -/
@[bib_entry] def middleLiddell : BibEntry := .book
  { core :=
      { key := "liddell-scott-intermediate-lexicon-1889"
      , role := .text
      , contributors := { authors := [.person "Henry George" "Liddell", .person "Robert" "Scott"] }
      , title := "An Intermediate Greek-English Lexicon"
      , subtitle :=
          some "Founded upon the Seventh Edition of Liddell and Scott's Greek-English Lexicon"
      , year := some { value := 1889 }
      , identifiers := [ .url "https://logeion.uchicago.edu/" (some "2026-11-27") ] }
  , publisher := "Clarendon Press"
  , place := some "Oxford" }

/-- Muraoka's lexicon of the Septuagint. Cited for τὰ παρθένια, "tokens of
virginity: De 22.14, 15, 17, 20", and for παρθένος ("virgin" or "young woman"), glossed "young
woman", with the Septuagint's uses sorted under it: "not yet touched by a man" (Genesis
24:16), "so called just after having been raped" (Genesis 34:3), "virginity
stressed (?)" (Deuteronomy 22:23, 28) (535). Verified at Open Library, ISBN
9789042922488 (Peeters, 2009). -/
@[bib_entry] def muraokaLexiconSeptuagint : BibEntry := .book
  { core :=
      { key := "muraoka-lexicon-septuagint-2009"
      , role := .text
      , contributors := { authors := [.person "T." "Muraoka"] }
      , title := "A Greek-English Lexicon of the Septuagint"
      , year := some { value := 2009 }
      , identifiers := [.isbn "9789042922488"] }
  , publisher := "Peeters"
  , place := some "Louvain" }

/-- The Septuagint lexicon of Lust, Eynikel and Hauspie (LEH), revised edition.
Cited for παρθένος ("virgin" or "young woman"), glossed "virgin" first, then "young woman" and "a
girl of marriage-able age", and for παρθένια, "signs pertaining to virginity,
virginity", s.vv. Read in an electronic transcription whose title page gives the
Deutsche Bibelgesellschaft, 2003, and ISBN 3-438-05124-9; its print pages were
not seen. Open Library resolves the ISBN, but names the American Bible Society,
2004. -/
@[bib_entry] def lustLexiconSeptuagint : BibEntry := .book
  { core :=
      { key := "lust-lexicon-septuagint-2003"
      , role := .text
      , contributors :=
          { authors := [.person "J." "Lust", .person "E." "Eynikel", .person "K." "Hauspie"] }
      , title := "Greek-English Lexicon of the Septuagint"
      , year := some { value := 2003 }
      , identifiers := [.isbn "9783438051240"] }
  , publisher := "Deutsche Bibelgesellschaft"
  , place := some "Stuttgart"
  , edition := some "Revised" }

/-- The radiocarbon dating of the Great Isaiah Scroll, 1QIsaᵃ: calibrated to
335–122 BC at one standard deviation, against a palaeographic date of 150–125
BC (14, Table 2; 19, quoting Cross). Read in full; verified at Crossref, DOI
10.1017/S0033822200014740. -/
@[bib_entry] def jullRadiocarbonScrolls : BibEntry := .article
  { core :=
      { key := "jull-radiocarbon-dating-scrolls-1995"
      , contributors :=
          { authors := [ .person "A. J. Timothy" "Jull", .person "Douglas J." "Donahue"
                       , .person "Magen" "Broshi", .person "Emanuel" "Tov" ] }
      , title := "Radiocarbon Dating of Scrolls and Linen Fragments from the Judean Desert"
      , year := some { value := 1995 }
      , identifiers := [.doi "10.1017/S0033822200014740"] }
  , journal := "Radiocarbon"
  , volume := some "37"
  , issue := some "1"
  , pages := some (11, 19) }

/-- Bloch on who made the Peshitta. He counts its "virgin" at Isaiah 7:14 among
the passages "most decisive in favor of a purely Christian authorship", and
answers that none of them can be shown to be "part of the original version, and
not due to subsequent modifications" (218–19); the Old Testament Peshitta is "a
work of Jewish hands outside of Palestine" (218 n.). Read in JSTOR's Early
Journal Content; verified at Crossref, DOI 10.1086/369885. -/
@[bib_entry] def blochAuthorshipPeshitta : BibEntry := .article
  { core :=
      { key := "bloch-authorship-peshitta-1919"
      , contributors := { authors := [.person "Joshua" "Bloch"] }
      , title := "The Authorship of the Peshitta"
      , year := some { value := 1919 }
      , identifiers := [.doi "10.1086/369885"] }
  , journal := "The American Journal of Semitic Languages and Literatures"
  , volume := some "35"
  , issue := some "4"
  , pages := some (215, 222) }

/-- Van der Kooij on the ancient witnesses to Isaiah: the translator of the
Peshitta's Isaiah was probably a Jewish Christian (276–77), who knew the Greek
Isaiah (287), though 7:14 is not among the passages he gives for it. Read in the
open-access copy at Leiden; verified at Open Library, ISBN 3727802375. -/
@[bib_entry] def vanDerKooijTextzeugen : BibEntry := .book
  { core :=
      { key := "van-der-kooij-textzeugen-jesajabuches-1981"
      , contributors := { authors := [.person "Arie" "van der Kooij"] }
      , title := "Die alten Textzeugen des Jesajabuches"
      , subtitle := some "Ein Beitrag zur Textgeschichte des Alten Testaments"
      , year := some { value := 1981 }
      , identifiers := [.isbn "3727802375"] }
  , publisher := "Universitätsverlag; Vandenhoeck & Ruprecht"
  , place := some "Freiburg, Switzerland; Göttingen"
  , series := some "Orbis Biblicus et Orientalis"
  , seriesNumber := some "35" }

/-- Miller's study of the birth stories, the one reader found who takes up the
laws of Leviticus 21 and Deuteronomy 22 and denies that the word in them means
"virgin": their virginity "has to be inferred from the context". Read through
the Internet Archive's full-text search of its lending copy, without the page
images, so it is cited whole. Verified at Open Library, ISBN 9780944344958
(Polebridge Press, 2003). -/
@[bib_entry] def millerBornDivine : BibEntry := .book
  { core :=
      { key := "miller-born-divine-2003"
      , contributors := { authors := [.person "Robert J." "Miller"] }
      , title := "Born Divine"
      , subtitle := some "The Births of Jesus and Other Sons of God"
      , year := some { value := 2003 }
      , identifiers := [.isbn "9780944344958"] }
  , publisher := "Polebridge Press"
  , place := some "Santa Rosa, CA" }

/-- Chen's dissertation on the Peshitta of Isaiah, the most recent study of its
7:14. Its agreement with the Septuagint there "prevents us from drawing any
certain conclusion", and "any individual other than the translators/correctors
can be tempted to tamper with this verse" (104–5); yet "a loyal translator would
have no difficulty finding the cognate of עלמה [virgin or young woman]" (78). Read in Harvard's
repository, whose record gives the degree, the date and the persistent
address. -/
@[bib_entry] def chenPeshittaIsaiah : BibEntry := .thesis
  { core :=
      { key := "chen-peshitta-isaiah-2020"
      , contributors := { authors := [.person "Zhan" "Chen"] }
      , title := "An Investigation into the Peshitta of Isaiah"
      , year := some { value := 2020 }
      , identifiers :=
          [ .url "https://nrs.harvard.edu/URN-3:HUL.INSTREPOS:37368980" (some "2026-10-28") ] }
  , kind := "PhD diss."
  , institution := "Harvard University" }

/-- Davidson's article "Immanuel" in Hastings's dictionary. Cited for the older
answer to Rico and Gentry's evidence: the revisers wrote νεᾶνις ("young woman" or "girl") "possibly
to evade the technical sense put on the word by the Christians", παρθένος ("virgin" or "young
woman") having been "used generally for 'girl' or 'young woman'" (456). Bratcher quotes the
second clause (114). Read from the University of California's copy at the
Internet Archive: its copy of the volume is the third impression, of 1902, and
its title page gives the copyright as 1899. Published jointly with T. & T.
Clark, Edinburgh. -/
@[bib_entry] def davidsonImmanuel : BibEntry := .inCollection
  { core :=
      { key := "davidson-immanuel-1899"
      , contributors := { authors := [.person "A. B." "Davidson"] }
      , title := "Immanuel"
      , year := some { value := 1899 }
      , identifiers :=
          [ .url "https://archive.org/details/dictionaryofbibl02hast" (some "2026-10-21") ]
      , note := some "Volume II, Feign–Kinsman." }
  , containerTitle := "A Dictionary of the Bible"
  , containerEditors := [.person "James" "Hastings"]
  , publisher := "Charles Scribner's Sons"
  , place := some "New York"
  , pages := some (454, 456) }

/-- Frymer-Kensky's essay on virginity in the Hebrew Bible, cited for the law of
the seduced girl and the story of Dinah read together. The lover of Exodus
22:15–16 "pays the mohar habbetulot even if the father refuses to allow him to
marry her", a price a seduced girl "would no longer command" (80); the Dinah
story is followed at once by the section "Intercourse with an Unmarried Girl
(Exodus 22.15-16 and Deuteronomy 22.28-29)", where the father "can take the
'virgin's brideprice' from the lover" (91). She hedges the first in a note:
"given the ambiguity of the term betulot, this brideprice might simply mean the
appropriate brideprice for young girls" (80 n. 3). Read from a scan of the
chapter. The volume verified at Open Library (OL467770M): Sheffield Academic
Press, 1998, JSOTSup 262, ISBN 1850758867. -/
@[bib_entry] def frymerKenskyVirginity : BibEntry := .inCollection
  { core :=
      { key := "frymer-kensky-virginity-1998"
      , contributors := { authors := [.person "Tikva" "Frymer-Kensky"] }
      , title := "Virginity in the Bible"
      , year := some { value := 1998 }
      , identifiers := [.isbn "1850758867"]
      , note := some "Journal for the Study of the Old Testament Supplement Series 262." }
  , containerTitle := "Gender and Law in the Hebrew Bible and the Ancient Near East"
  , containerEditors :=
      [ .person "Victor H." "Matthews", .person "Bernard M." "Levinson"
      , .person "Tikva" "Frymer-Kensky" ]
  , publisher := "Sheffield Academic Press"
  , place := some "Sheffield"
  , pages := some (79, 96) }

/-- Wegner's article, the clearest evangelical statement of the case *against*
reading Isaiah 7:14 as a direct prediction of a virgin birth. Cited for the
rival lexical premise, so that the objection is stated by someone who holds it.
JETS registers no DOIs; the identifier is the publisher's own open PDF. -/
@[bib_entry] def wegnerVirginBirths : BibEntry := .article
  { core :=
      { key := "wegner-virgin-births-2011"
      , contributors := { authors := [.person "Paul D." "Wegner"] }
      , title := "How Many Virgin Births Are in the Bible? (Isaiah 7:14)"
      , subtitle := some "A Prophetic Pattern Approach"
      , year := some { value := 2011 }
      , identifiers :=
          [ .url ("https://etsjets.org/wp-content/uploads/2012/01/" ++
                  "files_JETS-PDFs_54_54-3_JETS_54-3_467-484_Wegner.pdf")
                 (some "2026-09-16") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "54"
  , issue := some "3"
  , pages := some (467, 484) }

/-- Collins's note on the syntax of Genesis 3:15. Cited for the Greek's "he":
"The evidence of the Greek translators makes it beyond question that the
translator of Genesis 3:15 meant to convey that an individual was promised"
(145), with the parallels in the Greek of 1 Samuel 1:11 and 2 Samuel 7:12–14,
where a masculine pronoun follows the neuter σπέρμα ("seed" or "offspring") when one person is meant
(144). Whether that individual is the Messiah he leaves "outside the scope of a
mere syntactical note" (147). Printed under the name Jack Collins. Read in full
from the publisher's PDF; DOI verified at Crossref. -/
@[bib_entry] def collinsSyntacticalNote : BibEntry := .article
  { core :=
      { key := "collins-syntactical-note-1997"
      , contributors := { authors := [.person "Jack" "Collins"] }
      , title := "A Syntactical Note (Genesis 3:15)"
      , subtitle := some "Is the Woman's Seed Singular or Plural?"
      , year := some { value := 1997 }
      , identifiers := [.doi "10.53751/001c.30353"] }
  , journal := "Tyndale Bulletin"
  , volume := some "48"
  , issue := some "1"
  , pages := some (139, 148) }

/-- Martin's note on the Greek of Genesis 3:15, the usual citation for reading
its "he" as the earliest messianic interpretation of the verse. Cited whole: the
library has not read the article, and quotes Martin only as Collins quotes him.
DOI verified at Crossref, which gives the first page; the last is from the
volume's index, where the next article begins at 428. -/
@[bib_entry] def martinEarliestMessianic : BibEntry := .article
  { core :=
      { key := "martin-earliest-messianic-1965"
      , contributors := { authors := [.person "R. A." "Martin"] }
      , title := "The Earliest Messianic Interpretation of Genesis 3:15"
      , year := some { value := 1965 }
      , identifiers := [.doi "10.2307/3264870"] }
  , journal := "Journal of Biblical Literature"
  , volume := some "84"
  , issue := some "4"
  , pages := some (425, 427) }

/-- Calvin's commentary on Genesis, for 3:15: he reads "the seed to mean the
posterity of the woman generally" (170), and holds that the woman is named
because "she had yielded to the subtlety of the devil". The Reformed reading
that grants the promise and gives the posterity and deception readings; he does
not discuss the virgin birth there. The 1847 Calvin Translation Society
edition, as scanned by the Internet Archive. -/
@[bib_entry] def calvinGenesis : BibEntry := .book
  { core :=
      { key := "calvin-commentary-genesis-1847"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "John" "King"] }
      , title := "Commentaries on the First Book of Moses Called Genesis"
      , year := some { value := 1847 }
      , identifiers :=
          [ .url "https://archive.org/details/commentariesonfi01calvuoft"
                 (some "2026-10-24") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "1" }

/-- Lewis's history of the reading of "the woman's seed". Cited for the idiom:
"it is unusual (though not unique)" to give זֶרַע ("seed" or "offspring") a feminine possessive, and
Genesis does so of Hagar's descendants (16:10) and Rebekah's (24:60), each with
a father named (299–300); and for the conclusion: "To say that the passage is messianic
does not necessarily imply that it is virgin-birth messianic" (319). Read from
the society's scan, which has no text layer; JETS registers no DOIs. -/
@[bib_entry] def lewisWomansSeed : BibEntry := .article
  { core :=
      { key := "lewis-womans-seed-1991"
      , contributors := { authors := [.person "Jack P." "Lewis"] }
      , title := "The Woman's Seed (Gen 3:15)"
      , year := some { value := 1991 }
      , identifiers :=
          [ .url ("https://etsjets.org/wp-content/uploads/2010/07/" ++
                  "files_JETS-PDFs_34_34-3_34-3-pp299-319_JETS.pdf")
                 (some "2026-10-24") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "34"
  , issue := some "3"
  , pages := some (299, 319) }

/-- Leupold on Genesis, a Lutheran exposition that reads 3:15 as the promise of
the victor. Asked whether the expression is "so phrased in reference to Mary and
the virgin birth", he answers "Not primarily, but at least incidentally", and
holds that "the expression used does not specifically prophesy the virgin birth,
but it coincides and agrees with it under divine providence" (169). Open Library records
the 1942 Wartburg edition; the identifier is the Christian Classics Ethereal
Library's text, which transcribes the 1950 Baker printing, and the pages cited
are its. -/
@[bib_entry] def leupoldGenesis : BibEntry := .book
  { core :=
      { key := "leupold-exposition-genesis-1942"
      , contributors := { authors := [.person "H. C." "Leupold"] }
      , title := "Exposition of Genesis"
      , year := some { value := 1942 }
      , identifiers :=
          [ .url "https://ccel.org/ccel/leupold/genesis/genesis.v.html" (some "2026-10-24") ] }
  , publisher := "The Wartburg Press"
  , place := some "Columbus, OH"
  , volume := some "1" }

/-- Alexander's reply to Collins on "seed". Cited for the individual reading of
Genesis 3:15 — "On this basis the 'seed of the woman' in Genesis 3:15 must be
understood as referring to a single individual and not numerous descendants"
(363) — and for its caveat: at Genesis 22:17–18a and 24:60 the same singular
syntax is usually read collectively, so "Either Collins' approach is seriously
flawed … or his study requires that scholars re-evaluate" those verses (364).
Crossref gives no pages; the PDF's running heads give 363–67. -/
@[bib_entry] def alexanderFurtherObservations : BibEntry := .article
  { core :=
      { key := "alexander-further-observations-1997"
      , contributors := { authors := [.person "T. Desmond" "Alexander"] }
      , title := "Further Observations on the Term 'Seed' in Genesis"
      , year := some { value := 1997 }
      , identifiers := [.doi "10.53751/001c.30377"] }
  , journal := "Tyndale Bulletin"
  , volume := some "48"
  , issue := some "2"
  , pages := some (363, 367) }

/-- Enç on the time of noun phrases. Cited for its thesis: a noun phrase is not
interpreted at the time of its clause's verb, but at a time of its own, given by
the context, so that what a noun says of the one it names need not hold of them
when the verb's event happens. The library applies it to Genesis 34:3; Enç says
nothing of the verse. Verified at Crossref. -/
@[bib_entry] def encTemporalExpressions : BibEntry := .article
  { core :=
      { key := "enc-referential-analysis-1986"
      , contributors := { authors := [.person "Mürvet" "Enç"] }
      , title := "Towards a Referential Analysis of Temporal Expressions"
      , year := some { value := 1986 }
      , identifiers := [.doi "10.1007/BF00603217"] }
  , journal := "Linguistics and Philosophy"
  , volume := some "9"
  , issue := some "4"
  , pages := some (405, 426) }

/-- Woudstra on the newer translations of Genesis 3:15. Cited for the reading of
the whole scene: "as one reads Genesis 3 one does indeed become conscious of such
a force. There is a diabolical subtlety in the serpent's suggestions which points
to a sinister background to his words. Later Scripture abundantly confirms this
opinion" (197); "it is the head of the serpent, not that of his zeraʿ, which is
in view here" (199); and, though "this passage does not explicitly predict
ultimate victory of the woman's seed", God's setting of the enmity is "a
tremendous initiative for good", and "the term 'protevangelium' may be rightly
used to describe it" (203). Read from the PDF the seminary permits, whose header
gives the journal, volume and pages. -/
@[bib_entry] def woudstraRecentTranslations : BibEntry := .article
  { core :=
      { key := "woudstra-recent-translations-1971"
      , contributors := { authors := [.person "Marten H." "Woudstra"] }
      , title := "Recent Translations of Genesis 3:15"
      , year := some { value := 1971 }
      , identifiers :=
          [ .url
              "https://biblicalelearning.org/wp-content/uploads/2022/01/Woudstra_Gen3_15_CTJ.pdf"
              (some "2026-10-29") ] }
  , journal := "Calvin Theological Journal"
  , volume := some "6"
  , pages := some (194, 203) }

/-- Westermann's commentary on Genesis 1–11, in Scullion's translation. Cited for
the critical denial that Genesis 3:15 is a promise: "The parallelism makes it
clear that 'seed' refers to a line of descendants and not to an individual"
(259); the passage is a punishment oracle, and "It is not possible that such a
form has either promise or prophecy as its primary or even as its secondary
meaning" (260); "suggestions of a messianic interpretation are found in late
Judaism, but not in the New Testament" (261). Read from the full text at the
Internet Archive. Verified at Open Library (OL3512284M): Augsburg, Minneapolis,
1984, ISBN 0806619627. -/
@[bib_entry] def westermannGenesis : BibEntry := .book
  { core :=
      { key := "westermann-genesis-1-11-1984"
      , contributors :=
          { authors := [.person "Claus" "Westermann"]
          , translators := [.person "John J." "Scullion"] }
      , title := "Genesis 1–11"
      , subtitle := some "A Commentary"
      , year := some { value := 1984 }
      , identifiers := [.isbn "0806619627"] }
  , publisher := "Augsburg Publishing House"
  , place := some "Minneapolis" }

/-- Hamilton on Genesis 3:15 and the texts that take it up. Cited for the
fulfilment read from Scripture itself: "God's first act of judgment in the Bible
is accompanied by his first promise of salvation" (31); "We can be confident of
several allusions to Gen 3:15 in the NT", and "The scene in Rev 12 is also
surely influenced by Gen 3:15" (42); and the one "born of woman (i.e., her seed,
Gal 4:4) who 'nullified the one who has the power of death, that is, the devil'
(Heb 2:14)—one might say he crushed the serpent's head" (53 n. 89). The journal
registers no DOI; the identifier is the author's own PDF, whose page footers
give 30–54. -/
@[bib_entry] def hamiltonSkullCrushingSeed : BibEntry := .article
  { core :=
      { key := "hamilton-skull-crushing-seed-2006"
      , contributors := { authors := [.person "James" "Hamilton"] }
      , title := "The Skull Crushing Seed of the Woman"
      , subtitle := some "Inner-Biblical Interpretation of Genesis 3:15"
      , year := some { value := 2006 }
      , identifiers :=
          [ .url
              "https://jimhamilton.wordpress.com/wp-content/uploads/2008/04/hamilton_sbjt_10-2.pdf"
              (some "2026-10-29") ] }
  , journal := "Southern Baptist Journal of Theology"
  , volume := some "10"
  , issue := some "2"
  , pages := some (30, 54) }

/-- Keil and Delitzsch on the Pentateuch, in James Martin's translation. Cited
for Keil on Genesis 3:15: "even if the words had reference first of all to the
fact that the woman had been led astray by the serpent", the promise was
fulfilled, in Christ "born of a woman (without a human father)", "even in its
apparently casual form" (102).
Read from the Princeton Theological Seminary copy at the Internet Archive, whose
title page gives 1866. -/
@[bib_entry] def keilDelitzschPentateuch : BibEntry := .book
  { core :=
      { key := "keil-delitzsch-pentateuch-1866"
      , contributors :=
          { authors := [.person "Carl Friedrich" "Keil", .person "Franz" "Delitzsch"]
          , translators := [.person "James" "Martin"] }
      , title := "Biblical Commentary on the Old Testament"
      , subtitle := some "The Pentateuch"
      , year := some { value := 1866 }
      , identifiers :=
          [ .url "https://archive.org/details/pentateuch01keil" (some "2026-10-24") ] }
  , publisher := "T. & T. Clark"
  , place := some "Edinburgh"
  , volume := some "1" }

/-- Luther's lectures on Genesis, in Lenker's revision of Cole's translation. The
explicit argument from the wording of Genesis 3:15: the seed of other women
"might rather be said to have been the seed of the man", but "that which was
born from Mary ... was the true Seed of Mary" (298–99). Read from the scan at the
Internet Archive, whose title page gives Minneapolis, 1904. -/
@[bib_entry] def lutherOnTheCreation : BibEntry := .book
  { core :=
      { key := "luther-on-the-creation-1904"
      , role := .witness
      , contributors :=
          { authors := [.person "Martin" "Luther"]
          , editors := [.person "John Nicholas" "Lenker"] }
      , title := "Luther on the Creation"
      , subtitle := some "A Critical and Devotional Commentary on Genesis"
      , year := some { value := 1904 }
      , identifiers :=
          [ .url ("https://archive.org/details/" ++
                  "LutherOnTheCreationACriticalAndDevotionalCommentaryOnGenesis1-3")
                 (some "2026-10-24") ] }
  , publisher := "Lutherans in All Lands Co."
  , place := some "Minneapolis"
  , volume := some "1" }

/-- Matthew Henry on Genesis 3:15: the seed is called the woman's "because she it
was whom the devil had beguiled", and "He was likewise to be the seed of a woman
only, of a virgin". Cited by passage: the Christian Classics Ethereal Library's
text, the identifier, says only that it "may be from the Revell edition". -/
@[bib_entry] def henryCommentary : BibEntry := .book
  { core :=
      { key := "henry-commentary-whole-bible"
      , role := .witness
      , contributors := { authors := [.person "Matthew" "Henry"] }
      , title := "Commentary on the Whole Bible"
      , year := some { value := 1706 }
      , identifiers :=
          [ .url "https://www.ccel.org/ccel/henry/mhc1.Gen.iv.html" (some "2026-10-24") ]
      , note := some "First published 1706–1721." }
  , publisher := "Christian Classics Ethereal Library"
  , volume := some "1" }

/-- Akin's article on Genesis 3:15 for Catholic Answers. Cited for a reader who
grants the idiom and still finds the hint: "While it is odd to describe a woman
as having seed (something many have rightly seen as a hint of the Virgin
Birth), it is not outside the bounds of Hebrew expression." Read on the
publisher's site, which dates it 1 October 1999. -/
@[bib_entry] def akinWomanSeedSerpent : BibEntry := .webPage
  { core :=
      { key := "akin-woman-seed-serpent-1999"
      , contributors := { authors := [.person "Jimmy" "Akin"] }
      , title := "The Woman, the Seed, the Serpent"
      , year := some { value := 1999 }
      , identifiers :=
          [ .url ("https://www.catholic.com/magazine/print-edition/" ++
                  "the-woman-the-seed-the-serpent")
                 (some "2026-10-24") ] }
  , site := some "Catholic Answers" }

/-- Postell's compositional case for reading Isaiah 7:14 messianically. The
source for the fourth strand in `BornOfAVirgin`, and for the parity argument
that Isaiah 9 and 11 sit on the same near-term Assyrian timeline as 7:14. JETS
registers no DOIs; the identifier is the society's own open PDF. -/
@[bib_entry] def postellIsaiahMessianic : BibEntry := .article
  { core :=
      { key := "postell-isaiah-messianic-2025"
      , contributors := { authors := [.person "Seth D." "Postell"] }
      , title := "Is Isaiah 7:14 Messianic?"
      , year := some { value := 2025 }
      , identifiers :=
          [ .url "https://etsjets.org/wp-content/uploads/JETS_68.3_465_Postell.pdf"
                 (some "2026-09-16") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "68"
  , issue := some "3"
  , pages := some (465, 493) }

/-- The Judaica Press English translation of Rashi, by A. J. Rosenberg, as
Sefaria publishes it (CC-BY), with the Hebrew beside it. The edition through
which Rashi on Isaiah and on Micah is read. -/
@[bib_entry] def rosenbergJudaicaPressRashi : BibEntry := .webPage
  { core :=
      { key := "rosenberg-judaica-press-rashi"
      , contributors := { translators := [.person "A. J." "Rosenberg"] }
      , title := "The Judaica Press Complete Tanach with Rashi"
      , identifiers :=
          [ .url "https://www.sefaria.org/Rashi_on_Micah.5" (some "2026-11-17") ]
      , note := some ("English translation of Rashi's commentary, read on Sefaria; " ++
          "Rashi on Isaiah at https://www.sefaria.org/Rashi_on_Isaiah.7") }
  , site := some "Sefaria" }

/-- Rashi's commentary on the Prophets. Cited on Isaiah 7:14, which he reads of
the prophet's wife, "this year … the fourth year of Ahaz", and on Micah 5:1 and
5:4, which he reads of "the Messiah, son of David" and of the time "should
Assyria come … into our land as he comes now". He grants both grounds of the
Micah counterexample and still keeps 7:14 a sign fulfilled in Ahaz's day. -/
@[bib_entry] def rashiOnTheProphets : BibEntry := .ancientWork
  { core :=
      { key := "rashi-commentary-prophets-1100"
      , role := .witness
      , contributors := { authors := [.single "Rashi (Shlomo Yitzchaki)"] }
      , title := "Commentary on the Prophets" }
  , composed := some { value := 1100, approximate := true }
  , editionUsed := some "rosenberg-judaica-press-rashi" }

/-- Friedländer's edition and translation of Ibn Ezra on Isaiah, volume 1, the
translation. Read on Sefaria (public domain). Published for the Society of
Hebrew Literature by Trübner, London, 1873 (Open Library lists the printing; no
ISBN). -/
@[bib_entry] def friedlanderIbnEzraIsaiah : BibEntry := .book
  { core :=
      { key := "friedlander-ibn-ezra-isaiah-1873"
      , contributors := { editors := [.person "M." "Friedländer"] }
      , title := "The Commentary of Ibn Ezra on Isaiah"
      , year := some { value := 1873 }
      , identifiers :=
          [ .url "https://www.sefaria.org/Ibn_Ezra_on_Isaiah.7.14" (some "2026-11-17") ] }
  , publisher := "Trübner, for the Society of Hebrew Literature"
  , place := some "London" }

/-- Abraham Ibn Ezra's commentary on Isaiah. Cited on 7:14, where he states the
near-term exclusion as his reason for denying a later referent: "the sign was
given to Ahaz, and [the one Christians name] was born many years afterwards". -/
@[bib_entry] def ibnEzraOnIsaiah : BibEntry := .ancientWork
  { core :=
      { key := "ibn-ezra-commentary-isaiah-1145"
      , role := .witness
      , contributors := { authors := [.single "Abraham Ibn Ezra"] }
      , title := "Commentary on Isaiah" }
  , composed := some { value := 1145, approximate := true }
  , editionUsed := some "friedlander-ibn-ezra-isaiah-1873" }

/-- Motyer's article on the setting of Isaiah 7:14: the most direct answer in
the library to the near-term reading. The sign is a confirmation that follows
events rather than a persuader for Ahaz (120); Maher-shalal-hash-baz, not
Immanuel, carries the timetable of the Assyrian crisis (8:1–4), so Immanuel
belongs to the undated future (124); and 7:14 cannot be severed from 8:8, 8:10,
9:6–7 and 11:1–16, which make it "impossible to confine the Immanuel prophecy to
any long-forgotten 'fulfilment' in the time of Ahaz" (123). -/
@[bib_entry] def motyerContextContent : BibEntry := .article
  { core :=
      { key := "motyer-context-content-1970"
      , contributors := { authors := [.person "J. A." "Motyer"] }
      , title := "Context and Content in the Interpretation of Isaiah 7:14"
      , year := some { value := 1970 }
      , identifiers := [.doi "10.53751/001c.30667"] }
  , journal := "Tyndale Bulletin"
  , volume := some "21"
  , issue := some "1"
  , pages := some (118, 125) }

/-- Brown's assessment of the historicity of the virginal conception, which
argues both sides and ends in "an unresolved problem" (33). For historicity:
no parallel explains how early Christians came to the idea, "unless, of course,
that is what really took place" (30–32); the charge of illegitimacy, as old
perhaps as Christianity itself, which "those who deny the virginal conception
cannot escape the task of explaining" (32–33); and a tradition older than both
infancy narratives, since neither evangelist knew the other's (24). Against:
the high Christology of the narratives, the dubious historicity of the infancy
material, and the silence of the rest of the New Testament (24–29). -/
@[bib_entry] def brownProblemVirginalConception : BibEntry := .article
  { core :=
      { key := "brown-problem-virginal-conception-1972"
      , contributors := { authors := [.person "Raymond E." "Brown"] }
      , title := "The Problem of the Virginal Conception of Jesus"
      , year := some { value := 1972 }
      , identifiers := [.doi "10.1177/004056397203300101"] }
  , journal := "Theological Studies"
  , volume := some "33"
  , issue := some "1"
  , pages := some (3, 34) }

/-- Fitzmyer's reply: the New Testament data "are not unambiguous". Matthew's
annunciation asserts the virginal conception clearly and Luke's only possibly,
and whether either affirms it as historical fact or as a theologoumenon "is
still a vital question" (572–575). Cited as the contest over the historical
premise, not as support for it. -/
@[bib_entry] def fitzmyerVirginalConceptionNT : BibEntry := .article
  { core :=
      { key := "fitzmyer-virginal-conception-nt-1973"
      , contributors := { authors := [.person "Joseph A." "Fitzmyer"] }
      , title := "The Virginal Conception of Jesus in the New Testament"
      , year := some { value := 1973 }
      , identifiers := [.doi "10.1177/004056397303400401"] }
  , journal := "Theological Studies"
  , volume := some "34"
  , issue := some "4"
  , pages := some (541, 575) }

/-- Rhodea on Isaiah 7:14 and the virginal conception. Cited for three
observations: Luke's account of the virginal conception makes no explicit
reference to Isaiah 7:14, and whether it alludes to it is disputed — Davies and
Allison find an influence, Fitzmyer discusses and rejects the possible
allusions (71 n. 66); Luke's account is parallel to Matthew's and independent
of it (71); and both gospels trace Jesus' Davidic descent through Joseph, with
nothing in the New Testament placing Mary in David's line (74). -/
@[bib_entry] def rhodeaDidMatthewConceive : BibEntry := .article
  { core :=
      { key := "rhodea-did-matthew-conceive-2013"
      , contributors := { authors := [.person "Greg" "Rhodea"] }
      , title := "Did Matthew Conceive a Virgin?"
      , subtitle := some "Isaiah 7:14 and the Birth of Jesus"
      , year := some { value := 2013 }
      , identifiers :=
          [ .url ("https://etsjets.org/wp-content/uploads/2013/03/" ++
                  "files_JETS-PDFs_56_56-1_JETS_56-1_63-77_Rhodea.pdf")
                 (some "2026-09-23") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "56"
  , issue := some "1"
  , pages := some (63, 77) }

/-- Johnson on the birth-announcement type-scene. Cited for the classification
it reports: the "annunciation" form recognised by Neff, Conrad and Brown (*The
Birth of the Messiah*, 155–59) takes in Ishmael (Gen 16:11–12), Isaac, Samson,
John, Jesus — and Immanuel (Isa 7:14–17) itself (270 n. 6). -/
@[bib_entry] def johnsonSamsonTypeScene : BibEntry := .article
  { core :=
      { key := "johnson-samson-type-scene-2010"
      , contributors := { authors := [.person "Benjamin J. M." "Johnson"] }
      , title := "What Type of Son Is Samson?"
      , subtitle := some "Reading Judges 13 as a Biblical Type-Scene"
      , year := some { value := 2010 }
      , identifiers :=
          [ .url ("https://etsjets.org/wp-content/uploads/2010/10/" ++
                  "files_JETS-PDFs_53_53-2_JETS_53-2_269-286_Johnson.pdf")
                 (some "2026-09-23") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "53"
  , issue := some "2"
  , pages := some (269, 286) }

/-- The first half of Young's two-part study of Isaiah 7:14–16; it ends "(to be
concluded)", and its verdict on a near-term fulfilment belongs to the second
part, which is not cited here. What this part establishes: the imposed sign is
given in the plural, in contrast with the singular of the sign offered in 7:11
(112); הָרָה ("with child" or "pregnant") is a verbal adjective with present reference, not a
participle (115–117); the "behold" formula is the one used to announce the births to Hagar
and to Samson's mother (113–114); and Ugaritic *ǵlmt* is never used of a married
woman (120–124). Read from the Galaxie text, which preserves the journal's
pagination. -/
@[bib_entry] def youngImmanuelProphecy : BibEntry := .article
  { core :=
      { key := "young-immanuel-prophecy-1953"
      , contributors := { authors := [.person "Edward J." "Young"] }
      , title := "The Immanuel Prophecy: Isaiah 7:14–16"
      , year := some { value := 1953 }
      , identifiers :=
          [ .url "https://www.galaxie.com/article/wtj15-2-01" (some "2026-09-23") ]
      , note := some "First of two parts; the second appeared in a later issue." }
  , journal := "Westminster Theological Journal"
  , volume := some "15"
  , issue := some "2"
  , pages := some (97, 124) }

/-- Compton's case that Isaiah 7:14 is wholly messianic while 7:15–16 speaks to
Ahaz. It disputes both premises of the critical denial. The sign of 7:14 is
addressed to the house of David, with plural pronouns that rule out Ahaz, and so
"does not function as confirmation of Ahaz's promised deliverance" (12); every
near-term candidate fails, since neither Hezekiah's mother nor
Maher-shalal-hash-baz's was a virgin and Hezekiah was already born (9). And the
near-term part of the oracle measures time by the child's infancy, which "does
not depend on the fact that the child in view was not born for several
centuries" (14). -/
@[bib_entry] def comptonImmanuelProphecy : BibEntry := .article
  { core :=
      { key := "compton-immanuel-prophecy-2007"
      , contributors := { authors := [.person "R. Bruce" "Compton"] }
      , title := "The Immanuel Prophecy in Isaiah 7:14–16 and Its Use in Matthew 1:23"
      , subtitle := some "Harmonizing Historical Context and Single Meaning"
      , year := some { value := 2007 }
      , identifiers :=
          [ .url ("https://dbts.edu/wp-content/uploads/2025/10/" ++
                  "The-Immanueal-Prophecy-in-Isaiah-7-14-16-Compton.pdf")
                 (some "2026-09-23") ] }
  , journal := "Detroit Baptist Seminary Journal"
  , volume := some "12"
  , pages := some (3, 15) }

/-! ### Sola scriptura

Added for `SolaScriptura`: the Protestant taxonomy and its critics,
the Orthodox doctrine of Tradition, the canon objection in its classical form,
and the sufficiency of Scripture. -/

/-- Mathison's account of sola scriptura, and the source of the Tradition 0 /
Tradition 1 / Tradition 2 taxonomy that separates the Protestant positions from
one another. The thesis cited is that the self-refutation and canon objections
tell against Tradition 0 and not against Tradition 1. -/
@[bib_entry] def mathisonShapeSolaScriptura : BibEntry := .book
  { core :=
      { key := "mathison-shape-sola-scriptura-2001"
      , contributors := { authors := [.person "Keith A." "Mathison"] }
      , title := "The Shape of Sola Scriptura"
      , year := some { value := 2001 }
      , identifiers := [.isbn "9781885767745"] }
  , publisher := "Canon Press"
  , place := some "Moscow, ID" }

/-- Oberman's essays, and the source of the Tradition I / Tradition II
distinction Mathison adapts. Geisler's review identifies this as the work
Mathison builds on. The identifier is the T. & T. Clark printing; Eerdmans
reissued the volume in 1992. -/
@[bib_entry] def obermanDawn : BibEntry := .book
  { core :=
      { key := "oberman-dawn-1986"
      , contributors := { authors := [.person "Heiko A." "Oberman"] }
      , title := "The Dawn of the Reformation"
      , subtitle := some "Essays in Late Medieval and Early Reformation Thought"
      , year := some { value := 1986 }
      , identifiers := [.isbn "9780567093714"]
      , note := some
          "Eerdmans reissued the volume in 1992 under ISBN 9780802806550." }
  , publisher := "T. & T. Clark"
  , place := some "Edinburgh" }

/-- Kruger on the canon's self-authentication. Cited for the parity reply to the
canon objection: that Rome's own model is self-authenticating too, so the
circularity charge does not discriminate between the positions. Cited also for
the chapter "Tracing the Origins: Canon as Historically-Determined" (pp. 67–87),
which criticises the criteria-of-canonicity model while granting that it "has
rightly focused on apostolicity as a key component of canonicity" (p. 87). -/
@[bib_entry] def krugerCanonRevisited : BibEntry := .book
  { core :=
      { key := "kruger-canon-revisited-2012"
      , contributors := { authors := [.person "Michael J." "Kruger"] }
      , title := "Canon Revisited"
      , subtitle := some
          "Establishing the Origins and Authority of the New Testament Books"
      , year := some { value := 2012 }
      , identifiers := [.isbn "9781433505003"] }
  , publisher := "Crossway"
  , place := some "Wheaton, IL" }

/-- McDonald on the criteria by which the canon was recognised: "It is generally
recognized that the church fathers employed several criteria, often unequally"
(p. 127). He asks of the Didache, 1 Clement and the Shepherd, beside 2 Peter, 2
and 3 John and Jude, "are they not just as useful and just as orthodox" (p.
129), and concludes that "the care with which the ancient criteria were applied
by the Church is, in several instances, highly questionable" (p. 129). Read in
the open copy at gospelstudies.org.uk, whose page markers give the pages; DOI
from Crossref. -/
@[bib_entry] def mcdonaldIntegrityCanon : BibEntry := .article
  { core :=
      { key := "mcdonald-integrity-biblical-canon-1996"
      , contributors := { authors := [.person "Lee Martin" "McDonald"] }
      , title := "The Integrity of the Biblical Canon in Light of Its Historical Development"
      , year := some { value := 1996 }
      , identifiers := [.doi "10.2307/26422144"] }
  , journal := "Bulletin for Biblical Research"
  , volume := some "6"
  , pages := some (95, 132) }

/-- Reid's article on the canon of the New Testament in the *Catholic
Encyclopedia*, volume 3 (1908). He grants that apostolicity is "a positive and
partial touchstone of inspiration", and narrates how under Athanasius the
Shepherd and the Didache were set apart. In the section "The criterion of
inspiration" he denies that any such test suffices: inspiration "is not
self-evident", and "Its sole absolute criterion, therefore, is the Holy inspiring
Spirit, witnessing decisively to Itself ... through the constituted organ and
custodian of Its revelations, the Church. All other evidences fall short of the
certainty and finality necessary to compel the absolute assent of faith."
Published with the *nihil obstat* and *imprimatur*. Read at New Advent; cited
by section. -/
@[bib_entry] def reidCanonNewTestament : BibEntry := .inCollection
  { core :=
      { key := "reid-canon-new-testament-1908"
      , role := .witness
      , contributors := { authors := [.person "George" "Reid"] }
      , title := "Canon of the New Testament"
      , year := some { value := 1908 }
      , identifiers :=
          [ .url "https://www.newadvent.org/cathen/03274a.htm" (some "2026-11-17") ]
      , note := some "Volume 3." }
  , containerTitle := "The Catholic Encyclopedia"
  , containerEditors :=
      [ .person "Charles G." "Herbermann", .person "Edward A." "Pace", .person "Condé B." "Pallen"
      , .person "Thomas J." "Shahan", .person "John J." "Wynne" ]
  , publisher := "Robert Appleton Company"
  , place := some "New York" }

/-- Florovsky on Scripture, Church and Tradition. The source for the Orthodox
premise that authority rests in the mind of the Church rather than in an
infallible interpretive organ — the premise that separates the Orthodox package
from the Roman one. -/
@[bib_entry] def florovskyBibleChurchTradition : BibEntry := .book
  { core :=
      { key := "florovsky-bible-church-tradition-1972"
      , contributors := { authors := [.person "Georges" "Florovsky"] }
      , title := "Bible, Church, Tradition"
      , subtitle := some "An Eastern Orthodox View"
      , year := some { value := 1972 }
      , identifiers := [.isbn "9780913124024"]
      , note := some
          ("Volume 1 of the Collected Works. A later reprint " ++
           "(ISBN 9780473635909) paginates differently.") }
  , publisher := "Nordland Publishing Company"
  , place := some "Belmont, MA"
  , series := some "The Collected Works of Georges Florovsky"
  , seriesNumber := some "1" }

/-- Ware's standard introduction to Orthodoxy, cited with Florovsky for the
Orthodox doctrine of Tradition. The identifier is the revised Penguin edition;
the work was first published in 1963. -/
@[bib_entry] def wareOrthodoxChurch : BibEntry := .book
  { core :=
      { key := "ware-orthodox-church-1993"
      , contributors := { authors := [.person "Timothy" "Ware"] }
      , title := "The Orthodox Church"
      , year := some { value := 1993 }
      , identifiers := [.isbn "9780140146561"]
      , note := some "New edition; first published 1963." }
  , publisher := "Penguin Books"
  , place := some "London" }

/-- Newman's development thesis: the deposit is closed while understanding
develops, so later formulations make explicit what was implicit. The principal
rival to the Tradition 1 package, because it accepts that mechanism and rejects
the filter placed on it. -/
@[bib_entry] def newmanDevelopment : BibEntry := .book
  { core :=
      { key := "newman-development-1845"
      , role := .witness
      , contributors := { authors := [.person "John Henry" "Newman"] }
      , title := "An Essay on the Development of Christian Doctrine"
      , year := some { value := 1845 }
      , identifiers := [.isbn "9780268009212"]
      , note := some
          "ISBN is the University of Notre Dame Press edition." }
  , publisher := "James Toovey"
  , place := some "London" }

/-- Grudem's systematic theology, cited for the contemporary statement of
Scripture's sufficiency. `scriptureIsSufficient` carries the preservation claim
in `SolaScriptura` and needs support beyond a single section of Calvin. -/
@[bib_entry] def grudemSystematicTheology : BibEntry := .book
  { core :=
      { key := "grudem-systematic-theology-1994"
      , contributors := { authors := [.person "Wayne A." "Grudem"] }
      , title := "Systematic Theology"
      , subtitle := some "An Introduction to Biblical Doctrine"
      , year := some { value := 1994 }
      , identifiers := [.isbn "9780310286707"]
      , note := some
          ("A second edition appeared in 2020; section references here are " ++
           "the first edition's.") }
  , publisher := "Zondervan"
  , place := some "Grand Rapids" }

/-- Webster's dogmatic account of Scripture, the academic counterpart to Grudem
on sufficiency. -/
@[bib_entry] def websterHolyScripture : BibEntry := .book
  { core :=
      { key := "webster-holy-scripture-2003"
      , contributors := { authors := [.person "John" "Webster"] }
      , title := "Holy Scripture"
      , subtitle := some "A Dogmatic Sketch"
      , year := some { value := 2003 }
      , identifiers := [.isbn "9780521538466"] }
  , publisher := "Cambridge University Press"
  , place := some "Cambridge" }

/-- Bavinck's prolegomena, cited with Grudem and Webster for the Reformed
doctrine of Scripture. -/
@[bib_entry] def bavinckProlegomena : BibEntry := .book
  { core :=
      { key := "bavinck-prolegomena-2003"
      , contributors :=
          { authors := [.person "Herman" "Bavinck"]
          , editors := [.person "John" "Bolt"]
          , translators := [.person "John" "Vriend"] }
      , title := "Reformed Dogmatics"
      , subtitle := some "Volume 1: Prolegomena"
      , year := some { value := 2003 }
      , identifiers := [.isbn "9780801026553"] }
  , publisher := "Baker Academic"
  , place := some "Grand Rapids"
  , volume := some "1" }

/-- The Lutheran confessions in the Kolb–Wengert translation. Cited for Formula
of Concord Article X, which defines adiaphora as rites "neither commanded nor
forbidden in the Word of God" — the wider of the two statements this library
uses for the premise that practices need no scriptural warrant, Westminster I.6
being the narrower. -/
@[bib_entry] def bookOfConcord : BibEntry := .book
  { core :=
      { key := "kolb-wengert-book-of-concord-2000"
      , role := .authority
      , contributors :=
          { editors := [.person "Robert" "Kolb", .person "Timothy J." "Wengert"] }
      , title := "The Book of Concord"
      , subtitle := some "The Confessions of the Evangelical Lutheran Church"
      , year := some { value := 2000 }
      , identifiers := [.isbn "9780800627409"]
      , note := some "Open Library records the printing as January 2001." }
  , publisher := "Fortress Press"
  , place := some "Minneapolis" }

/-- Schaff's Nicene and Post-Nicene Fathers, first series volume 4: the standard
public-domain English text of Augustine's anti-Manichaean writings, and the
edition the canon objection is cited through — Augustine's *Contra epistolam
Manichaei* 5.6, by section reference into this volume. Reprinted under
many imprints, none of which the catalogue ties to an identifier, so the entry
records the electronic text instead. -/
@[bib_entry] def npnfAugustineManichaeans : BibEntry := .book
  { core :=
      { key := "npnf1-04-1887"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title :=
          "A Select Library of the Nicene and Post-Nicene Fathers of the Christian Church"
      , subtitle := some
          ("First Series, Volume 4: St. Augustin — The Writings Against the " ++
           "Manichaeans and Against the Donatists")
      , year := some { value := 1887 }
      , identifiers :=
          [ .url "https://www.ccel.org/ccel/schaff/npnf104.html" (some "2026-09-17") ]
      , note := some
          ("Public domain; reprinted under several imprints, none tied to a " ++
           "catalogue identifier.") }
  , publisher := "Christian Literature Company"
  , place := some "Buffalo, NY" }

/-- Cross and Judisch's argument that Mathison's solo/sola distinction
collapses: under both, the individual retains ultimate interpretive authority,
exercised directly in the one case and indirectly in the other. The strongest
statement of the interpretive-authority regress, and the rival the final-arbiter
package has to answer. -/
@[bib_entry] def crossJudischInterpretiveAuthority : BibEntry := .webPage
  { core :=
      { key := "cross-judisch-interpretive-authority-2009"
      , contributors :=
          { authors := [.person "Bryan" "Cross", .person "Neal" "Judisch"] }
      , title :=
          "Solo Scriptura, Sola Scriptura, and the Question of Interpretive Authority"
      , year := some { value := 2009 }
      , identifiers :=
          [ .url ("https://www.calledtocommunion.com/2009/11/solo-scriptura-" ++
                  "sola-scriptura-and-the-question-of-interpretive-authority/")
                 (some "2026-09-17") ] }
  , site := some "Called to Communion" }

/-- Geisler's review of Mathison: the Protestant critique of Tradition I, from
the side Mathison files under Tradition 0. Two claims are cited. First, that
Tradition 0 is a caricature — tradition can be *informative* without being
*normative*, and the Anabaptist position appeals to the Spirit's witness and to
the community of believers rather than to "me alone". Second, that Tradition I
is viciously circular: the consensus of the Church is said to rest on the
clarity of Scripture, while the clear sense of Scripture is said to require the
consensus of the Church. -/
@[bib_entry] def geislerReviewMathison : BibEntry := .article
  { core :=
      { key := "geisler-review-mathison-2005"
      , contributors := { authors := [.person "Norman L." "Geisler"] }
      , title :=
          "A Critical Review of The Shape of Sola Scriptura by Keith Mathison"
      , year := some { value := 2005 }
      , identifiers :=
          [ .url "https://www.galaxie.com/article/caj04-1-04" (some "2026-09-17") ]
      , note := some
          ("Spring 2005 issue; a subscription is required for the full text.") }
  , journal := "Christian Apologetics Journal"
  , volume := some "4"
  , issue := some "1"
  , pages := some (117, 128) }

/-- Barrett on the authority of Scripture. Cited for the parity reply to the
charge of circularity: that any appeal to an ultimate authority is necessarily
circular, since there is no higher authority to appeal to. The same move Kruger
makes on the canon and Mathison on interpretive authority, made here about
perspicuity. -/
@[bib_entry] def barrettGodsWordAlone : BibEntry := .book
  { core :=
      { key := "barrett-gods-word-alone-2016"
      , contributors := { authors := [.person "Matthew" "Barrett"] }
      , title := "God's Word Alone"
      , subtitle := some "The Authority of Scripture"
      , year := some { value := 2016 }
      , identifiers := [.isbn "9780310515722"] }
  , publisher := "Zondervan"
  , place := some "Grand Rapids"
  , series := some "The Five Solas Series" }

/-- Allen and Swain on retrieval. Cited for the reply that the church's
tradition holds a ministerial authority that is itself *established by and
accountable to* Scripture — which, if it holds, denies that the creedal
consensus is a precondition of reading Scripture rather than a product of
it. -/
@[bib_entry] def allenSwainReformedCatholicity : BibEntry := .book
  { core :=
      { key := "allen-swain-reformed-catholicity-2015"
      , contributors :=
          { authors := [.person "Michael" "Allen", .person "Scott R." "Swain"] }
      , title := "Reformed Catholicity"
      , subtitle := some
          "The Promise of Retrieval for Theology and Biblical Interpretation"
      , year := some { value := 2015 }
      , identifiers := [.isbn "9780801049798"] }
  , publisher := "Baker Academic"
  , place := some "Grand Rapids" }

/-! ### Sola scriptura: Mark 7 and the tradition Trent receives -/

/-- Waterworth's English translation of Trent, the translation the library quotes
Trent in. Hanover College's public transcription gives its pages (Session IV at
17–21). Tanner remains the critical edition cited for Trent's text; this entry is
cited where Waterworth's wording is quoted. Published without an ISBN. -/
@[bib_entry] def waterworthTrent : BibEntry := .book
  { core :=
      { key := "waterworth-trent-1848"
      , role := .authority
      , contributors :=
          { authors := [.corporate "Council of Trent"]
          , translators := [.person "J." "Waterworth"] }
      , title := "The Canons and Decrees of the Sacred and Oecumenical Council of Trent"
      , year := some { value := 1848 }
      , note := some "Published without an ISBN; a public transcription is at Hanover College." }
  , publisher := "C. Dolman"
  , place := some "London" }

/-- Geiselmann's argument that Trent, replacing its draft's "partim … partim"
with "et", did not define Scripture and tradition as two partial sources, and
left Scripture's material sufficiency open. The Catholic reader who grants Trent
Session IV and denies that it canonised two coordinate sources. Catalogued
without an ISBN; its contents were not seen, so it is cited whole. -/
@[bib_entry] def geiselmannMeaningOfTradition : BibEntry := .book
  { core :=
      { key := "geiselmann-meaning-of-tradition-1966"
      , contributors :=
          { authors := [.person "Josef Rupert" "Geiselmann"]
          , translators := [.person "W. J." "O'Hara"] }
      , title := "The Meaning of Tradition"
      , year := some { value := 1966 }
      , note := some "Catalogued without an ISBN." }
  , publisher := "Herder and Herder"
  , place := some "New York"
  , series := some "Quaestiones Disputatae"
  , seriesNumber := some "15" }

/-- Congar on Tradition and the traditions: the Catholic distinction between the
apostolic Tradition and the human traditions of local churches, and his judgement
that Trent did not settle whether Scripture is materially sufficient. Cited whole;
its contents were not seen. -/
@[bib_entry] def congarTraditionAndTraditions : BibEntry := .book
  { core :=
      { key := "congar-tradition-and-traditions-1966"
      , contributors :=
          { authors := [.person "Yves" "Congar"]
          , translators := [.person "Michael" "Naseby", .person "Thomas" "Rainborough"] }
      , title := "Tradition and Traditions"
      , subtitle := some "An Historical and a Theological Essay"
      , year := some { value := 1966 }
      , note := some
          ("The 1998 Basilica Press reprint carries ISBN 9780536001733; this " ++
           "first English edition was catalogued without one.") }
  , publisher := "Burns & Oates"
  , place := some "London" }

/-- The *Catechism of the Catholic Church*, cited for §83: the apostolic
Tradition distinguished from the "theological, disciplinary, liturgical or
devotional traditions" of local churches, which "can be retained, modified or
even abandoned". Rome's own answer to the reading of its Tradition as
commandments of men. -/
@[bib_entry] def catechismCatholicChurch : BibEntry := .book
  { core :=
      { key := "catholic-church-catechism-2000"
      , role := .authority
      , contributors := { authors := [.corporate "Catholic Church"] }
      , title := "Catechism of the Catholic Church"
      , year := some { value := 2000 }
      , identifiers := [.isbn "9781574551105"] }
  , publisher := "USCCB Publishing"
  , edition := some "2nd edition" }

/-- Calvin's *Harmony of the Evangelists*, volume 1, in Pringle's translation
for the Calvin Translation Society: cited for Matthew 7:21–23, where "to do the
will of the Father" includes "to believe in Christ" (367–368). Published without
an ISBN; the public scan is given. -/
@[bib_entry] def calvinHarmony1 : BibEntry := .book
  { core :=
      { key := "calvin-harmony-evangelists-1845"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "William" "Pringle"] }
      , title := "Commentary on a Harmony of the Evangelists, Matthew, Mark, and Luke"
      , year := some { value := 1845 }
      , identifiers :=
          [ .url "https://archive.org/details/harmonyrevelatio01calvuoft"
                 (some "2026-09-27") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "1"
  , totalVolumes := some 3 }

/-- Volume 2 of the same: cited for Luke 18:14, where "justified" means "to stand
before God as if we were righteous" (206–207), and for Matthew 19:17, which
Calvin reads as Christ answering on the law's own terms (393–394). -/
@[bib_entry] def calvinHarmony2 : BibEntry := .book
  { core :=
      { key := "calvin-harmony-evangelists-2-1845"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "William" "Pringle"] }
      , title := "Commentary on a Harmony of the Evangelists, Matthew, Mark, and Luke"
      , year := some { value := 1845 }
      , identifiers :=
          [ .url "https://archive.org/details/harmonyrevelatio02calvuoft"
                 (some "2026-09-27") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "2"
  , totalVolumes := some 3 }

/-- John Paul II's encyclical on the Church's moral teaching, which opens with the
rich young man (Matthew 19:16–22) and reads "keep the commandments" as the path
of life: "God's commandments show man the path of life and they lead to it"
(§12). The Catholic reading of Matthew 19:17, cited by section. -/
@[bib_entry] def veritatisSplendor : BibEntry := .book
  { core :=
      { key := "john-paul-ii-veritatis-splendor-1993"
      , role := .authority
      , contributors := { authors := [.person "John Paul" "II"] }
      , title := "The Splendor of Truth"
      , subtitle := some "Veritatis Splendor"
      , year := some { value := 1993 }
      , identifiers := [.isbn "9781555866792"] }
  , publisher := "United States Catholic Conference"
  , place := some "Washington, DC" }

/-! ### Baptism: water, the Spirit, and fire -/

/-- Oliver's survey of the readings of "water" in John 3:5 — baptism, the Ezekiel
36 cleansing, a single birth from above — and his own case for the waters of
natural birth. Open access; cited by article number. -/
@[bib_entry] def oliverWaterJohn : BibEntry := .article
  { core :=
      { key := "oliver-water-john-2022"
      , contributors := { authors := [.person "Willem H." "Oliver"] }
      , title := "The water in John 3:5"
      , year := some { value := 2022 }
      , identifiers := [.doi "10.4102/ve.v43i1.2570"]
      , note := some "Article a2570." }
  , journal := "Verbum et Ecclesia"
  , volume := some "43"
  , issue := some "1" }

/-- Carson on John 3:5: "water and the Spirit" is one birth, and the passage that
brings water and Spirit together in a promise of new beginning is Ezekiel
36:25–27, "spectacular cleansing symbolized by water that washes away all
impurities". The Ezekiel reading, from someone who holds it. -/
@[bib_entry] def carsonBornOfWater : BibEntry := .webPage
  { core :=
      { key := "carson-born-of-water-2019"
      , contributors := { authors := [.person "D. A." "Carson"] }
      , title := "What Does \"Born of Water and the Spirit\" Mean in John 3:5?"
      , year := some { value := 2019 }
      , identifiers :=
          [ .url "https://www.thegospelcoalition.org/article/born-water-spirit-mean/"
                 (some "2026-09-27") ] }
  , site := some "The Gospel Coalition" }

/-- Calvin on Acts, in Beveridge's edition of Fetherstone's translation. Cited
for Acts 10:47: the Spirit given before the water "showeth that the Spirit is
not included in baptism" (454). And for Acts 1:20–21 (pp. 65–66): "bishoprick"
signifies "a jurisdiction or government", and Peter "doth here require such a
witness as saw the Lord after his resurrection". Published without an ISBN. -/
@[bib_entry] def calvinActs1 : BibEntry := .book
  { core :=
      { key := "calvin-commentary-acts-1844"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , editors := [.person "Henry" "Beveridge"]
          , translators := [.person "Christopher" "Fetherstone"] }
      , title := "Commentary upon the Acts of the Apostles"
      , year := some { value := 1844 }
      , identifiers :=
          [ .url "https://archive.org/details/commentaryuponth01calvuoft"
                 (some "2026-09-27") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "1" }

/-- Aquinas's *Summa*, in the English Dominicans' second edition, the text New
Advent reproduces. Cited by question and article: on the thief and the baptisms
of blood and desire (III q.66 a.11), on when the obligation of baptism began
(III q.66 a.2), and on Cornelius receiving grace before baptism "through their
faith in Christ and their desire for Baptism" (III q.69 a.4 ad 2). -/
@[bib_entry] def aquinasSumma : BibEntry := .book
  { core :=
      { key := "aquinas-summa-1920"
      , role := .witness
      , contributors :=
          { authors := [.person "Thomas" "Aquinas"]
          , translators := [.corporate "Fathers of the English Dominican Province"] }
      , title := "The Summa Theologica"
      , year := some { value := 1920 }
      , identifiers := [.url "https://www.newadvent.org/summa/" (some "2026-09-27")]
      , note := some "Second and revised edition; no ISBN attaches to it." }
  , publisher := "Burns Oates & Washbourne"
  , place := some "London" }

/-- Cyril of Jerusalem and Gregory Nazianzen, cited for two readings of the
"fire" of Matthew 3:11: Cyril's Pentecost ("because the descent of the Holy
Ghost was in fiery tongues", *Catechetical Lecture* 17.8) and Gregory's
consuming of the chaff (*Oration* 39.15). -/
@[bib_entry] def npnfCyrilGregory : BibEntry := .book
  { core :=
      { key := "npnf2-07-1894"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff", .person "Henry" "Wace"] }
      , title := "A Select Library of Nicene and Post-Nicene Fathers of the Christian Church"
      , subtitle := some "Second Series, Volume 7: S. Cyril of Jerusalem, S. Gregory Nazianzen"
      , year := some { value := 1894 }
      , identifiers := [.url "https://www.ccel.org/ccel/schaff/npnf207.html" (some "2026-09-27")]
      , note := some "Public domain; CCEL dates its printing 1893." }
  , publisher := "Christian Literature Company"
  , place := some "New York" }

/-- Feeney's *Bread of Life*, the reading of Trent on which water baptism is
necessary for salvation though desire may justify: "It is now: Baptism of Water,
or damnation!" Catalogued without an ISBN; cited whole. -/
@[bib_entry] def feeneyBreadOfLife : BibEntry := .book
  { core :=
      { key := "feeney-bread-of-life-1952"
      , role := .witness
      , contributors := { authors := [.person "Leonard" "Feeney"] }
      , title := "Bread of Life"
      , year := some { value := 1952 }
      , identifiers :=
          [ .url "https://catholicism.org/bread-of-life.html" (some "2026-12-02") ]
      , note := some
          ("Catalogued without an ISBN. Read in the Saint Benedict Center's web " ++
           "text, which carries the forewords of 1952 and 1974 and gives no page " ++
           "numbers, so it is cited by chapter.") }
  , publisher := "St. Benedict Center"
  , place := some "Cambridge, MA" }

/-! ### Spirit baptism -/

/-- Dunn's re-examination of Spirit baptism, the standard scholarly case that it
is part of conversion-initiation: "the chief element in conversion-initiation
so that only those who had received the Spirit could be called Christians".
Cited whole; the book is not public, and the catalogue does not confirm the
1970 imprint. -/
@[bib_entry] def dunnBaptismInTheHolySpirit : BibEntry := .book
  { core :=
      { key := "dunn-baptism-holy-spirit-1970"
      , contributors := { authors := [.person "James D. G." "Dunn"] }
      , title := "Baptism in the Holy Spirit"
      , subtitle := some
          ("A Re-examination of the New Testament Teaching on the Gift of the Spirit " ++
           "in Relation to Pentecostalism Today")
      , year := some { value := 1970 }
      , identifiers := [.isbn "9780334000693"] }
  , publisher := "SCM Press"
  , place := some "London" }

/-- Stott's pastoral case that Spirit baptism is given to every believer at
conversion, and that God's purpose is to be sought in Scripture's didactic
rather than its historical parts. Cited whole. -/
@[bib_entry] def stottBaptismAndFullness : BibEntry := .book
  { core :=
      { key := "stott-baptism-fullness-1975"
      , contributors := { authors := [.person "John R. W." "Stott"] }
      , title := "Baptism and Fullness"
      , subtitle := some "The Work of the Holy Spirit Today"
      , year := some { value := 1975 }
      , identifiers := [.isbn "9780851103877"] }
  , publisher := "Inter-Varsity Press"
  , place := some "London"
  , edition := some "2nd edition" }

/-- Stronstad's case that Luke writes as a theologian whose narratives teach, and
that the gift of the Spirit in Luke-Acts is charismatic, for service. Cited
whole. -/
@[bib_entry] def stronstadCharismaticTheology : BibEntry := .book
  { core :=
      { key := "stronstad-charismatic-theology-1984"
      , contributors := { authors := [.person "Roger" "Stronstad"] }
      , title := "The Charismatic Theology of St. Luke"
      , year := some { value := 1984 }
      , identifiers := [.isbn "9780913573112"] }
  , publisher := "Hendrickson"
  , place := some "Peabody, MA" }

/-- Menzies' monograph on the Spirit in Luke-Acts: the Pentecostal gift as
prophetic empowerment. Menzies dates it 1994; the catalogue, May 1995. -/
@[bib_entry] def menziesEmpoweredForWitness : BibEntry := .book
  { core :=
      { key := "menzies-empowered-witness-1994"
      , contributors := { authors := [.person "Robert P." "Menzies"] }
      , title := "Empowered for Witness"
      , subtitle := some "The Spirit in Luke-Acts"
      , year := some { value := 1994 }
      , identifiers := [.isbn "9781850757214"]
      , note := some "The catalogue gives May 1995 for this printing." }
  , publisher := "Sheffield Academic Press"
  , place := some "Sheffield"
  , series := some "Journal of Pentecostal Theology Supplement Series"
  , seriesNumber := some "6" }

/-- Menzies' short statement of the Pentecostal reading: Luke's baptism in the
Spirit "must be distinguished from the gift of the Spirit – and even the baptism
in the Spirit in 1 Corinthians 12:13 – that Paul so clearly associates with
conversion and regeneration". -/
@[bib_entry] def menziesLukesUnderstanding : BibEntry := .webPage
  { core :=
      { key := "menzies-lukes-understanding-2017"
      , contributors := { authors := [.person "Robert" "Menzies"] }
      , title := "Luke's Understanding of the Baptism in the Holy Spirit"
      , subtitle := some "A Pentecostal Perspective"
      , year := some { value := 2017 }
      , identifiers := [.url "https://pentecost.asia/articles/863/" (some "2026-09-27")] }
  , site := some "Pentecost Asia" }

/-- The Assemblies of God position paper, adopted by the General Presbytery in
August 2010. It reads 1 Corinthians 12:13 as baptism *by* the Spirit into the
body, "the Holy Spirit is the instrument", and summarises: "At conversion, the
Spirit baptizes into Christ/the body of Christ; in a subsequent and distinct
experience, Christ will baptize in the Holy Spirit." Its appendix reprints
Fundamental Truths 7–8. -/
@[bib_entry] def agBaptismPositionPaper : BibEntry := .webPage
  { core :=
      { key := "assemblies-of-god-baptism-holy-spirit-2010"
      , role := .authority
      , contributors := { authors := [.corporate "General Presbytery of the Assemblies of God"] }
      , title := "Baptism in the Holy Spirit"
      , subtitle := some "Position Paper"
      , year := some { value := 2010 }
      , identifiers :=
          [ .url ("https://ag.org/-/media/AGORG/Beliefs/Position-Papers/" ++
                  "PP_Baptism_In_the_Holy_Spirit_GPM_08_2010.pdf") (some "2026-09-27") ] }
  , site := some "Assemblies of God" }

/-- Wesley's letters in Telford's standard edition. Cited for the letter to Joseph
Benson of 28 December 1770: the "second change" is real, but to call it
"receiving the Holy Ghost" is "not scriptural and not quite proper; for they all
'received the Holy Ghost' when they were justified". Published without an
ISBN. -/
@[bib_entry] def wesleyLetters : BibEntry := .book
  { core :=
      { key := "wesley-letters-1931"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Wesley"], editors := [.person "John" "Telford"] }
      , title := "The Letters of the Rev. John Wesley"
      , year := some { value := 1931 }
      , identifiers :=
          [ .url ("https://wesley.nnu.edu/john-wesley/the-letters-of-john-wesley/" ++
                  "wesleys-letters-1770/") (some "2026-09-27") ]
      , note := some "Standard edition; the 1770 letters are in volume 5." }
  , publisher := "Epworth Press"
  , place := some "London" }

/-- The Church of the Nazarene's *Manual*, 2023. Its Articles of Faith, X ¶10,
hold the holiness reading as the denomination's creed: entire sanctification "is
wrought by the baptism with or infilling of the Holy Spirit". Read in the
published PDF (pp. 30–31); the ISBNs printed in it are not in the catalogue, and
the one that is cannot be tied to this printing, so none is given. -/
@[bib_entry] def nazareneManual : BibEntry := .book
  { core :=
      { key := "church-of-the-nazarene-manual-2023"
      , role := .authority
      , contributors := { authors := [.corporate "Church of the Nazarene"] }
      , title := "Manual 2023"
      , subtitle := some "History, Constitution, Government, Sacraments and Rituals"
      , year := some { value := 2023 }
      , note := some "Published by the authority of the 30th General Assembly, 2023." }
  , publisher := "Nazarene Publishing House"
  , place := some "Kansas City, MO" }

/-- The Nazarene Theological Seminary faculty on Article X: entire sanctification
kept, but "our scholars no longer view the American holiness hermeneutic of the
'baptism of the Spirit' as exegetically tenable". -/
@[bib_entry] def nazareneWhitePaper : BibEntry := .article
  { core :=
      { key := "bassett-white-paper-article-x-2010"
      , contributors :=
          { authors :=
              [ .person "Paul M." "Bassett", .person "Alex R. G." "Deasley"
              , .person "Roger L." "Hahn", .person "Douglas S." "Hardy"
              , .person "K. Steve" "McCormick", .person "Thomas A." "Noble" ] }
      , title := "A White Paper on Article X"
      , year := some { value := 2010 }
      , identifiers :=
          [ .url ("https://didache.nazarene.org/index.php/volume-10-1/" ++
                  "812-didache-10-1-the-white-paper/file") (some "2026-09-27") ] }
  , journal := "Didache: Faithful Teaching"
  , volume := some "10"
  , issue := some "1" }

/-- Whitaker's *Disputation*, the Elizabethan Reformed answer to Bellarmine. Its
sixth question of the first controversy argues, against unwritten tradition,
that "the papists have no such unwritten tradition which can be certainly shewn
to have been always observed by the universal church" (506). On the canon, he
asks "whence do we know" the Church cannot err in setting it, and answers that
Rome proves the Church from Scripture: "Surely it is a notable circle in which
this argument revolves!" (pp. 334–335); and of reception as the test, "then
doubtless for many centuries there was no certain canon of scripture" (p. 333).
Cited in the Parker Society edition, read in the University of Toronto's scan at
the Internet Archive; the modern reprints paginate differently. -/
@[bib_entry] def whitakerDisputation : BibEntry := .book
  { core :=
      { key := "whitaker-disputation-1849"
      , role := .witness
      , contributors :=
          { authors := [.person "William" "Whitaker"]
          , translators := [.person "William" "Fitzgerald"] }
      , title := "A Disputation on Holy Scripture"
      , subtitle := some "Against the Papists, Especially Bellarmine and Stapleton"
      , year := some { value := 1849 }
      , note := some
          ("Latin original 1588. The Soli Deo Gloria reprint (2000) carries ISBN " ++
           "9781573580908, the Wipf & Stock reprint (2004) ISBN 9781592445530; " ++
           "neither is the pagination cited here.") }
  , publisher := "Printed at the University Press"
  , place := some "Cambridge"
  , series := some "Parker Society"
  , seriesNumber := some "45" }

/-- Wenham's Tyndale New Testament Lecture for 1953, on what Jesus believed and
taught about the Old Testament, as a matter of history. Cited for John 10:35 and
Matthew 5:18 — "What He actually says is, 'The scripture cannot be broken' (Jn.
x. 35); 'One jot or one tittle shall in no wise pass from the law' (Mt. v. 18)"
(p. 19) — and for Mark 7: "the displacement of Scripture by 'tradition' (mere
'precepts of men')" was one of "the twin evils which made that Word of none
effect" (pp. 15–16). Pages are the printed ones, which the Biblical Studies
transcription marks. Open Library records the London printing by the Tyndale
Press, with no ISBN. -/
@[bib_entry] def wenhamOurLordsView : BibEntry := .book
  { core :=
      { key := "wenham-our-lords-view-1953"
      , contributors := { authors := [.person "J. W." "Wenham"] }
      , title := "Our Lord's View of the Old Testament"
      , year := some { value := 1953 }
      , identifiers :=
          [ .url "https://biblicalstudies.org.uk/pdf/tp/ot_wenham.pdf" (some "2026-11-15") ]
      , note := some
          ("The Tyndale New Testament Lecture for 1953, delivered in Cambridge on " ++
           "8 July 1953. Published without an ISBN.") }
  , publisher := "The Tyndale Press"
  , place := some "London" }

/-- Calvin's commentary on Galatians, for 1:8–9. Paul's "another gospel" is "one
to which the inventions of other men are added; for the doctrine of the false
apostles was not entirely contrary, or even different, from that of Paul, but
corrupted by false additions" (at 1:9). Pringle's translation, which Open
Library records as the Calvin Translation Society's Edinburgh edition of 1854
(OL7135919M); read in the Christian Classics Ethereal Library's text. -/
@[bib_entry] def calvinGalatians : BibEntry := .book
  { core :=
      { key := "calvin-commentary-galatians-1854"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "William" "Pringle"] }
      , title := "Commentaries on the Epistles of Paul to the Galatians and Ephesians"
      , year := some { value := 1854 }
      , identifiers :=
          [ .url "https://ccel.org/ccel/calvin/calcom41/calcom41.iii.iii.ii.html"
                 (some "2026-11-15") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh" }

/-- Lightfoot's commentary on Colossians, for his note on "the commandments and
doctrines of men" at 2:22: "The expression is taken ultimately from Isaiah xxix.
13", and "The coincidences in St Paul's language here with our Lord's words as
related in the Gospels (Matt. xv. 1—20, Mark vii. 1—23) are striking, and
suggest that the Apostle had this discourse in his mind" (p. 204). Read in the
Internet Archive's scan of the Zondervan reprint, which says it is "reprinted
complete and unabridged from the revised 1879 edition published by MacMillan
and Company"; the reprint prints no year of its own, so none is given, and the
page is the reprint's. -/
@[bib_entry] def lightfootColossians : BibEntry := .book
  { core :=
      { key := "lightfoot-colossians-philemon"
      , contributors := { authors := [.person "J. B." "Lightfoot"] }
      , title := "Saint Paul's Epistles to the Colossians and to Philemon"
      , subtitle := some "A Revised Text with Introductions, Notes, and Dissertations"
      , identifiers :=
          [ .url "https://archive.org/details/saintpaulsepistl1880ligh" (some "2026-11-15") ]
      , note := some
          ("Zondervan reprint of the revised 1879 edition published by Macmillan; " ++
           "the reprint's year is not printed in it.") }
  , publisher := "Zondervan Publishing House"
  , place := some "Grand Rapids" }

/-- Aquinas's lectures on Galatians, for 1:8–9 (c. 1, lect. 2). He grants the
text, and answers the objection that it forbids teaching anything not written in
the Gospels and epistles: "nothing is to be taught except what is contained,
either implicitly or explicitly, in the Gospels and epistles and Sacred
Scripture", so that "besides that which you have received" means "by adding
something completely alien". Larcher's translation, as Joseph Kenny's
transcription gives it; its title page names Magi Books, Albany, 1966. The ISBN
Open Library lists for the series is not tied to this volume, so none is
given. -/
@[bib_entry] def aquinasGalatians : BibEntry := .book
  { core :=
      { key := "aquinas-commentary-galatians-1966"
      , role := .witness
      , contributors :=
          { authors := [.single "Thomas Aquinas"]
          , translators := [.person "F. R." "Larcher"] }
      , title := "Commentary on Saint Paul's Epistle to the Galatians"
      , year := some { value := 1966 }
      , identifiers :=
          [ .url "https://isidore.co/aquinas/english/SSGalatians.htm" (some "2026-11-15") ] }
  , publisher := "Magi Books"
  , place := some "Albany"
  , series := some "Aquinas Scripture Series" }

/-! ### Sola scriptura: the council at Jerusalem -/

/-- Calvin on Acts, volume 2, in Beveridge's edition of Fetherstone's translation,
for chapter 15. At 15:15 the apostles "took nothing to themselves imperiously, but
did reverently follow that which was prescribed in the word of God", and did not
count it a disgrace "to profess themselves to be the scholars of the Scripture";
at 15:16 he notes that Amos "is not cited word for word"; at 15:28 the apostles
"were only ministers of the Spirit", and "the Papists are doltish who go about,
out of these words, to prove that the Church hath some authority of her own".
Archive.org records the volume as Edinburgh, Calvin Translation Society, 1844; read
in the Christian Classics Ethereal Library's text. Published without an ISBN. -/
@[bib_entry] def calvinActs2 : BibEntry := .book
  { core :=
      { key := "calvin-commentary-acts-volume2-1844"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , editors := [.person "Henry" "Beveridge"]
          , translators := [.person "Christopher" "Fetherstone"] }
      , title := "Commentary upon the Acts of the Apostles"
      , year := some { value := 1844 }
      , identifiers :=
          [ .url "https://archive.org/details/commentaryuponth02calvuoft"
                 (some "2026-11-16") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "2" }

/-- Wilhelm's article on general councils in the *Catholic Encyclopedia*, volume 4
(1908), for its section on the infallibility of general councils: "Such was the
mind of the Apostles when, at the Council of Jerusalem (Acts 15:28), they put the
seal of supreme authority on their decisions in attributing them to the joint
action of the Spirit of God and of themselves: Visum est Spiritui sancto et nobis
(It hath seemed good to the Holy Ghost and to us)." Published with the *nihil
obstat* and *imprimatur*. Read at New Advent; cited by section. -/
@[bib_entry] def wilhelmGeneralCouncils : BibEntry := .inCollection
  { core :=
      { key := "wilhelm-general-councils-1908"
      , role := .witness
      , contributors := { authors := [.person "Joseph" "Wilhelm"] }
      , title := "General Councils"
      , year := some { value := 1908 }
      , identifiers :=
          [ .url "https://www.newadvent.org/cathen/04423f.htm" (some "2026-11-16") ]
      , note := some "Volume 4." }
  , containerTitle := "The Catholic Encyclopedia"
  , containerEditors :=
      [ .person "Charles G." "Herbermann", .person "Edward A." "Pace", .person "Condé B." "Pallen"
      , .person "Thomas J." "Shahan", .person "John J." "Wynne" ]
  , publisher := "Robert Appleton Company"
  , place := some "New York" }

/-! ### Sola scriptura: Moses' seat -/

/-- Volume 3 of Calvin's *Harmony of the Evangelists*, in Pringle's translation,
for Matthew 23:2–3 (pp. 73–76): "to sit in the chair of Moses is nothing else
than to teach, according to the Law of God, how we ought to live" (p. 74), and
"Christ exhorts the people to obey the scribes, only so far as they adhere to
the pure and simple exposition of the Law" (p. 75). The title page reads
Edinburgh, printed for the Calvin Translation Society, 1846; archive.org's record
of the same scan gives 1845, the year of volumes 1 and 2. Pages are the printed
ones, read in that scan; the wording was checked against the Christian Classics
Ethereal Library's text. Published without an ISBN. -/
@[bib_entry] def calvinHarmony3 : BibEntry := .book
  { core :=
      { key := "calvin-harmony-evangelists-3-1846"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "William" "Pringle"] }
      , title := "Commentary on a Harmony of the Evangelists, Matthew, Mark, and Luke"
      , year := some { value := 1846 }
      , identifiers :=
          [ .url "https://archive.org/details/harmonyofevangel03calvuoft"
                 (some "2026-11-16") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "3"
  , totalVolumes := some 3 }

/-- Cornelius a Lapide, the Jesuit commentator (1567–1637), on Matthew 23:2–3, in
Mossman's translation: the seat is "the honour, dignity, and authority of
teaching and commanding, which Moses had with the Jews, and to which the Scribes
had succeeded", as the chair of Peter is the authority "in which the Roman
Pontiffs succeed S. Peter" (p. 32); "all things" are "all things not contrary to
Moses and the Law" (p. 32); and "Christians ought to bear in mind these words of
Christ when they see certain Bishops, Pastors, and Magistrates not living in
accordance with the law of Christ" (p. 33). Volume 3 covers Matthew 22–28 and
Mark. The title page reads fifth edition, Edinburgh, John Grant, 1908; read in
the Pitts Theology Library's scan at archive.org. Open Library lists the 1908
Grant printing with no ISBN. -/
@[bib_entry] def aLapideMatthew3 : BibEntry := .book
  { core :=
      { key := "a-lapide-great-commentary-3-1908"
      , role := .witness
      , contributors :=
          { authors := [.person "Cornelius" "à Lapide"]
          , translators := [.person "Thomas W." "Mossman"] }
      , title := "The Great Commentary of Cornelius à Lapide"
      , year := some { value := 1908 }
      , identifiers :=
          [ .url "https://archive.org/details/02775964.1385.emory.edu"
                 (some "2026-11-16") ]
      , note := some "S. Matthew's Gospel, chapters 22 to 28; S. Mark's Gospel." }
  , publisher := "John Grant"
  , place := some "Edinburgh"
  , edition := some "5th edition"
  , volume := some "3" }

/-! ### Sola scriptura: the apostles' office -/

/-- Calvin's *Institutes*, volume 3 of Beveridge's translation, with Book IV, for
IV.iii.4–5 (pp. 61–63): the offices of apostle, prophet and evangelist "were not
instituted in the Church to be perpetual, but only to endure so long as churches
were to be formed where none previously existed", and the twelve, "to the number
of whom Paul was afterwards added", were "distinguished from others by a
peculiar title". Cited by section and quoted in Beveridge's words, which is why
this edition has its own entry beside McNeill and Battles. The title page reads
Edinburgh, printed for the Calvin Translation Society, 1846; read in the scan at
archive.org and checked against the Christian Classics Ethereal Library's text.
Published without an ISBN. -/
@[bib_entry] def calvinInstitutesBeveridge3 : BibEntry := .book
  { core :=
      { key := "calvin-institutes-beveridge-3-1846"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "Henry" "Beveridge"] }
      , title := "Institutes of the Christian Religion"
      , year := some { value := 1846 }
      , identifiers :=
          [ .url "https://archive.org/details/institutesofchrbeve03calv"
                 (some "2026-11-16") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "3"
  , totalVolumes := some 3 }

/-- Calvin on Philippians, Colossians and Thessalonians, in John Pringle's
translation, for 1 Thessalonians 2:6: he reads the "apostles of Christ" as Paul
himself, "inasmuch as he was an Apostle of Christ, he deserved to be received
with a higher degree of respect", and takes the "burden" as authority. The title
page reads Edinburgh, Calvin Translation Society, 1851; read in the scan at
archive.org, whose page numbers at this verse are not legible, so it is cited by
verse, and checked against the Christian Classics Ethereal Library's text.
Published without an ISBN. -/
@[bib_entry] def calvinThessalonians : BibEntry := .book
  { core :=
      { key := "calvin-philippians-colossians-thessalonians-1851"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "John" "Pringle"] }
      , title :=
          "Commentaries on the Epistles of Paul the Apostle to the Philippians, " ++
          "Colossians, and Thessalonians"
      , year := some { value := 1851 }
      , identifiers :=
          [ .url "https://archive.org/details/commentariesonph00calvuoft"
                 (some "2026-11-16") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh" }

/-- Clement of Rome's letter to the Corinthians, for chapters 42 and 44: the
apostles "appointed the first-fruits [of their labours], having first proved them
by the Spirit, to be bishops and deacons", and "afterwards gave instructions,
that when these should fall asleep, other approved men should succeed them in
their ministry". *Lumen Gentium* 20 cites chapter 44. Read in the *Ante-Nicene
Fathers* translation, in the Christian Classics Ethereal Library's text of
volume 1, and compared with New Advent's. -/
@[bib_entry] def clementCorinthians : BibEntry := .ancientWork
  { core :=
      { key := "clement-first-corinthians-96"
      , role := .witness
      , contributors := { authors := [.single "Clement of Rome"] }
      , title := "First Epistle to the Corinthians" }
  , originalTitle := some "Πρὸς Κορινθίους"
  , composed := some { value := 96, approximate := true }
  , editionUsed := some "roberts-ante-nicene-fathers-1-1885" }

/-- The Second Vatican Council's constitution on the Church, for §20: "the
apostles' office of nurturing the Church is permanent, and is to be exercised
without interruption by the sacred order of bishops", and "bishops by divine
institution have succeeded to the place of the apostles". Its notes to §20 cite 2
Timothy 2:2 and 1 Clement 44. Read in the Holy See's English text. -/
@[bib_entry] def lumenGentium : BibEntry := .webPage
  { core :=
      { key := "vatican-ii-lumen-gentium-1964"
      , role := .authority
      , contributors := { authors := [.single "Second Vatican Council"] }
      , title := "Lumen Gentium"
      , year := some { value := 1964 }
      , identifiers :=
          [ .url ("https://www.vatican.va/archive/hist_councils/ii_vatican_council/" ++
                  "documents/vat-ii_const_19641121_lumen-gentium_en.html")
                 (some "2026-11-16") ] }
  , site := some "The Holy See" }

/-- Coppieters's article on the apostles in the *Catholic Encyclopedia*, volume 1
(1907), for 1 Thessalonians 2:6 (2:7 in the Greek and Latin numbering), which he
lists among the passages "in which the extension of the word Apostle is
doubtful". Read at New Advent; cited by section. -/
@[bib_entry] def coppietersApostles : BibEntry := .inCollection
  { core :=
      { key := "coppieters-apostles-1907"
      , role := .witness
      , contributors := { authors := [.person "Honoré" "Coppieters"] }
      , title := "Apostles"
      , year := some { value := 1907 }
      , identifiers :=
          [ .url "https://www.newadvent.org/cathen/01626c.htm" (some "2026-11-16") ]
      , note := some "Volume 1." }
  , containerTitle := "The Catholic Encyclopedia"
  , containerEditors :=
      [ .person "Charles G." "Herbermann", .person "Edward A." "Pace", .person "Condé B." "Pallen"
      , .person "Thomas J." "Shahan", .person "John J." "Wynne" ]
  , publisher := "Robert Appleton Company"
  , place := some "New York" }

/-! ### Sola fide: the wider debate

The positions `SolaFide` did not yet cite from their own sources (#27): the
origin of the New Perspective, both sides of the πίστις Χριστοῦ ("faith in Christ" or "faithfulness
of Christ") dispute, the apocalyptic reading, the New Perspective's critics and a reply to them, the
Finnish reading of Luther, and Catholic exegesis alongside the conciliar text.
Each identifier was resolved at edition level in Open Library, or in Crossref
for a DOI. -/

/-- Sanders' comparison of Paul with Palestinian Judaism, the source of
*covenantal nomism*: that Second Temple Judaism held entry to the covenant to be
by grace and works to be the means of staying in it. The New Perspective's
starting point, and so the primary source for its premises rather than Dunn or
Wright, who build on it. -/
@[bib_entry] def sandersPaulPalestinianJudaism : BibEntry := .book
  { core :=
      { key := "sanders-paul-palestinian-judaism-1977"
      , contributors := { authors := [.person "E. P." "Sanders"] }
      , title := "Paul and Palestinian Judaism"
      , subtitle := some "A Comparison of Patterns of Religion"
      , year := some { value := 1977 }
      , identifiers := [.isbn "9780800604998"]
      , note := some "First American edition; published the same year by SCM, London." }
  , publisher := "Fortress Press"
  , place := some "Philadelphia" }

/-- Hays on the narrative substructure of Galatians: the case for reading
πίστις Χριστοῦ ("faith in Christ" or "faithfulness of Christ") as a subjective genitive, "the
faithfulness of Christ". On that reading Galatians 2:16 and Romans 3:22 name Christ's faithfulness
as the ground of justification, not the believer's faith, and the Pauline strand reaches its
conclusion by a different route. -/
@[bib_entry] def haysFaithOfJesusChrist : BibEntry := .book
  { core :=
      { key := "hays-faith-jesus-christ-2002"
      , contributors := { authors := [.person "Richard B." "Hays"] }
      , title := "The Faith of Jesus Christ"
      , subtitle := some "The Narrative Substructure of Galatians 3:1–4:11"
      , year := some { value := 2002 }
      , identifiers := [.isbn "9780802849571"]
      , note := some
          "First edition 1983, SBL Dissertation Series 56 (Scholars Press)." }
  , publisher := "Wm. B. Eerdmans"
  , place := some "Grand Rapids"
  , edition := some "2nd"
  , series := some "The Biblical Resource Series" }

/-- Dunn's reply to Hays, the standard statement of the objective genitive:
πίστις Χριστοῦ ("faith in Christ" or "faithfulness of Christ") is "faith in Christ". Cited so that
the traditional reading of the phrase is stated by a New Perspective scholar, which shows the
genitive dispute cuts across the Old/New Perspective line. -/
@[bib_entry] def dunnOnceMorePistisChristou : BibEntry := .inCollection
  { core :=
      { key := "dunn-once-more-pistis-christou-1991"
      , contributors := { authors := [.person "James D. G." "Dunn"] }
      , title := "Once More, Pistis Christou"
      , year := some { value := 1991 }
      , identifiers := [.doi "10.15699/9781589835849-048", .isbn "9781555406240"]
      , note := some
          ("Society of Biblical Literature Seminar Papers 30. The ISBN is the " ++
           "Scholars Press volume's; the DOI is SBL Press's 2010 digital reissue, " ++
           "with the same pagination.") }
  , containerTitle := "Society of Biblical Literature 1991 Seminar Papers"
  , containerEditors := [.person "Eugene H." "Lovering" (some "Jr.")]
  , publisher := "Scholars Press"
  , pages := some (730, 744) }

/-- Matlock's lexical-semantic critique of the πίστις Χριστοῦ ("faith in Christ" or "faithfulness of
Christ") debate. Its argument is that the grammar of the genitive cannot settle the question, which
counts against letting either reading bear weight on grammar alone. -/
@[bib_entry] def matlockDetheologizing : BibEntry := .article
  { core :=
      { key := "matlock-detheologizing-2000"
      , contributors := { authors := [.person "R. Barry" "Matlock"] }
      , title := "Detheologizing the ΠΙΣΤΙΣ ΧΡΙΣΤΟΥ Debate"
      , subtitle := some "Cautionary Remarks from a Lexical Semantic Perspective"
      , year := some { value := 2000 }
      , identifiers := [.doi "10.1163/156853600506573"] }
  , journal := "Novum Testamentum"
  , volume := some "42"
  , issue := some "1"
  , pages := some (1, 23) }

/-- Martyn's Anchor Bible commentary on Galatians, the founding statement of the
apocalyptic reading. It rejects the traditional reading of justification and
also the New Perspective's framing of it: the question is God's invasive
deliverance of the world, not how an individual is accepted or how Jew and
gentile are related. -/
@[bib_entry] def martynGalatians : BibEntry := .book
  { core :=
      { key := "martyn-galatians-1997"
      , contributors := { authors := [.person "J. Louis" "Martyn"] }
      , title := "Galatians"
      , subtitle := some "A New Translation with Introduction and Commentary"
      , year := some { value := 1997 }
      , identifiers := [.isbn "9780385088381"] }
  , publisher := "Doubleday"
  , place := some "New York"
  , series := some "Anchor Bible"
  , seriesNumber := some "33A" }

/-- Campbell's apocalyptic rereading of justification. He argues at length
that the "justification theory" behind the traditional reading, which the
Reformed package encodes, is not Paul's own. The most thorough rival to the
`reformed` package, from a direction that is neither Tridentine nor New
Perspective. -/
@[bib_entry] def campbellDeliveranceOfGod : BibEntry := .book
  { core :=
      { key := "campbell-deliverance-god-2009"
      , contributors := { authors := [.person "Douglas A." "Campbell"] }
      , title := "The Deliverance of God"
      , subtitle := some "An Apocalyptic Rereading of Justification in Paul"
      , year := some { value := 2009 }
      , identifiers := [.isbn "9780802831262"] }
  , publisher := "Wm. B. Eerdmans"
  , place := some "Grand Rapids" }

/-- Gathercole's study of early Jewish soteriology. It argues that final
vindication *according to works* was widely held in Second Temple Judaism,
contrary to Sanders, so that Paul's "where is boasting?" (Romans 3:27) targets
confidence in obedience and not only ethnic privilege. The critique that
engages Sanders on his own evidence. -/
@[bib_entry] def gathercoleWhereIsBoasting : BibEntry := .book
  { core :=
      { key := "gathercole-where-boasting-2002"
      , contributors := { authors := [.person "Simon J." "Gathercole"] }
      , title := "Where Is Boasting?"
      , subtitle := some "Early Jewish Soteriology and Paul's Response in Romans 1–5"
      , year := some { value := 2002 }
      , identifiers := [.isbn "9780802839916"] }
  , publisher := "Wm. B. Eerdmans"
  , place := some "Grand Rapids" }

/-- The first volume of *Justification and Variegated Nomism*: a survey of
Second Temple literature, genre by genre, testing whether covenantal nomism
describes it. Cited as a whole for the conclusion that covenantal nomism is too
broad a category. Essays cited from it individually belong as `.inCollection`
entries. -/
@[bib_entry] def carsonVariegatedNomism1 : BibEntry := .book
  { core :=
      { key := "carson-variegated-nomism-1-2001"
      , contributors :=
          { editors :=
              [ .person "D. A." "Carson", .person "Peter T." "O'Brien"
              , .person "Mark A." "Seifrid" ] }
      , title := "Justification and Variegated Nomism"
      , subtitle := some "The Complexities of Second Temple Judaism"
      , year := some { value := 2001 }
      , identifiers := [.isbn "9783161469947"]
      , note := some "Co-published by Baker Academic, ISBN 9780801022722." }
  , publisher := "Mohr Siebeck"
  , series := some "Wissenschaftliche Untersuchungen zum Neuen Testament, 2. Reihe"
  , seriesNumber := some "140"
  , volume := some "1"
  , totalVolumes := some 2 }

/-- Piper's response to Wright. It defends imputed righteousness and the
traditional reading of justification against the New Perspective's
reconstruction. The popular-level Reformed critique that `newPerspective`
should be read beside. -/
@[bib_entry] def piperFutureOfJustification : BibEntry := .book
  { core :=
      { key := "piper-future-justification-2007"
      , contributors := { authors := [.person "John" "Piper"] }
      , title := "The Future of Justification"
      , subtitle := some "A Response to N. T. Wright"
      , year := some { value := 2007 }
      , identifiers := [.isbn "9781581349641"] }
  , publisher := "Crossway Books" }

/-- Wright's reply to Piper and his other critics. Cited so that the New
Perspective answers its critics in its own words, rather than being represented
only by statements that predate them. -/
@[bib_entry] def wrightJustification : BibEntry := .book
  { core :=
      { key := "wright-justification-2009"
      , contributors := { authors := [.person "N. T." "Wright"] }
      , title := "Justification"
      , subtitle := some "God's Plan and Paul's Vision"
      , year := some { value := 2009 }
      , identifiers := [.isbn "9780830838639"] }
  , publisher := "IVP Academic"
  , place := some "Downers Grove, IL" }

/-- Mannermaa's reading of Luther, the founding text of the Finnish school. It
reads justification through union with Christ really present in faith, close to
theosis. It matters here because it cuts across the Protestant/Catholic
division rather than sitting on one side of it. -/
@[bib_entry] def mannermaaChristPresentInFaith : BibEntry := .book
  { core :=
      { key := "mannermaa-christ-present-faith-2005"
      , contributors :=
          { authors := [.person "Tuomo" "Mannermaa"]
          , editors := [.person "Kirsi" "Stjerna"] }
      , title := "Christ Present in Faith"
      , subtitle := some "Luther's View of Justification"
      , year := some { value := 2005 }
      , identifiers := [.isbn "9780800637118"] }
  , publisher := "Fortress Press"
  , place := some "Minneapolis" }

/-- Fitzmyer's Anchor Bible commentary on Romans: Catholic exegesis of the
central texts. Until now the library cited Catholic teaching on justification
only through the conciliar decree. -/
@[bib_entry] def fitzmyerRomans : BibEntry := .book
  { core :=
      { key := "fitzmyer-romans-1993"
      , contributors := { authors := [.person "Joseph A." "Fitzmyer"] }
      , title := "Romans"
      , subtitle := some "A New Translation with Introduction and Commentary"
      , year := some { value := 1993 }
      , identifiers := [.isbn "9780385233170"] }
  , publisher := "Doubleday"
  , place := some "New York"
  , series := some "Anchor Bible"
  , seriesNumber := some "33" }

/-- Ziesler's study of righteousness language in Paul: the verb forensic, the
noun and adjective behavioural as well. Cited on Romans 5:19, where "something
more than forensic" is said with "righteous" (δίκαιοι), not with the verb (199),
and on 6:7, read as "acquitted", which "retains the normal Pauline sense for the
verb" (200). Read on Internet Archive. Crossref ties the print ISBN and the DOI
to the 1972 edition. -/
@[bib_entry] def zieslerRighteousnessInPaul : BibEntry := .book
  { core :=
      { key := "ziesler-righteousness-in-paul-1972"
      , contributors := { authors := [.person "J. A." "Ziesler"] }
      , title := "The Meaning of Righteousness in Paul"
      , subtitle := some "A Linguistic and Theological Enquiry"
      , year := some { value := 1972 }
      , identifiers := [.isbn "9780521083164", .doi "10.1017/CBO9780511758669"] }
  , publisher := "Cambridge University Press"
  , place := some "Cambridge"
  , series := some "Society for New Testament Studies Monograph Series"
  , seriesNumber := some "20" }

/-- The standard lexicon of New Testament Greek (BDAG). Cited for δικαιόω ("justify"), whose
senses include "render a favorable verdict, vindicate". Verified at Open
Library, ISBN 9780226039336 (3rd ed., University of Chicago Press, 2000). -/
@[bib_entry] def bdag : BibEntry := .book
  { core :=
      { key := "bauer-danker-lexicon-2000"
      , role := .text
      , contributors :=
          { authors := [.person "Walter" "Bauer"]
          , editors := [.person "Frederick William" "Danker"] }
      , title :=
          "A Greek-English Lexicon of the New Testament and Other Early Christian " ++
          "Literature"
      , year := some { value := 2000 }
      , identifiers := [.isbn "9780226039336"] }
  , publisher := "University of Chicago Press"
  , place := some "Chicago"
  , edition := some "3rd" }

/-- Thayer's lexicon, his translation and enlargement of Grimm's edition of Wilke's *Clavis
Novi Testamenti*. Cited for πιστεύω ("believe"), sense 1.b.γ (p. 511): "the phrase πιστεύειν εἰς τὸν
Ἰησοῦν [to believe in Jesus], εἰς τ. υἱὸν τοῦ θεοῦ [in the Son of God], etc., is very common; prop.
to have a faith directed unto, believing or in faith to give one's self up to, Jesus", listing John
3:16, 18 and 6:29 under the one sense. Read in the American Book Company's corrected edition scanned
at the Internet Archive, whose title page is undated and gives copyright 1886 and 1889 to Harper &
Brothers. It carries no ISBN; the Hendrickson reprint (ISBN 9781565632097) has not been read. -/
@[bib_entry] def thayerLexicon : BibEntry := .book
  { core :=
      { key := "thayer-lexicon-1889"
      , role := .text
      , contributors := { authors := [.person "Joseph Henry" "Thayer"] }
      , title := "A Greek-English Lexicon of the New Testament"
      , subtitle := some "Being Grimm's Wilke's Clavis Novi Testamenti"
      , year := some { value := 1889 }
      , identifiers :=
          [ .url "https://archive.org/details/greekenglishlexi00grimuoft"
                 (some "2026-11-19") ] }
  , publisher := "American Book Company"
  , place := some "New York"
  , edition := some "corrected" }

/-- Moulton's *Prolegomena*, the first volume of his grammar of New Testament Greek. Cited for
πιστεύειν εἰς ("believe in" or "believe into") (pp. 67–68): "The really important matter is the
recognition of a clear distinction between believe on or in and believe with the dative simply",
with a count of the constructions in which John's Gospel and First John have 37 of the New
Testament's 45 uses of εἰς ("into"). Read in the second edition, with corrections and additions,
scanned at the Internet Archive; it carries no ISBN. -/
@[bib_entry] def moultonProlegomena : BibEntry := .book
  { core :=
      { key := "moulton-prolegomena-1906"
      , role := .scholarship
      , contributors := { authors := [.person "James Hope" "Moulton"] }
      , title := "A Grammar of New Testament Greek"
      , subtitle := some "Volume I: Prolegomena"
      , year := some { value := 1906 }
      , identifiers :=
          [ .url "https://archive.org/details/grammarofnewtest01mouluoft"
                 (some "2026-11-19") ] }
  , publisher := "T. & T. Clark"
  , place := some "Edinburgh"
  , edition := some "2nd" }

/-- Morris's lexical study of the apostolic vocabulary of salvation — redeem,
propitiate, reconcile, justify — against its Old Testament background. Cited for
the forensic sense of δικαιόω ("justify") and its antithesis with condemnation. Verified at
Open Library, ISBN 9780802815125 (3rd ed., Eerdmans, 1965). -/
@[bib_entry] def morrisApostolicPreaching : BibEntry := .book
  { core :=
      { key := "morris-apostolic-preaching-1965"
      , contributors := { authors := [.person "Leon" "Morris"] }
      , title := "The Apostolic Preaching of the Cross"
      , year := some { value := 1965 }
      , identifiers := [.isbn "9780802815125"] }
  , publisher := "Eerdmans"
  , place := some "Grand Rapids"
  , edition := some "3rd" }

/-- Moo's commentary on Romans (NICNT). Verified at Open Library, ISBN
9780802823175 (Eerdmans, 1996). -/
@[bib_entry] def mooRomans : BibEntry := .book
  { core :=
      { key := "moo-romans-1996"
      , contributors := { authors := [.person "Douglas J." "Moo"] }
      , title := "The Epistle to the Romans"
      , year := some { value := 1996 }
      , identifiers := [.isbn "9780802823175"] }
  , publisher := "Eerdmans"
  , place := some "Grand Rapids"
  , series := some "New International Commentary on the New Testament" }

/-- Irons's lexical examination of δικαιοσύνη ("righteousness") and its Hebrew counterparts, against
the covenant-faithfulness reading. Verified at Open Library, ISBN 9783161535185
(Mohr Siebeck, 2015; WUNT II/386). -/
@[bib_entry] def ironsRighteousnessOfGod : BibEntry := .book
  { core :=
      { key := "irons-righteousness-of-god-2015"
      , contributors := { authors := [.person "Charles Lee" "Irons"] }
      , title := "The Righteousness of God"
      , subtitle := some "A Lexical Examination of the Covenant-Faithfulness Interpretation"
      , year := some { value := 2015 }
      , identifiers := [.isbn "9783161535185"] }
  , publisher := "Mohr Siebeck"
  , place := some "Tübingen"
  , series := some "Wissenschaftliche Untersuchungen zum Neuen Testament, 2. Reihe"
  , seriesNumber := some "386" }

/-- Gorman's reading of justification as theosis: the verdict as an effective
word that transforms. The modern exegete who grants the forensic sense and
denies that the verdict stands apart from renewal. Verified at Open Library,
ISBN 9780802862655 (Eerdmans, 2009). -/
@[bib_entry] def gormanCruciformGod : BibEntry := .book
  { core :=
      { key := "gorman-cruciform-god-2009"
      , contributors := { authors := [.person "Michael J." "Gorman"] }
      , title := "Inhabiting the Cruciform God"
      , subtitle := some "Kenosis, Justification, and Theosis in Paul's Narrative Soteriology"
      , year := some { value := 2009 }
      , identifiers := [.isbn "9780802862655"] }
  , publisher := "Eerdmans"
  , place := some "Grand Rapids" }

/-- VanLandingham's argument that δικαιόω ("justify") in Paul is best rendered "make
righteous": the principal modern lexical dissent from the forensic sense.
Verified at Open Library, ISBN 9781565633988 (Hendrickson, 2006). -/
@[bib_entry] def vanLandinghamJudgment : BibEntry := .book
  { core :=
      { key := "vanlandingham-judgment-justification-2006"
      , contributors := { authors := [.person "Chris" "VanLandingham"] }
      , title := "Judgment and Justification in Early Judaism and the Apostle Paul"
      , year := some { value := 2006 }
      , identifiers := [.isbn "9781565633988"] }
  , publisher := "Hendrickson"
  , place := some "Peabody, MA" }

/-- The Lutheran–Catholic *Joint Declaration on the Doctrine of Justification*
(1999). Its claim is that the sixteenth-century condemnations do not apply to
the partner's teaching as stated there. It bears on whether the `tridentine`
package still states a live Catholic position, and not only a historical
one. -/
@[bib_entry] def jointDeclarationJustification : BibEntry := .book
  { core :=
      { key := "lwf-catholic-joint-declaration-2000"
      , role := .authority
      , contributors :=
          { authors :=
              [ .corporate "Lutheran World Federation"
              , .corporate "Catholic Church" ] }
      , title := "Joint Declaration on the Doctrine of Justification"
      , year := some { value := 2000 }
      , identifiers := [.isbn "9780802847744"] }
  , publisher := "Wm. B. Eerdmans" }

/-! ### Sola fide: beyond the law, and the other apostles

Evidence that Paul's refusal reaches past circumcision to works as such, and
the witness of Peter and James at the Jerusalem council (Acts 15). Then the
authorship of the letters that evidence draws on, catalogued from both sides:
Ephesians, Titus, 1 and 2 Peter are each disputed, and a reader is owed the
scholarship that disputes them as well as the scholarship that answers it. -/

/-- Westerholm's defence of the "Lutheran" Paul against the New Perspective.
He argues that Paul contrasts grace with human works as such, from texts where
the law is not in view: Romans 4:4–5, 9:11–12 and 11:6. -/
@[bib_entry] def westerholmPerspectives : BibEntry := .book
  { core :=
      { key := "westerholm-perspectives-2003"
      , contributors := { authors := [.person "Stephen" "Westerholm"] }
      , title := "Perspectives Old and New on Paul"
      , subtitle := some "The \"Lutheran\" Paul and His Critics"
      , year := some { value := 2003 }
      , identifiers := [.isbn "9780802848093"] }
  , publisher := "Wm. B. Eerdmans" }

/-- Das on Paul and the law. His argument is that Paul's case assumes the law
requires the whole of it to be kept (Galatians 3:10, 5:3), so that the law as
a whole is refused as a means of justification, and not only its ethnic
markers. -/
@[bib_entry] def dasPaulLawCovenant : BibEntry := .book
  { core :=
      { key := "das-paul-law-covenant-2001"
      , contributors := { authors := [.person "A. Andrew" "Das"] }
      , title := "Paul, the Law, and the Covenant"
      , year := some { value := 2001 }
      , identifiers := [.isbn "9781565634633"] }
  , publisher := "Hendrickson Publishers" }

/-- Schreiner's account of the doctrine itself, historical and exegetical,
including its answer to James 2. -/
@[bib_entry] def schreinerFaithAlone : BibEntry := .book
  { core :=
      { key := "schreiner-faith-alone-2015"
      , contributors := { authors := [.person "Thomas R." "Schreiner"] }
      , title := "Faith Alone"
      , subtitle := some
          ("The Doctrine of Justification: What the Reformers Taught… " ++
           "and Why It Still Matters")
      , year := some { value := 2015 }
      , identifiers := [.isbn "9780310515784"] }
  , publisher := "Zondervan Academic"
  , place := some "Grand Rapids, MI"
  , series := some "The Five Solas Series" }

/-- Moo's commentary on Galatians: the Reformed exegesis of 2:16 and of the
circumcision polemic in 5:2–4. -/
@[bib_entry] def mooGalatians : BibEntry := .book
  { core :=
      { key := "moo-galatians-2013"
      , contributors := { authors := [.person "Douglas J." "Moo"] }
      , title := "Galatians"
      , year := some { value := 2013 }
      , identifiers := [.isbn "9780801027543"] }
  , publisher := "Baker Academic"
  , place := some "Grand Rapids, MI"
  , series := some "Baker Exegetical Commentary on the New Testament" }

/-- Bruce on Acts, cited for the Jerusalem council: the demand of 15:1 and 15:5,
and Peter's reply in 15:7–11. The catalogue lists two 1988 printings of the
revised edition; this is the one it ties to the series. -/
@[bib_entry] def bruceActs : BibEntry := .book
  { core :=
      { key := "bruce-acts-1988"
      , contributors := { authors := [.person "F. F." "Bruce"] }
      , title := "The Book of the Acts"
      , year := some { value := 1988 }
      , identifiers := [.isbn "9780802824189"] }
  , publisher := "Eerdmans"
  , place := some "Grand Rapids"
  , edition := some "revised"
  , series := some "New International Commentary on the New Testament" }

/-- Bruce on Hebrews, cited for 10:38–39 and 11:6: faith as what the righteous
live by, and without which no one pleases God. The catalogue lists the revised
edition under ISBN-10 0802825141. -/
@[bib_entry] def bruceHebrews : BibEntry := .book
  { core :=
      { key := "bruce-hebrews-1990"
      , contributors := { authors := [.person "F. F." "Bruce"] }
      , title := "The Epistle to the Hebrews"
      , year := some { value := 1990 }
      , identifiers := [.isbn "9780802825148"] }
  , publisher := "Eerdmans"
  , place := some "Grand Rapids"
  , edition := some "revised"
  , series := some "New International Commentary on the New Testament" }

/-- Jervell's reading of Luke-Acts: Luke presents the church as the restored
Israel, and the law as still in force for Jewish believers. On that reading
Acts 15 refuses to lay Israel's law on gentiles as a mark of belonging, and
does not refuse the law as a means of salvation. The rival to the apostolic
strand in `SolaFide`. -/
@[bib_entry] def jervellLukePeopleOfGod : BibEntry := .book
  { core :=
      { key := "jervell-luke-people-god-1972"
      , contributors := { authors := [.person "Jacob" "Jervell"] }
      , title := "Luke and the People of God"
      , subtitle := some "A New Look at Luke-Acts"
      , year := some { value := 1972 }
      , identifiers := [.isbn "9780806612324"] }
  , publisher := "Augsburg Publishing House"
  , place := some "Minneapolis" }

/-- Jobes on 1 Peter. Cited for the letter's account of salvation through
faith (1:3–9, 1:18–19), and for her defence of Petrine authorship. -/
@[bib_entry] def jobesFirstPeter : BibEntry := .book
  { core :=
      { key := "jobes-1-peter-2005"
      , contributors := { authors := [.person "Karen H." "Jobes"] }
      , title := "1 Peter"
      , year := some { value := 2005 }
      , identifiers := [.isbn "9780801026744"] }
  , publisher := "Baker Academic"
  , series := some "Baker Exegetical Commentary on the New Testament" }

/-- Schreiner on 1 and 2 Peter and Jude. Cited for 2 Peter 3:15–16, where the
writer counts Paul's letters with "the other Scriptures", and for his defence
of Petrine authorship of both letters. -/
@[bib_entry] def schreinerPeterJude : BibEntry := .book
  { core :=
      { key := "schreiner-peter-jude-2003"
      , contributors := { authors := [.person "Thomas R." "Schreiner"] }
      , title := "1, 2 Peter, Jude"
      , year := some { value := 2003 }
      , identifiers := [.isbn "9780805401370"] }
  , publisher := "Broadman & Holman"
  , place := some "Nashville, TN"
  , series := some "New American Commentary"
  , seriesNumber := some "37" }

/-- Achtemeier's Hermeneia commentary on 1 Peter, which concludes that the
letter was not written by the apostle. The critical case on 1 Peter's
authorship, stated by a scholar who holds it. -/
@[bib_entry] def achtemeierFirstPeter : BibEntry := .book
  { core :=
      { key := "achtemeier-1-peter-1996"
      , contributors :=
          { authors := [.person "Paul J." "Achtemeier"]
          , editors := [.person "Eldon Jay" "Epp"] }
      , title := "1 Peter"
      , subtitle := some "A Commentary on First Peter"
      , year := some { value := 1996 }
      , identifiers := [.isbn "9780800660307"] }
  , publisher := "Fortress Press"
  , place := some "Minneapolis"
  , series := some "Hermeneia" }

/-- Bauckham on Jude and 2 Peter. He reads 2 Peter as a testament, a genre
whose readers would have recognised it as written in Peter's name after his
death. The standard case that 2 Peter is not by the apostle. -/
@[bib_entry] def bauckhamJude2Peter : BibEntry := .book
  { core :=
      { key := "bauckham-jude-2-peter-1983"
      , contributors := { authors := [.person "Richard J." "Bauckham"] }
      , title := "Jude, 2 Peter"
      , year := some { value := 1983 }
      , identifiers := [.isbn "9780849902499"] }
  , publisher := "Word Books"
  , place := some "Waco, TX"
  , series := some "Word Biblical Commentary"
  , seriesNumber := some "50" }

/-- Lincoln on Ephesians, which argues that the letter is by a follower of
Paul rather than by Paul. Also cited for the reading that Ephesians 2:8–9
restates Paul's "works of the law" as works in general. -/
@[bib_entry] def lincolnEphesians : BibEntry := .book
  { core :=
      { key := "lincoln-ephesians-1990"
      , contributors := { authors := [.person "Andrew T." "Lincoln"] }
      , title := "Ephesians"
      , year := some { value := 1990 }
      , identifiers := [.isbn "9780849902413"] }
  , publisher := "Thomas Nelson"
  , place := some "Dallas, TX"
  , series := some "Word Biblical Commentary"
  , seriesNumber := some "42" }

/-- Hoehner on Ephesians, whose introduction is an extended defence of Pauline
authorship. The reply to Lincoln. -/
@[bib_entry] def hoehnerEphesians : BibEntry := .book
  { core :=
      { key := "hoehner-ephesians-2002"
      , contributors := { authors := [.person "Harold W." "Hoehner"] }
      , title := "Ephesians"
      , subtitle := some "An Exegetical Commentary"
      , year := some { value := 2002 }
      , identifiers := [.isbn "9780801026140"] }
  , publisher := "Baker Academic" }

/-- Dibelius and Conzelmann on the Pastoral Epistles: the classic critical
statement that 1–2 Timothy and Titus are pseudonymous. -/
@[bib_entry] def dibeliusConzelmannPastorals : BibEntry := .book
  { core :=
      { key := "dibelius-conzelmann-pastoral-epistles-1972"
      , contributors :=
          { authors := [.person "Martin" "Dibelius", .person "Hans" "Conzelmann"]
          , editors := [.person "Helmut" "Koester"]
          , translators := [.person "Philip" "Buttolph", .person "Adela" "Yarbro"] }
      , title := "The Pastoral Epistles"
      , subtitle := some "A Commentary on the Pastoral Epistles"
      , year := some { value := 1972 }
      , identifiers := [.isbn "9780800660024"] }
  , publisher := "Fortress Press"
  , place := some "Philadelphia"
  , series := some "Hermeneia" }

/-- Mounce on the Pastoral Epistles, whose introduction defends Pauline
authorship of 1–2 Timothy and Titus. -/
@[bib_entry] def mouncePastorals : BibEntry := .book
  { core :=
      { key := "mounce-pastoral-epistles-2000"
      , contributors := { authors := [.person "William D." "Mounce"] }
      , title := "Pastoral Epistles"
      , year := some { value := 2000 }
      , identifiers := [.isbn "9780849902451"] }
  , publisher := "Thomas Nelson"
  , series := some "Word Biblical Commentary"
  , seriesNumber := some "46" }

/-- Marshall's ICC commentary on the Pastoral Epistles. A mediating position:
the letters are not by Paul's own hand but were written after his death by
those close to him, without intent to deceive. Neither the traditional nor the
critical view, and cited so that the dispute is not presented as two-sided
when it is not. -/
@[bib_entry] def marshallPastorals : BibEntry := .book
  { core :=
      { key := "marshall-pastoral-epistles-1999"
      , contributors := { authors := [.person "I. Howard" "Marshall"] }
      , title := "A Critical and Exegetical Commentary on the Pastoral Epistles"
      , year := some { value := 1999 }
      , identifiers := [.isbn "9780567086617"] }
  , publisher := "T. & T. Clark"
  , series := some "International Critical Commentary" }

/-- Ehrman on forgery in early Christianity. He argues that Ephesians, the
Pastorals, 1 Peter and 2 Peter were all written in apostles' names by others,
and that ancient readers regarded such writing as deceit. The strongest
statement of the critical position, covering every letter in dispute here. -/
@[bib_entry] def ehrmanForgery : BibEntry := .book
  { core :=
      { key := "ehrman-forgery-counterforgery-2014"
      , contributors := { authors := [.person "Bart D." "Ehrman"] }
      , title := "Forgery and Counter-Forgery"
      , subtitle := some "The Use of Literary Deceit in Early Christian Polemics"
      , year := some { value := 2014 }
      , identifiers := [.isbn "9780199928033"] }
  , publisher := "Oxford University Press"
  , place := some "New York" }

/-! ### The church fathers on Isaiah 7:14

Four second- to fourth-century witnesses to the predictive reading, each cited
through the nineteenth-century translation series whose text was consulted, in
the revision New Advent publishes. The series carry no ISBN; the entries are
rendered unverified rather than given the ISBN of a later reprint. -/

/-- *The Ante-Nicene Fathers*, volume 1: the edition through which Justin's
*Dialogue with Trypho* (tr. Marcus Dods and George Reith) and Irenaeus'
*Against Heresies* (tr. Alexander Roberts and William Rambaut) are cited. -/
@[bib_entry] def anf1 : BibEntry := .book
  { core :=
      { key := "roberts-ante-nicene-fathers-1-1885"
      , role := .witness
      , contributors :=
          { editors := [.person "Alexander" "Roberts", .person "James" "Donaldson"
                       , .person "A. Cleveland" "Coxe"] }
      , title := "The Ante-Nicene Fathers"
      , year := some { value := 1885 }
      , note := some "Consulted in the revised text published by New Advent." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "Buffalo, NY"
  , volume := some "1" }

/-- *The Ante-Nicene Fathers*, volume 4: the edition through which Origen's
*Against Celsus* (tr. Frederick Crombie) is cited. -/
@[bib_entry] def anf4 : BibEntry := .book
  { core :=
      { key := "roberts-ante-nicene-fathers-4-1885"
      , role := .witness
      , contributors :=
          { editors := [.person "Alexander" "Roberts", .person "James" "Donaldson"
                       , .person "A. Cleveland" "Coxe"] }
      , title := "The Ante-Nicene Fathers"
      , year := some { value := 1885 }
      , note := some "Consulted in the revised text published by New Advent." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "Buffalo, NY"
  , volume := some "4" }

/-- *The Ante-Nicene Fathers*, volume 5: the edition through which the
Muratorian fragment is cited, among the "Fragments of Caius" in S. D. F.
Salmond's translation (pp. 603–604). Of the Shepherd it says that Hermas wrote it
"very recently in our times in the city of Rome ... And therefore it also ought
to be read; but it cannot be made public in the Church to the people, nor
placed among the prophets, as their number is complete, nor among the apostles"
(p. 604). Imprint as New Advent gives it. -/
@[bib_entry] def anf5 : BibEntry := .book
  { core :=
      { key := "roberts-ante-nicene-fathers-5-1886"
      , role := .witness
      , contributors :=
          { editors := [.person "Alexander" "Roberts", .person "James" "Donaldson"
                       , .person "A. Cleveland" "Coxe"] }
      , title := "The Ante-Nicene Fathers"
      , year := some { value := 1886 }
      , note := some "Consulted in the CCEL text, whose page markers give the pages." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "Buffalo, NY"
  , volume := some "5" }

/-- Josephus, *Against Apion*, in William Whiston's translation, read at the
Christian Classics Ethereal Library. In book I, section 8, Josephus counts
"only twenty-two books ... which are justly believed to be divine", and says
that what was written after Artaxerxes "hath not been esteemed of the like
authority with the former by our forefathers, because there hath not been an
exact succession of prophets since that time". -/
@[bib_entry] def josephusAgainstApion : BibEntry := .webPage
  { core :=
      { key := "josephus-against-apion-whiston"
      , role := .witness
      , contributors :=
          { authors := [.single "Flavius Josephus"]
          , translators := [.person "William" "Whiston"] }
      , title := "Against Apion, Book I"
      , identifiers :=
          [ .url "https://www.ccel.org/ccel/josephus/works/files/apion-1.htm"
              (some "2026-11-18") ] }
  , site := some "Christian Classics Ethereal Library" }

/-- Chillingworth's *The Religion of Protestants* (1638). On certainty reached
by reasoning: "we cannot possibly by natural means be more certain of it than of
the weaker of the premises; as a river will not rise higher than the fountain
from which it flows" (p. 66). He grants the same of Protestants, and holds that
the Spirit may give "a certainty of adherence beyond their certainty of
evidence". Read in Princeton Theological Seminary's scan at the Internet
Archive. -/
@[bib_entry] def chillingworthReligion : BibEntry := .book
  { core :=
      { key := "chillingworth-religion-of-protestants-1846"
      , role := .witness
      , contributors := { authors := [.person "William" "Chillingworth"] }
      , title := "The Religion of Protestants"
      , subtitle := some "A Safe Way to Salvation"
      , year := some { value := 1846 }
      , identifiers :=
          [ .url "https://archive.org/details/religionofprotes00chil" (some "2026-11-18") ]
      , note := some "First published 1638." }
  , publisher := "Henry G. Bohn"
  , place := some "London" }

/-- Bellarmine's *Opera omnia*, volume 2, with *De Ecclesia militante*. Of the
marks of the Church he writes that they "do not make it evidently true that she
is the true Church of God, but they make it evidently credible" ("non quidem
efficiunt evidenter verum ... sed tamen efficiunt id evidenter credibile"), and
that they are not evident simply, "since otherwise none would be found to deny
it" (IV.3, pp. 365–366). Read in Boston College's scan at the Internet
Archive. -/
@[bib_entry] def bellarmineOpera2 : BibEntry := .book
  { core :=
      { key := "bellarmine-opera-omnia-2-1870"
      , role := .witness
      , contributors :=
          { authors := [.person "Robert" "Bellarmine"]
          , editors := [.person "Justin" "Fèvre"] }
      , title := "Opera omnia"
      , year := some { value := 1870 }
      , identifiers :=
          [ .url "https://archive.org/details/operaomnia02bell_0" (some "2026-11-18") ] }
  , publisher := "Ludovicus Vivès"
  , place := some "Paris"
  , volume := some "2" }

/-- Bellarmine's *Opera omnia*, volume 6, with *De justificatione*. In book I,
ch. 19 (pp. 192–194), he answers the texts brought for faith alone. He grants
that Romans 4, Ephesians 2 and Titus 3 "simply exclude works, with no mention of
the law of Moses", and holds that the works excluded are those done before
faith, by the will's own strength, from Romans 4:4: to the one who works, wages
are counted "as debt, not as grace". He answers Chemnitz that Abraham "was
indeed reborn" when Paul speaks of him (p. 194). In book II, ch. 4 (pp.
217–218), the faith that justifies is faith "formed, and as it were given life,
by love" (Galatians 5:6). Read in the Latin, in the Internet Archive's scan; the
title page gives Vivès, Paris, 1873. -/
@[bib_entry] def bellarmineOpera6 : BibEntry := .book
  { core :=
      { key := "bellarmine-opera-omnia-6-1873"
      , role := .witness
      , contributors :=
          { authors := [.person "Robert" "Bellarmine"]
          , editors := [.person "Justin" "Fèvre"] }
      , title := "Opera omnia"
      , year := some { value := 1873 }
      , identifiers :=
          [ .url "https://archive.org/details/operaomnia06bell_0" (some "2026-11-23") ] }
  , publisher := "Ludovicus Vivès"
  , place := some "Paris"
  , volume := some "6" }

/-- Turretin's *Institutio theologiae elencticae*, volume 1. The Church "can be
grasped by us by human faith before Scripture ... but cannot be known and
believed by divine faith except after Scripture is known" ("Ecclesia potest a
nobis apprehendi fide humana ante Scripturam ... Sed non potest cognosci et
credi ... fide divina, nisi post cognitam Scripturam", Locus II, Q. VI, §XXI,
p. 85). Read in Princeton Theological Seminary's scan at the Internet
Archive. -/
@[bib_entry] def turretinInstitutio1 : BibEntry := .book
  { core :=
      { key := "turretin-institutio-1-1847"
      , role := .witness
      , contributors := { authors := [.person "Francis" "Turretin"] }
      , title := "Institutio theologiae elencticae"
      , year := some { value := 1847 }
      , identifiers :=
          [ .url "https://archive.org/details/institutiotheolo01turr" (some "2026-11-18") ]
      , note := some "First published 1679–1685." }
  , publisher := "John D. Lowe"
  , place := some "Edinburgh"
  , volume := some "1" }

/-- Turretin's *Institutio theologiae elencticae*, volume 3. The Roman marks of
antiquity, succession and perpetuity "could not be known without surveying the
history of all councils and the annals of every age", and are "common to other
bodies, not proper to one, and so confuse rather than distinguish" (Locus
XVIII, Q. XIII, §IV, pp. 83–84). Read in Princeton Theological Seminary's scan
at the Internet Archive. -/
@[bib_entry] def turretinInstitutio3 : BibEntry := .book
  { core :=
      { key := "turretin-institutio-3-1847"
      , role := .witness
      , contributors := { authors := [.person "Francis" "Turretin"] }
      , title := "Institutio theologiae elencticae"
      , year := some { value := 1847 }
      , identifiers :=
          [ .url "https://archive.org/details/institutiotheolo03turr" (some "2026-11-18") ]
      , note := some "First published 1679–1685." }
  , publisher := "John D. Lowe"
  , place := some "Edinburgh"
  , volume := some "3" }

/-- Gregory the Great's *Morals on the Book of Job*, volume 2, in the Library of
the Fathers. Citing 1 Maccabees 6:46, Gregory writes that "we are not acting
irregularly, if from the books, though not Canonical, yet brought out for the
edifying of the Church, we bring forward testimony" (XIX.xxi.34, p. 424). Read
in the University of Toronto's scan at the Internet Archive. -/
@[bib_entry] def gregoryMoralia2 : BibEntry := .book
  { core :=
      { key := "gregory-morals-on-job-2-1844"
      , role := .witness
      , contributors :=
          { authors := [.single "Gregory the Great"]
          , translators := [.person "James" "Bliss", .person "Charles" "Marriott"] }
      , title := "Morals on the Book of Job"
      , year := some { value := 1844 }
      , identifiers :=
          [ .url "https://archive.org/details/moralsonbookofjo02greguoft"
              (some "2026-11-18") ]
      , note := some "Library of the Fathers." }
  , publisher := "J. H. Parker"
  , place := some "Oxford"
  , volume := some "2" }

/-- George Reid's article on the Old Testament canon in the *Catholic
Encyclopedia*. He grants that "in the Latin Church, all through the Middle Ages
we find evidence of hesitation about the character of the deuterocanonicals",
that Florence "did not formally pass on their canonicity", and that Trent's
decree "was the first infallible and effectually promulgated pronouncement on
the Canon, addressed to the Church Universal". He holds the doubts "more or
less academic", since "Ecclesiastical usage and Roman tradition held
firmly". -/
@[bib_entry] def reidCanonOldTestament : BibEntry := .inCollection
  { core :=
      { key := "reid-canon-old-testament-1908"
      , role := .witness
      , contributors := { authors := [.person "George" "Reid"] }
      , title := "Canon of the Old Testament"
      , year := some { value := 1908 }
      , identifiers :=
          [ .url "https://www.newadvent.org/cathen/03267a.htm" (some "2026-11-18") ]
      , note := some "Volume 3." }
  , containerTitle := "The Catholic Encyclopedia"
  , containerEditors :=
      [ .person "Charles G." "Herbermann", .person "Edward A." "Pace", .person "Condé B." "Pallen"
      , .person "Thomas J." "Shahan", .person "John J." "Wynne" ]
  , publisher := "Robert Appleton Company"
  , place := some "New York" }

/-- Patrick Toner's article on infallibility in the *Catholic Encyclopedia*.
Scripture, used "merely as reliable historical sources", proves that Christ
gave the Church infallible authority; then "it is no vicious circle, but a
perfectly legitimate logical procedure, to rely on the Church's authority for
proof of what writings are inspired" ("Proof from Scripture"). -/
@[bib_entry] def tonerInfallibility : BibEntry := .inCollection
  { core :=
      { key := "toner-infallibility-1910"
      , role := .witness
      , contributors := { authors := [.person "Patrick J." "Toner"] }
      , title := "Infallibility"
      , year := some { value := 1910 }
      , identifiers :=
          [ .url "https://www.newadvent.org/cathen/07790a.htm" (some "2026-11-18") ]
      , note := some "Volume 7." }
  , containerTitle := "The Catholic Encyclopedia"
  , containerEditors :=
      [ .person "Charles G." "Herbermann", .person "Edward A." "Pace", .person "Condé B." "Pallen"
      , .person "Thomas J." "Shahan", .person "John J." "Wynne" ]
  , publisher := "Robert Appleton Company"
  , place := some "New York" }

/-- Catholic Answers' tract on proving the Bible's inspiration. It grants that
basing inspiration on the Church and the Church on an inspired Bible "indeed
would be a circular argument", and answers: "What we have is really a spiral
argument. On the first level we argue to the reliability of the Bible insofar
as it is history." The page names no author. -/
@[bib_entry] def catholicAnswersProvingInspiration : BibEntry := .webPage
  { core :=
      { key := "catholic-answers-proving-inspiration"
      , role := .witness
      , contributors := { authors := [.corporate "Catholic Answers"] }
      , title := "Proving Inspiration"
      , identifiers :=
          [ .url "https://www.catholic.com/tract/proving-inspiration" (some "2026-11-18") ] }
  , site := some "Catholic Answers" }

/-- Basil of Caesarea, *Ascetical Works*, tr. M. Monica Wagner: Fathers of the
Church volume 9, which carries Homily 20, "Of Humility" (p. 475). Verified at
Open Library, ISBN 9780813209661 (Catholic University of America Press,
1999). -/
@[bib_entry] def basilAsceticalWorks : BibEntry := .book
  { core :=
      { key := "basil-ascetical-works-1999"
      , role := .witness
      , contributors :=
          { authors := [.person "Basil" "of Caesarea"]
          , translators := [.person "M. Monica" "Wagner"] }
      , title := "Ascetical Works"
      , year := some { value := 1999 }
      , identifiers := [.isbn "9780813209661"] }
  , publisher := "Catholic University of America Press"
  , place := some "Washington, DC"
  , series := some "The Fathers of the Church"
  , volume := some "9" }

/-- Hilary of Poitiers, *Commentary on Matthew*, tr. D. H. Williams: Fathers of
the Church volume 125. Verified at Open Library, ISBN 9780813201252, whose
record names the series and volume (Catholic University of America Press,
2013). -/
@[bib_entry] def hilaryMatthew : BibEntry := .book
  { core :=
      { key := "hilary-commentary-matthew-2013"
      , role := .witness
      , contributors :=
          { authors := [.person "Hilary" "of Poitiers"]
          , translators := [.person "D. H." "Williams"] }
      , title := "Commentary on Matthew"
      , year := some { value := 2013 }
      , identifiers := [.isbn "9780813201252"] }
  , publisher := "Catholic University of America Press"
  , place := some "Washington, DC"
  , series := some "The Fathers of the Church"
  , volume := some "125" }

/-- *Nicene and Post-Nicene Fathers*, second series, volume 6: the edition
through which Jerome's *Against Jovinianus* (tr. W. H. Fremantle, G. Lewis and
W. G. Martley) is cited. -/
@[bib_entry] def npnf2v6 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-2-6-1893"
      , role := .witness
      , contributors :=
          { editors := [.person "Philip" "Schaff", .person "Henry" "Wace"] }
      , title := "Nicene and Post-Nicene Fathers, Second Series"
      , subtitle := some "St. Jerome: Letters and Select Works"
      , year := some { value := 1893 }
      , note := some "Consulted in the revised text published by New Advent." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "Buffalo, NY"
  , volume := some "6" }

/-- Justin's *Dialogue with Trypho*, the earliest sustained Christian argument
from Isaiah 7:14 and the earliest record of the Jewish reply to it: Trypho
answers that the text says "young woman" and that the prophecy was fulfilled
in Hezekiah (67). Cited for both halves. -/
@[bib_entry] def justinDialogue : BibEntry := .ancientWork
  { core :=
      { key := "justin-dialogue-with-trypho-160"
      , role := .witness
      , contributors := { authors := [.single "Justin Martyr"] }
      , title := "Dialogue with Trypho" }
  , originalTitle := some "Πρὸς Τρύφωνα Ἰουδαῖον Διάλογος"
  , composed := some { value := 160, approximate := true }
  , editionUsed := some "roberts-ante-nicene-fathers-1-1885" }

/-- Yonge's translation of Philo, volume 1, with the *Allegorical
Interpretation*. Read from the University of Toronto's scan at the Internet
Archive (Bohn, London, 1854). -/
@[bib_entry] def yongePhilo1 : BibEntry := .book
  { core :=
      { key := "yonge-works-of-philo-1-1854"
      , contributors := { translators := [.person "C. D." "Yonge"] }
      , title := "The Works of Philo Judaeus, the Contemporary of Josephus"
      , year := some { value := 1854 }
      , identifiers :=
          [ .url "https://archive.org/details/worksphilojudaeu01philuoft"
              (some "2026-10-29") ] }
  , publisher := "Henry G. Bohn"
  , place := some "London"
  , volume := some "1" }

/-- Philo, *Allegorical Interpretation* III: the earliest known reader of the
Greek of Genesis 3:15. The masculine "he" is "as to its language, a barbarism,
but, as to the meaning which is conveyed by it, a correct expression": "the woman
is not he, but she", and "the mind is masculine" (III.188, Yonge's ch. LXVII).
He reads the verse of the mind and pleasure, not of a person. -/
@[bib_entry] def philoAllegoricalInterpretation : BibEntry := .ancientWork
  { core :=
      { key := "philo-allegorical-interpretation-40"
      , role := .witness
      , contributors := { authors := [.single "Philo of Alexandria"] }
      , title := "Allegorical Interpretation" }
  , originalTitle := some "Legum allegoriae"
  , composed := some { value := 40, approximate := true }
  , editionUsed := some "yonge-works-of-philo-1-1854" }

/-- Irenaeus, *Against Heresies* III.21: the defence of the Septuagint's
παρθένος ("virgin" or "young woman") against the renderings of Theodotion and Aquila, and the
argument that a young woman's ordinary conception would be no sign. -/
@[bib_entry] def irenaeusAgainstHeresies : BibEntry := .ancientWork
  { core :=
      { key := "irenaeus-against-heresies-180"
      , role := .witness
      , contributors := { authors := [.single "Irenaeus"] }
      , title := "Against Heresies" }
  , originalTitle := some "Adversus haereses"
  , composed := some { value := 180, approximate := true }
  , editionUsed := some "roberts-ante-nicene-fathers-1-1885" }

/-- Origen, *Against Celsus* I.34–35: what sign an ordinary birth would be, and
the question which child of Ahaz's day was called Immanuel. -/
@[bib_entry] def origenAgainstCelsus : BibEntry := .ancientWork
  { core :=
      { key := "origen-against-celsus-248"
      , role := .witness
      , contributors := { authors := [.single "Origen"] }
      , title := "Against Celsus" }
  , originalTitle := some "Κατὰ Κέλσου"
  , composed := some { value := 248, approximate := true }
  , editionUsed := some "roberts-ante-nicene-fathers-4-1885" }

/-- Jerome, *Against Jovinianus* I.32: the lexical argument that עַלְמָה ("virgin" or "young woman")
is a "hidden" virgin, from Genesis 24:43, with the challenge to produce a passage
where it is used of a married woman. -/
@[bib_entry] def jeromeAgainstJovinianus : BibEntry := .ancientWork
  { core :=
      { key := "jerome-against-jovinianus-393"
      , role := .witness
      , contributors := { authors := [.single "Jerome"] }
      , title := "Against Jovinianus" }
  , originalTitle := some "Adversus Jovinianum"
  , composed := some { value := 393 }
  , editionUsed := some "schaff-nicene-post-nicene-fathers-2-6-1893" }

/-! ### More fathers on Isaiah 7:14

The fathers below were read for the argument from the sign, for the reading of
the woman as a virgin whatever the word, and for what they say of the Seventy.
None asks whether παρθένος ("virgin" or "young woman") could itself mean a girl who is not a virgin.
The English series are cited in the text CCEL publishes; the Latin and Greek
commentaries, from the page images of Migne's volumes at the Internet Archive. -/

/-- *The Ante-Nicene Fathers*, volume 3: the edition through which Tertullian's
*An Answer to the Jews* (tr. S. Thelwall) is cited. CCEL gives the series as
"originally printed in 1885". -/
@[bib_entry] def anf3 : BibEntry := .book
  { core :=
      { key := "roberts-ante-nicene-fathers-3-1885"
      , role := .witness
      , contributors :=
          { editors := [.person "Alexander" "Roberts", .person "James" "Donaldson"
                       , .person "A. Cleveland" "Coxe"] }
      , title := "The Ante-Nicene Fathers"
      , year := some { value := 1885 }
      , note := some "Consulted in the text published by CCEL." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "Buffalo, NY"
  , volume := some "3" }

/-- *Nicene and Post-Nicene Fathers*, first series, volume 10: the edition
through which Chrysostom's *Homilies on Matthew* (tr. George Prevost, revised by
M. B. Riddle) are cited. CCEL's record gives New York, 1886, but Riddle's
preface in the same text is dated 24 September 1888, so the year is left
unstated. -/
@[bib_entry] def npnf1v10 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-1-10"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title := "Nicene and Post-Nicene Fathers, First Series"
      , subtitle := some "St. Chrysostom: Homilies on the Gospel of Saint Matthew"
      , note := some "Consulted in the text published by CCEL." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "New York"
  , volume := some "10" }

/-- *Nicene and Post-Nicene Fathers*, first series, volume 14: the edition
through which Chrysostom's *Homilies on the Gospel of St. John* are cited.
Consulted in the text published by CCEL, whose title page gives a reprint by
T. & T. Clark, Edinburgh, and Wm. B. Eerdmans, Grand Rapids, with no year. The year
and the translator are not verified, and are left out. -/
@[bib_entry] def npnf1v14 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-1-14"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title := "Nicene and Post-Nicene Fathers, First Series"
      , subtitle :=
          some "Saint Chrysostom: Homilies on the Gospel of St. John and the Epistle to the Hebrews"
      , note := some "Consulted in the text published by CCEL."
      , identifiers :=
          [ .url "https://www.ccel.org/ccel/schaff/npnf114.iv.xxxiii.html"
                 (some "2026-11-09") ] }
  , publisher := "T. & T. Clark"
  , place := some "Edinburgh"
  , volume := some "14" }

/-- *Nicene and Post-Nicene Fathers*, second series, volume 7: the edition through
which Cyril of Jerusalem's *Catechetical Lectures* (tr. Edwin Hamilton Gifford)
are cited. CCEL's record gives New York, 1893, and Gifford's preface is dated
26 May 1893. -/
@[bib_entry] def npnf2v7 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-2-7-1893"
      , role := .witness
      , contributors :=
          { editors := [.person "Philip" "Schaff", .person "Henry" "Wace"] }
      , title := "Nicene and Post-Nicene Fathers, Second Series"
      , subtitle := some "Cyril of Jerusalem, Gregory Nazianzen"
      , year := some { value := 1893 }
      , note := some "Consulted in the text published by CCEL." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "New York"
  , volume := some "7" }

/-- Ferrar's translation of Eusebius's *Demonstratio Evangelica*, the edition
through which Book VII is cited. Verified at Open Library, OL6638704M (SPCK and
Macmillan, 1920, two volumes); it carries no ISBN. Read in Roger Pearse's
transcription. -/
@[bib_entry] def ferrarProofOfTheGospel : BibEntry := .book
  { core :=
      { key := "ferrar-proof-of-the-gospel-1920"
      , role := .witness
      , contributors :=
          { authors := [.single "Eusebius of Caesarea"]
          , translators := [.person "W. J." "Ferrar"] }
      , title := "The Proof of the Gospel"
      , subtitle := some "Being the Demonstratio Evangelica of Eusebius of Cæsarea"
      , year := some { value := 1920 }
      , identifiers := [.url "https://openlibrary.org/books/OL6638704M" (some "2026-10-28")] }
  , publisher := "Society for Promoting Christian Knowledge"
  , place := some "London"
  , series := some "Translations of Christian Literature, Series I: Greek Texts"
  , totalVolumes := some 2 }

/-- Migne's *Patrologia Latina*, volume 24: Jerome's commentary on Isaiah, read
in the 1845 printing at the Internet Archive. Column numbers differ between
printings; those cited are this one's. -/
@[bib_entry] def patrologiaLatina24 : BibEntry := .book
  { core :=
      { key := "migne-patrologia-latina-24-1845"
      , role := .witness
      , contributors := { editors := [.person "J.-P." "Migne"] }
      , title := "Patrologiae Cursus Completus, Series Latina"
      , year := some { value := 1845 }
      , identifiers :=
          [ .url ("https://archive.org/details/" ++
                  "bim_early-english-books-1641-1700_patrologiae-cursus-completus-_1845_24")
                 (some "2026-10-28") ] }
  , publisher := "J.-P. Migne"
  , place := some "Paris"
  , volume := some "24" }

/-- Migne's *Patrologia Graeca*, volume 70: Cyril of Alexandria's commentary on
Isaiah, read in the page images at the Internet Archive, dated 1859 there. -/
@[bib_entry] def patrologiaGraeca70 : BibEntry := .book
  { core :=
      { key := "migne-patrologia-graeca-70-1859"
      , role := .witness
      , contributors := { editors := [.person "J.-P." "Migne"] }
      , title := "Patrologiae Cursus Completus, Series Graeca"
      , year := some { value := 1859 }
      , identifiers :=
          [ .url "https://archive.org/details/patrologiae_cursus_completus_gr_vol_070"
                 (some "2026-10-28") ] }
  , publisher := "J.-P. Migne"
  , place := some "Paris"
  , volume := some "70" }

/-- Migne's *Patrologia Graeca*, volume 81: Theodoret's commentary on Isaiah,
read in the page images at the Internet Archive, dated 1864 there. -/
@[bib_entry] def patrologiaGraeca81 : BibEntry := .book
  { core :=
      { key := "migne-patrologia-graeca-81-1864"
      , role := .witness
      , contributors := { editors := [.person "J.-P." "Migne"] }
      , title := "Patrologiae Cursus Completus, Series Graeca"
      , year := some { value := 1864 }
      , identifiers :=
          [ .url "https://archive.org/details/patrologiae_cursus_completus_gr_vol_081"
                 (some "2026-10-28") ] }
  , publisher := "J.-P. Migne"
  , place := some "Paris"
  , volume := some "81" }

/-- Tertullian, *An Answer to the Jews* 9: the young woman's pregnancy, "a daily
occurrence", "cannot possibly seem anything of a sign". -/
@[bib_entry] def tertullianAnswerToTheJews : BibEntry := .ancientWork
  { core :=
      { key := "tertullian-answer-to-the-jews-200"
      , role := .witness
      , contributors := { authors := [.single "Tertullian"] }
      , title := "An Answer to the Jews" }
  , originalTitle := some "Adversus Iudaeos"
  , composed := some { value := 200, approximate := true }
  , editionUsed := some "roberts-ante-nicene-fathers-3-1885" }

/-- Eusebius, *Demonstratio Evangelica* VII.1: the argument from the sign, the
Seventy as "experts in the accuracy of their knowledge of their national
language", the renderings of Aquila and Symmachus, and Moses's "young woman"
used "of one who is undoubtedly a virgin" (Deuteronomy 22). -/
@[bib_entry] def eusebiusDemonstratio : BibEntry := .ancientWork
  { core :=
      { key := "eusebius-demonstratio-evangelica-315"
      , role := .witness
      , contributors := { authors := [.single "Eusebius of Caesarea"] }
      , title := "Demonstratio Evangelica" }
  , originalTitle := some "Εὐαγγελικὴ ἀπόδειξις"
  , composed := some { value := 315, approximate := true }
  , editionUsed := some "ferrar-proof-of-the-gospel-1920" }

/-- Cyril of Jerusalem, *Catechetical Lectures* 12.21–22: granting the Jews'
"damsel", "even so I find the truth", from Deuteronomy 22:27; and the sign
"must be something astonishing". -/
@[bib_entry] def cyrilCatecheticalLectures : BibEntry := .ancientWork
  { core :=
      { key := "cyril-jerusalem-catechetical-lectures-350"
      , role := .witness
      , contributors := { authors := [.single "Cyril of Jerusalem"] }
      , title := "Catechetical Lectures" }
  , originalTitle := some "Κατηχήσεις"
  , composed := some { value := 350, approximate := true }
  , editionUsed := some "schaff-nicene-post-nicene-fathers-2-7-1893" }

/-- Chrysostom, *Homilies on Matthew* 5: the Seventy, translating "an hundred
years or more before the coming of Christ", "stand clear from all such
suspicion"; Scripture puts "youth" for "virginity" (Deuteronomy 22:27); and an
ordinary birth would be no sign. -/
@[bib_entry] def chrysostomHomiliesMatthew : BibEntry := .ancientWork
  { core :=
      { key := "chrysostom-homilies-matthew-390"
      , role := .witness
      , contributors := { authors := [.single "John Chrysostom"] }
      , title := "Homilies on the Gospel of Matthew" }
  , composed := some { value := 390, approximate := true }
  , editionUsed := some "schaff-nicene-post-nicene-fathers-1-10" }

/-- Chrysostom's *Homilies on the Gospel of John*, for Homily 31, on John
3:35–36: "Is it then enough … to believe on the Son, that one may have eternal
life? By no means." No date of composition is given: none was verified. -/
@[bib_entry] def chrysostomHomiliesJohn : BibEntry := .ancientWork
  { core :=
      { key := "chrysostom-homilies-john"
      , role := .witness
      , contributors := { authors := [.single "John Chrysostom"] }
      , title := "Homilies on the Gospel of John" }
  , editionUsed := some "schaff-nicene-post-nicene-fathers-1-14" }

/-- Jerome, *Commentary on Isaiah*, Book III, on 7:14: the sign "novum debet
esse atque mirabile"; עַלְמָה ("virgin" or "young woman") "verbum ambiguum", rendered
"adolescentula" by every version but the Septuagint; and Deuteronomy 22's "puella" understood of a
virgin. -/
@[bib_entry] def jeromeCommentaryIsaiah : BibEntry := .ancientWork
  { core :=
      { key := "jerome-commentary-isaiah-410"
      , role := .witness
      , contributors := { authors := [.single "Jerome"] }
      , title := "Commentary on Isaiah" }
  , composed := some { value := 410, approximate := true }
  , editionUsed := some "migne-patrologia-latina-24-1845" }

/-- Cyril of Alexandria, *Commentary on Isaiah*, on 7:14: "even if the virgin
were called a young woman, she will not cease to be a virgin"; and the sign
"truly extraordinary". -/
@[bib_entry] def cyrilAlexandriaIsaiah : BibEntry := .ancientWork
  { core :=
      { key := "cyril-alexandria-commentary-isaiah"
      , role := .witness
      , contributors := { authors := [.single "Cyril of Alexandria"] }
      , title := "Commentary on Isaiah" }
  , editionUsed := some "migne-patrologia-graeca-70-1859" }

/-- Theodoret, *Commentary on Isaiah*, on 7:14: no one calls a sign what happens
every day; "if the birth is not virginal but marital", how is it a sign? -/
@[bib_entry] def theodoretIsaiah : BibEntry := .ancientWork
  { core :=
      { key := "theodoret-commentary-isaiah"
      , role := .witness
      , contributors := { authors := [.single "Theodoret of Cyrrhus"] }
      , title := "Commentary on Isaiah" }
  , editionUsed := some "migne-patrologia-graeca-81-1864" }

/-- Joos's "Semantic Axiom Number One": of the meanings a word could have in a
passage, the best is the one that contributes least to the total message — the
rule of least meaning. Verified at Crossref, DOI 10.2307/412133. -/
@[bib_entry] def joosSemanticAxiom : BibEntry := .article
  { core :=
      { key := "joos-semantic-axiom-1972"
      , contributors := { authors := [.person "Martin" "Joos"] }
      , title := "Semantic Axiom Number One"
      , year := some { value := 1972 }
      , identifiers := [.doi "10.2307/412133"] }
  , journal := "Language"
  , volume := some "48"
  , issue := some "2"
  , pages := some (257, 265) }

/-- Silva's introduction to lexical semantics for biblical studies, which brings
Joos's rule of least meaning, and Barr's critique of theological lexicography,
to the words of the New Testament. Verified at Open Library, ISBN 0310479819
(Zondervan, 1994, revised and expanded edition). -/
@[bib_entry] def silvaBiblicalWords : BibEntry := .book
  { core :=
      { key := "silva-biblical-words-1994"
      , contributors := { authors := [.person "Moisés" "Silva"] }
      , title := "Biblical Words and Their Meaning"
      , subtitle := some "An Introduction to Lexical Semantics"
      , year := some { value := 1994 }
      , identifiers := [.isbn "9780310479819"] }
  , publisher := "Zondervan"
  , place := some "Grand Rapids"
  , edition := some "revised and expanded edition" }

/-- Barr's critique of arguments from the Bible's vocabulary to its theology,
which named "illegitimate totality transfer": reading into one occurrence of a
word everything the word, or the doctrine it is used for, can carry. Verified at
Open Library, ISBN 9781592446926 (Wipf & Stock, 2004, reprinting Oxford
University Press, 1961). -/
@[bib_entry] def barrSemantics : BibEntry := .book
  { core :=
      { key := "barr-semantics-2004"
      , contributors := { authors := [.person "James" "Barr"] }
      , title := "The Semantics of Biblical Language"
      , year := some { value := 2004 }
      , identifiers := [.isbn "9781592446926"]
      , note := some "First published Oxford University Press, 1961." }
  , publisher := "Wipf & Stock"
  , place := some "Eugene, OR" }

/-- Schaff's Nicene and Post-Nicene Fathers, first series volume 5: Augustine's
anti-Pelagian writings, among them *On the Spirit and the Letter*, whose
chapter 45 (26.45 in the Latin numbering) glosses "being justified" as "being
made righteous". Checked against the electronic text at CCEL. Reprinted under
many imprints, none of which the catalogue ties to an identifier, so the entry
records the electronic text instead. -/
@[bib_entry] def npnfAugustineAntiPelagian : BibEntry := .book
  { core :=
      { key := "npnf1-05-1887"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title :=
          "A Select Library of the Nicene and Post-Nicene Fathers of the Christian Church"
      , subtitle := some "First Series, Volume 5: St. Augustin — Anti-Pelagian Writings"
      , year := some { value := 1887 }
      , identifiers :=
          [ .url "https://www.ccel.org/ccel/schaff/npnf105.html" (some "2026-09-26") ]
      , note := some
          ("Public domain; reprinted under several imprints, none tied to a " ++
           "catalogue identifier.") }
  , publisher := "Christian Literature Company"
  , place := some "Buffalo, NY" }

/-- McGrath's history of the doctrine of justification: how the Latin West,
from Augustine, read *iustificare* as "to make righteous", and why the
Reformers' distinction of justification from regeneration was new against that
tradition. Verified at Open Library, ISBN 0521533899 (Cambridge University
Press, 2005, third edition). -/
@[bib_entry] def mcgrathIustitiaDei : BibEntry := .book
  { core :=
      { key := "mcgrath-iustitia-dei-2005"
      , contributors := { authors := [.person "Alister E." "McGrath"] }
      , title := "Iustitia Dei"
      , subtitle := some "A History of the Christian Doctrine of Justification"
      , year := some { value := 2005 }
      , identifiers := [.isbn "9780521533898"] }
  , publisher := "Cambridge University Press"
  , place := some "Cambridge"
  , edition := some "3rd edition" }

/-! ### The increase of justification

Added for `SolaFide.James`: the critical text and the Catholic Church's
own translation and teaching on the original text, against which the texts
Trent cites for the increase of justification (Session VI, ch. 10) are read. -/

/-- The New American Bible, Revised Edition: the translation of the United States
Conference of Catholic Bishops. Cited for how the Catholic Church's own
translators render Revelation 22:11 ("The righteous must still do right") and
Sirach 18:22 ("do not wait until death to fulfill them"). Read on the bishops'
site; no single printing's ISBN is recorded. The bishops allow fewer than 5,000
words to be quoted without written permission, so long as they are less than
two-fifths of a book of the Bible and of the work that quotes them, with the
notice the entry's note gives. -/
@[bib_entry] def nabre : BibEntry := .webPage
  { core :=
      { key := "usccb-nabre-2011"
      , role := .text
      , contributors := { authors := [.corporate "United States Conference of Catholic Bishops"] }
      , title := "New American Bible, Revised Edition"
      , year := some { value := 2011 }
      , note := some ("Scripture texts from the NABRE are taken from the New American " ++
          "Bible, revised edition © 2010, 1991, 1986, 1970 Confraternity of Christian " ++
          "Doctrine, Washington, D.C. and are used by permission of the copyright " ++
          "owner. All Rights Reserved. No part of the New American Bible may be " ++
          "reproduced in any form without permission in writing from the copyright " ++
          "owner.")
      , identifiers := [.url "https://bible.usccb.org/bible" (some "2026-10-03")] }
  , site := some "USCCB" }

/-- Pius XII's encyclical on biblical studies. Cited for what Trent's declaring
the Vulgate "authentic" means: an authority "not affirmed by the Council
particularly for critical reasons, but rather because of its legitimate use"
(§21), which does not prevent recourse to the original texts; and the original
text "has more authority and greater weight than any even the very best
translation" (§16). -/
@[bib_entry] def divinoAfflanteSpiritu : BibEntry := .webPage
  { core :=
      { key := "pius-divino-afflante-spiritu-1943"
      , role := .authority
      , contributors := { authors := [.single "Pius XII"] }
      , title := "Divino Afflante Spiritu"
      , year := some { value := 1943 }
      , identifiers :=
          [ .url ("https://www.vatican.va/content/pius-xii/en/encyclicals/documents/" ++
                  "hf_p-xii_enc_30091943_divino-afflante-spiritu.html") (some "2026-10-03") ] }
  , site := some "The Holy See" }

/-! ### Articles examined

Published articles the library examines as commentary
(`TestimonyArguments.Articles`), cited for the moves it quotes from them. -/

/-- Howell's dialogue on justification, for *Catholic Answers*: the argument that
"faith alone" occurs once in the New Testament, at James 2:24, where it is
denied, and that Paul and James must mean different things by *works*. Read on
the publisher's page; the print edition is dated 1 March 2003. No ISSN, DOI or
page range is given there, and none is recorded. -/
@[bib_entry] def howellSavedByFaithAlone : BibEntry := .webPage
  { core :=
      { key := "howell-saved-by-faith-alone-2003"
      , role := .witness
      , contributors := { authors := [.person "Kenneth" "Howell"] }
      , title := "Aren't We Saved by Faith Alone?"
      , year := some { value := 2003 }
      , identifiers :=
          [ .url "https://catholic.com/magazine/print-edition/arent-we-saved-by-faith-alone"
                 (some "2026-10-03") ] }
  , site := some "Catholic Answers Magazine" }

/-- Avery Dulles on the Joint Declaration, adapted from his McGinley Lecture at
Fordham (October 1999). Cited for what he grants about merit: the Declaration
reads the "meritorious" character of good works as a reward promised to them
(§38), and Dulles answers that "the fact that a reward is promised does not make
it merited, since one can promise to bestow gifts that are completely
undeserved"; Catholics hold merit, he says, because "justification makes us
capable of meriting in a true sense". A Catholic theologian's own word, so its
role is `witness`. Checked against the publisher's page, which places it in the
December 1999 issue; the issue number and page range appear only in a reprint,
and none is recorded. -/
@[bib_entry] def dullesTwoLanguages : BibEntry := .article
  { core :=
      { key := "dulles-two-languages-1999"
      , role := .witness
      , contributors := { authors := [.person "Avery" "Dulles"] }
      , title := "Two Languages of Salvation"
      , subtitle := some "The Lutheran–Catholic Joint Declaration"
      , year := some { value := 1999 }
      , identifiers :=
          [ .url ("https://firstthings.com/" ++
                  "two-languages-of-salvation-the-lutheran-catholic-joint-declaration/")
                 (some "2026-10-03") ] }
  , journal := "First Things" }

/-- Ken Kibbey's *Living Systematic Theology*, a systematic theology published
as one Markdown document and revised in the open. It grades each of its own
claims by what it says Scripture does with them: establishes, grounds strongly
without stating, or leaves unsettled. Cited for §3, "The Triune God", in
version 2.9 (21 October 2026). The document is revised continuously, so the
version matters: a later one may say something else. Its role is `witness`
because it states its author's own position. -/
@[bib_entry] def kibbeyLivingSystematicTheology : BibEntry := .webPage
  { core :=
      { key := "kibbey-living-systematic-theology-2026"
      , role := .witness
      , contributors := { authors := [.person "Ken" "Kibbey"] }
      , title := "Living Systematic Theology"
      , subtitle := some ("A Christ-Centered, Scripture-Governed, " ++
                          "Continuously Reforming Systematic Theology")
      , year := some { value := 2026 }
      , identifiers :=
          [ .url ("https://github.com/kenkibbey/living-systematic-theology/blob/" ++
                  "e8926b097a353637f094e7159f5237196c525538/LIVING_SYSTEMATIC_THEOLOGY.md")
                 (some "2026-11-12") ]
      , note := some "Version 2.9, dated 21 October 2026; read at commit e8926b0." }
  , site := some "GitHub" }

/-- Photius, patriarch of Constantinople, *On the Mystagogy of the Holy Spirit*
(ninth century): the classic Eastern case against the Filioque, from Christ's
words in John 15:26 and from the Father as the one cause in the Godhead. Joseph
P. Farrell's translation, Holy Cross Orthodox Press, 1987; ISBN and imprint
verified at Open Library (OL3028289M). Cited whole: no page of it has been read
for this library, so it is cited for the position it argues, not for its
words. -/
@[bib_entry] def photiusMystagogy : BibEntry := .book
  { core :=
      { key := "photius-mystagogy-1987"
      , role := .witness
      , contributors :=
          { authors := [.single "Photius"]
          , translators := [.person "Joseph P." "Farrell"] }
      , title := "The Mystagogy of the Holy Spirit"
      , year := some { value := 1987 }
      , identifiers := [.isbn "9780916586881"] }
  , publisher := "Holy Cross Orthodox Press"
  , place := some "Brookline, MA" }

/-- *Spirit of God, Spirit of Christ: Ecumenical Reflections on the Filioque
Controversy*, edited by Lukas Vischer for the World Council of Churches'
Commission on Faith and Order (Faith and Order Paper 103, 1981), the papers of
the Klingenthal consultations. Cited for three readers who grant that the Son's
sending of the Spirit has an eternal ground and deny that the Spirit is from
the Son: Moltmann ("there must be an inner-trinitarian basis for the temporal
sending of the Spirit through Christ", p. 165; the Spirit "receives from the
Father his own perfect divine existence (hypostasis), and obtains from the Son
his relational form", p. 169), Bobrinskoy (the Spirit "resting on the Son from
all eternity", p. 144) and Staniloae ("though the Spirit's manifestation is by
the Son, his coming into existence is not by the Son", pp. 183–184). Read in
the Internet Archive's scan of the WCC's Faith and Order papers; no ISBN was
verified, so none is recorded. -/
@[bib_entry] def vischerSpiritOfGod : BibEntry := .book
  { core :=
      { key := "vischer-spirit-of-god-1981"
      , role := .witness
      , contributors := { editors := [.person "Lukas" "Vischer"] }
      , title := "Spirit of God, Spirit of Christ"
      , subtitle := some "Ecumenical Reflections on the Filioque Controversy"
      , year := some { value := 1981 }
      , identifiers := [.url "https://archive.org/details/wccfops2.110" (some "2026-11-12")]
      , note := some "Faith and Order Paper 103." }
  , publisher := "World Council of Churches" }

/-- The Pontifical Council for Promoting Christian Unity's clarification of 1995,
"The Greek and Latin Traditions regarding the Procession of the Holy Spirit".
Cited because it grants the Eastern grounds almost word for word, the Father
"the sole Trinitarian Cause (Aitia) or principle (principium) of the Son and the
Holy Spirit", and still confesses the Father, "with the Son, the single
principle from which the Spirit proceeds" (quoting the Catechism, 248), by
distinguishing the Greek ἐκπόρευσις ("procession") from the Latin *processio*. Read on the
EWTN library's page. -/
@[bib_entry] def pcpcuGreekAndLatinTraditions : BibEntry := .webPage
  { core :=
      { key := "pcpcu-greek-latin-traditions-1995"
      , role := .authority
      , contributors :=
          { authors := [.corporate "Pontifical Council for Promoting Christian Unity"] }
      , title := "The Greek and Latin Traditions regarding the Procession of the Holy Spirit"
      , year := some { value := 1995 }
      , identifiers :=
          [ .url ("https://www.ewtn.com/catholicism/library/" ++
                  "greek-and-latin-traditions-regarding-the-procession-of-the-holy-spirit-29259")
                 (some "2026-11-12") ] }
  , site := some "EWTN Library" }

/-- Schaff's *Creeds of Christendom*, volume 3, in the fourth edition, revised
and enlarged, as CCEL reproduces it. It prints the Five Arminian Articles of
1610, the Remonstrance, at pp. 545–549, and the Canons of the Synod of Dort
(1618–19) at pp. 550–597, the English of the Canons at pp. 581–597. Schaff's
English of the Canons is that of the Reformed (Dutch) Church in America and
omits the Rejection of Errors, which this volume gives only in Latin. Cited for
both sides of the dispute over sola gratia, by article. -/
@[bib_entry] def schaffCreeds3 : BibEntry := .book
  { core :=
      { key := "schaff-creeds-christendom-3-1977"
      , role := .authority
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title := "The Creeds of Christendom, with a History and Critical Notes"
      , subtitle := some "Volume III: The Evangelical Protestant Creeds, with Translations"
      , year := some { value := 1977 }
      , identifiers := [.url "https://www.ccel.org/ccel/schaff/creeds3.html" (some "2026-11-13")]
      , note := some
          ("Fourth edition, revised and enlarged (Harper & Brothers, 1877; " ++
           "revised 1905, 1919); Baker's paperback reprint of 1977. The title page " ++
           "prints ISBN 0-8010-8090-8, which Open Library catalogues for the " ++
           "three-volume set.") }
  , publisher := "Baker Book House"
  , place := some "Grand Rapids, Michigan"
  , volume := some "3" }

/-- The works of Arminius, in James Nichols's translation, volume 1 (1825),
read on the New York Public Library copy's scan. It holds the *Declaration of
Sentiments* he delivered before the States of Holland in 1608, whose section on
the grace of God is at pp. 597–600, and the *Apology against Thirty-one
Defamatory Articles*, from p. 669. Cited for p. 600, where he ascribes to grace
"the commencement, the continuance and the consummation of all good" and
believes "that many persons resist the Holy Spirit and reject the grace that is
offered", and p. 681, where he speaks of God, "whose benefit and gift I
acknowledge faith to be". -/
@[bib_entry] def arminiusWorks1 : BibEntry := .book
  { core :=
      { key := "arminius-works-1-1825"
      , role := .witness
      , contributors :=
          { authors := [.person "James" "Arminius"]
          , translators := [.person "James" "Nichols"] }
      , title := "The Works of James Arminius, D.D."
      , year := some { value := 1825 }
      , identifiers :=
          [ .url "https://archive.org/details/worksjamesarmin00nichgoog" (some "2026-11-13") ] }
  , publisher := "Longman, Hurst, Rees, Orme, Brown and Green"
  , place := some "London"
  , volume := some "1" }

/-- The works of Arminius, volume 3, the American edition of 1853, translated
by W. R. Bagnall to complete Nichols's two volumes. It holds the *Analysis of
the Ninth Chapter of Romans* at pp. 527–565, cited for Arminius's reading of Romans 9: its
scope is "That the Gospel, not the law, is the power of God unto salvation, not
to him that worketh, but to him that believeth", and the willing and running of
9:16 is the effort by which a man "hopes that he will obtain justification and
salvation apart from the mercy of God". Read in the Wesley Center's
transcription; the scan is the University of Toronto's copy. -/
@[bib_entry] def arminiusWorks3 : BibEntry := .book
  { core :=
      { key := "arminius-works-3-1853"
      , role := .witness
      , contributors :=
          { authors := [.person "James" "Arminius"]
          , translators := [.person "W. R." "Bagnall"] }
      , title := "The Works of James Arminius, D.D."
      , year := some { value := 1853 }
      , identifiers :=
          [ .url "https://archive.org/details/worksofarminius03armiuoft" (some "2026-11-13")
          , .url ("https://wesley.nnu.edu/arminianism/the-works-of-james-arminius/" ++
                  "volume-3/analysis-of-romans-9/") (some "2026-11-13") ] }
  , publisher := "Derby and Miller; Derby, Orton and Mulligan"
  , place := some "Auburn and Buffalo, New York"
  , volume := some "3" }

/-- Robertson's *Word Pictures*, volume 4, on the epistles of Paul. Cited for his
note on Ephesians 2:8, that "this" (καὶ τοῦτο, "and this"), being neuter, "refers not to
[pistis] (feminine) or to [charis] (feminine also), but to the act of being
saved by grace conditioned on faith on our part". Read in CCEL's text, which
gives no print pagination; cited by verse. The identifier is Broadman's reprint
of the volume. -/
@[bib_entry] def robertsonWordPictures4 : BibEntry := .book
  { core :=
      { key := "robertson-word-pictures-4-1931"
      , role := .witness
      , contributors := { authors := [.person "A. T." "Robertson"] }
      , title := "Word Pictures in the New Testament"
      , subtitle := some "Volume IV: The Epistles of Paul"
      , year := some { value := 1931 }
      , identifiers :=
          [ .isbn "9780805413045"
          , .url "https://ccel.org/ccel/robertson_at/wp_eph/wp_eph.iii.html" (some "2026-11-13") ] }
  , publisher := "Broadman Press"
  , volume := some "4" }

/-- Calvin's commentary on Galatians and Ephesians, in Pringle's translation
(1854). Cited for his note on Ephesians 2:9, pp. 228–229: "Many persons restrict
the word gift to faith alone. But Paul is only repeating in other words the
former sentiment. His meaning is, not that faith is the gift of God, but that
salvation is given to us by God." The footnote on καὶ τοῦτο ("and this") at pp. 227–228 is
Pringle's, quoting Bloomfield, and is not cited as Calvin's. -/
@[bib_entry] def calvinGalatiansEphesians : BibEntry := .book
  { core :=
      { key := "calvin-galatians-ephesians-1854"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "William" "Pringle"] }
      , title := "Commentaries on the Epistles of Paul to the Galatians and Ephesians"
      , year := some { value := 1854 }
      , identifiers :=
          [ .url "https://archive.org/details/commentariesonga00calvuoft" (some "2026-11-13") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh" }

/-- Abasciano's reply to Schreiner on Romans 9. Cited because he grants that the
chapter is about salvation, "Paul's argument in Romans 9 surely concerns the
salvation of Israel" (p. 351), while denying, against Schreiner, that it teaches
the election of individuals unto salvation: the election it speaks of is
corporate, of a people. -/
@[bib_entry] def abascianoCorporateElection : BibEntry := .article
  { core :=
      { key := "abasciano-corporate-election-romans-9-2006"
      , contributors := { authors := [.person "Brian J." "Abasciano"] }
      , title := "Corporate Election in Romans 9: A Reply to Thomas Schreiner"
      , year := some { value := 2006 }
      , identifiers :=
          [ .url "https://www.galaxie.com/article/jets49-2-08" (some "2026-11-13")
          , .url ("https://evangelicalarminians.org/wp-content/uploads/2009/06/" ++
                  "Article.-CORPORATE-ELECTION-IN-ROMANS-9.-Final-JETS-Version.pdf")
                 (some "2026-11-13") ] }
  , journal := "Journal of the Evangelical Theological Society"
  , volume := some "49"
  , issue := some "2"
  , pages := some (351, 371) }

/-- The *Triglot Concordia* (1921), the Lutheran confessions in German, Latin
and English, whose English is the translation bookofconcord.org reproduces.
Cited by article and paragraph for the Formula of Concord and the Augsburg
Confession where its wording is quoted; Kolb and Wengert's translation, the
library's other edition, words them differently. Cited by page for
Melanchthon's *Apology*, which reads Luke 7:47 ("she loved much") by 7:50
("Thy faith hath saved thee"), the dominical strand of sola fide; Project
Gutenberg's text of the *Apology* is the same translation. Public domain; no
ISBN. -/
@[bib_entry] def concordiaTriglotta : BibEntry := .book
  { core :=
      { key := "concordia-triglotta-1921"
      , role := .authority
      , contributors := { translators := [.person "W. H. T." "Dau", .person "F." "Bente"] }
      , title := "Concordia Triglotta"
      , subtitle := some
          "The Symbolical Books of the Ev. Lutheran Church, German-Latin-English"
      , year := some { value := 1921 }
      , identifiers :=
          [ .url "https://archive.org/details/concordiatriglot00unse" (some "2026-11-14")
          , .url "https://bookofconcord.org/about-the-translation/" (some "2026-11-14")
          , .url "https://www.gutenberg.org/ebooks/6744" (some "2026-11-20") ] }
  , publisher := "Concordia Publishing House"
  , place := some "St. Louis" }

/-- Wesley's works, volume 9, in the first American edition, read on the
Internet Archive's scan (its title page reads 1827, its catalogue 1826). Cited
for *Predestination Calmly Considered*, §§XLVI–XLVII, p. 397: "there is a
measure of free-will supernaturally restored to every man", and "power either to
resist or yield to the grace of God". -/
@[bib_entry] def wesleyWorks9 : BibEntry := .book
  { core :=
      { key := "wesley-works-9-1827"
      , role := .witness
      , contributors := { authors := [.person "John" "Wesley"] }
      , title := "The Works of the Rev. John Wesley"
      , subtitle := some "In Ten Volumes. First American Edition"
      , year := some { value := 1827 }
      , identifiers :=
          [ .url "https://archive.org/details/worksofrevjohnwe09wesl" (some "2026-11-14") ] }
  , publisher := "J. & J. Harper"
  , place := some "New York"
  , volume := some "9" }

/-- Wesley's sermons in Thomas Jackson's edition of 1872, as the Wesley Center
transcribes them, without the edition's pages; cited by sermon and section.
Sermon 85, "On Working Out Our Own Salvation", III.4: no man "is wholly void of
the grace of God … It is more properly termed preventing grace". Sermon 1,
"Salvation by Faith", III.1, defends "salvation or justification, by faith only",
and III.3 says "Of yourselves cometh neither your faith nor your salvation". -/
@[bib_entry] def wesleySermons : BibEntry := .webPage
  { core :=
      { key := "wesley-sermons-1872"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Wesley"], editors := [.person "Thomas" "Jackson"] }
      , title := "The Sermons of John Wesley (1872 Edition)"
      , year := some { value := 1872 }
      , identifiers :=
          [ .url ("https://wesley.nnu.edu/john-wesley/" ++
                  "the-sermons-of-john-wesley-1872-edition/") (some "2026-11-14") ] }
  , site := some "Wesley Center Online" }

/-- Schaff's Nicene and Post-Nicene Fathers, first series volume 6, read on the
Internet Archive's scan of the 1888 printing (CCEL's header says 1886). Cited for
Augustine's sermon on Matthew 12:32 (Sermon XXI in this volume, LXXI in the
Benedictine numbering), §20, p. 325: "This impenitence then is 'the blasphemy of
the Spirit, which shall not be forgiven'". -/
@[bib_entry] def npnfAugustineSermons : BibEntry := .book
  { core :=
      { key := "npnf1-06-1888"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title :=
          "A Select Library of the Nicene and Post-Nicene Fathers of the Christian Church"
      , subtitle := some
          ("First Series, Volume 6: St. Augustin — Sermon on the Mount; Harmony of " ++
           "the Gospels; Homilies on the Gospels")
      , year := some { value := 1888 }
      , identifiers :=
          [ .url "https://archive.org/details/aselectlibrary06unknuoft" (some "2026-11-14") ] }
  , publisher := "The Christian Literature Company"
  , place := some "New York" }

/-- *Nicene and Post-Nicene Fathers*, first series, volume 3: Augustine, *On the
Holy Trinity*, tr. Arthur West Haddan, revised by W. G. T. Shedd. Cited for
*On the Trinity* I.7.14, where Augustine answers those who "say … that the Son
is less than the Father, because it is written that the Lord Himself said, My
Father is greater than I": "in the form of a servant which He took He is less
than the Father; but in the form of God … He is equal to the Father". Title
page read in the Internet Archive's scan (aselectlibrary03unknuoft); the text
in New Advent's revision. -/
@[bib_entry] def npnf1v3 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-1-3-1887"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title := "Nicene and Post-Nicene Fathers, First Series"
      , subtitle := some "St. Augustin: On the Holy Trinity; Doctrinal Treatises; Moral Treatises"
      , year := some { value := 1887 }
      , note := some "Consulted in the revised text published by New Advent." }
  , publisher := "Christian Literature Company"
  , place := some "Buffalo, NY"
  , volume := some "3" }

/-- *Nicene and Post-Nicene Fathers*, second series, volume 3, with Theodoret's
*Ecclesiastical History*, tr. Blomfield Jackson. Cited for the letter of Arius
to Eusebius of Nicomedia (I.4), in which Arius says "that the Son has a
beginning, but that God is without beginning". New Advent gives Buffalo,
1892. -/
@[bib_entry] def npnf2v3 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-2-3-1892"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff", .person "Henry" "Wace"] }
      , title := "Nicene and Post-Nicene Fathers, Second Series"
      , subtitle := some "Theodoret, Jerome, Gennadius, Rufinus: Historical Writings"
      , year := some { value := 1892 }
      , note := some "Consulted in the revised text published by New Advent." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "Buffalo, NY"
  , volume := some "3" }

/-- *Nicene and Post-Nicene Fathers*, second series, volume 4: Athanasius, select
works, with the *Discourses against the Arians*, tr. J. H. Newman and A.
Robertson. Cited for Discourse I.58, on John 14:28: "greater," not indeed in
greatness, nor in time, but because of His generation from the Father Himself".
Cited also for Festal Letter 39 (367), in Payne Smith's revision of the Oxford
translation, §§6–7, p. 552: the books of the canon "are fountains of
salvation ... Let no man add to these", and "there are other books besides these
not indeed included in the Canon, but appointed by the Fathers to be read by
those who newly join us", among them "that which is called the Teaching of the
Apostles, and the Shepherd". Title page read in the Internet Archive's scan
(selectlibraryofn04schauoft),
which gives New York, 1892. -/
@[bib_entry] def npnf2v4 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-2-4-1892"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff", .person "Henry" "Wace"] }
      , title := "Nicene and Post-Nicene Fathers, Second Series"
      , subtitle := some "St. Athanasius: Select Works and Letters"
      , year := some { value := 1892 }
      , note := some "Consulted in the revised text published by New Advent." }
  , publisher := "Christian Literature Company"
  , place := some "New York"
  , volume := some "4" }

/-- Calvin's commentary on John, volume 2, with John 14:28, pp. 102–103: "Christ
does not now speak either of his human nature, or of his eternal Divinity, but,
accommodating himself to our weakness, places himself between God and us". He
reports that the Arians argued from the verse "that Christ is some sort of
inferior God", and calls the Fathers' reply from his human nature "neither
correct nor appropriate". Read in the Internet Archive's scan of the 1847
Calvin Translation Society volume. -/
@[bib_entry] def calvinJohn2 : BibEntry := .book
  { core :=
      { key := "calvin-commentary-john-2-1847"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "William" "Pringle"] }
      , title := "Commentary on the Gospel According to John"
      , year := some { value := 1847 }
      , identifiers :=
          [ .url "https://archive.org/details/commentaryongosp02calvuoft"
                 (some "2026-11-13") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "2" }

/-- Wayne Grudem's chapter in *One God in Three Persons* (2015), the volume of
essays defending the eternal submission of the Son. Cited for p. 40: "at least
seven passages of Scripture indicate that prior to creation, the Son was
eternally subject to the planning and authority of the Father with regard to
our salvation". Read in the publisher's sample; the volume's ISBN verified at
Open Library (OL31041459M). The chapter's last page was not seen. -/
@[bib_entry] def grudemDoctrinalDeviations : BibEntry := .inCollection
  { core :=
      { key := "grudem-doctrinal-deviations-2015"
      , role := .witness
      , contributors := { authors := [.person "Wayne" "Grudem"] }
      , title := "Doctrinal Deviations in Evangelical-Feminist Arguments about the Trinity"
      , year := some { value := 2015 }
      , identifiers := [.isbn "9781433528422"] }
  , containerTitle := "One God in Three Persons"
  , containerEditors := [.person "Bruce A." "Ware", .person "John" "Starke"]
  , publisher := "Crossway"
  , place := some "Wheaton, IL" }

/-- Grudem's outline for his paper at the Evangelical Theological Society, 15
November 2016, "Why a denial of the Son's eternal submission threatens both the
Trinity and the Bible", on his own site. Cited for its thesis that "the names
Father and Son indicate an eternal relationship of authority and submission"
(I.A.3), and for its quotation of Erickson, pp. 137–38. -/
@[bib_entry] def grudemEts2016 : BibEntry := .webPage
  { core :=
      { key := "grudem-ets-trinity-2016"
      , role := .witness
      , contributors := { authors := [.person "Wayne" "Grudem"] }
      , title :=
          "Why a Denial of the Son's Eternal Submission Threatens Both the Trinity and the Bible"
      , year := some { value := 2016 }
      , identifiers :=
          [ .url ("https://www.waynegrudem.com/wp-content/uploads/2016/11/" ++
                  "ETS-Presentation-on-Trinity-11-15-16.pdf") (some "2026-11-13") ] }
  , site := some "waynegrudem.com" }

/-- Bruce Ware's *Father, Son, and Holy Spirit* (2005), the fullest statement of
an eternal "authority-submission structure" among the persons. ISBN verified at
Open Library (OL8783172M). No page of it was read, so it is cited whole; its
wording is known here as Giles quotes it (Evangelical Quarterly, 2008, p. 325). -/
@[bib_entry] def wareFatherSonSpirit : BibEntry := .book
  { core :=
      { key := "ware-father-son-holy-spirit-2005"
      , role := .witness
      , contributors := { authors := [.person "Bruce A." "Ware"] }
      , title := "Father, Son, and Holy Spirit"
      , subtitle := some "Relationships, Roles, and Relevance"
      , year := some { value := 2005 }
      , identifiers := [.isbn "9781581346688"] }
  , publisher := "Crossway Books"
  , place := some "Wheaton, IL" }

/-- Kevin Giles's *Jesus and the Father* (2006), against the eternal
subordination of the Son. ISBN verified at Open Library (OL3418203M); cited
whole, since no page of it was read. -/
@[bib_entry] def gilesJesusAndTheFather : BibEntry := .book
  { core :=
      { key := "giles-jesus-and-the-father-2006"
      , role := .witness
      , contributors := { authors := [.person "Kevin" "Giles"] }
      , title := "Jesus and the Father"
      , subtitle := some "Modern Evangelicals Reinvent the Doctrine of the Trinity"
      , year := some { value := 2006 }
      , identifiers := [.isbn "9780310266648"] }
  , publisher := "Zondervan"
  , place := some "Grand Rapids, MI" }

/-- Giles, "The Evangelical Theological Society and the Doctrine of the
Trinity", *Evangelical Quarterly* 80.4 (2008): "To argue that the Son is
eternally subordinate in authority to the Father, denies that he is equal in
power with the Father and the Spirit" (p. 323). DOI verified at Crossref; read in
the copy at biblicalstudies.org.uk. -/
@[bib_entry] def gilesEtsTrinity : BibEntry := .article
  { core :=
      { key := "giles-ets-trinity-2008"
      , role := .witness
      , contributors := { authors := [.person "Kevin" "Giles"] }
      , title := "The Evangelical Theological Society and the Doctrine of the Trinity"
      , year := some { value := 2008 }
      , identifiers := [.doi "10.1163/27725472-08004003"] }
  , journal := "Evangelical Quarterly"
  , volume := some "80"
  , issue := some "4"
  , pages := some (323, 338) }

/-- Millard Erickson's *Who's Tampering with the Trinity?* (2009), weighing the
"gradational-authority" view against the "equivalent-authority" view and
finding for the second. ISBN verified at Open Library (OL28676289M). No page of
it was read; its words are known here as Grudem quotes them (2016). -/
@[bib_entry] def ericksonWhosTampering : BibEntry := .book
  { core :=
      { key := "erickson-whos-tampering-2009"
      , role := .witness
      , contributors := { authors := [.person "Millard J." "Erickson"] }
      , title := "Who's Tampering with the Trinity?"
      , subtitle := some "An Assessment of the Subordination Debate"
      , year := some { value := 2009 }
      , identifiers := [.isbn "9780825425899"] }
  , publisher := "Kregel Publications"
  , place := some "Grand Rapids, MI" }

/-- The Watch Tower Society's brochure *Should You Believe in the Trinity? Is
Jesus Christ the Almighty God?* (1989), 30 pages, OCLC 20957023 (Open Library
OL58153292M, which gives no ISBN). Read in the 2006 printing on the Watchtower
Online Library, publication code "ti". Cited for its readings of John 1:1 ("a
god", p. 27), John 20:28 (p. 29), Colossians 1:15 (p. 14) and the holy spirit
as "God's active force" (pp. 20–23). The pages are the 2006 printing's. -/
@[bib_entry] def watchtowerTrinity : BibEntry := .book
  { core :=
      { key := "watchtower-should-you-believe-trinity-1989"
      , role := .witness
      , contributors := { authors := [.corporate "Watch Tower Bible and Tract Society"] }
      , title := "Should You Believe in the Trinity?"
      , subtitle := some "Is Jesus Christ the Almighty God?"
      , year := some { value := 1989 }
      , identifiers :=
          [ .url ("https://wol.jw.org/en/wol/library/r1/lp-e/all-publications/" ++
                  "brochures-and-booklets/trinity-ti") (some "2026-11-14") ]
      , note := some "Consulted in the 2006 printing on the Watchtower Online Library." }
  , publisher := "Watchtower Bible and Tract Society of New York"
  , place := some "Brooklyn, NY" }

/-- The New World Translation, the Jehovah's Witnesses' Bible, in its 2013
revision, read on jw.org. Cited for John 1:1, "and the Word was a god", and
Colossians 1:16, "all other things were created", with "other" unbracketed. -/
@[bib_entry] def nwt2013 : BibEntry := .webPage
  { core :=
      { key := "new-world-translation-2013"
      , role := .witness
      , contributors := { authors := [.corporate "Watch Tower Bible and Tract Society"] }
      , title := "New World Translation of the Holy Scriptures"
      , subtitle := some "2013 Revision"
      , year := some { value := 2013 }
      , identifiers :=
          [ .url "https://www.jw.org/en/library/bible/nwt/books/john/1/"
                 (some "2026-11-14") ] } }

/-- David K. Bernard, *The Oneness of God* (1983), the first volume of his
Series in Pentecostal Theology. ISBN-10 0912315121, resolved at Open Library
(OL2725313M) as 9780912315126; the Spanish translation has another. Read in the
revised edition of 2001, whose pages the copy consulted does not show, so it is
cited by chapter and section. Cited for "Jesus is the one God" (ch. 4), the Word
as "the thought, plan, or mind of God" (ch. 4, "The Word"; ch. 8, "The With
Passages"), the glory of John 17:5 "in the plan of God" (ch. 8), the one name of
Matthew 28:19 (ch. 6) and the Holy Spirit as God (ch. 6). -/
@[bib_entry] def bernardOnenessOfGod : BibEntry := .book
  { core :=
      { key := "bernard-oneness-of-god-1983"
      , role := .witness
      , contributors := { authors := [.person "David K." "Bernard"] }
      , title := "The Oneness of God"
      , year := some { value := 1983 }
      , identifiers := [.isbn "9780912315126"]
      , note := some "Consulted in the revised edition of 2001." }
  , publisher := "Word Aflame Press"
  , place := some "Hazelwood, MO" }

/-- Philip B. Harner, "Qualitative Anarthrous Predicate Nouns: Mark 15:39 and
John 1:1", *Journal of Biblical Literature* 92.1 (1973). DOI verified at
Crossref, which gives the first page, 75, and no last page; so no range is
given. The article was not read; his words are quoted as the New World
Translation's reference edition (appendix 6A) quotes them. -/
@[bib_entry] def harnerAnarthrous : BibEntry := .article
  { core :=
      { key := "harner-qualitative-anarthrous-1973"
      , role := .witness
      , contributors := { authors := [.person "Philip B." "Harner"] }
      , title := "Qualitative Anarthrous Predicate Nouns: Mark 15:39 and John 1:1"
      , year := some { value := 1973 }
      , identifiers := [.doi "10.2307/3262756"] }
  , journal := "Journal of Biblical Literature"
  , volume := some "92"
  , issue := some "1" }

/-- *Nicene and Post-Nicene Fathers*, first series, volume 7: Augustine's
*Tractates on the Gospel of John*, tr. John Gibb. Cited for Tractate I.11–12 on
John 1:3: "that by which all things were made could not be made by itself".
CCEL gives 1886 and Schaff's preface is dated 1888, so no year is given. -/
@[bib_entry] def npnf1v7 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-1-7"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title := "Nicene and Post-Nicene Fathers, First Series"
      , subtitle := some "St. Augustin: Homilies on the Gospel of John"
      , identifiers :=
          [ .url "https://ccel.org/ccel/schaff/npnf107.iii.ii.html" (some "2026-11-14") ] }
  , publisher := "Christian Literature Publishing Company"
  , place := some "New York"
  , volume := some "7" }

/-- Anthony Buzzard, "John 1:1: Caveat Lector (Reader Beware)", *A Journal from
the Radical Reformation* 10.1 (Fall 2001), read in the PDF on his ministry's site,
whose running heads give pp. 4–19. Cited for a reading of John 1:1 that grants
the Word God's own nature and denies that Jesus is that Word made flesh as a
person who was God: "For John the word was the one God Himself, not a second
person" (p. 19); "There was no Son of God until the Messiah was conceived in
history" (p. 17). -/
@[bib_entry] def buzzardCaveatLector : BibEntry := .article
  { core :=
      { key := "buzzard-caveat-lector-2001"
      , role := .witness
      , contributors := { authors := [.person "Anthony" "Buzzard"] }
      , title := "John 1:1: Caveat Lector (Reader Beware)"
      , year := some { value := 2001 }
      , identifiers :=
          [ .url "https://focusonthekingdom.org/John%201%201.pdf" (some "2026-11-14") ] }
  , journal := "A Journal from the Radical Reformation"
  , volume := some "10"
  , issue := some "1"
  , pages := some (4, 19) }

/-- Joseph Smith's discourse of 16 June 1844, as Thomas Bullock reported it, in
the Joseph Smith Papers. Cited for "these 3 constit[ute] 3 distinct personages &
3 Gods" and, with 1 Corinthians 8:4–6, "to us there is but one God pertaining to
us" (p. [1]). -/
@[bib_entry] def smithDiscourse1844 : BibEntry := .webPage
  { core :=
      { key := "smith-discourse-16-june-1844"
      , role := .witness
      , contributors := { authors := [.person "Joseph" "Smith"] }
      , title := "Discourse, 16 June 1844–A, as Reported by Thomas Bullock"
      , year := some { value := 1844 }
      , identifiers :=
          [ .url ("https://www.josephsmithpapers.org/paper-summary/" ++
                  "discourse-16-june-1844-a-as-reported-by-thomas-bullock")
                 (some "2026-11-14") ] } }

/-- Robert Roberts, *Christendom Astray*, eighteen lectures by the Christadelphian
writer, read in the Internet Archive's scan (christendomastray1884), whose title
page gives Birmingham and no date; so no year is given. Cited for the Spirit as
"an agency used by the Father in the accomplishment of His designs" (p. 123),
"personified" (p. 174), and one with the Father "in the way that light is one
with the body of the sun" (p. 122). -/
@[bib_entry] def robertsChristendomAstray : BibEntry := .book
  { core :=
      { key := "roberts-christendom-astray"
      , role := .witness
      , contributors := { authors := [.person "Robert" "Roberts"] }
      , title := "Christendom Astray"
      , subtitle := some "Popular Theology (Both in Faith and Practice) Shewn to Be Unscriptural"
      , identifiers :=
          [ .url "https://archive.org/details/christendomastray1884" (some "2026-11-14") ] }
  , publisher := "R. Roberts"
  , place := some "Birmingham" }

/-- Garrigou-Lagrange's commentary on Aquinas's treatise on grace (*Summa*
I-II qq. 109–114), the Thomist school's case for grace "efficacious of itself,
intrinsically". Read in the EWTN library's reproduction, which has no page
numbers; cited by chapter and section. Cited for chapter VII's reply to the
objection from Trent's canon 4: "the contrary power remains, but under
efficacious grace man never wills to resist, nor does he". -/
@[bib_entry] def garrigouLagrangeGrace : BibEntry := .book
  { core :=
      { key := "garrigou-lagrange-grace-1952"
      , role := .witness
      , contributors :=
          { authors := [.person "Réginald" "Garrigou-Lagrange"]
          , translators := [.corporate "Dominican Nuns, Corpus Christi Monastery, Menlo Park"] }
      , title := "Grace"
      , subtitle := some "Commentary on the Summa theologica of St. Thomas, Ia IIae, q. 109-14"
      , year := some { value := 1952 }
      , identifiers :=
          [ .url ("https://www.ewtn.com/catholicism/library/" ++
                  "grace-commentary-on-the-summa-theologica-of-st-thomas-10060")
                 (some "2026-11-15") ]
      , note := some "Translation of De gratia. LCCN 52013198; no ISBN." }
  , publisher := "B. Herder Book Co."
  , place := some "St. Louis" }

/-- Astrain's article on the Congregatio de Auxiliis, the papal commission on
grace and free will (1598–1607), in the *Catholic Encyclopedia*, volume 4
(1908). Cited for how it ended: Paul V's decree of 5 September 1607 "allowed
each party to defend its own doctrine, enjoined each from censoring or
condemning the opposite opinion". Read at New Advent; cited whole. -/
@[bib_entry] def astrainCongregatioDeAuxiliis : BibEntry := .inCollection
  { core :=
      { key := "astrain-congregatio-de-auxiliis-1908"
      , role := .witness
      , contributors := { authors := [.person "Antonio" "Astrain"] }
      , title := "Congregatio de Auxiliis"
      , year := some { value := 1908 }
      , identifiers :=
          [ .url "https://www.newadvent.org/cathen/04238a.htm" (some "2026-11-15") ]
      , note := some "Volume 4." }
  , containerTitle := "The Catholic Encyclopedia"
  , containerEditors :=
      [ .person "Charles G." "Herbermann", .person "Edward A." "Pace", .person "Condé B." "Pallen"
      , .person "Thomas J." "Shahan", .person "John J." "Wynne" ]
  , publisher := "Robert Appleton Company"
  , place := some "New York" }

/-- Pohle's article on Molinism in the *Catholic Encyclopedia*, volume 10
(1911), reporting the school's position: "the infallible success of efficacious
grace is not to be ascribed to its own intrinsic nature, but to the Divine
scientia media", the will "by its consent" rendering grace efficacious. Read at
New Advent; cited whole. -/
@[bib_entry] def pohleMolinism : BibEntry := .inCollection
  { core :=
      { key := "pohle-molinism-1911"
      , role := .witness
      , contributors := { authors := [.person "Joseph" "Pohle"] }
      , title := "Molinism"
      , year := some { value := 1911 }
      , identifiers :=
          [ .url "https://www.newadvent.org/cathen/10437a.htm" (some "2026-11-15") ]
      , note := some "Volume 10." }
  , containerTitle := "The Catholic Encyclopedia"
  , containerEditors :=
      [ .person "Charles G." "Herbermann", .person "Edward A." "Pace", .person "Condé B." "Pallen"
      , .person "Thomas J." "Shahan", .person "John J." "Wynne" ]
  , publisher := "Robert Appleton Company"
  , place := some "New York" }

/-- Calvin's commentary on Hebrews, in John Owen's translation for the Calvin
Translation Society. Cited for his reading of Hebrews 6:4–6 (pp. 137–138): "God
indeed favours none but the elect alone with the Spirit of regeneration", yet he
grants "the reprobate also some taste of his grace", a knowledge "which afterwards
vanishes away". Cited too, by verse, for Hebrews 1:8: whoever reads the verse
"cannot doubt but that the Messiah is called God". The 1853 printing scanned at
the Internet Archive; it carries no ISBN. -/
@[bib_entry] def calvinHebrews : BibEntry := .book
  { core :=
      { key := "calvin-hebrews-1853"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "John" "Owen"] }
      , title := "Commentaries on the Epistle of Paul the Apostle to the Hebrews"
      , year := some { value := 1853 }
      , identifiers :=
          [ .url "https://archive.org/details/commentariesowentran00calv"
                 (some "2026-11-15") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh" }

/-- Calvin's commentary on Romans, in John Owen's translation for the Calvin
Translation Society. Cited for his reading of Romans 8:29–30 (pp. 319–320): the
called are "the elect … whom he also inwardly draws", and Christ's glory "brings
to us such assurance respecting our own glory, that our hope may be justly
compared to a present possession". Cited too, by verse, for Romans 9:5: "Christ,
who is from the Jews according to the flesh, is God blessed for ever"; and on
14:11, for Isaiah 45:23 fulfilled in Christ. The 1849 printing scanned at the
Internet Archive; it carries no ISBN. -/
@[bib_entry] def calvinRomans : BibEntry := .book
  { core :=
      { key := "calvin-romans-1849"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "John" "Owen"] }
      , title := "Commentaries on the Epistle of Paul the Apostle to the Romans"
      , year := some { value := 1849 }
      , identifiers :=
          [ .url "https://archive.org/details/commentariesonth00calvuoft"
                 (some "2026-11-15") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh" }

/-- Calvin's commentary on the Psalms, volume 2. Cited for Psalm 51:11 (pp.
299–300): the words "imply that the Spirit had not altogether been taken away
from him", and grace is "the incorruptible seed of God, which never can perish
in any heart where it has been deposited". The title page names James Anderson
as translator; a prefatory note gives the volume's two parts to James M'Lean and
George M'Crie, with Anderson as editor. The 1846 printing scanned at the
Internet Archive; it carries no ISBN. -/
@[bib_entry] def calvinPsalms2 : BibEntry := .book
  { core :=
      { key := "calvin-psalms-2-1846"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "James" "Anderson"] }
      , title := "Commentary on the Book of Psalms"
      , year := some { value := 1846 }
      , identifiers :=
          [ .url "https://archive.org/details/commentaryonbook02calvuoft"
                 (some "2026-11-15") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "2" }

/-- Wesley's *Explanatory Notes upon the New Testament*, its preface dated 1754,
in the twelfth edition printed in New York by Carlton & Porter, which carries no
date. Cited for Romans 8:30 (p. 384), "Provided they continued in his goodness";
Hebrews 10:29 (p. 585), "Therefore Christ died for him also, and he was, at
least, justified once"; and 2 Peter 2:20 (p. 625). Scanned at the Internet
Archive; no ISBN. -/
@[bib_entry] def wesleyNotes : BibEntry := .book
  { core :=
      { key := "wesley-explanatory-notes-nt"
      , role := .witness
      , contributors := { authors := [.person "John" "Wesley"] }
      , title := "Explanatory Notes upon the New Testament"
      , identifiers :=
          [ .url "https://archive.org/details/explanatorynotes00unknuoft"
                 (some "2026-11-15") ]
      , note := some "Twelfth edition; the title page prints no date." }
  , publisher := "Carlton & Porter"
  , place := some "New York"
  , edition := some "12th edition" }

/-- John Owen's exposition of Hebrews, in volume 23 of his *Works* as Goold
edited them (the exposition's chapters 8–10). Cited for Hebrews 10:29 (pp.
545–546): "It is not real or internal sanctification that is here intended, but
it is a separation and dedication unto God"; and "It is Christ himself that is
spoken of, who was sanctified and dedicated unto God to be an eternal high
priest". The 1855 printing scanned at the Internet Archive, whose record dates
it 1850; the title page reads M.DCCC.LV. No ISBN. -/
@[bib_entry] def owenHebrews : BibEntry := .book
  { core :=
      { key := "owen-works-23-1855"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Owen"]
          , editors := [.person "William H." "Goold"] }
      , title := "The Works of John Owen"
      , subtitle := some "An Exposition of the Epistle to the Hebrews"
      , year := some { value := 1855 }
      , identifiers :=
          [ .url "https://archive.org/details/worksofjohnowend0023owen"
                 (some "2026-11-15") ] }
  , publisher := "Johnstone and Hunter"
  , place := some "London and Edinburgh"
  , volume := some "23" }

/-- Calvin's commentary on 1 Corinthians, volume 1, in John Pringle's
translation. Cited for 1 Corinthians 10:12 (pp. 329–330): "let us observe that
there are two kinds of assurance", and Paul "does not, however, exhort them to
be always anxiously in doubt as to the will of God, or to tremble from
uncertainty as to their salvation". The 1848 printing scanned at the Internet
Archive; no ISBN. -/
@[bib_entry] def calvinFirstCorinthians : BibEntry := .book
  { core :=
      { key := "calvin-corinthians-1-1848"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "John" "Pringle"] }
      , title := "Commentary on the Epistles of Paul the Apostle to the Corinthians"
      , year := some { value := 1848 }
      , identifiers :=
          [ .url "https://archive.org/details/commentaryonepis01calvuoft"
                 (some "2026-11-15") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "1" }

/-- Boethius, *The Consolation of Philosophy*, in H. R. James's translation of
1897 (Open Library OL7158707M; no ISBN). Cited for Book V, prose 6, on God's
eternity and his knowledge of things as present: "Now, eternity is the
possession of endless life whole and perfect at a single moment" (p. 257); "there
are two necessities—one simple, as that men are necessarily mortal; the other
conditioned, as that, if you know that someone is walking, he must necessarily
be walking" (p. 263); and things foreseen, "viewed, however, in themselves, …
desist not from the absolute freedom naturally theirs" (pp. 263–264). -/
@[bib_entry] def boethiusConsolation : BibEntry := .book
  { core :=
      { key := "boethius-consolation-james-1897"
      , role := .witness
      , contributors :=
          { authors := [.person "Anicius Manlius Severinus" "Boethius"]
          , translators := [.person "H. R." "James"] }
      , title := "The Consolation of Philosophy of Boethius"
      , year := some { value := 1897 }
      , identifiers :=
          [ .url "https://archive.org/details/consolationofphi00boetiala"
                 (some "2026-11-17") ] }
  , publisher := "Elliot Stock"
  , place := some "London" }

/-- John Owen, *The Doctrine of the Saints' Perseverance Explained and
Confirmed*, in volume 11 of his *Works* as Goold edited them. Cited for 1 John
2:19 (pp. 594–595): the apostates "manifested themselves never to have been true
believers", and "If all they who fall away totally … were never true believers …
then those who are true believers cannot fall away; but the first is true,
therefore the latter." The year is not given: the scan's title page could not be
read, and the Internet Archive's date of 1850 is the one it also gives volume 23,
whose title page reads 1855. No ISBN. -/
@[bib_entry] def owenPerseverance : BibEntry := .book
  { core :=
      { key := "owen-works-11-perseverance"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Owen"]
          , editors := [.person "William H." "Goold"] }
      , title := "The Works of John Owen"
      , subtitle := some "The Doctrine of the Saints' Perseverance Explained and Confirmed"
      , identifiers :=
          [ .url "https://archive.org/details/worksofjohnowend0011owen"
                 (some "2026-11-17") ] }
  , publisher := "Johnstone and Hunter"
  , place := some "London and Edinburgh"
  , volume := some "11" }

/-- *Nicene and Post-Nicene Fathers*, second series, volume 8: Basil, *Letters
and Select Works*, tr. Blomfield Jackson. Cited for the distinction between
essence (οὐσία) and person (ὑπόστασις): "ousia has the same relation to
hypostasis as the common has to the particular" (Letter 214, §4), and "we
confess one essence or substance … but we confess a particular hypostasis"
(Letter 236, §6). New Advent gives Buffalo, 1895. -/
@[bib_entry] def npnf2v8 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-2-8-1895"
      , role := .witness
      , contributors := { editors := [.person "Philip" "Schaff", .person "Henry" "Wace"] }
      , title := "Nicene and Post-Nicene Fathers, Second Series"
      , subtitle := some "St. Basil: Letters and Select Works"
      , year := some { value := 1895 }
      , note := some "Consulted in the revised text published by New Advent." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "Buffalo, NY"
  , volume := some "8" }

/-- *Nicene and Post-Nicene Fathers*, second series, volume 14: *The Seven
Ecumenical Councils*, ed. Henry R. Percival. Cited for the creed of Nicaea
(325), "of one substance (ὁμοούσιον) with the Father", and its anathema on those
who say "that there was a time when the Son of God was not … or that he is a
creature". Schaff's *Creeds of Christendom* brackets the words "or created" in
the Greek; this edition prints them. New Advent gives Buffalo, 1900. -/
@[bib_entry] def npnf2v14 : BibEntry := .book
  { core :=
      { key := "schaff-nicene-post-nicene-fathers-2-14-1900"
      , role := .witness
      , contributors :=
          { editors := [.person "Philip" "Schaff", .person "Henry" "Wace"
                       , .person "Henry R." "Percival"] }
      , title := "Nicene and Post-Nicene Fathers, Second Series"
      , subtitle := some "The Seven Ecumenical Councils"
      , year := some { value := 1900 }
      , note := some "Consulted in the revised text published by New Advent." }
  , publisher := "Christian Literature Publishing Company"
  , place := some "Buffalo, NY"
  , volume := some "14" }

/-- Bruce M. Metzger, "The Jehovah's Witnesses and Jesus Christ: A Biblical and
Theological Appraisal", *Theology Today* 10.1 (1953), pp. 65–85. DOI and pages
verified at Crossref; read in a scan of the journal pages. Cited for John 1:1,
"if the Jehovah's Witnesses take this translation seriously, they are
polytheists" and "a frightful mistranslation" (p. 75), and for Colossians 1:16,
"the word 'other' has been unwarrantably inserted four times" (p. 76). -/
@[bib_entry] def metzgerJehovahsWitnesses : BibEntry := .article
  { core :=
      { key := "metzger-jehovahs-witnesses-jesus-christ-1953"
      , role := .witness
      , contributors := { authors := [.person "Bruce M." "Metzger"] }
      , title := "The Jehovah's Witnesses and Jesus Christ"
      , subtitle := some "A Biblical and Theological Appraisal"
      , year := some { value := 1953 }
      , identifiers := [.doi "10.1177/004057365301000110"] }
  , journal := "Theology Today"
  , volume := some "10"
  , issue := some "1"
  , pages := some (65, 85) }

/-- "Questions From Readers", *The Watchtower*, 1 July 1986, p. 31, read on the
Watchtower Online Library. Cited for the Witnesses' answer to Isaiah 43:10,
"Before me no god was formed": "the 'gods' under consideration are the impotent
idols of the nations", so that it is "fitting for John 1:1 to acknowledge Jesus
as 'a god'". -/
@[bib_entry] def watchtower1986Isaiah : BibEntry := .webPage
  { core :=
      { key := "watchtower-questions-from-readers-1986"
      , role := .witness
      , contributors := { authors := [.corporate "Watch Tower Bible and Tract Society"] }
      , title := "Questions From Readers"
      , subtitle := some "The Watchtower, 1 July 1986, p. 31"
      , year := some { value := 1986 }
      , identifiers :=
          [ .url "https://wol.jw.org/en/wol/d/r1/lp-e/1986491" (some "2026-11-15") ] } }

/-- Calvin's commentary on Philippians, read in the Christian Classics Ethereal
Library's text, cited by verse. On 2:9–10: "that everything may be accomplished
in him that God, by the prophet Isaiah, exclusively claims to himself". The
translator and year are not verified, so neither is given. -/
@[bib_entry] def calvinPhilippians : BibEntry := .book
  { core :=
      { key := "calvin-commentaries-philippians"
      , role := .witness
      , contributors := { authors := [.person "John" "Calvin"] }
      , title := "Commentaries on the Epistles of Paul to the Philippians, Colossians, " ++
          "and Thessalonians"
      , identifiers :=
          [ .url "https://www.ccel.org/ccel/calvin/calcom42.html" (some "2026-11-15") ] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh" }

/-- Granville Sharp, *Remarks on the Uses of the Definitive Article in the Greek
Text of the New Testament*, read in the third edition of 1803 in the Internet
Archive's scan (remarksonusesofd00sharrich), its pages taken from the scan's page
headers. Cited for his first rule (p. 3) and its application to Titus 2:13:
"Christ is not only entitled God, but even the 'great God'" (pp. 23–24). -/
@[bib_entry] def sharpRemarks : BibEntry := .book
  { core :=
      { key := "sharp-remarks-definitive-article-1803"
      , role := .witness
      , contributors := { authors := [.person "Granville" "Sharp"] }
      , title := "Remarks on the Uses of the Definitive Article in the Greek Text " ++
          "of the New Testament"
      , year := some { value := 1803 }
      , identifiers :=
          [ .url "https://archive.org/details/remarksonusesofd00sharrich" (some "2026-11-15") ]
      , note := some "Third edition." }
  , publisher := "Vernor and Hood"
  , place := some "London" }

/-- Calvin's *Institutes*, Book III, in Henry Beveridge's translation, as the
Christian Classics Ethereal Library gives it, for III.xi on justification: that
"to justify, therefore, is nothing else than to acquit from the charge of guilt"
(§3); that justification and sanctification are "inseparable", as the sun's
brightness and heat, and yet "reason itself prohibits us from transferring the
peculiar properties of the one to the other" (§6); and that we could not be
"made righteous 'by the obedience' of Christ (Rom. 5:19), were it not that we are
deemed righteous in the sight of God in him" (§4). Read in CCEL's text of
chapter 11; the volume's date was not checked, so none is given. -/
@[bib_entry] def calvinInstitutesBeveridgeCcel : BibEntry := .book
  { core :=
      { key := "calvin-institutes-beveridge-ccel"
      , role := .witness
      , contributors :=
          { authors := [.person "John" "Calvin"]
          , translators := [.person "Henry" "Beveridge"] }
      , title := "Institutes of the Christian Religion"
      , identifiers :=
          [ .url "https://ccel.org/ccel/calvin/institutes/institutes.v.xii.html"
                 (some "2026-11-18") ] }
  , publisher := "Christian Classics Ethereal Library" }

/-- Charles Hodge on Romans, in the revised edition of 1864, for 5:19 (pp. 270–74):
καθίστημι ("constitute" or "make") "never, in the New Testament, means to make, in the sense of
effecting, or causing a person or thing, to be in its character or nature other
than it was before" (p. 271), so the many are "constituted legally righteous"
(p. 272). The title page reads "New edition, revised, and in great measure
rewritten", Philadelphia, William S. & Alfred Martien, 1864; read in the scan at
archive.org. Published without an ISBN. -/
@[bib_entry] def hodgeRomans : BibEntry := .book
  { core :=
      { key := "hodge-romans-1864"
      , role := .scholarship
      , contributors := { authors := [.person "Charles" "Hodge"] }
      , title := "Commentary on the Epistle to the Romans"
      , year := some { value := 1864 }
      , identifiers :=
          [ .url "https://archive.org/details/commentaryepi00hodg" (some "2026-11-18") ] }
  , publisher := "William S. & Alfred Martien"
  , place := some "Philadelphia" }

/-- Barclay's survey of the debate after Sanders, for how far "works" reaches in
each letter. In Galatians "the discussion of 'law' and 'works of the law' is
wholly restricted to the question of Gentile observance of the Mosaic Torah",
while in Romans "'works' are contrasted with 'faith' and 'grace' as if by some
general theological principle (4:1–4)" (p. 11). Read in the open text at The
Gospel Coalition and in the scanned print issue (September 1986, pp. 5–15). No
DOI. -/
@[bib_entry] def barclayPaulAndTheLaw : BibEntry := .article
  { core :=
      { key := "barclay-paul-and-the-law-1986"
      , contributors := { authors := [.person "John M. G." "Barclay"] }
      , title := "Paul and the law: observations on some recent debates"
      , year := some { value := 1986 }
      , identifiers :=
          [ .url ("https://www.thegospelcoalition.org/themelios/article/" ++
                  "paul-and-the-law-observations-on-some-recent-debates/")
                 (some "2026-11-19") ] }
  , journal := "Themelios"
  , volume := some "12"
  , issue := some "1"
  , pages := some (5, 15) }

/-- Karlo Broussard, "The Best Argument for Sola Scriptura", in Catholic
Answers Magazine's online edition, 26 July 2023. He draws the self-refutation
step: sola scriptura "must be proven from Scripture to pass its own test", "And
given that it can't, it's self-defeating." -/
@[bib_entry] def broussardBestArgument : BibEntry := .webPage
  { core :=
      { key := "broussard-best-argument-sola-scriptura"
      , role := .witness
      , contributors := { authors := [.person "Karlo" "Broussard"] }
      , title := "The Best Argument for Sola Scriptura"
      , year := some { value := 2023 }
      , identifiers :=
          [ .url "https://catholic.com/magazine/online-edition/the-best-argument-for-sola-scriptura"
              (some "2026-11-18") ] }
  , site := some "Catholic Answers Magazine" }

/-- Sam Harper, "Is Sola Scriptura self-refuting?", on his blog Philochristos,
16 January 2025. He grants, "for the sake of argument, that the Bible does not
teach Sola Scriptura", and denies that it follows that sola scriptura is false:
"Sola Scriptura does not need to be taught explicitly in the Bible or
infallibly known in order to be true or in order to be known." -/
@[bib_entry] def harperSelfRefuting : BibEntry := .webPage
  { core :=
      { key := "harper-sola-scriptura-self-refuting"
      , role := .witness
      , contributors := { authors := [.person "Sam" "Harper"] }
      , title := "Is Sola Scriptura self-refuting?"
      , year := some { value := 2025 }
      , identifiers :=
          [ .url "https://philochristos.blogspot.com/2025/01/is-sola-scriptura-self-refuting.html"
              (some "2026-11-18") ] }
  , site := some "Philochristos" }

/-- Keith Mathison, "Solo Scriptura, Sola Scriptura, and Apostolic Succession: A
Response to Bryan Cross and Neal Judisch", posted on the blog Thoughts of
Francis Turretin, 15 February 2011 (author and date as the page gives them). He
grants "the fact that an individual must determine whether or not to submit to
an authority", and holds that "there is in fact a real principled difference
between sola scriptura and solo scriptura". -/
@[bib_entry] def mathisonReplyCrossJudisch : BibEntry := .webPage
  { core :=
      { key := "mathison-reply-cross-judisch"
      , contributors := { authors := [.person "Keith A." "Mathison"] }
      , title :=
          "Solo Scriptura, Sola Scriptura, and Apostolic Succession: " ++
          "A Response to Bryan Cross and Neal Judisch"
      , year := some { value := 2011 }
      , identifiers :=
          [ .url "https://turretinfan.blogspot.com/2011/02/solo-scriptura-sola-scriptura-and.html"
              (some "2026-11-18") ] }
  , site := some "Thoughts of Francis Turretin" }

/-- Joseph Ratzinger (Benedict XVI), *Jesus of Nazareth: The Infancy
Narratives* (Image, 2012). Verified at Open Library, ISBN 9780385346405. He
answers the exegetes who "take the view that when Matthew and Luke say Jesus was
born in Bethlehem, they are making a theological statement, not a historical
one": "If we abide by the sources, it is clear that Jesus was born in Bethlehem
and grew up in Nazareth." The page is not verified. -/
@[bib_entry] def ratzingerInfancyNarratives : BibEntry := .book
  { core :=
      { key := "ratzinger-infancy-narratives-2012"
      , contributors := { authors := [.person "Joseph" "Ratzinger"] }
      , title := "Jesus of Nazareth"
      , subtitle := some "The Infancy Narratives"
      , year := some { value := 2012 }
      , identifiers := [.isbn "9780385346405"] }
  , publisher := "Image" }

/-- William M. Ramsay, *Was Christ Born at Bethlehem? A Study on the Credibility
of St. Luke*, second edition (Hodder and Stoughton, London, 1898), read in the
University of Toronto scan at archive.org. "Now Matthew and Luke agree that
Jesus was born in Bethlehem" (p. 98), and the fourth Gospel assumes its readers
know "the story of the birth in Bethlehem" (p. 97). -/
@[bib_entry] def ramsayBornAtBethlehem : BibEntry := .book
  { core :=
      { key := "ramsay-born-at-bethlehem-1898"
      , contributors := { authors := [.person "William M." "Ramsay"] }
      , title := "Was Christ Born at Bethlehem?"
      , subtitle := some "A Study on the Credibility of St. Luke"
      , year := some { value := 1898 }
      , identifiers :=
          [ .url "https://archive.org/details/waschristbornatb00ramsuoft" (some "2026-11-18") ] }
  , publisher := "Hodder and Stoughton"
  , place := some "London"
  , edition := some "second edition" }

/-! ### The Reformation's case: Luther's contemporaries, 1521–1546

Added for `SolaFide.Reformation`. Each work is cited through the printed edition
its words were read in, on the Internet Archive's scan, and dated by the year it
was written or first printed, so that the exchange is told in the order it
happened. -/

/-- The 1521 *Loci communes* in Plitt's text of the first edition, third edition
revised by Theodor Kolde. Read in the Internet Archive's scan. -/
@[bib_entry] def plittKoldeLoci : BibEntry := .book
  { core :=
      { key := "plitt-kolde-loci-1900"
      , role := .text
      , contributors :=
          { editors := [.person "G. L." "Plitt", .person "Theodor" "Kolde"] }
      , title := "Die Loci communes Philipp Melanchthons in ihrer Urgestalt"
      , year := some { value := 1900 }
      , identifiers :=
          [.url "https://archive.org/details/dielocicommunesi00mela" (some "2026-11-23")] }
  , publisher := "A. Deichert'sche Verlagsbuchhandlung Nachf. (Georg Böhme)"
  , place := some "Leipzig"
  , edition := some "third edition" }

/-- Melanchthon's *Loci communes* of 1521, the first Protestant handbook of
doctrine, for the locus on justification and faith: "nothing of our works,
however good they seem or are, is righteousness, but faith alone in the mercy and
grace of God in Jesus Christ is righteousness" (p. 164), and "therefore faith
alone justifies" (*Justificat igitur sola fides*, p. 168). Read in Plitt and
Kolde's Latin; the renderings are the library's own. Kolde's introduction says
the book appeared in December 1521 (p. 51). -/
@[bib_entry] def melanchthonLoci : BibEntry := .ancientWork
  { core :=
      { key := "melanchthon-loci-communes-1521"
      , role := .witness
      , contributors := { authors := [.person "Philipp" "Melanchthon"] }
      , title := "Loci communes" }
  , originalTitle := some "Loci communes rerum theologicarum"
  , composed := some { value := 1521 }
  , editionUsed := some "plitt-kolde-loci-1900" }

/-- The Augsburg Confession, presented to the Emperor at Augsburg on June 25,
1530 (Triglot introduction, pp. 22–23). Article IV: men "are freely justified for
Christ's sake, through faith" (pp. 44–45); Article VI quotes Ambrose: "he who
believes in Christ is saved, freely receiving remission of sins, without works,
by faith alone" (pp. 46–47). Read in the Triglot's Latin and English. -/
@[bib_entry] def augsburgConfession : BibEntry := .ancientWork
  { core :=
      { key := "augsburg-confession-1530"
      , role := .authority
      , contributors := { authors := [.person "Philipp" "Melanchthon"] }
      , title := "The Augsburg Confession" }
  , originalTitle := some "Confessio Augustana"
  , composed := some { value := 1530 }
  , editionUsed := some "concordia-triglotta-1921" }

/-- Jacobs's *Book of Concord*, volume 2, which prints in English the Roman
Confutation of the Augsburg Confession among "the non-Lutheran confessions of
Augsburg". Read in the Internet Archive's scan, whose copyright page reads
1888. -/
@[bib_entry] def jacobsBookOfConcord2 : BibEntry := .book
  { core :=
      { key := "jacobs-book-of-concord-2-1888"
      , role := .text
      , contributors := { editors := [.person "Henry Eyster" "Jacobs"] }
      , title := "The Book of Concord"
      , subtitle := some "Volume II: Historical Introduction, Appendixes and Indexes"
      , year := some { value := 1888 }
      , identifiers :=
          [.url "https://archive.org/details/jacobs_introductions" (some "2026-11-23")] }
  , publisher := "G. W. Frederick"
  , place := some "Philadelphia"
  , volume := some "2" }

/-- The Roman Confutation of the Augsburg Confession, the Catholic theologians'
answer read to the Diet on August 3, 1530 (Jacobs, p. 209). On Article VI: "their
ascription of justification to faith alone is diametrically opposite the truth
of the Gospel, by which works are not excluded", and from 1 Corinthians 13:2,
"Here St. Paul certifies to the princes and the entire Church that faith alone
does not justify" (pp. 212–213). On Article IV: "it is entirely contrary to Holy
Scripture to deny that our works are meritorious" (p. 211). Read in Jacobs's
English. -/
@[bib_entry] def romanConfutation : BibEntry := .ancientWork
  { core :=
      { key := "roman-confutation-1530"
      , role := .authority
      , contributors :=
          { authors := [.corporate "Catholic theologians at the Diet of Augsburg"] }
      , title := "The Roman Confutation of the Augsburg Confession" }
  , originalTitle := some "Confutatio Pontificia"
  , composed := some { value := 1530 }
  , editionUsed := some "jacobs-book-of-concord-2-1888" }

/-- Melanchthon's *Apology of the Augsburg Confession*, his answer to the
Confutation, printed in 1531. Article IV: "The particle alone offends some,
although even Paul says, Rom. 3, 28" (IV.73), and "Therefore by faith alone we
are justified" (IV.77–78), Triglot pp. 140–143. On James 2:24: "If the
adversaries do not attach their own opinions concerning the merits of works,
the words of James have in them nothing that is of disadvantage" (pp. 188–189).
Read in the Triglot's Latin and English. -/
@[bib_entry] def melanchthonApology : BibEntry := .ancientWork
  { core :=
      { key := "melanchthon-apology-1531"
      , role := .authority
      , contributors := { authors := [.person "Philipp" "Melanchthon"] }
      , title := "Apology of the Augsburg Confession" }
  , originalTitle := some "Apologia Confessionis Augustanae"
  , composed := some { value := 1531 }
  , editionUsed := some "concordia-triglotta-1921" }

/-- *The Latin Works of Huldreich Zwingli*, volume 3, which prints in English
the *Commentary on True and False Religion*. Read in the Internet Archive's scan
(whose record dates it 1912; the volume's own copyright line reads 1929). -/
@[bib_entry] def hellerZwingliLatinWorks3 : BibEntry := .book
  { core :=
      { key := "heller-zwingli-latin-works-3-1929"
      , role := .text
      , contributors := { editors := [.person "Clarence Nevin" "Heller"] }
      , title := "The Latin Works of Huldreich Zwingli"
      , subtitle := some "Volume III"
      , year := some { value := 1929 }
      , identifiers :=
          [.url "https://archive.org/details/latinworkscorres03zwin" (some "2026-11-23")] }
  , publisher := "The Heidelberg Press"
  , place := some "Philadelphia"
  , volume := some "3" }

/-- Zwingli's *Commentary on True and False Religion*, printed at Zurich by
Froschauer in March 1525, for the end of its section on repentance: Paul "says
that Christ is of no use to us if righteousness come from our works, Gal. 2:16;
and that grace through Christ is of no avail if salvation be due to works,
Rom. 4:4 and 11:6", so that believers "through faith … are sure of salvation",
their sins "not imputed to them as such because of their faith" (Heller, p. 137).
Read in Heller's English. -/
@[bib_entry] def zwingliTrueAndFalseReligion : BibEntry := .ancientWork
  { core :=
      { key := "zwingli-true-false-religion-1525"
      , role := .witness
      , contributors := { authors := [.person "Huldrych" "Zwingli"] }
      , title := "Commentary on True and False Religion" }
  , originalTitle := some "De vera et falsa religione commentarius"
  , composed := some { value := 1525 }
  , editionUsed := some "heller-zwingli-latin-works-3-1929" }

/-- Tyndale's *Doctrinal Treatises*, edited for the Parker Society by Henry
Walter, with the spelling modernised. Read in the Internet Archive's scan. -/
@[bib_entry] def walterTyndaleDoctrinal : BibEntry := .book
  { core :=
      { key := "walter-tyndale-doctrinal-treatises-1848"
      , role := .text
      , contributors := { editors := [.person "Henry" "Walter"] }
      , title :=
          "Doctrinal Treatises and Introductions to Different Portions of the Holy Scriptures"
      , year := some { value := 1848 }
      , identifiers :=
          [.url "https://archive.org/details/doctrinaltreatis00tynduoft" (some "2026-11-23")] }
  , publisher := "Cambridge University Press for the Parker Society"
  , place := some "Cambridge" }

/-- Tyndale's *Parable of the Wicked Mammon*, printed at Marburg by Hans Luft,
May 8, 1528 (Walter's notice). Its thesis: "That faith only before all works and
without all merits, but Christ's only, justifieth and setteth us at peace with
God, is proved by Paul in the first chapter to the Romans" (pp. 46–47). On
James: "a man inwardly in the heart, and before God, is righteous and good
through faith only, before all works: notwithstanding, yet outwardly and openly
before the people … is he righteous through the work" (p. 61), and "Faith
therefore justifieth in the heart, and before God; and the deeds justify
outwardly before the world" (p. 119). Read in Walter's edition. -/
@[bib_entry] def tyndaleWickedMammon : BibEntry := .ancientWork
  { core :=
      { key := "tyndale-wicked-mammon-1528"
      , role := .witness
      , contributors := { authors := [.person "William" "Tyndale"] }
      , title := "The Parable of the Wicked Mammon" }
  , composed := some { value := 1528 }
  , editionUsed := some "walter-tyndale-doctrinal-treatises-1848" }

/-- The 1573 folio of Tyndale, Frith and Barnes printed by John Day, whose
Barnes section is paginated on its own. Read in the Internet Archive's scan of
the Boston Public Library's copy. -/
@[bib_entry] def dayWholeWorkes : BibEntry := .book
  { core :=
      { key := "day-whole-workes-tyndall-frith-barnes-1573"
      , role := .text
      , contributors := {}
      , title := "The Whole Workes of W. Tyndall, Iohn Frith, and Doct. Barnes"
      , year := some { value := 1573 }
      , identifiers :=
          [.url "https://archive.org/details/wholeworkesofwty00tynd" (some "2026-11-23")] }
  , publisher := "Iohn Daye"
  , place := some "London" }

/-- Robert Barnes's article "Onely fayth iustifieth before God", from his
*Supplication* to Henry VIII: "they proue that fayth in Iesus Christ, onely
iustifieth afore God" (p. 226), citing Acts 13:39, "by hym are all that beleue,
iustified from all thynges"; and for the fathers, Ambrose on Romans 3, "they
doing nothing, nor nothing deseruing, alonely by fayth are iustified by the gift
of God" (p. 230). Read in Day's folio of 1573, in Day's spelling. Catalogue
records date the *Supplication* to 1531 (STC 1470), revised 1534 (STC 1471);
which printing Day follows was not read. -/
@[bib_entry] def barnesSupplication : BibEntry := .ancientWork
  { core :=
      { key := "barnes-supplication-1531"
      , role := .witness
      , contributors := { authors := [.person "Robert" "Barnes"] }
      , title := "A Supplication unto King Henry VIII" }
  , composed := some { value := 1531, approximate := true }
  , editionUsed := some "day-whole-workes-tyndall-frith-barnes-1573" }

/-- Luther's commentary on Galatians in the English of 1575, in the 1839 London
edition, prefixed by Erasmus Middleton's life of Luther. Read in the Internet Archive's scan of
Princeton Theological Seminary's copy. -/
@[bib_entry] def blakeLutherGalatians : BibEntry := .book
  { core :=
      { key := "luther-galatians-blake-1839"
      , role := .text
      , contributors := { authors := [.person "Martin" "Luther"] }
      , title := "A Commentary on St. Paul's Epistle to the Galatians"
      , year := some { value := 1839 }
      , identifiers :=
          [.url "https://archive.org/details/commentaryonst00luth" (some "2026-11-23")] }
  , publisher := "B. Blake"
  , place := some "London" }

/-- Luther's lectures of 1535 on Galatians, for 2:4–5: "the truth of the gospel
is, that our righteousness cometh by faith alone, without the works of the law.
The corruption, or falsehood of the gospel is, that we are justified by faith,
but not without the works of the law. … Even so do our Papists at this day. For
they say, that we must believe in Christ, and that faith is the foundation of our
salvation: but it justifieth not, except it be furnished with charity" (p. 64).
Read in the English of 1575, in Blake's edition. -/
@[bib_entry] def lutherGalatians1535 : BibEntry := .ancientWork
  { core :=
      { key := "luther-galatians-1535"
      , role := .witness
      , contributors := { authors := [.person "Martin" "Luther"] }
      , title := "Lectures on Galatians" }
  , originalTitle := some "In epistolam S. Pauli ad Galatas commentarius"
  , composed := some { value := 1535 }
  , editionUsed := some "luther-galatians-blake-1839" }

/-- The 1536 printing of Eck's *Enchiridion*, which Eck had revised for the
seventh time, as its title page says. Read in the Internet Archive's scan of a
Google Books copy; the imprint was not read. -/
@[bib_entry] def eckEnchiridion1536 : BibEntry := .webPage
  { core :=
      { key := "eck-enchiridion-scan-1536"
      , role := .text
      , contributors := { authors := [.person "Johann" "Eck"] }
      , title := "Enchiridion locorum communium adversus Lutherum et alios hostes Ecclesiae"
      , year := some { value := 1536 }
      , identifiers :=
          [.url "https://archive.org/details/bub_gb_Iw5cAAAAQAAJ" (some "2026-11-23")] }
  , site := some "Internet Archive" }

/-- Eck's *Enchiridion*, the Catholic handbook against Luther, first printed in
1525, for its chapter on faith and works: "that faith does not suffice without
works" (*Fidem non sufficere sine operibus*, Proposition I, fol. 45r); that a
faith without works is empty, from James 2:14–20 (Proposition III, fol. 48v);
that the heretic who takes "the righteous shall live by faith" as "by faith
alone" "tears and falsifies the text, since it nowhere says that the righteous
lives by faith alone" (fol. 50v); and James 2:24, "a man is justified by works,
and not by faith only" (fol. 51r). Read in the Latin of the 1536 printing; the
translations are the library's own. -/
@[bib_entry] def eckEnchiridion : BibEntry := .ancientWork
  { core :=
      { key := "eck-enchiridion-1525"
      , role := .witness
      , contributors := { authors := [.person "Johann" "Eck"] }
      , title := "Handbook of Commonplaces against Luther"
      , note := some "First printed 1525; read in the revised printing of 1536." }
  , originalTitle := some "Enchiridion locorum communium adversus Lutherum"
  , composed := some { value := 1525 }
  , editionUsed := some "eck-enchiridion-scan-1536" }

/-- Cajetan's treatises against the Lutherans, in a printing of 1536. Read in the
Internet Archive's scan of a Google Books copy; the imprint was not read. -/
@[bib_entry] def cajetanAdversusLutheranos : BibEntry := .webPage
  { core :=
      { key := "cajetan-adversus-lutheranos-scan-1536"
      , role := .text
      , contributors := { authors := [.person "Tommaso de Vio" "Cajetan"] }
      , title := "Adversus Lutheranos tractatus"
      , year := some { value := 1536 }
      , identifiers :=
          [.url "https://archive.org/details/bub_gb_sKiRRxO2LuoC" (some "2026-11-23")] }
  , site := some "Internet Archive" }

/-- Cardinal Cajetan's *On Faith and Works*, dated at Rome, May 13, 1532, in its
colophon. Chapter 4: "the common teaching of the church is most true, that the
remission of sins comes not through unformed faith but through faith formed by
charity, so that the authoritative texts which say we are justified by faith
are understood, to the letter, of faith formed by divine friendship, which we
call charity"; and of Galatians 5:6, Paul "clearly ascribes power in Christ not
to faith of any kind but to faith working through love" (sig. A4r). Read in the
Latin of the 1536 printing; the translation is the library's own. -/
@[bib_entry] def cajetanFaithAndWorks : BibEntry := .ancientWork
  { core :=
      { key := "cajetan-de-fide-et-operibus-1532"
      , role := .witness
      , contributors := { authors := [.person "Tommaso de Vio" "Cajetan"] }
      , title := "On Faith and Works" }
  , originalTitle := some "De fide et operibus"
  , composed := some { value := 1532 }
  , editionUsed := some "cajetan-adversus-lutheranos-scan-1536" }

/-- Calvin's *Tracts relating to the Reformation*, volume 1, in Henry
Beveridge's translation, which prints Sadoleto's letter to the Genevans
(pp. 3–22) before Calvin's reply. Read in the Internet Archive's scan. -/
@[bib_entry] def beveridgeCalvinTracts1 : BibEntry := .book
  { core :=
      { key := "beveridge-calvin-tracts-1-1844"
      , role := .text
      , contributors := { translators := [.person "Henry" "Beveridge"] }
      , title := "Tracts relating to the Reformation"
      , subtitle := some "Volume 1"
      , year := some { value := 1844 }
      , identifiers :=
          [.url "https://archive.org/details/tractsrelatingto01calv" (some "2026-11-23")] }
  , publisher := "Calvin Translation Society"
  , place := some "Edinburgh"
  , volume := some "1" }

/-- Cardinal Jacopo Sadoleto's letter to the senate and people of Geneva, dated
at Carpentras, March 18, 1539 (Beveridge, p. 22): "we obtain this blessing of
complete and perpetual salvation by faith alone in God and in Jesus Christ. When
I say by faith alone, I do not mean, as those inventors of novelties do, a mere
credulity and confidence in God … For faith is a term of full and ample
signification, and not only includes in it credulity and confidence, but also
the hope and desire of obeying God, together with love … When we say, then, that
we can be saved by faith alone in God and Jesus Christ, we hold that in this very
faith love is essentially comprehended as the chief and primary cause of our
salvation" (pp. 9–10). Read in Beveridge's English. -/
@[bib_entry] def sadoletoLetterToGenevans : BibEntry := .ancientWork
  { core :=
      { key := "sadoleto-letter-genevans-1539"
      , role := .witness
      , contributors := { authors := [.person "Jacopo" "Sadoleto"] }
      , title := "Letter to the Senate and People of Geneva" }
  , composed := some { value := 1539 }
  , editionUsed := some "beveridge-calvin-tracts-1-1844" }

/-- Calvin's reply to Sadoleto, dated September 1, 1539 (Beveridge, p. 68): "But
faith, you say, is a general term, and has a larger signification. I answer,
that Paul, whenever he attributes to it the power of justifying, at the same time
restricts it to a gratuitous promise of the divine favour" (pp. 42–43); "We deny
that good works have any share in justification, but we claim full authority for
them in the lives of the righteous" (p. 43); and "I was amazed when I read your
assertion, that love is the first and chief cause of our salvation" (p. 44).
He argues from Romans 4:6–8. Read in Beveridge's English. -/
@[bib_entry] def calvinReplyToSadoleto : BibEntry := .ancientWork
  { core :=
      { key := "calvin-reply-sadoleto-1539"
      , role := .witness
      , contributors := { authors := [.person "John" "Calvin"] }
      , title := "Reply to Sadoleto" }
  , originalTitle := some "Responsio ad Sadoleti epistolam"
  , composed := some { value := 1539 }
  , editionUsed := some "beveridge-calvin-tracts-1-1844" }

/-- Melanchthon's works in the *Corpus Reformatorum*, volume 4, edited by
Bretschneider, which prints the Regensburg book's article on justification as
document no. 2207. Read in the Internet Archive's scan. -/
@[bib_entry] def corpusReformatorum4 : BibEntry := .book
  { core :=
      { key := "corpus-reformatorum-4"
      , role := .text
      , contributors := { editors := [.person "Karl Gottlieb" "Bretschneider"] }
      , title := "Philippi Melanthonis Opera quae supersunt omnia"
      , subtitle := some "Corpus Reformatorum, volume 4"
      , identifiers :=
          [.url "https://archive.org/details/philippimelantho04mela" (some "2026-11-23")] }
  , publisher := "C. A. Schwetschke"
  , place := some "Halle"
  , volume := some "4" }

/-- Article V of the Regensburg book, "On the justification of man", the formula
the Catholic and Protestant speakers at the colloquy of Regensburg accepted in
May 1541 (the editor's note, col. 198, citing Melanchthon's letter of May 5):
"it is a firm and sound doctrine that the sinner is justified through a living
and efficacious faith" (col. 199); "the justifying faith is that faith which is
efficacious through love; but meanwhile this is true, that we are justified by
this faith in so far as it lays hold of the mercy and righteousness which is
imputed to us for Christ's sake" (col. 200); and the faithful soul "does not
rest on" the righteousness inherent in it, "but on the righteousness of Christ
alone, given to us" (col. 200). Read in the Latin; the translations are the
library's own. -/
@[bib_entry] def regensburgArticleFive : BibEntry := .ancientWork
  { core :=
      { key := "regensburg-article-v-1541"
      , role := .authority
      , contributors := { authors := [.corporate "Colloquy of Regensburg"] }
      , title := "On the Justification of Man (Regensburg book, article 5)" }
  , originalTitle := some "De iustificatione hominis"
  , composed := some { value := 1541 }
  , editionUsed := some "corpus-reformatorum-4" }

/-- Contarini's collected works, printed at Paris by Sébastien Nivelle in 1571.
Read in the Internet Archive's scan of a Google Books copy. -/
@[bib_entry] def contariniOpera : BibEntry := .book
  { core :=
      { key := "contarini-opera-1571"
      , role := .text
      , contributors := { authors := [.person "Gasparo" "Contarini"] }
      , title := "Gasparis Contareni cardinalis Opera"
      , year := some { value := 1571 }
      , identifiers :=
          [.url "https://archive.org/details/bub_gb_GvKfPdT-aogC" (some "2026-11-23")] }
  , publisher := "Sébastien Nivelle"
  , place := some "Paris" }

/-- Cardinal Gasparo Contarini's letter on justification, written at Regensburg
after the article was agreed and dated there May 25, 1541 (p. 596): "we attain a
double righteousness, one inherent in us … the other not inherent, but given to
us with Christ, the righteousness of Christ and all His merit; both are given to
us at the same time, and we attain both through faith" (p. 591); "the faith that
justifies is faith formed by charity, or efficacious through charity", and "we
ought to rest, rest I say as on a firm thing that surely holds us up, on the
righteousness of Christ given to us, and not on the holiness and grace inherent
in us" (p. 592), citing Philippians 3:8–9. Read in the Latin of the 1571 *Opera*;
the translations are the library's own. -/
@[bib_entry] def contariniOnJustification : BibEntry := .ancientWork
  { core :=
      { key := "contarini-epistola-de-iustificatione-1541"
      , role := .witness
      , contributors := { authors := [.person "Gasparo" "Contarini"] }
      , title := "Letter on Justification" }
  , originalTitle := some "Epistola de iustificatione"
  , composed := some { value := 1541 }
  , editionUsed := some "contarini-opera-1571" }

/-- *Letters of John Calvin*, volume 1, compiled from the original manuscripts and
edited by Jules Bonnet, translated from the Latin and French, printed at
Philadelphia by the Presbyterian Board of Publication (entered 1858). Read in the
Internet Archive's scan of Princeton Theological Seminary's copy. -/
@[bib_entry] def bonnetCalvinLetters1 : BibEntry := .book
  { core :=
      { key := "bonnet-letters-of-calvin-1-1858"
      , role := .text
      , contributors := { editors := [.person "Jules" "Bonnet"] }
      , title := "Letters of John Calvin"
      , subtitle := some "Volume 1"
      , year := some { value := 1858 }
      , identifiers :=
          [.url "https://archive.org/details/lettersofjohncal01calv" (some "2026-11-24")] }
  , publisher := "Presbyterian Board of Publication"
  , place := some "Philadelphia"
  , volume := some "1" }

/-- Calvin's letter to Farel from Regensburg, May 11, 1541 (Bonnet, letter 67,
pp. 260–261), on the article on justification: "You will be astonished, I am
sure, that our opponents have yielded so much, when you read the extracted
copy"; "Our friends have thus retained also the substance of the true doctrine,
so that nothing can be comprehended within it which is not to be found in our
writings" (p. 260). Read in Bonnet's English. -/
@[bib_entry] def calvinToFarelOnRegensburg : BibEntry := .ancientWork
  { core :=
      { key := "calvin-to-farel-1541-05-11"
      , role := .witness
      , contributors := { authors := [.person "John" "Calvin"] }
      , title := "Letter to Farel from Regensburg, May 11, 1541" }
  , composed := some { value := 1541 }
  , editionUsed := some "bonnet-letters-of-calvin-1-1858" }

/-- The Protestant estates' answer to the Emperor on the Regensburg book, given
him on July 12, 1541, which Melanchthon wrote (*Corpus Reformatorum* 4, nos.
2300–2302, the editor's note at col. 476). With it go the preachers' notes on
the agreed articles, "In conciliatis articulis annotata aut omissa" (col. 483).
On the article on justification: some read "efficacious faith" as "faith with
works"; "ours, when they said 'living or efficacious faith', meant that they
spoke not of a bare knowledge of the history, … but of trust laying hold of the
mercy promised for Christ's sake"; "faith itself is a burning motion, consoling,
obeying Christ, and giving life"; so "either this declaration should be added,
or the word 'efficacious' taken out" (col. 485). Against those who think "their
own purity or perfection is the price of eternal life", they cite "no one living
is righteous before you" (Psalm 143:2, col. 486). Read in the Latin; the
translations are the library's own. -/
@[bib_entry] def protestantsOnTheRegensburgBook : BibEntry := .ancientWork
  { core :=
      { key := "protestants-on-regensburg-book-1541"
      , role := .authority
      , contributors := { authors := [.person "Philipp" "Melanchthon"] }
      , title := "The Protestants' Answer to the Emperor on the Regensburg Book" }
  , originalTitle := some "Protestantes ad Caesarem de libro Ratisbonensi"
  , composed := some { value := 1541 }
  , editionUsed := some "corpus-reformatorum-4" }
/-! ### Before Trent: the fathers and schoolmen on faith alone

Added for `SolaFide.BeforeTrent`. Each father is cited through the edition his
words were read in: Migne's *Patrologia* for the Latin and Greek, read in the
Internet Archive's scans, Eales for Bernard, the Corpus Thomisticum for Aquinas,
and the Nicene and Post-Nicene Fathers for Chrysostom and Augustine. -/

/-- Migne's *Patrologia Latina*, volume 17, which prints Ambrosiaster's
commentary on Romans among the works ascribed to Ambrose ("Opera S. Ambrosii
appendix"). Read in the Internet Archive's scan of the 1845 printing. -/
@[bib_entry] def migneLatina17 : BibEntry := .book
  { core :=
      { key := "migne-patrologia-latina-17-1845"
      , role := .text
      , contributors := { editors := [.person "Jacques-Paul" "Migne"] }
      , title := "Patrologiae Cursus Completus, Series Latina"
      , year := some { value := 1845 }
      , identifiers :=
          [ .url ("https://archive.org/details/" ++
              "bim_early-english-books-1641-1700_patrologiae-cursus-completus-_1845_17")
              (some "2026-11-22") ] }
  , publisher := "J.-P. Migne"
  , place := some "Paris"
  , volume := some "17" }

/-- Migne's *Patrologia Latina*, volume 9, which prints Hilary of Poitiers's
commentary on Matthew. Read in the Internet Archive's scan; the printing's year
was not read. -/
@[bib_entry] def migneLatina9 : BibEntry := .book
  { core :=
      { key := "migne-patrologia-latina-9"
      , role := .text
      , contributors := { editors := [.person "Jacques-Paul" "Migne"] }
      , title := "Patrologiae Cursus Completus, Series Latina"
      , identifiers :=
          [.url "https://archive.org/details/patrologiaecur09mign" (some "2026-11-22")] }
  , publisher := "J.-P. Migne"
  , place := some "Paris"
  , volume := some "9" }

/-- Migne's *Patrologia Graeca*, volume 14, which prints Rufinus's Latin
translation of Origen's commentary on Romans. Read in the Internet Archive's
scan; the printing's year was not read. -/
@[bib_entry] def migneGraeca14 : BibEntry := .book
  { core :=
      { key := "migne-patrologia-graeca-14"
      , role := .text
      , contributors := { editors := [.person "Jacques-Paul" "Migne"] }
      , title := "Patrologiae Cursus Completus, Series Graeca"
      , identifiers :=
          [.url "https://archive.org/details/patrologiaecurs270unkngoog" (some "2026-11-22")] }
  , publisher := "J.-P. Migne"
  , place := some "Paris"
  , volume := some "14" }

/-- Migne's *Patrologia Graeca*, volume 31, which prints Basil of Caesarea's
homilies. Read in the Internet Archive's scan; the printing's year was not
read. -/
@[bib_entry] def migneGraeca31 : BibEntry := .book
  { core :=
      { key := "migne-patrologia-graeca-31"
      , role := .text
      , contributors := { editors := [.person "Jacques-Paul" "Migne"] }
      , title := "Patrologiae Cursus Completus, Series Graeca"
      , identifiers :=
          [ .url "https://archive.org/details/patrologiae_cursus_completus_gr_vol_031"
              (some "2026-11-22") ] }
  , publisher := "J.-P. Migne"
  , place := some "Paris"
  , volume := some "31" }

/-- Bernard's sermons on the Song of Songs in Samuel Eales's translation, from
Mabillon's edition: volume 4 of the *Life and Works*, dated 1896 on its title
page. Read in the Internet Archive's scan. -/
@[bib_entry] def ealesBernardSong : BibEntry := .book
  { core :=
      { key := "eales-bernard-song-of-songs-1896"
      , role := .text
      , contributors :=
          { editors := [.person "Jean" "Mabillon"]
          , translators := [.person "Samuel J." "Eales"] }
      , title := "Life and Works of Saint Bernard, Abbot of Clairvaux"
      , subtitle := some "Cantica Canticorum: Eighty-Six Sermons on the Song of Solomon"
      , year := some { value := 1896 }
      , identifiers :=
          [ .url "https://archive.org/details/LifeWorksOfSBernardClairvauxV4"
              (some "2026-11-22") ] }
  , publisher := "John Hodges"
  , place := some "London"
  , volume := some "4" }

/-- The Corpus Thomisticum's Latin text of Aquinas's commentary on 1 Timothy,
from the Turin edition of 1953. -/
@[bib_entry] def corpusThomisticumFirstTimothy : BibEntry := .webPage
  { core :=
      { key := "corpus-thomisticum-super-i-tim"
      , role := .text
      , contributors := {}
      , title := "Super I Epistolam B. Pauli ad Timotheum lectura"
      , identifiers :=
          [.url "https://www.corpusthomisticum.org/ct1.html" (some "2026-11-22")] }
  , site := some "Corpus Thomisticum" }

/-- Chrysostom's homilies on Acts and Romans in the Nicene and Post-Nicene Fathers,
first series, volume 11: the Romans homilies translated by J. B. Morris and
revised by W. H. Simcox. Read in the Christian Classics Ethereal Library's text;
its year was not read. -/
@[bib_entry] def npnfChrysostomActsRomans : BibEntry := .book
  { core :=
      { key := "npnf1-11"
      , role := .text
      , contributors := { editors := [.person "Philip" "Schaff"] }
      , title :=
          "A Select Library of the Nicene and Post-Nicene Fathers of the Christian Church"
      , subtitle := some ("First Series, Volume 11: Saint Chrysostom — Homilies on the " ++
          "Acts of the Apostles and the Epistle to the Romans")
      , identifiers :=
          [.url "https://www.ccel.org/ccel/schaff/npnf111.html" (some "2026-11-22")] }
  , publisher := "T&T Clark" }

/-- Ambrosiaster's commentary on Romans, for 3:24: "they are justified freely
because, doing nothing and giving nothing in return, they are justified by faith
alone, a gift of God" (*sola fide justificati sunt dono Dei*). Read in Migne's
Latin. Written while Damasus was bishop of Rome (366–384), as the commentary
itself says, so dated c. 375 (Catholic Encyclopedia, "Ambrosiaster"). -/
@[bib_entry] def ambrosiasterRomans : BibEntry := .ancientWork
  { core :=
      { key := "ambrosiaster-romans-375"
      , role := .witness
      , contributors := { authors := [.single "Ambrosiaster"] }
      , title := "Commentary on Romans" }
  , originalTitle := some "Commentaria in Epistolam ad Romanos"
  , composed := some { value := 375, approximate := true }
  , editionUsed := some "migne-patrologia-latina-17-1845" }

/-- Origen's commentary on Romans, in Rufinus's Latin, for 3:28: faith alone
suffices, so that one who only believes is justified, as the thief on the cross
was, "without works of the law". Read in Migne's Latin. Dated by Rufinus's
translation, c. 406, which is the text read; Origen wrote the Greek c. 246
(the publisher's description of Scheck's translation). -/
@[bib_entry] def origenRomansRufinus : BibEntry := .ancientWork
  { core :=
      { key := "origen-romans-rufinus-406"
      , role := .witness
      , contributors := { authors := [.single "Origen"], translators := [.single "Rufinus"] }
      , title := "Commentary on Romans" }
  , originalTitle := some "Commentaria in Epistolam ad Romanos"
  , composed := some { value := 406, approximate := true }
  , editionUsed := some "migne-patrologia-graeca-14" }

/-- Hilary of Poitiers's commentary on Matthew, for 8.6: "faith alone justifies"
(*fides enim sola justificat*). Read in Migne's Latin. Dated c. 352, as most
scholars date it (Beckwith, *Journal of Ecclesiastical History* 58, 2007). -/
@[bib_entry] def hilaryOnMatthew : BibEntry := .ancientWork
  { core :=
      { key := "hilary-matthew-352"
      , role := .witness
      , contributors := { authors := [.single "Hilary of Poitiers"] }
      , title := "Commentary on Matthew" }
  , originalTitle := some "Commentarius in Matthaeum"
  , composed := some { value := 352, approximate := true }
  , editionUsed := some "migne-patrologia-latina-9" }

/-- Basil of Caesarea's homily *On Humility*, for §3: one who knows himself
lacking true righteousness, justified "by faith alone, the faith in Christ"
(πίστει δὲ μόνῃ τῇ εἰς Χριστὸν δεδικαιωμένον, "justified by faith alone, the faith in Christ"). Read
in Migne's Greek. Likely preached c. 375, while Basil was bishop (Ford, *Themelios* 44.2). -/
@[bib_entry] def basilHumility : BibEntry := .ancientWork
  { core :=
      { key := "basil-humility-375"
      , role := .witness
      , contributors := { authors := [.single "Basil of Caesarea"] }
      , title := "Homily on Humility" }
  , originalTitle := some "Περὶ ταπεινοφροσύνης"
  , composed := some { value := 375, approximate := true }
  , editionUsed := some "migne-patrologia-graeca-31" }

/-- Chrysostom's seventh homily on Romans, for 3:27: God "has not only saved,
but has even justified, … without needing works, but looking for faith only".
Written c. 391 (Catholic Encyclopedia, "Chrysostom"). -/
@[bib_entry] def chrysostomRomans : BibEntry := .ancientWork
  { core :=
      { key := "chrysostom-homilies-romans-391"
      , role := .witness
      , contributors := { authors := [.single "John Chrysostom"] }
      , title := "Homilies on Romans" }
  , composed := some { value := 391, approximate := true }
  , editionUsed := some "npnf1-11" }

/-- Bernard of Clairvaux's twenty-second sermon on the Song of Songs, §8:
"being justified by faith alone, he shall have peace with God". Mabillon's
preface dates the first twenty-four sermons between Advent 1135 and 1137. -/
@[bib_entry] def bernardSongOfSongs : BibEntry := .ancientWork
  { core :=
      { key := "bernard-song-of-songs-1135"
      , role := .witness
      , contributors := { authors := [.single "Bernard of Clairvaux"] }
      , title := "Sermons on the Song of Songs" }
  , originalTitle := some "Sermones super Cantica Canticorum"
  , composed := some { value := 1135, approximate := true }
  , editionUsed := some "eales-bernard-song-of-songs-1896" }

/-- Aquinas's commentary on 1 Timothy, chapter 1, lecture 3, on 1:8: in the moral
precepts of the law "there is no hope of justification, but in faith alone"
(*non est ergo in eis spes iustificationis, sed in sola fide*). Read in the
Corpus Thomisticum's Latin. The year of the lectures is disputed (Weisheipl's
catalogue, no. 34), so the work is dated by Aquinas's death in 1274. -/
@[bib_entry] def aquinasFirstTimothy : BibEntry := .ancientWork
  { core :=
      { key := "aquinas-first-timothy-1274"
      , role := .witness
      , contributors := { authors := [.person "Thomas" "Aquinas"] }
      , title := "Commentary on the First Epistle to Timothy" }
  , originalTitle := some "Super I Epistolam B. Pauli ad Timotheum lectura"
  , composed := some { value := 1274, approximate := true }
  , editionUsed := some "corpus-thomisticum-super-i-tim" }

/-- Augustine's *On the Spirit and the Letter*, for 26.45: "what else does the
phrase 'being justified' signify than being made righteous", in the Nicene and
Post-Nicene Fathers' translation, ch. 45. Written about the end of 412, as that
edition's introductory note says. -/
@[bib_entry] def augustineSpiritAndLetter : BibEntry := .ancientWork
  { core :=
      { key := "augustine-spirit-letter-412"
      , role := .witness
      , contributors := { authors := [.single "Augustine"] }
      , title := "On the Spirit and the Letter" }
  , originalTitle := some "De spiritu et littera"
  , composed := some { value := 412 }
  , editionUsed := some "npnf1-05-1887" }

/-! ### Faith working through love -/

/-- Aquinas's lectures on Galatians, as a work of his own time, dated for the
exchange on faith working through love. On 5:6 the faith that counts is "faith,
not unformed, but the kind that worketh by charity" (c. 5, lect. 2). The year of
the lectures is disputed, so the work is dated, like his lectures on 1 Timothy,
by his death in 1274. Read in Larcher's translation and the Corpus Thomisticum's
Latin. -/
@[bib_entry] def aquinasGalatiansLectures : BibEntry := .ancientWork
  { core :=
      { key := "aquinas-galatians-1274"
      , role := .witness
      , contributors := { authors := [.person "Thomas" "Aquinas"] }
      , title := "Commentary on the Epistle to the Galatians" }
  , originalTitle := some "Super Epistolam B. Pauli ad Galatas lectura"
  , composed := some { value := 1274, approximate := true }
  , editionUsed := some "aquinas-commentary-galatians-1966" }

/-- Calvin's answer to the decree of Trent's sixth session, written in 1547, the
year the decree was published, dated for the exchange on faith working through
love. Read in Beveridge's translation of 1851 (`calvinAntidote`), whose pages the
library cites. -/
@[bib_entry] def calvinAntidoteWork : BibEntry := .ancientWork
  { core :=
      { key := "calvin-antidote-1547"
      , role := .witness
      , contributors := { authors := [.person "John" "Calvin"] }
      , title := "Acts of the Council of Trent, with the Antidote" }
  , originalTitle := some "Acta synodi Tridentinae cum antidoto"
  , composed := some { value := 1547 }
  , editionUsed := some "calvin-antidote-trent-1851" }

/-- Chemnitz's *Examen Concilii Tridentini* in Eduard Preuss's edition (Berlin,
Gustav Schlawitz, 1861), which follows the Frankfurt edition of 1578, the last
Chemnitz revised, collated with that of 1707. The eighth topic, on
justification, is at pp. 144–175. Read in the Internet Archive's scan, whose
catalogue entry wrongly dates it 1573; the title page gives 1861. Published
without an ISBN. -/
@[bib_entry] def chemnitzExamenPreuss : BibEntry := .book
  { core :=
      { key := "chemnitz-examen-preuss-1861"
      , role := .witness
      , contributors :=
          { authors := [.person "Martin" "Chemnitz"]
          , editors := [.person "Eduard" "Preuss"] }
      , title := "Examen Concilii Tridentini"
      , year := some { value := 1861 }
      , identifiers :=
          [ .url "https://archive.org/details/Chemnitz_Examen_1573" (some "2026-11-26") ] }
  , publisher := "Gustav Schlawitz"
  , place := some "Berlin" }

/-- Chemnitz's examination of the decrees of Trent. He finished its first part,
which holds the topic on justification, in March 1565, and its title page is
dated 1566 (Preuss, "Historia libri impressi", pp. 959–961); the four parts were
complete in 1573. Dated by the first part. Read in Preuss's edition
(`chemnitzExamenPreuss`), whose pages the library cites. -/
@[bib_entry] def chemnitzExamen : BibEntry := .ancientWork
  { core :=
      { key := "chemnitz-examen-1566"
      , role := .witness
      , contributors := { authors := [.person "Martin" "Chemnitz"] }
      , title := "Examination of the Council of Trent" }
  , originalTitle := some "Examen Concilii Tridentini"
  , composed := some { value := 1566 }
  , editionUsed := some "chemnitz-examen-preuss-1861" }

/-- Bellarmine's *De justificatione*, in the third volume of his *Disputationes
de controversiis*, published at Ingolstadt in 1593, dated for the exchange on
faith working through love. Read in Vivès's edition of 1873
(`bellarmineOpera6`), whose pages the library cites. -/
@[bib_entry] def bellarmineDeJustificatione : BibEntry := .ancientWork
  { core :=
      { key := "bellarmine-de-justificatione-1593"
      , role := .witness
      , contributors := { authors := [.person "Robert" "Bellarmine"] }
      , title := "On Justification" }
  , originalTitle := some "De justificatione"
  , composed := some { value := 1593 }
  , editionUsed := some "bellarmine-opera-omnia-6-1873" }

/-- The Rheims New Testament of 1582, the English Catholic translation made at
the English College then at Rheims, with its annotations. Galatians 5:6 reads
"faith that worketh by charitie", and the note on the verse answers the
Reformed reading: "when it is said that faith worketh by charitie, it is not as
by an instrument, but as the body worketh by the soul, the matter by the forme
… Wherupon the Schooles cal Charitie, the forme or life of faith". Read in the
Internet Archive's scan; its page is not cited, because the scan's pages are not
numbered there. -/
@[bib_entry] def rheimsNewTestament : BibEntry := .ancientWork
  { core :=
      { key := "rheims-new-testament-1582"
      , contributors := { authors := [.corporate "English College at Rheims"] }
      , role := .witness
      , title := "The New Testament of Jesus Christ, translated faithfully into English"
      , identifiers :=
          [ .url "https://archive.org/details/1582RhemesNewTestament" (some "2026-11-24") ] }
  , composed := some { value := 1582 } }

/-- Lightfoot's commentary on Galatians, in the tenth edition, published the year
after his death. On 5:6: "ἐνεργουμένη] 'working'; the middle voice according to
the general usage of St Paul … ἐνεργεῖσθαι [to be effective] is never passive in St Paul … and
therefore this passage does not express the doctrine of 'fides caritate
formata'" (pp. 204–205). Read in the Internet Archive's scan, whose catalogue
record gives the tenth edition, Macmillan, London, 1890. -/
@[bib_entry] def lightfootGalatians : BibEntry := .book
  { core :=
      { key := "lightfoot-galatians-1890"
      , contributors := { authors := [.person "J. B." "Lightfoot"] }
      , title := "Saint Paul's Epistle to the Galatians"
      , subtitle := some "A Revised Text with Introduction, Notes, and Dissertations"
      , year := some { value := 1890 }
      , identifiers :=
          [ .url "https://archive.org/details/saintpaulsepistl00lighuoft" (some "2026-11-24") ] }
  , publisher := "Macmillan"
  , place := some "London"
  , edition := some "10th edition" }

/-- Burton's commentary on Galatians in the International Critical Commentary.
On 5:6: "Ἐνεργουμένη [working or made operative] is to be taken, in accordance with the regular
usage of ἐνεργεῖσθαι [to be effective] in Paul, as middle, not passive", and "That the preposition
διά [through] denotes not antecedent cause but mediate agency … is made practically certain
not on grammatical grounds, but because of the nature of the two attitudes
expressed by πίστις [faith] and ἀγάπη [love]" (p. 281). Read in the Internet Archive's scan,
whose catalogue record gives T. & T. Clark, Edinburgh, 1921. -/
@[bib_entry] def burtonGalatians : BibEntry := .book
  { core :=
      { key := "burton-galatians-icc-1921"
      , contributors := { authors := [.person "Ernest De Witt" "Burton"] }
      , title := "A Critical and Exegetical Commentary on the Epistle to the Galatians"
      , year := some { value := 1921 }
      , identifiers :=
          [ .url "https://archive.org/details/criticalexegetic00burtuoft" (some "2026-11-24") ] }
  , publisher := "T. & T. Clark"
  , place := some "Edinburgh"
  , series := some "International Critical Commentary" }

/-- J. Armitage Robinson's commentary on Ephesians, with its detached note "On
ἐνεργεῖν [to work] and its cognates" (pp. 241–247). Against Lightfoot's "never passive in
St Paul" he holds that ἐνεργεῖσθαι ("to be effective") in Paul is passive, "is made operative", "the
agent implied being God ὁ ἐνεργῶν [the one who works]", and of Galatians 5:6: "the sense appears to
be: 'faith is made operative through love', without which it fails of its
action" (p. 246). Read in the Internet Archive's scan of the first edition, whose
title page gives Macmillan, London, 1903. -/
@[bib_entry] def robinsonEphesians : BibEntry := .book
  { core :=
      { key := "robinson-ephesians-1903"
      , contributors := { authors := [.person "J. Armitage" "Robinson"] }
      , title := "St Paul's Epistle to the Ephesians"
      , subtitle := some "A Revised Text and Translation with Exposition and Notes"
      , year := some { value := 1903 }
      , identifiers :=
          [ .url "https://archive.org/details/cu31924075889307" (some "2026-11-24") ] }
  , publisher := "Macmillan"
  , place := some "London" }

/-- Thomas Oden's reader of patristic texts on justification, which argues that
leading fathers "anticipated standard classic Reformation teaching on
justification". Not read beyond the catalogue and search fragments; cited as a
whole. Verified at Open Library, ISBN 9780802839664. -/
@[bib_entry] def odenJustificationReader : BibEntry := .book
  { core :=
      { key := "oden-justification-reader-2002"
      , contributors := { authors := [.person "Thomas C." "Oden"] }
      , title := "The Justification Reader"
      , year := some { value := 2002 }
      , identifiers := [.isbn "9780802839664"] }
  , publisher := "Eerdmans"
  , place := some "Grand Rapids" }

/-- D. H. Williams on justification by faith before Augustine: Latin theology
"promulgated the tenets of unmerited grace and the necessity of righteousness
that come only through justifying faith", and Hilary's commentary on Matthew
"explicitly formulates a biblical theology of 'fides sola iustificat'"
(abstract). Verified at Crossref. -/
@[bib_entry] def williamsPatristicJustification : BibEntry := .article
  { core :=
      { key := "williams-justification-patristic-2006"
      , contributors := { authors := [.person "D. H." "Williams"] }
      , title := "Justification by Faith: A Patristic Doctrine"
      , year := some { value := 2006 }
      , identifiers := [.doi "10.1017/S0022046906008207"] }
  , journal := "The Journal of Ecclesiastical History"
  , volume := some "57"
  , issue := some "4"
  , pages := some (649, 667) }

/-- Gregory the Great's *Dialogues*, written in 593–594, whose fourth book
asks what becomes of souls after death. In IV.39 Gregory writes that "we must
believe that before the day of judgment there is a Purgatory fire for certain
small sins" (*de quibusdam levibus culpis esse ante judicium purgatorius ignis
credendus est*). Read in Gardner's edition of the English of 1608
(`gardnerGregoryDialogues`), pp. 232–234, and in the Latin of PL 77. -/
@[bib_entry] def gregoryDialogues : BibEntry := .ancientWork
  { core :=
      { key := "gregory-dialogues-593"
      , role := .witness
      , contributors := { authors := [.single "Gregory the Great"] }
      , title := "Dialogues" }
  , originalTitle := some "Dialogi"
  , composed := some { value := 593, approximate := true }
  , editionUsed := some "gardner-gregory-dialogues-1911" }

/-- *The Dialogues of Saint Gregory*, the English translation of 1608 by "P.
W.", re-edited by Edmund G. Gardner, London, Philip Lee Warner, 1911, as the
title page reads in the Internet Archive's scan. Published without an ISBN. -/
@[bib_entry] def gardnerGregoryDialogues : BibEntry := .book
  { core :=
      { key := "gardner-gregory-dialogues-1911"
      , role := .witness
      , contributors :=
          { authors := [.single "Gregory the Great"]
          , editors := [.person "Edmund G." "Gardner"] }
      , title := "The Dialogues of Saint Gregory"
      , year := some { value := 1911 }
      , identifiers :=
          [ .url "https://archive.org/details/dialoguesofsaint00greg" (some "2026-11-27") ] }
  , publisher := "Philip Lee Warner"
  , place := some "London" }

/-- Tertullian, *De corona* 3, on the customs the church kept without a written
command: "As often as the anniversary comes round, we make offerings for the
dead as birthday honours" (ANF 3, p. 94). Written about 211. -/
@[bib_entry] def tertullianDeCorona : BibEntry := .ancientWork
  { core :=
      { key := "tertullian-de-corona-211"
      , role := .witness
      , contributors := { authors := [.single "Tertullian"] }
      , title := "The Chaplet" }
  , originalTitle := some "De corona militis"
  , composed := some { value := 211, approximate := true }
  , editionUsed := some "roberts-ante-nicene-fathers-3-1885" }

/-- Augustine's *Enchiridion*, written about 421. In ch. 68 he reads the fire of
1 Corinthians 3:15 of this life, and in ch. 69 he leaves a cleansing fire after
death an open question (NPNF1 3, pp. 259–260). -/
@[bib_entry] def augustineEnchiridion : BibEntry := .ancientWork
  { core :=
      { key := "augustine-enchiridion-421"
      , role := .witness
      , contributors := { authors := [.single "Augustine of Hippo"] }
      , title := "The Enchiridion" }
  , originalTitle := some "Enchiridion de fide, spe et caritate"
  , composed := some { value := 421, approximate := true }
  , editionUsed := some "schaff-nicene-post-nicene-fathers-1-3-1887" }

/-- The third part of Aquinas's *Summa theologiae*, which Weisheipl's catalogue
dates to Naples, from September 1272 to December 1273, where the work breaks
off in the treatise on penance (q. 90 a. 4). Question 86, article 4, holds that
when guilt is pardoned "a debt of some temporal punishment may yet remain".
Read in the Dominican translation (`aquinasSumma`). -/
@[bib_entry] def aquinasTertiaPars : BibEntry := .ancientWork
  { core :=
      { key := "aquinas-summa-tertia-pars-1273"
      , role := .witness
      , contributors := { authors := [.person "Thomas" "Aquinas"] }
      , title := "Summa Theologiae, Third Part" }
  , originalTitle := some "Summa theologiae, tertia pars"
  , composed := some { value := 1273, approximate := true }
  , editionUsed := some "aquinas-summa-1920" }

/-- Denzinger's *Enchiridion symbolorum*, in the English read at
patristica.net, which prints each paragraph under Denzinger's older number,
with the Latin and the Denzinger–Hünermann number on the site's Latin pages.
The site does not name its translator, so no printed edition or page is cited:
the library cites the paragraph number. -/
@[bib_entry] def denzingerPatristica : BibEntry := .webPage
  { core :=
      { key := "denzinger-enchiridion-patristica"
      , role := .authority
      , contributors := { editors := [.person "Heinrich" "Denzinger"] }
      , title := "Enchiridion symbolorum"
      , identifiers := [.url "https://patristica.net/denzinger" (some "2026-11-27")] }
  , site := some "patristica.net" }

/-- Clement VI's bull of jubilee *Unigenitus Dei Filius*, of January 1343, on the
treasure of the church: Christ "poured out not a little drop of blood, which
however on account of union with the Word would have been sufficient for the
redemption of the whole human race, but copiously", and the treasure "He has
committed to be dispensed" through Peter and his successors "for ... remission
of temporal punishment due to sins" (Denzinger 550–552; DH 1025–1027). The
English heading dates it 25 January, the Latin 27 January. -/
@[bib_entry] def clementUnigenitus : BibEntry := .ancientWork
  { core :=
      { key := "clement-vi-unigenitus-1343"
      , role := .authority
      , contributors := { authors := [.single "Clement VI"] }
      , title := "Unigenitus Dei Filius" }
  , composed := some { value := 1343 }
  , editionUsed := some "denzinger-enchiridion-patristica" }

/-- The decree of union with the Greeks, *Laetentur caeli*, read at the Council
of Florence's sixth session, 6 July 1439. Its sentence on purgatory: "if truly
penitent people die in the love of God before they have made satisfaction for
acts and omissions by worthy fruits of repentance, their souls are cleansed
after death by cleansing pains". Quoted in Tanner's translation, as
Papal Encyclicals Online reproduces it (read 2026-11-27); the decree falls on
Tanner's pp. 520–528 by his own introduction, and the sentence's page was not
seen. Denzinger 693; DH 1304. -/
@[bib_entry] def florenceLaetentur : BibEntry := .ancientWork
  { core :=
      { key := "florence-laetentur-caeli-1439"
      , role := .authority
      , contributors := { authors := [.corporate "Council of Florence"] }
      , title := "Laetentur caeli: Decree of Union with the Greeks" }
  , composed := some { value := 1439 }
  , editionUsed := some "tanner-decrees-1990" }

/-- *Works of Martin Luther*, volume 1, Philadelphia, A. J. Holman, 1915, with
the Ninety-Five Theses translated by C. M. Jacobs (pp. 29–38) and the letter to
Staupitz that went with the *Resolutions* (pp. 39–43). Read in the Internet
Archive's scan; Project Gutenberg's EBook #31604 is the same volume. Published
without an ISBN. -/
@[bib_entry] def worksOfLuther1 : BibEntry := .book
  { core :=
      { key := "works-of-martin-luther-1-1915"
      , role := .witness
      , contributors := { authors := [.person "Martin" "Luther"] }
      , title := "Works of Martin Luther"
      , year := some { value := 1915 }
      , identifiers :=
          [ .url "https://archive.org/details/worksofmartinlut01luth" (some "2026-11-27") ] }
  , publisher := "A. J. Holman"
  , place := some "Philadelphia"
  , volume := some "1" }

/-- Luther's *Disputation on the Power and Efficacy of Indulgences*, the
Ninety-Five Theses of October 1517. Read in Jacobs's translation
(`worksOfLuther1`, pp. 29–38). -/
@[bib_entry] def lutherNinetyFiveTheses : BibEntry := .ancientWork
  { core :=
      { key := "luther-ninety-five-theses-1517"
      , role := .witness
      , contributors := { authors := [.person "Martin" "Luther"] }
      , title := "Disputation on the Power and Efficacy of Indulgences" }
  , originalTitle := some "Disputatio pro declaratione virtutis indulgentiarum"
  , composed := some { value := 1517 }
  , editionUsed := some "works-of-martin-luther-1-1915" }

/-- Luther's letter to John Staupitz, sent with the *Resolutions* on the theses,
dated "Wittenberg, Day of the Holy Trinity, MDXVIII". He writes that the Greek
*metanoia*, "repentance", is "a 'coming to one's senses'", and that *poenitentiam
agere*, "to do penance", indicates "an action, rather than a change of heart"
(`worksOfLuther1`, pp. 40–41). -/
@[bib_entry] def lutherToStaupitz : BibEntry := .ancientWork
  { core :=
      { key := "luther-letter-to-staupitz-1518"
      , role := .witness
      , contributors := { authors := [.person "Martin" "Luther"] }
      , title := "Letter to John Staupitz Accompanying the Resolutions" }
  , composed := some { value := 1518 }
  , editionUsed := some "works-of-martin-luther-1-1915" }

/-- Leo X's decretal *Cum postquam*, sent to the legate Cajetan on 9 November
1518, which defines that the pope, "by the power of the keys", grants
indulgences "from the superabundant merits of Christ and the saints", to the
living and, "by means of suffrage", to the dead (Denzinger 740a; DH
1447–1448). -/
@[bib_entry] def leoCumPostquam : BibEntry := .ancientWork
  { core :=
      { key := "leo-x-cum-postquam-1518"
      , role := .authority
      , contributors := { authors := [.single "Leo X"] }
      , title := "Cum postquam" }
  , composed := some { value := 1518 }
  , editionUsed := some "denzinger-enchiridion-patristica" }

/-- Project Gutenberg's text of Newman's *Essay on the Development of Christian
Doctrine*, EBook #35110, transcribed from the "Sixth edition" printed by the
University of Notre Dame Press, which is the text Newman revised in 1878 (its
"Preface to the edition of 1878"). The page numbers cited are those the
transcription keeps in its notes. -/
@[bib_entry] def newmanDevelopmentGutenberg : BibEntry := .webPage
  { core :=
      { key := "newman-development-gutenberg-35110"
      , role := .witness
      , contributors := { authors := [.person "John Henry" "Newman"] }
      , title := "An Essay on the Development of Christian Doctrine"
      , identifiers := [.url "https://www.gutenberg.org/ebooks/35110" (some "2026-11-27")] }
  , site := some "Project Gutenberg" }

/-- Newman's *Essay on the Development of Christian Doctrine* in the text he
revised in 1878, dated by that revision, and read in Project Gutenberg's
transcription (`newmanDevelopmentGutenberg`). -/
@[bib_entry] def newmanDevelopment1878 : BibEntry := .ancientWork
  { core :=
      { key := "newman-development-1878"
      , role := .witness
      , contributors := { authors := [.person "John Henry" "Newman"] }
      , title := "An Essay on the Development of Christian Doctrine (revised text)" }
  , composed := some { value := 1878 }
  , editionUsed := some "newman-development-gutenberg-35110" }

/-- Craig's Defenders lecture setting out the views of justification (Series 3,
"Doctrine of Salvation", part 12): the Reformers' verdict, Trent's chapters 7
and 10 and canon 24, and Craig's summary that on the Reformers' view
justification "is not a process". Read whole on the publisher's site. -/
@[bib_entry] def craigDefendersSalvation12 : BibEntry := .webPage
  { core :=
      { key := "craig-defenders-salvation-12-2020"
      , role := .scholarship
      , contributors := { authors := [.person "William Lane" "Craig"] }
      , title := "Doctrine of Salvation (Part 12): Different Views of Justification"
      , year := some { value := 2020 }
      , note := some "Defenders Podcast, Series 3; transcript dated 21 October 2020."
      , identifiers :=
          [.url ("https://www.reasonablefaith.org/podcasts/defenders-podcast-series-3/s3-/" ++
            "doctrine-of-salvation-part-12/") (some "2026-12-10")] }
  , site := some "Reasonable Faith" }

/-- William Lane Craig's Defenders class on justification, in six transcribed
lectures of autumn 2020 (Series 3, "Doctrine of Salvation", parts 12 to 17). This
is part 13: the Reformers read justification as a verdict, its opposite is
condemnation, and a pardon is not a legal fiction. Read whole on the publisher's
site. -/
@[bib_entry] def craigDefendersSalvation13 : BibEntry := .webPage
  { core :=
      { key := "craig-defenders-salvation-13-2020"
      , role := .scholarship
      , contributors := { authors := [.person "William Lane" "Craig"] }
      , title := "Doctrine of Salvation (Part 13): Assessment of Competing Views of Justification"
      , year := some { value := 2020 }
      , note := some "Defenders Podcast, Series 3; transcript dated 28 October 2020."
      , identifiers :=
          [.url ("https://www.reasonablefaith.org/podcasts/defenders-podcast-series-3/s3-/" ++
            "doctrine-of-salvation-part-13/") (some "2026-12-10")] }
  , site := some "Reasonable Faith" }

/-- Craig's Defenders lecture on the New Perspective on Paul (Series 3, "Doctrine
of Salvation", part 14): Sanders's covenantal nomism, and Craig's argument that
good works are a necessary condition of salvation "in a logical sense" without
being its instrumental cause. Read whole on the publisher's site. -/
@[bib_entry] def craigDefendersSalvation14 : BibEntry := .webPage
  { core :=
      { key := "craig-defenders-salvation-14-2020"
      , role := .scholarship
      , contributors := { authors := [.person "William Lane" "Craig"] }
      , title := "Doctrine of Salvation (Part 14): The New Perspective on Paul"
      , year := some { value := 2020 }
      , note := some "Defenders Podcast, Series 3; transcript dated 5 November 2020."
      , identifiers :=
          [.url ("https://www.reasonablefaith.org/podcasts/defenders-podcast-series-3/s3-/" ++
            "doctrine-of-salvation-part-14/") (some "2026-12-10")] }
  , site := some "Reasonable Faith" }

/-- Craig's Defenders lecture on the grounds, means and results of justification
(Series 3, "Doctrine of Salvation", part 17): grounded in God's mercy and Christ's
atoning death, received by faith as its means. Read whole on the publisher's
site. -/
@[bib_entry] def craigDefendersSalvation17 : BibEntry := .webPage
  { core :=
      { key := "craig-defenders-salvation-17-2020"
      , role := .scholarship
      , contributors := { authors := [.person "William Lane" "Craig"] }
      , title := "Doctrine of Salvation (Part 17): The Grounds, Means, and Results of Justification"
      , year := some { value := 2020 }
      , note := some "Defenders Podcast, Series 3; transcript dated 25 November 2020."
      , identifiers :=
          [.url ("https://www.reasonablefaith.org/podcasts/defenders-podcast-series-3/s3-/" ++
            "doctrine-of-salvation-part-17/") (some "2026-12-10")] }
  , site := some "Reasonable Faith" }

/-- Gavin Ortlund's case for Protestantism. Chapter 4 sets out justification by
faith alone (pp. 60–65). The pages have not been seen here: what is quoted from
them is quoted as two reviewers print it, Louis Markos in *Credo* and Mark
Powell in *Australian Presbyterian*, and each such quotation says so. -/
@[bib_entry] def ortlundWhatItMeansToBeProtestant : BibEntry := .book
  { core :=
      { key := "ortlund-what-it-means-to-be-protestant-2024"
      , role := .scholarship
      , contributors := { authors := [.person "Gavin" "Ortlund"] }
      , title := "What It Means to Be Protestant"
      , subtitle := some "The Case for an Always-Reforming Church"
      , year := some { value := 2024 }
      , identifiers := [.isbn "9780310156321"]
      , note := some ("Pages 60, 61 and 65 quoted as printed in the reviews by Louis Markos " ++
          "(Credo, 2 April 2025) and Mark Powell (Australian Presbyterian, 22 May 2025).") }
  , publisher := "Zondervan"
  , place := some "Grand Rapids" }

/-- Gavin Ortlund, interviewed by his publisher on *What It Means to Be
Protestant*, in his own words: Protestants hold good works necessary, and deny
that they are instrumental in being made right with God. -/
@[bib_entry] def ortlundZondervanInterview : BibEntry := .webPage
  { core :=
      { key := "ortlund-zondervan-interview-2024"
      , role := .scholarship
      , contributors := { authors := [.person "Gavin" "Ortlund"] }
      , title := "An Interview with Gavin Ortlund, Author of What It Means to Be Protestant"
      , year := some { value := 2024 }
      , note := some "Zondervan Academic blog, published 5 September 2024."
      , identifiers :=
          [.url ("https://zondervanacademic.com/blog/" ++
            "an-interview-with-gavin-ortlund-author-of-what-it-means-to-be-protestant")
            (some "2026-12-10")] }
  , site := some "Zondervan Academic" }

/-- Louis Markos's review of Ortlund's *What It Means to Be Protestant*, which
quotes chapter 4 on justification with its pages (60, 61). -/
@[bib_entry] def markosReviewOfOrtlund : BibEntry := .webPage
  { core :=
      { key := "markos-ortlund-review-2025"
      , role := .scholarship
      , contributors := { authors := [.person "Louis" "Markos"] }
      , title := "Gavin Ortlund's Case for Protestantism"
      , year := some { value := 2025 }
      , note := some "Credo Magazine, vol. 16, no. 1, 2 April 2025."
      , identifiers :=
          [.url "https://credomag.com/article/gavin-ortlunds-case-for-protestantism/"
            (some "2026-12-10")] }
  , site := some "Credo Magazine" }

/-- Bob Wilkin, of the Grace Evangelical Society, defending Zane Hodges's account
of the saving message: justification by faith alone, never lost, with no
guarantee that good works or growth follow. The "Free Grace" reading, cited here
because it grants that the believer is justified by faith and stays so, and
denies that works must follow. -/
@[bib_entry] def wilkinHodgesSavingMessage2 : BibEntry := .webPage
  { core :=
      { key := "wilkin-hodges-saving-message-2-2023"
      , role := .scholarship
      , contributors := { authors := [.person "Bob" "Wilkin"] }
      , title := ("Was Zane Hodges's View of the Saving Message Misguided, Anemic, " ++
          "Inconsistent, and Evasive? Part 2")
      , year := some { value := 2023 }
      , note := some "Grace Evangelical Society blog, 23 March 2023."
      , identifiers :=
          [.url ("https://faithalone.org/blog/was-zane-hodgess-view-of-the-saving-message-" ++
            "misguided-anemic-inconsistent-and-evasive-part-2/") (some "2026-12-10")] }
  , site := some "Grace Evangelical Society" }

derive_bib_registry registry

/-- **The arguments' bibliography**: the library's entries and the arguments'
own, which is what an argument may cite and what the documentation publishes. -/
def bibliography : List BibEntry := Testimony.Bib.registry ++ registry

/-- Every citation key in the bibliography. -/
def bibliographyKeys : List CiteKey := bibliography.map BibEntry.key

-- The library's invariants, over the two registries together: no key is used
-- twice, every key is well formed, and every edition an ancient work names is an
-- entry of one or the other.
#guard !registry.isEmpty
#guard bibliographyKeys.eraseDups.length == bibliographyKeys.length
#guard bibliographyKeys.all keyWellFormed
#guard bibliography.all fun e => e.editionUsed.all bibliographyKeys.contains

end TestimonyArguments
