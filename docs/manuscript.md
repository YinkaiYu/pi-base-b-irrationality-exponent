# Writing and reviewing the manuscript

[main.tex](../paper/main.tex) contains the question, the interpolation input and the common-divisor lemma. [conclusion.tex](../paper/conclusion.tex) completes the parameter argument, proves the applications and holds the bibliography. Read them in that order.

## A reader's path through the proof

1. **Start with rounding.** The nearest integer to $b^n\pi$ already gives an error of at most $1/(2b^n)$. The theorem excludes a fixed improvement in the exponent infinitely often. Fix the base before choosing the threshold and say that the numerator need not be coprime to it.
2. **Explain why an interpolation minor appears.** Exceptionally close approximants would produce a nonzero determinant that analysis forces to be small. Explain the roles of the rows and columns before displaying their multi-indices. The separated-weight interpolation theorem supplies nonvanishing. Identify its hypotheses, including the order in which the weights may be selected.
3. **Show the original arithmetic step in full.** After denominators are cleared, every row is a sum of integer vectors with labels. Equal labels give equal vector rows, hence zero determinant. There are too few labels of low weight to fill a surviving term. Show where the common base enters, how the least power survives summation, and how undoing the row scaling cancels the row cost.
4. **Close both analytic alternatives.** Keep the gain and loss in the same normalization. Show why the parameter interval is nonempty for every exponent above one. Choose the dimension before the approximation scales. Take the polynomial-degree limit only after these choices are fixed.
5. **Let each application earn its place.** For smooth denominators the covering base varies over a *finite* list. This is why individual thresholds suffice. For convergents, write down the inverse-square error and apply the smooth bound. For binary digits, identify exactly how a gap between successive ones creates a good truncation.

## Editorial practice

A useful model for a mathematical exposition is to give the simplest calculation that reveals the mechanism, state a lemma at the point it becomes necessary, and follow its proof with the consequence the reader was waiting for. Aim for that clarity in the spirit of the writing of Yu Deng. Use original prose.

Introduce a symbol when it will save the reader work over several lines. If it appears only once, try writing the quantity itself. Define a symbol before first use and distinguish strict inequalities, limiting assertions and uniformity. Replace internal vocabulary with the actual mathematical object. Prefer direct affirmative sentences. Use colons and semicolons sparingly. Read each transition as someone encountering the paper for the first time.

## Review a changed proof on paper

Cover the formalization section and read the argument sequentially. For each imported result, locate the exact statement, match its variables and verify each hypothesis. For a modified estimate, derive the modification even if the source proves a nearby case. In particular, explain which analytic steps use only positivity of the proposed exponent and why the truncation error fits the final budget. Reopen a gap as a mathematical question until a derivation or a matching citation closes it. Use the [verification guide](verification.md) after this review.
