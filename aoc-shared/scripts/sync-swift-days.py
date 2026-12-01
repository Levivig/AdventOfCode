"""Keep Package.swift targets in sync with Swift day source files."""

import json
import re
import sys
from pathlib import Path

root = Path(sys.argv[1]).resolve()
manifest = root / "Package.swift"
days = [f"{day:02d}" for day in range(1, 26) if (root / f"day{day:02d}/swift/main.swift").is_file()]
source = manifest.read_text()
updated, matches = re.subn(
    r"(?m)^(let days(?:: \[String\])? = )\[.*\]$",
    lambda match: match.group(1) + json.dumps(days),
    source,
)
if matches != 1:
    raise SystemExit("Could not find the days list in Package.swift")
if updated != source:
    manifest.write_text(updated)
