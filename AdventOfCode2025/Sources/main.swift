import Foundation

public func runSolution(for day: Int) {
    switch day {
    // setup_day.sh inserts new cases here.
    default:
        print("Solution for day \(day) not implemented.")
    }
}

guard let day = CommandLine.arguments.dropFirst().first.flatMap(Int.init) else {
    print("Usage: swift run AdventOfCode2025 <day>")
    exit(1)
}

runSolution(for: day)
