//
//  AdventOfCodeTests.swift
//  AdventOfCode2024
//
//  Created by Levente Vig on 12.11.24.
//

@testable import AdventOfCode2024
import XCTest

class Day01Tests: XCTestCase {
    let day = Day01()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "11 31")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "1603498 25574739")
    }
}

class Day02Tests: XCTestCase {
    let day = Day02()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "2 4")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "230 301")
    }
}

class Day03Tests: XCTestCase {
    let day = Day03()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "161 48")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "159892596 92626942")
    }
}

class Day04Tests: XCTestCase {
    let day = Day04()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "18 9")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "2543 1930")
    }
}

class Day05Tests: XCTestCase {
    let day = Day05()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "143 123")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "5762 4130")
    }
}

class Day06Tests: XCTestCase {
    let day = Day06()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "41 6")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "5404 1984")
    }
}

class Day07Tests: XCTestCase {
    let day = Day07()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "3749 11387")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "2437272016585 162987117690649")
    }
}

class Day08Tests: XCTestCase {
    let day = Day08()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "14 34")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "269 949")
    }
}

class Day09Tests: XCTestCase {
    let day = Day09()

    func testDayExample() {
        let result = day.solve(example: true)
        XCTAssertEqual(result, "1928 2858")
    }

    func testDayReal() {
        let result = day.solve(example: false)
        XCTAssertEqual(result, "6448989155953")
    }
}
