#!/usr/bin/env python3
"""Look for `sorry` / `admit` in Lean source files, outside comments and strings (run by CI).

Usage: check_sorry.py DIR_OR_FILE ...
"""
import pathlib
import re
import sys

WORD = re.compile(r"(?<![\w.'])(sorry|admit)(?![\w'])")


def strip(src):
    """Remove comments (`--`, nested `/- -/`) and string literals, keeping line breaks."""
    out = []
    i, n, depth = 0, len(src), 0
    while i < n:
        if depth > 0:
            if src.startswith("/-", i):
                depth += 1
                i += 2
            elif src.startswith("-/", i):
                depth -= 1
                i += 2
            else:
                if src[i] == "\n":
                    out.append("\n")
                i += 1
        elif src.startswith("/-", i):
            depth = 1
            i += 2
        elif src.startswith("--", i):
            j = src.find("\n", i)
            i = n if j < 0 else j
        elif src[i] == '"':
            i += 1
            while i < n and src[i] != '"':
                if src[i] == "\\":
                    i += 1
                elif src[i] == "\n":
                    out.append("\n")
                i += 1
            i += 1
        else:
            out.append(src[i])
            i += 1
    return "".join(out)


def files(args):
    for a in args:
        p = pathlib.Path(a)
        if p.is_dir():
            yield from sorted(p.rglob("*.lean"))
        elif p.is_file():
            yield p
        else:
            sys.exit(f"not found: {a}")


def main(args):
    if not args:
        sys.exit(__doc__)
    hits, count = [], 0
    for f in files(args):
        count += 1
        code = strip(f.read_text(encoding="utf-8"))
        for ln, line in enumerate(code.split("\n"), 1):
            if WORD.search(line):
                hits.append(f"{f}:{ln}: {line.strip()}")
    if count == 0:
        sys.exit("no Lean files found")
    if hits:
        print("\n".join(hits))
        sys.exit(f"found sorry/admit in {len(hits)} line(s)")
    print(f"{count} Lean files checked: no sorry/admit")


if __name__ == "__main__":
    main(sys.argv[1:])
