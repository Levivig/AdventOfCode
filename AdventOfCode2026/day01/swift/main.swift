import AoCHelpers

let day = 1
let sourceFile = #filePath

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

func test() {
    runTests {
        let example = readInput("example.txt", relativeTo: sourceFile)
        let input = readInput("input.txt", relativeTo: sourceFile)
        return [
            testCase("example", day: day, checks: [
                check(part1(example), equals: 186276, "part 1"),
                check(part2(example), equals: 193050, "part 2"),
            ]),
            testCase("input", day: day, checks: [
                check(part1(input), equals: 11420235, "part 1"),
                check(part2(input), equals: 54025476, "part 2"),
            ]),
        ]
    }
}

runDay(day, sourceFile: sourceFile, part1: part1, part2: part2, test: test)
