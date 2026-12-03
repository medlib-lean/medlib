#!/usr/bin/env python3
"""Axiom check for Medlib (run by CI).

Usage:
  check_axioms.py make  THEOREMS.txt AUDIT.lean   # write `#print axioms` for each theorem
  check_axioms.py check THEOREMS.txt OUTPUT.txt   # read the output of `lean AUDIT.lean`

`check` fails unless every listed theorem has a `#print axioms` answer and every answer uses
only propext, Classical.choice and Quot.sound.
"""
import re
import sys

ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def read_names(path):
    with open(path, encoding="utf-8") as f:
        names = [line.strip() for line in f if line.strip()]
    if not names:
        sys.exit("no theorem names in " + path)
    return names


def make(names_path, audit_path):
    names = read_names(names_path)
    with open(audit_path, "w", encoding="utf-8") as f:
        f.write("import Medlib\n\n")
        for n in names:
            f.write(f"#print axioms {n}\n")
    print(f"wrote {len(names)} `#print axioms` commands to {audit_path}")


def check(names_path, output_path):
    names = read_names(names_path)
    with open(output_path, encoding="utf-8") as f:
        text = f.read()
    if re.search(r"\berror\b", text):
        sys.exit("lean reported an error:\n" + text[:5000])
    pat = re.compile(
        r"'(.+?)' (?:depends on axioms: \[(.*?)\]|does not depend on any axioms)", re.S
    )
    answers = []
    bad = []
    for m in pat.finditer(text):
        name = m.group(1)
        axs = [a.strip() for a in (m.group(2) or "").replace("\n", " ").split(",") if a.strip()]
        answers.append(name)
        other = [a for a in axs if a not in ALLOWED]
        if other:
            bad.append((name, other))
    if len(answers) != len(names):
        sys.exit(f"expected {len(names)} `#print axioms` answers, found {len(answers)}")
    if bad:
        for name, other in bad:
            print(f"BAD: {name} uses {', '.join(other)}")
        sys.exit(f"{len(bad)} theorem(s) use axioms other than {sorted(ALLOWED)}")
    print(f"{len(answers)} theorems checked: each uses at most propext, Classical.choice, Quot.sound")


if __name__ == "__main__":
    if len(sys.argv) != 4 or sys.argv[1] not in ("make", "check"):
        sys.exit(__doc__)
    (make if sys.argv[1] == "make" else check)(sys.argv[2], sys.argv[3])
