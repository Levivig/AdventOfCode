import AoCHelpers

let day = DAY_NUMBER
let sourceFile = #filePath

func part1(_ inputData: String) -> String {
    // Solution here.
    return inputData
}

func part2(_ inputData: String) -> String {
    // Solution here.
    return inputData
}

func test() {
    runTests {
        let example = readInput("example.txt", relativeTo: sourceFile)
        let input = readInput("input.txt", relativeTo: sourceFile)
        return [
            testCase("example", day: day, checks: [
                check(part1(example), equals: "", "part 1"), // Replace with the expected answer.
                check(part2(example), equals: "", "part 2"),
            ]),
            testCase("input", day: day, checks: [
                check(part1(input), equals: "", "part 1"),
                check(part2(input), equals: "", "part 2"),
            ]),
        ]
    }
}

runDay(day, sourceFile: sourceFile, part1: part1, part2: part2, test: test)
