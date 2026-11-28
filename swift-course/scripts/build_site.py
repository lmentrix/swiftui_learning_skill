#!/usr/bin/env python3
"""Build the course website: docs/index.html at the repository root.

Reads Lessons/*.md, Sources/Exercises/*.swift and Solutions/*.swift and
writes one self-contained HTML page (GitHub Pages serves it from /docs).

    pip install markdown
    python3 swift-course/scripts/build_site.py
"""
import html
import json
import pathlib
import re

import markdown

course = pathlib.Path(__file__).resolve().parent.parent
out = course.parent / "docs" / "index.html"
template = (course / "scripts" / "site_template.html").read_text()

LEVELS = {
    range(1, 5): "Foundations",
    range(5, 8): "Logic and functions",
    range(8, 12): "Modelling with types",
    range(12, 17): "Robust, modern Swift",
    range(17, 18): "Capstone",
}


def level_of(number):
    return next(name for span, name in LEVELS.items() if number in span)


def strip_solution_markers(source):
    lines = [l for l in source.splitlines() if "SOLUTION-BEGIN" not in l]
    lines = [l for l in lines if "SOLUTION-END" not in l]
    return "\n".join(lines) + "\n"


chapters = []
for lesson in sorted((course / "Lessons").glob("*.md")):
    number = int(lesson.stem[:2])
    text = lesson.read_text()
    first, rest = text.split("\n", 1)
    title = re.sub(r"^#\s*\d+\s*·\s*", "", first).strip()
    # Drop the "Exercises: … · Check: …" line; the page shows its own.
    rest = re.sub(r"^\*\*Exercises:\*\*.*\n", "", rest.lstrip("\n"), count=1)
    rest = rest.replace("<details>", '<details markdown="1">')
    body = markdown.markdown(rest, extensions=["fenced_code", "tables", "md_in_html"])
    body = body.replace('<code class="language-swift">', '<code class="language-swift">')

    exercise = next((course / "Sources" / "Exercises").glob(f"Chapter{number:02d}_*.swift"))
    solution = course / "Solutions" / exercise.name
    plain_title = re.sub(r"`", "", title)
    chapters.append({
        "number": number,
        "slug": f"ch-{number:02d}",
        "title": plain_title,
        "short": plain_title.split(":")[0],
        "level": level_of(number),
        "lesson": body,
        "file": f"Sources/Exercises/{exercise.name}",
        "exercise": exercise.read_text(),
        "solution": strip_solution_markers(solution.read_text()),
        "todos": exercise.read_text().count("// TODO"),
    })

tests = sum(f.read_text().count("@Test") for f in (course / "Tests" / "ExercisesTests").glob("*.swift"))
data = json.dumps({"chapters": chapters, "tests": tests}, ensure_ascii=False)
data = data.replace("</", "<\\/")   # keep "</script>" inside strings from closing the tag

page = template.replace("/*__COURSE_DATA__*/null", data)
page = page.replace("__TEST_COUNT__", str(tests)).replace("__CHAPTER_COUNT__", str(len(chapters)))

# GitHub Pages needs a full document; split the template's head part from its body.
head, body = page.split('<header class="bar">', 1)
document = (
    '<!doctype html>\n<html lang="en">\n<head>\n<meta charset="utf-8">\n'
    '<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">\n'
    + head + '</head>\n<body>\n<header class="bar">' + body + '\n</body>\n</html>\n'
)
out.parent.mkdir(exist_ok=True)
out.write_text(document)
print(f"wrote {out.relative_to(course.parent)} ({len(document) // 1024} KB, {len(chapters)} chapters, {tests} tests)")

# Optional second output: the bare page (no html/head/body) for hosts that add their own skeleton.
import sys
if len(sys.argv) > 1:
    pathlib.Path(sys.argv[1]).write_text(page)
    print(f"wrote {sys.argv[1]}")
