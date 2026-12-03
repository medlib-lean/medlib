import D2cc

/-!
# Medlib

Root module of Medlib, a Lean 4 library of machine-checked results from medicine
(in the spirit of Mathlib, Physlib and CSLib). `import Medlib` brings in everything below.

Standard for every result in the library: complete proofs only, and each theorem may depend
only on the axioms `propext`, `Classical.choice` and `Quot.sound`. Continuous integration checks
this on every push (see `scripts/` and `.github/workflows/ci.yml`).

## Contents

### Radiation oncology
* `D2cc` (package `d2cc-lean`, Zenodo DOI 10.5281/zenodo.24688210):
  when summing per-fraction D2cc / M2cc gives a conservative estimate of the cumulative
  organ-at-risk dose in image-guided brachytherapy (voxel model).
  Namespaces `D2cc` and `D2cc.Witnesses`.

### Diagnosis and evidence-based medicine
* Planned. Nothing yet.

### Pharmacokinetics
* Planned. Nothing yet.
-/
