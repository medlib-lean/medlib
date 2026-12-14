# Medlib

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.24827285.svg)](https://doi.org/10.5281/zenodo.24827285)

Medlib is a Lean 4 library of machine-checked results from medicine.
It aims to be for medicine what [Mathlib](https://github.com/leanprover-community/mathlib4) is for
mathematics, and what Physlib and CSLib are for physics and computer science: one place where
precise statements used in clinical work (dose accumulation, diagnostic test accuracy,
pharmacokinetics, ...) are stated in Lean and proved, so that they can be reused and cited.

**Status:** early. Medlib is maintained by Takashi Ogawa (radiation oncologist), and all current
content is his: it collects his published Lean developments as they are. Issues and discussion are
welcome; a process for outside contributions (review, naming, how medical claims are sourced) is
being prepared (see [CONTRIBUTING.md](CONTRIBUTING.md)).

## What is in it

`import Medlib` brings in everything below.

| Field | Library | What it proves | Archived version |
|---|---|---|---|
| Radiation oncology | [`d2cc-lean`](https://github.com/takashi-ogawa-md/d2cc-lean) (`import D2cc`) | When adding per-fraction D2cc / M2cc gives a conservative estimate of the cumulative organ-at-risk dose in image-guided brachytherapy (voxel model) | [10.5281/zenodo.24688210](https://doi.org/10.5281/zenodo.24688210) |
| Radiation oncology | [`lq-model-lean`](https://github.com/takashi-ogawa-md/lq-model-lean) (`import LQ`) | Arithmetic of the linear-quadratic model without time factors: BED and EQD2, converting between fractionation schedules, dependence on α/β, cumulative and fixed-fraction schedules, therapeutic ratio, hotspots in hypofractionation, recovering α/β from two isoeffective schedules | [10.5281/zenodo.24781626](https://doi.org/10.5281/zenodo.24781626) |
| Radiation oncology | [`lq-extensions-lean`](https://github.com/takashi-ogawa-md/lq-extensions-lean) (`import LQExt`) | Extensions of the linear-quadratic model, built on `lq-model-lean`: the acute LQ secant slope compared with the low-dose slope (a simplified DDREF-type factor, also for α/β in an interval), the α/β back-calculated from two schedules when α varies between patients compared with the weighted mean α/β, bounds, monotonicity and limits of LQ-type RBE with a closed-form condition for RBE ≤ 1.1 in the McNamara model, the difference between the LQ and the tangent-matched LQ-L BED | [10.5281/zenodo.25169697](https://doi.org/10.5281/zenodo.25169697) |
| Pharmacokinetics | [`repeated-dosing-lean`](https://github.com/takashi-ogawa-md/repeated-dosing-lean) (`import RepeatedDosing`) | Accumulation and steady state in repeated intravenous bolus dosing (one-compartment model, linear elimination): peaks and troughs rising to steady state, fraction of steady state after n doses, accumulation factor, loading dose, peak-to-trough ratio, dose changes; also constant-rate infusion and Michaelis–Menten elimination | [10.5281/zenodo.24707475](https://doi.org/10.5281/zenodo.24707475) |
| Epidemiology and statistics | [`diagnostic-tests-lean`](https://github.com/takashi-ogawa-md/diagnostic-tests-lean) (`import DiagTest`) | Arithmetic of binary diagnostic tests (prevalence, sensitivity and specificity as real numbers): predictive values, likelihood ratios and Bayes' theorem in odds form, combining two tests in series or in parallel (dependence through covariances, sharp Fréchet bounds), the post-test probability after two positive results and the true likelihood ratio of "both positive", treatment and testing thresholds with net benefit | [10.5281/zenodo.24943269](https://doi.org/10.5281/zenodo.24943269) |

Only fields where mathematics is central are listed. A new field gets its own row once it has
at least one checked result.

Collected libraries are used unchanged, as Lake dependencies pinned to a fixed commit
(`d2cc-lean`: commit `491360f`, its v1.0.0 release; `repeated-dosing-lean`: commit `cd581c3`,
its v1.0.0 release; `lq-model-lean`: commit `a651f28`, its v1.0.0 release; `diagnostic-tests-lean`:
commit `5a2b7c4`, its v0.1.0 release; `lq-extensions-lean`: commit `5ab8450`, its v0.1.0 release). Their own repositories and DOIs stay the
reference for what was published.

## Standard

Every theorem in Medlib, including those of the collected libraries, must meet this standard:

- complete proofs only: no `sorry`, no `admit`;
- each theorem depends on at most the axioms `propext`, `Classical.choice` and `Quot.sound`
  (so no `sorryAx`, no `Lean.ofReduceBool` from `native_decide`, no added axioms).

Continuous integration (GitHub Actions, [`.github/workflows/ci.yml`](.github/workflows/ci.yml))
checks this on every push by building the library, scanning the Lean sources for `sorry`/`admit`,
listing every theorem with a non-internal name (`scripts/ListTheorems.lean`) and running
`#print axioms` on each listed theorem. It fails if any answer contains another axiom
(`scripts/check_axioms.py`).

All statements are about mathematical models. They are not clinical guidance, and they say nothing
about values reported by any particular treatment planning or clinical software.

## Building

Requires [elan](https://github.com/leanprover/elan) (the Lean version is fixed by `lean-toolchain`,
currently `leanprover/lean4:v4.36.0`). Medlib depends on Mathlib through `repeated-dosing-lean`, `lq-model-lean`, `diagnostic-tests-lean` and `lq-extensions-lean`;
download Mathlib's prebuilt files first instead of compiling it:

```sh
lake exe cache get
lake build
```

To use Medlib from another Lake project, add to its `lakefile.toml`:

```toml
[[require]]
name = "medlib"
git = "https://github.com/medlib-lean/medlib"
rev = "main"   # better: a fixed commit
```

## Related work

Other work that checks claims about medical quantities or rules with a proof assistant. The list
is limited to work with a paper, a preprint or an archived release, and is not exhaustive
(as of December 2026; additions welcome).

- **Clinical guidelines.** *When the Specification Is the Risk* (NeurIPS 2026) formalizes oncology
  guideline rules and finds quantifier errors in most of them (code not public).
  https://neurips.cc/virtual/2026/171512
- **Care plans.** *MedLean* checks oncology care plans against guidelines encoded as rules; its 23
  Lean 4 theorems concern the verifier rather than clinical quantities (preprint).
  https://arxiv.org/abs/2612.06157
- **Clinical prediction.** `airway-sparse-lean` proves properties of a logistic model that
  predicts difficult videolaryngoscopic intubation from airway ultrasound, in Lean 4
  (medRxiv preprint). https://doi.org/10.5281/zenodo.22143665
- **Drug dosing.** *Vancomycert* verifies vancomycin dosing calculations in Rocq.
  https://arxiv.org/abs/2606.19532
- **Biomedical formulas.** *K-Lean* states contracts for biomedical formulas (such as eGFR
  and Michaelis–Menten kinetics) in Lean (preprint).
  https://www.researchsquare.com/article/rs-10086537/v1
- **Epidemiology.** An SIR epidemic model verified in Isabelle
  (https://arxiv.org/abs/2605.02474); a paper relating variant growth rates to reproduction
  numbers that reports a Lean check (code not public, https://arxiv.org/abs/2605.30382).
- **General-purpose libraries with medical content.** *ATLAS*, a Lean 4 library built by LLM
  agents (preprint, https://arxiv.org/abs/2605.29955), has since late October 2026 also received
  files on models in biology and medicine (https://github.com/facebookresearch/atlas-lean): an SIR
  epidemic model in late October 2026, and pharmacokinetics and diagnostic tests from November
  2026. Some of these overlap with Medlib (repeated dosing, predictive values, LQ fractionation). The emphasis differs: ATLAS proves, for example,
  optimal LQ fractionation schedules under dose bounds, which Medlib does not treat, while Medlib
  collects rules that clinicians apply, such as loading doses, how PPV depends on prevalence and
  conversions between fractionation schedules.

Medlib differs in scope rather than in kind: its results are general theorems over the real
numbers, each stated with all of its hypotheses, with counterexamples where a common assumption
fails, axiom-checked in continuous integration, and archived with a DOI for each release.

## Citing

To cite Medlib as a whole:

- Ogawa, T. *Medlib: a Lean 4 library of machine-checked results from medicine* (v0.2.0).
  Zenodo, 2026. https://doi.org/10.5281/zenodo.24961327

To cite Medlib without specifying a version, use the concept DOI,
https://doi.org/10.5281/zenodo.24827285 (the badge above), which resolves to the latest published
version.

| Version | Adds | DOI |
|---|---|---|
| 0.2.0 | `diagnostic-tests-lean` (epidemiology and statistics), `lq-extensions-lean` (extensions of the linear-quadratic model) | [10.5281/zenodo.24961327](https://doi.org/10.5281/zenodo.24961327) |
| 0.1.0 | `d2cc-lean`, `lq-model-lean`, `repeated-dosing-lean` | [10.5281/zenodo.24827286](https://doi.org/10.5281/zenodo.24827286) |

When you use particular results, please also cite the library they come from:

- Ogawa, T. *d2cc-lean: Machine-checked proofs on summing per-fraction D2cc in brachytherapy*
  (v1.0.0). Zenodo, 2026. https://doi.org/10.5281/zenodo.24688210
- Ogawa, T. *repeated-dosing-lean: Machine-checked proofs on accumulation and steady state in
  repeated drug dosing* (v1.0.0). Zenodo, 2026. https://doi.org/10.5281/zenodo.24707475
- Ogawa, T. *lq-model-lean: Machine-checked proofs on the arithmetic of the linear-quadratic model
  in radiotherapy* (v1.0.0). Zenodo, 2026. https://doi.org/10.5281/zenodo.24781626
- Ogawa, T. *lq-extensions-lean: Machine-checked proofs on extensions of the linear-quadratic
  model in radiotherapy* (v0.1.0). Zenodo, 2026. https://doi.org/10.5281/zenodo.25169697
- Ogawa, T. *diagnostic-tests-lean: Machine-checked proofs on the arithmetic of binary diagnostic
  tests* (v0.1.0). Zenodo, 2026. https://doi.org/10.5281/zenodo.24943269

See also [CITATION.cff](CITATION.cff).

## License

MIT, see [LICENSE](LICENSE). Collected libraries keep their own licenses (`d2cc-lean`: MIT; `repeated-dosing-lean`: MIT; `lq-model-lean`: MIT; `diagnostic-tests-lean`: Apache-2.0; `lq-extensions-lean`: MIT).

---

（日本語の要約）Medlib は医学の結果を Lean 4 で証明して集めるライブラリです。今は Takashi Ogawa（放射線治療医）が管理し、中身はすべて本人のものです。イシューや議論は歓迎で、外からの寄稿の手順は準備中です。
既存の d2cc-lean・repeated-dosing-lean・lq-model-lean・diagnostic-tests-lean・lq-extensions-lean をそのまま（コミット固定の依存として）読み込んでいます。水準は sorry なし・公理は
propext / Classical.choice / Quot.sound のみで、GitHub Actions で毎回確かめます。
