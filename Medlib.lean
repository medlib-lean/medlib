import D2cc
import RepeatedDosing
import LQ

/-!
# Medlib

Root module of Medlib, a Lean 4 library of machine-checked results from medicine
(in the spirit of Mathlib, Physlib and CSLib). `import Medlib` brings in everything below.

Standard for every result in the library: complete proofs only, and each theorem may depend
only on the axioms `propext`, `Classical.choice` and `Quot.sound`. Continuous integration checks
this on every push (see `scripts/` and `.github/workflows/ci.yml`).

## Contents

Only fields where mathematics is central are listed. A new field gets its own heading here
once it has at least one checked result.

### Radiation oncology
Dose calculation and dose-response models (e.g. the linear-quadratic model).
* `D2cc` (package `d2cc-lean`, Zenodo DOI 10.5281/zenodo.24688210):
  when summing per-fraction D2cc / M2cc gives a conservative estimate of the cumulative
  organ-at-risk dose in image-guided brachytherapy (voxel model).
  Namespaces `D2cc` and `D2cc.Witnesses`.
* `LQ` (package `lq-model-lean`, Zenodo DOI 10.5281/zenodo.24781626):
  the arithmetic of the linear-quadratic model without time factors: BED and EQD2,
  conversion between fractionation schedules, dependence on α/β, cumulative and fixed-fraction
  schedules, therapeutic ratio, hotspots in hypofractionation, and recovering α/β from two
  isoeffective schedules.
  Namespaces `LQ` and `LQ.Witnesses`.

### Pharmacokinetics
Drug concentration models (compartment models, repeated dosing).
* `RepeatedDosing` (package `repeated-dosing-lean`, Zenodo DOI 10.5281/zenodo.24707475):
  accumulation and steady state in repeated intravenous bolus dosing (one-compartment model,
  linear elimination), derived from the superposition of single doses: rise of peaks and troughs
  to steady state, fraction of steady state after n doses (independent of the dose), the
  accumulation factor 1/(1 - e^(-kτ)), the loading dose, the peak-to-trough ratio, dose changes;
  also constant-rate infusion and, as a contrast, Michaelis-Menten elimination.
  Namespaces `RepeatedDosing` and `RepeatedDosing.Witnesses`.

### Epidemiology and statistics
Diagnostic accuracy (sensitivity, specificity, Bayes' theorem), evidence-based medicine,
and epidemic models (e.g. SIR).
* Planned. Nothing yet.
-/
