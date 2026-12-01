import Foundation

func part1(_ inputData: String) -> String {
    // Solution here.
    return inputData
}

func part2(_ inputData: String) -> String {
    // Solution here.
    return inputData
}

// Read the same files as python/dayDAY_NUMBER/dayDAY_NUMBER.py, regardless of the working directory.
func readInput(_ filename: String) -> String {
    let dayDirectory = URL(fileURLWithPath: #filePath)
        .deletingLastPathComponent()
        .deletingLastPathComponent()
        .appendingPathComponent("python/dayDAY_NUMBER")
    return try! String(contentsOf: dayDirectory.appendingPathComponent(filename), encoding: .utf8)
        .trimmingCharacters(in: .whitespacesAndNewlines)
}

func test() {
    let example = readInput("example.txt")
    precondition(part1(example) == "") // Replace with the expected part 1 example answer.
    precondition(part2(example) == "") // Replace with the expected part 2 example answer.

    let input = readInput("input.txt")
    precondition(part1(input) == "") // Replace with the expected part 1 input answer.
    precondition(part2(input) == "") // Replace with the expected part 2 input answer.
    print("Day DAY_NUMBER tests passed")
}

if CommandLine.arguments.dropFirst().first == "--test" {
    test()
} else {
    let input = readInput("input.txt")
    print("Part 1: \(part1(input))")
    print("Part 2: \(part2(input))")
}
