import Foundation

public func readInput(_ filename: String, day: Int) -> String {
    let projectRoot = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent() // helpers
        .deletingLastPathComponent() // swift
        .deletingLastPathComponent() // AdventOfCode2026
    let dayDirectory = projectRoot.appendingPathComponent(String(format: "day%02d", day))
    return try! String(contentsOf: dayDirectory.appendingPathComponent(filename), encoding: .utf8)
        .trimmingCharacters(in: .whitespacesAndNewlines)
}

public func check<T: Equatable>(_ actual: T, equals expected: T, _ label: String) -> String? {
    guard actual == expected else {
        return "\(label): expected \(String(reflecting: expected)), got \(String(reflecting: actual))"
    }
    return nil
}

public func testCase(_ name: String, day: Int, checks: [String?]) -> Bool {
    let failures = checks.compactMap { $0 }
    let number = String(format: "%02d", day)
    print("test_\(name) (test_day\(number).Day\(number)Tests.test_\(name)) ... \(failures.isEmpty ? "ok" : "FAIL")")
    for failure in failures { print("  \(failure)") }
    return failures.isEmpty
}

public func runTests(_ tests: () -> [Bool]) {
    let start = ProcessInfo.processInfo.systemUptime
    let results = tests()
    let elapsed = ProcessInfo.processInfo.systemUptime - start
    let failures = results.filter { !$0 }.count
    print("\n----------------------------------------------------------------------")
    print(String(format: "Ran %d tests in %.3fs\n", results.count, elapsed))
    if failures == 0 {
        print("OK")
    } else {
        print("FAILED (failures=\(failures))")
        exit(1)
    }
}

public func runDay<Part1: CustomStringConvertible, Part2: CustomStringConvertible>(
    _ day: Int,
    part1: (String) -> Part1,
    part2: (String) -> Part2,
    test: () -> Void
) {
    if CommandLine.arguments.dropFirst().first == "--test" {
        test()
    } else {
        let input = readInput("input.txt", day: day)
        print("Part 1: \(part1(input))")
        print("Part 2: \(part2(input))")
    }
}
