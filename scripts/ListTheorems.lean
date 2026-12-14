import Medlib

/-!
# List the theorems of Medlib

Run with `lake env lean scripts/ListTheorems.lean`.

Prints, one per line, the name of every theorem that comes from a module of Medlib or of one of
the libraries it collects (module name starting with `Medlib`, `D2cc`, `RepeatedDosing`, `LQ`, `DiagTest` or `LQExt`),
except declarations with internal names (`Name.isInternal`, a name component starting with `_`,
e.g. `private` lemmas and `_proof_N` auxiliary lemmas), which are skipped; generated equation
lemmas such as `.eq_1` are listed. The CI turns this list
into `#print axioms` commands (`scripts/check_axioms.py`).

As a second, independent check, the command below also asks the kernel's axiom collector about each
theorem and fails if any of them uses an axiom other than `propext`, `Classical.choice` and
`Quot.sound`.
-/

open Lean Elab Command in
run_cmd do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  let roots : List Name := [`Medlib, `D2cc, `RepeatedDosing, `LQ, `DiagTest, `LQExt]
  let mut names : Array Name := #[]
  let mut bad : Array (Name × Array Name) := #[]
  for (name, info) in env.constants.map₁.toList do
    if name.isInternal then continue
    let some idx := env.getModuleIdxFor? name | continue
    let some mod := env.header.moduleNames[idx.toNat]? | continue
    if !(roots.any (fun r => r.isPrefixOf mod)) then continue
    match info with
    | .thmInfo _ =>
      names := names.push name
      let axs ← liftCoreM (collectAxioms name)
      if axs.any (fun ax => !(allowed.contains ax)) then bad := bad.push (name, axs)
    | _ => pure ()
  if !bad.isEmpty then
    throwError m!"theorems with other axioms: {bad}"
  if names.isEmpty then
    throwError "no theorems found"
  let sorted := names.qsort (fun a b => Name.lt a b)
  for n in sorted do
    IO.println (toString n)
