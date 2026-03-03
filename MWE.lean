import VersoManual

open Verso.Genre Manual
open Verso.Genre.Manual.InlineLean

/-! ## Reference definitions for MWE -/

-- Bug 1: "et al" missing space (>3 authors)
def manyAuthors : InProceedings where
  title := inlines!"A Paper With Many Authors"
  authors := #[inlines!"Alice Smith", inlines!"Bob Jones",
               inlines!"Carol White", inlines!"Dave Brown"]
  year := 2025
  booktitle := inlines!"Proc. Example 2025"

-- Bug 2-4: Article formatting (journal+volume spacing, number+pp, double period)
def exArticle : Article where
  title := inlines!"An Example Article"
  authors := #[inlines!"Alice Smith", inlines!"Bob Jones"]
  year := 2024
  journal := inlines!"Proc. ACM Program. Lang."  -- trailing period triggers bug 4
  month := none
  volume := inlines!"8"
  number := inlines!"ICFP"
  pages := some (100, 150)

-- For comparison: Article without trailing period
def exArticle2 : Article where
  title := inlines!"Another Article"
  authors := #[inlines!"Carol White"]
  year := 2023
  journal := inlines!"Journal of Automated Reasoning"
  month := none
  volume := inlines!"61"
  number := inlines!"1"
  pages := some (42, 99)

-- Bug 6: many-author reference with long text for sidenote overflow
def longCite : InProceedings where
  title := inlines!"A Very Long Title That Will Demonstrate How Sidenotes Can Overflow the Right Margin"
  authors := #[inlines!"Alpha Author", inlines!"Beta Author",
               inlines!"Gamma Author", inlines!"Delta Author",
               inlines!"Epsilon Author"]
  year := 2026
  booktitle := inlines!"Proceedings of the International Conference on Very Long Conference Names 2026, LNCS 99999"

#doc (Manual) "Verso Citation MWE" =>
%%%
tag := "mwe"
%%%

This document demonstrates several citation rendering bugs.

# Bug 1: Missing space before "et al"

When a reference has more than 3 authors, the inline citation
renders the first author's last name immediately followed by
"et al" with no space.

Parenthetical: {citep manyAuthors}[].
Textual: {citet manyAuthors}[].

Expected: "Smith et al." but got "Smithet al".

# Bugs 2--4: Article citation formatting

The Article citation format has several issues with spacing
and punctuation.

{citep exArticle}[] demonstrates:

* *Bug 2*: No space between journal name and volume number
* *Bug 3*: The `number` field runs directly into "pp." with no separator
* *Bug 4*: The journal name "Proc. ACM Program. Lang." already ends
  with a period, but Verso adds another, producing a double period

Compare with {citep exArticle2}[] which uses a journal name
without a trailing period.

# Bug 6: Sidenote overflow

At wide viewports (1200px+), sidenotes with long content overflow
the right margin. This reference {citep longCite}[] has
a long title and many authors that will be clipped.
