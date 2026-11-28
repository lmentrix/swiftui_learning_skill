#!/usr/bin/env python3
"""Maintainers only: build Sources/Exercises from Solutions.

In Solutions/*.swift, every answer sits between two marker comments:

    // SOLUTION-BEGIN
    ...answer...
    // SOLUTION-END: <placeholder code>

The answer is replaced by a TODO comment and the placeholder, which must
compile and must not crash, so the tests fail cleanly until solved.
"""
import pathlib
import re
import sys

root = pathlib.Path(__file__).resolve().parent.parent
src, dst = root / "Solutions", root / "Sources" / "Exercises"
begin = re.compile(r"^(\s*)// SOLUTION-BEGIN\s*$")
end = re.compile(r"^\s*// SOLUTION-END:(.*)$")

dst.mkdir(parents=True, exist_ok=True)
for path in sorted(src.glob("*.swift")):
    out, inside, indent = [], False, ""
    for number, line in enumerate(path.read_text().splitlines(), 1):
        if not inside and (m := begin.match(line)):
            inside, indent = True, m.group(1)
        elif inside and (m := end.match(line)):
            inside = False
            placeholder = m.group(1).strip()
            if "TODO" not in placeholder:
                out.append(f"{indent}// TODO: write your code here")
            if placeholder:
                out.append(f"{indent}{placeholder}")
        elif inside:
            continue
        else:
            if "SOLUTION-" in line:
                sys.exit(f"{path.name}:{number}: unbalanced marker")
            out.append(line)
    if inside:
        sys.exit(f"{path.name}: missing SOLUTION-END")
    (dst / path.name).write_text("\n".join(out) + "\n")
    print(f"wrote Sources/Exercises/{path.name}")
