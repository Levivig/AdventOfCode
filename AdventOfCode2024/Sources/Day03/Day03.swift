import Foundation
import RegexBuilder

public struct Day03 {
    private enum Operation {
        case mul
        case `do`
        case dont
    }

    private let mulPattern = Regex {
        "mul("
        Capture {
            Repeat(1...3) { .digit }
        }
        ","
        Capture {
            Repeat(1...3) { .digit }
        }
        ")"
    }

    private let doPattern = Regex {
        "do()"
    }

    private let dontPattern = Regex {
        "don"
        "'"
        "t()"
    }

    private func processInput(example: Bool = false) -> String {
        let input = example ? Self.exmapleInput : Self.input
        return input
    }

    func solve(example: Bool = false) -> String {
        let input = processInput(example: example)

        let part1 = solvePart1(from: input)
        let part2 = solvePart2(from: input)

        return "\(part1) \(part2)"
    }

    private func solvePart1(from input: String) -> Int {
        var totalSum = 0

        for match in input.matches(of: mulPattern) {
            if let x = Int(match.1), let y = Int(match.2) {
                totalSum += x * y
            }
        }

        return totalSum
    }

    private func solvePart2(from input: String) -> Int {
        var totalSum = 0
        var isEnabled = true  // Default state: enabled

        var allMatches = [(type: Operation, range: Range<String.Index>, x: Int?, y: Int?)]()

        for match in input.matches(of: doPattern) {
            allMatches.append((type: .do, range: match.range, x: nil, y: nil))
        }

        for match in input.matches(of: dontPattern) {
            allMatches.append((type: .dont, range: match.range, x: nil, y: nil))
        }

        for match in input.matches(of: mulPattern) {
            let (_, xCapture, yCapture) = match.output
            if let x = Int(xCapture), let y = Int(yCapture) {
                allMatches.append((type: .mul, range: match.range, x: x, y: y))
            }
        }

        allMatches.sort { $0.range.lowerBound < $1.range.lowerBound }

        for match in allMatches {
            switch match.type {
            case .do:
                isEnabled = true

            case .dont:
                isEnabled = false

            case .mul:
                if isEnabled, let x = match.x, let y = match.y {
                    totalSum += (x * y)
                }
            }
        }

        return totalSum
    }
}
