import Foundation

func part1(_ inputData: String) -> Int {
    solve(inputData, mostCommon: true)
}

func part2(_ inputData: String) -> Int {
    solve(inputData, mostCommon: false)
}

func solve(_ inputData: String, mostCommon: Bool) -> Int {
    let numbers = inputData.split(whereSeparator: \.isNewline).map { Int($0)! }
    let counts = Dictionary(grouping: numbers, by: { $0 }).mapValues(\.count)
    let ranked = counts.sorted { $0.value > $1.value }.map(\.key)
    let selected = mostCommon ? ranked.prefix(3) : ranked.suffix(3)
    return selected.reduce(1, *)
}

func readInput(_ filename: String) -> String {
    let dayDirectory = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .appendingPathComponent("python/day01")
    return try! String(contentsOf: dayDirectory.appendingPathComponent(filename), encoding: .utf8)
        .trimmingCharacters(in: .whitespacesAndNewlines)
}

func test() {
    let example = readInput("example.txt")
    precondition(part1(example) == 186276)
    precondition(part2(example) == 193050)

    let input = readInput("input.txt")
    precondition(part1(input) == 11420235)
    precondition(part2(input) == 54025476)
    print("Day 01 tests passed")
}

if CommandLine.arguments.dropFirst().first == "--test" {
    test()
} else {
    let input = readInput("input.txt")
    print("Part 1: \(part1(input))")
    print("Part 2: \(part2(input))")
}
