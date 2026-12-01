public struct Day05 {
    struct OrderRule {
        let x: Int
        let y: Int
    }

    func solve(example: Bool = false) -> String {
        let input = processInput(example: example)
        // Parse the rules and updates
        let allRules = parseRules(from: input)
        let allUpdates = parseUpdates(from: input)

        let part1 = sumMiddlePagesOfCorrectUpdates(updates: allUpdates, rules: allRules)
        let part2 = sumMiddlePagesOfCorrectedUpdates(updates: allUpdates, rules: allRules)

        return "\(part1) \(part2)"
    }

    private func processInput(example: Bool = false) -> [String] {
        let input = example ? Self.exampleInput : Self.input
        return input.components(separatedBy: "\n")
    }

    /// Parses lines of rules of the form "X|Y" into a list of OrderRule structs.
    private func parseRules(from lines: [String]) -> [OrderRule] {
        var rules: [OrderRule] = []

        for line in lines {
            let parts = line.split(separator: "|")
            guard parts.count == 2,
                  let x = Int(parts[0]),
                  let y = Int(parts[1]) else {
                continue // skip malformed lines
            }
            rules.append(OrderRule(x: x, y: y))
        }

        return rules
    }

    /// Parses update lines of the form "75,47,61,53,29" into arrays of Int.
    private func parseUpdates(from lines: [String]) -> [[Int]] {
        lines.map { line in
            line.split(separator: ",").compactMap { Int($0) }
        }
    }

    // MARK: - Checking Functions

    /// Returns only the rules that involve pages present in the given update.
    private func getRelevantRules(for update: [Int], from allRules: [OrderRule]) -> [OrderRule] {
        let updateSet = Set(update)
        return allRules.filter { updateSet.contains($0.x) && updateSet.contains($0.y) }
    }

    /// Checks if an update satisfies all the given rules.
    /// For each rule X|Y that applies, X must appear before Y in the update.
    private func isUpdateCorrect(update: [Int], rules: [OrderRule]) -> Bool {
        // Create a dictionary for quick lookup of page positions in the update
        var position: [Int: Int] = [:]
        for (index, page) in update.enumerated() {
            position[page] = index
        }

        // Check each rule: position[X] must be < position[Y]
        for rule in rules {
            guard let posX = position[rule.x], let posY = position[rule.y] else {
                // If pages aren't both present, this rule wouldn't have been included.
                // Just continue.
                continue
            }
            if posX >= posY {
                return false // rule violated
            }
        }
        return true
    }

    /// Returns the middle page of an update with an odd number of pages.
    /// Assumes the update has an odd number of pages.
    private func middlePage(of update: [Int]) -> Int {
        guard update.isNotEmpty else { return 0 }

        let n = update.count
        let midIndex = n / 2  // For odd n, integer division finds the center index (0-based)
        return update[midIndex]
    }

    /// Given all rules and all updates, finds which updates are correctly ordered,
    /// sums the middle pages of those updates, and returns the sum.
    private func sumMiddlePagesOfCorrectUpdates(updates: [[Int]], rules: [OrderRule]) -> Int {
        var total = 0

        for update in updates {
            // Filter the rules for this particular update
            let relevant = getRelevantRules(for: update, from: rules)

            // Check if the update is correct
            if isUpdateCorrect(update: update, rules: relevant) {
                total += middlePage(of: update)
            }
        }

        return total
    }

    // MARK: - Part 2 -

    /// Performs a topological sort of the pages in an update based on the given rules.
    /// Returns a new ordering of the pages that satisfies all rules.
    /// Assumes no cycles and that a valid order exists.
    private func topologicalSort(update: [Int], rules: [OrderRule]) -> [Int] {
        let pages = Set(update)
        // Build adjacency list and in-degree map
        var adjacency: [Int: [Int]] = [:]
        var inDegree: [Int: Int] = [:]

        // Initialize in-degree to 0 for all pages
        for page in pages {
            inDegree[page] = 0
            adjacency[page] = []
        }

        // Build the graph
        for rule in rules {
            // rule.x -> rule.y
            adjacency[rule.x]?.append(rule.y)
            inDegree[rule.y, default: 0] += 1
        }

        // Kahn's Algorithm
        var queue: [Int] = []
        // Start with all pages with in-degree 0
        for page in pages {
            if inDegree[page] == 0 {
                queue.append(page)
            }
        }

        var result: [Int] = []

        while queue.isNotEmpty {
            let current = queue.removeFirst()
            result.append(current)

            // Decrease in-degree of neighbors
            if let neighbors = adjacency[current] {
                for neighbor in neighbors {
                    inDegree[neighbor, default: 0] -= 1
                    if inDegree[neighbor] == 0 {
                        queue.append(neighbor)
                    }
                }
            }
        }

        return result
    }

    /// Identifies which updates are incorrect, reorders them using topological sort, finds their middle pages, and sums them.
    private func sumMiddlePagesOfCorrectedUpdates(updates: [[Int]], rules: [OrderRule]) -> Int {
        var total = 0

        for update in updates {
            let relevant = getRelevantRules(for: update, from: rules)
            if !isUpdateCorrect(update: update, rules: relevant) {
                // Incorrect order, we need to correct it
                let correctedOrder = topologicalSort(update: update, rules: relevant)
                total += middlePage(of: correctedOrder)
            }
        }

        return total
    }

}
