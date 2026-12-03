# Contributing to Medlib

Thank you for your interest.

Medlib is maintained by Takashi Ogawa, and all current content is his. **Pull requests are not
accepted yet**: the process for outside contributions (review, naming conventions, how medical claims are
checked) is still being prepared.

**Issues are welcome**, for example:

- an error, unclear statement or missing assumption in a theorem or its documentation;
- a build problem;
- a suggestion for a medical result that could be stated and proved in Lean.

## Standard (for when contributions open)

Every theorem must have a complete proof (no `sorry`, no `admit`) and may depend only on the axioms
`propext`, `Classical.choice` and `Quot.sound`. CI checks both on every push; see the README.
