public struct Day08 {
    func solve(example: Bool = false) -> String {
        let input = processInput(example: example)

        let (part1, part2) = solveAntinodes(grid: input)

        return "\(part1) \(part2)"
    }

    private func solveAntinodes(grid: [String]) -> (Int,Int) {
        var antennas: [Character: [Position]] = [:]

        // Parse the grid and record antenna positions by frequency
        for (x, row) in grid.enumerated() {
            for (y, char) in row.enumerated() where char != "." {
                antennas[char, default: []].append(Position(x: x, y: y))
            }
        }

        var uniqueAntinodes = Set<Position>()
        var uniqueAntinodesWithHarmonics = Set<Position>()

        // Process each frequency independently
        for (_, positions) in antennas {
            // Consider all pairs of antennas
            for i in 0..<positions.count {
                for j in i+1..<positions.count {
                    let pos1 = positions[i]
                    let pos2 = positions[j]

                    // Calculate both antinodes
                    let dx = pos2.x - pos1.x
                    let dy = pos2.y - pos1.y

                    let antinode1 = Position(x: pos1.x - dx, y: pos1.y - dy)
                    let antinode2 = Position(x: pos2.x + dx, y: pos2.y + dy)

                    // Check if antinodes are within bounds and add to the set
                    if antinode1.isInside(grid: grid) {
                        uniqueAntinodes.insert(antinode1)
                    }
                    if antinode2.isInside(grid: grid) {
                        uniqueAntinodes.insert(antinode2)
                    }

                    var idx = 0
                    while true {
                        let antinode1 = Position(x: pos1.x - idx * dx, y: pos1.y - idx * dy)

                        if antinode1.isInside(grid: grid) {
                            uniqueAntinodesWithHarmonics.insert(antinode1)
                        } else {
                            break
                        }
                        idx += 1
                    }

                    idx = 0
                    while true {
                        let antinode2 = Position(x: pos2.x + idx * dx, y: pos2.y + idx * dy)

                        if antinode2.isInside(grid: grid) {
                            uniqueAntinodesWithHarmonics.insert(antinode2)
                        } else {
                            break
                        }
                        idx += 1
                    }
                }
            }
        }

        return (uniqueAntinodes.count, uniqueAntinodesWithHarmonics.count)
    }

    private func processInput(example: Bool = false) -> [String] {
        let input = example ? Self.exampleInput : Self.input
        return input.components(separatedBy: "\n")
    }
}


