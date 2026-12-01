#!/usr/bin/env bash

set -euo pipefail

if [[ $# -ne 1 || ! $1 =~ ^([1-9]|1[0-9]|2[0-5])$ ]]; then
    echo "Usage: $0 <day number: 1-25>" >&2
    exit 1
fi

day_number=$(printf "%02d" "$1")
day_number_int=$((10#$day_number))
day_directory="Sources/Day${day_number}"
day_file="${day_directory}/Day${day_number}.swift"
input_file="${day_directory}/Day${day_number}+Input.swift"

if [[ -e "$day_directory" ]]; then
    echo "Day ${day_number_int} already exists." >&2
    exit 1
fi

mkdir -p "$day_directory"

cat > "$day_file" <<EOF
public struct Day${day_number} {
    func solve(example: Bool = false) -> String {
        let input = processInput(example: example)
        // Solution here.
        return input
    }

    private func processInput(example: Bool) -> String {
        example ? Self.exampleInput : Self.input
    }
}
EOF

cat > "$input_file" <<EOF
extension Day${day_number} {
    static let exampleInput = ""

    static let input = """
    """
}
EOF

cat >> Tests/AdventOfCodeTests.swift <<EOF

final class Day${day_number}Tests: XCTestCase {
    private let day = Day${day_number}()

    func testExample() {
        XCTAssertEqual(day.solve(example: true), "")
    }

    func testInput() {
        XCTAssertEqual(day.solve(), "")
    }
}
EOF

# Add the day to the command-line runner, immediately before its marker.
temporary_file=$(mktemp)
trap 'rm -f "$temporary_file"' EXIT
awk -v case_entry="    case ${day_number_int}:\n        print(Day${day_number}().solve())\n" '
    /    \/\/ setup_day\.sh inserts new cases here\./ { print case_entry }
    { print }
' Sources/main.swift > "$temporary_file"
mv "$temporary_file" Sources/main.swift

echo "Created Day${day_number}. Run it with: swift run AdventOfCode2025 ${day_number_int}"
