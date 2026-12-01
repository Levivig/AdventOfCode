#!/bin/bash

day_number=$(printf "%02d" $1)
day_number_int=$((10#$day_number))

mkdir -p Sources/Day$day_number

# Create Sources/DayXX/DayXX.swift with the updated content
cat << EOF > Sources/Day$day_number/Day$day_number.swift
public struct Day$day_number {
    func solve(example: Bool = false) -> String {
        let input = processInput(example: example)
        // Solution here
        return input
    }

    private func processInput(example: Bool = false) -> String {
        let input = example ? Self.exampleInput : Self.input
        return input
    }
}
EOF

# Create Sources/DayXX/DayXX+Input.swift with the extension content
cat << EOF > Sources/Day$day_number/Day$day_number+Input.swift
extension Day$day_number {
    static let exampleInput = ""

    static let input = """
    """
}
EOF

# Append test class at the end of AdventOfCodeTests.swift
cat << EOF >> Tests/AdventOfCodeTests.swift

class Day${day_number}Tests: XCTestCase {
    let day = Day${day_number}()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "")
    }
}
EOF