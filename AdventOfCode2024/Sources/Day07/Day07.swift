public struct Day07 {
    struct Equation {
        let result: Int
        let operands: [Int]
        var operators: [Operator] = []

        enum Operator {
            case add
            case multiply
            case concat
        }

        var isValid: Bool {
            var total = operands[0]

            for idx in 1..<operands.count {
                let number = operands[idx]
                let `operator` = operators[idx - 1]

                switch `operator` {
                case .add:
                    total += number
                case .multiply:
                    total *= number
                case .concat:
                    total = Int(String(total) + String(number))!
                }

                if total > result {
                    return false
                }
            }

            return total == result
        }
    }

    func solve(example: Bool = false) -> String {
        let input = processInput(example: example)

        let part1 = solve(input: input, with: [.add, .multiply])
        let part2 = solve(input: input, with: [.add, .multiply, .concat])

        return "\(part1) \(part2)"
    }

    private func solve(input: [Equation], with operators: [Equation.Operator]) -> Int {
        var total = 0
        let sorted = input.sorted(by: { $0.operands.count < $1.operands.count })

        var combinations: [Int: [[Equation.Operator]]] = [:]
        for idx in 0..<sorted.last!.operands.count {
            combinations[idx] = generateCombinations(of: operators, length: idx)
        }

        for var equation in sorted {
            let operatorCount = equation.operands.count - 1
            let allCombinations = combinations[operatorCount]!

            for combination in allCombinations {
                equation.operators = combination

                if equation.isValid {
                    total += equation.result
                    break
                }
            }
        }

        return total
    }

    private func processInput(example: Bool = false) -> [Equation] {
        let input = (example ? Self.exampleInput : Self.input).components(separatedBy: "\n")

        var equations: [Equation] = []
        for line in input {
            let components = line.split(separator: ":").map { String($0) }
            let result = Int(components[0])!
            let operands = components[1].split(separator: " ").map { Int($0)! }
            let equation = Equation(result: result, operands: operands)
            equations.append(equation)
        }

        return equations
    }

    // Helper function to generate all combinations of a given length
    private func generateCombinations<T>(of elements: [T], length: Int) -> [[T]] {
        if length == 0 { return [[]] }
        if elements.isEmpty { return [] }

        let smallerCombinations = generateCombinations(of: elements, length: length - 1)
        return elements.flatMap { element in
            smallerCombinations.map { combination in
                [element] + combination
            }
        }
    }
}
