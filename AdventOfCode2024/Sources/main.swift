// The Swift Programming Language
// https://docs.swift.org/swift-book

import Foundation

public func runSolution(for day: Int) {
    switch day {
    case 1:
        print(Day01().solve())

    case 2:
        print(Day02().solve())

    case 3:
        print(Day03().solve())

    case 4:
        print(Day04().solve())

    case 5:
        print(Day05().solve())

    case 6:
        print(Day06().solve())

    case 7:
        print(Day07().solve())

    case 8:
        print(Day08().solve())

    case 9:
        print(Day09().solve())

    default:
        print("Solution for day \(day) not implemented.")
    }
}

runSolution(for: 9)
//if let day = Int(CommandLine.arguments.last ?? "") {
//    runSolution(for: day)
//} else {
//    print("Please provide a day number.")
//}
