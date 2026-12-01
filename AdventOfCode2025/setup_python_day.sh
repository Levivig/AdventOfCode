#!/usr/bin/env bash

set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^([1-9]|1[0-9]|2[0-5])$ ]]; then
    echo "Usage: $0 <day number: 1-25>" >&2
    exit 1
fi

day_number=$(printf "%02d" "$1")
day_number_int=$((10#$day_number))
day_directory="python/day${day_number}"
solution_file="${day_directory}/day${day_number}.py"

if [[ -e "$day_directory" ]]; then
    echo "Python scaffold for day ${day_number_int} already exists." >&2
    exit 1
fi

mkdir -p "$day_directory"

touch "$day_directory/input.txt" "$day_directory/example.txt"

cat > "$solution_file" <<'EOF'
from pathlib import Path


def solve(input_data: str) -> str:
    """Return the answers for both puzzle parts."""
    # Solution here.
    return input_data


def read_input(filename: str) -> str:
    return (Path(__file__).parent / filename).read_text().strip()


if __name__ == "__main__":
    print(solve(read_input("input.txt")))
EOF

echo "Created Python scaffold for day ${day_number_int}. Run it with: python3 ${solution_file}"
