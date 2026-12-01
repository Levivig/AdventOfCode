public struct Day04 {
    private let directions: [(dx: Int, dy: Int)] = [
        (0, 1),    // Right
        (0, -1),   // Left
        (1, 0),    // Down
        (-1, 0),   // Up
        (1, 1),    // Down-Right
        (1, -1),   // Down-Left
        (-1, 1),   // Up-Right
        (-1, -1)   // Up-Left
    ]

    func solve(example: Bool = false) -> String {
        let grid = processInput(example: example)

        let part1 = countOccurrences(of: "XMAS", in: grid)
        let part2 = countXMAS(grid: grid)

        return "\(part1) \(part2)"
    }

    private func processInput(example: Bool = false) -> [[Character]] {
        let input = example ? Self.exmapleInput : Self.input

        var grid: [[Character]] = []
        for line in input.components(separatedBy: "\n") {
            let characters = Array(line)
            grid.append(characters)
        }

        return grid
    }

    private func isValidPosition(x: Int, y: Int, rows: Int, cols: Int) -> Bool {
        return 0 <= x && x < rows && 0 <= y && y < cols
    }

    // MARK: - Part 1 -

    private func searchFromPosition(grid: [[Character]], x: Int, y: Int, dx: Int, dy: Int, word: [Character]) -> Bool {
        let rows = grid.count
        let cols = grid[0].count

        for k in 0..<word.count {
            let newX = x + k * dx
            let newY = y + k * dy

            if !isValidPosition(x: newX, y: newY, rows: rows, cols: cols) {
                return false
            }

            if grid[newX][newY] != word[k] {
                return false
            }
        }

        return true
    }

    private func countOccurrences(of word: String, in grid: [[Character]]) -> Int {
        let wordChars = Array(word)
        let rows = grid.count
        let cols = grid[0].count
        var totalOccurrences = 0

        for x in 0..<rows {
            for y in 0..<cols {
                // If the first character matches, search in all directions
                if grid[x][y] == wordChars[0] {
                    for direction in directions {
                        if searchFromPosition(grid: grid, x: x, y: y, dx: direction.dx, dy: direction.dy, word: wordChars) {
                            totalOccurrences += 1
                        }
                    }
                }
            }
        }

        return totalOccurrences
    }

    // MARK: - Part 2 -

    // Given three coordinates forming a diagonal or anti-diagonal line, this function
    // checks if the corresponding letters form either "MAS" or "SAM".
    private func checkTriplet(grid: [[Character]], coords: [(Int, Int)]) -> Bool {
        // We expect exactly three coordinates: top, center, bottom
        guard coords.count == 3 else { return false }

        let chars = coords.map { (x, y) in grid[x][y] }

        // chars should form "M", "A", "S" or "S", "A", "M"
        let pattern = String(chars)
        return pattern == "MAS" || pattern == "SAM"
    }

    // Checks if there's an X-MAS pattern centered at (r, c) in the grid.
    // The X-MAS pattern requires:
    //
    //   M/S . S/M
    //   .   A   .
    //   M/S . S/M
    //
    // The diagonals must form either "MAS" or "SAM".
    private func isXMASAtCenter(grid: [[Character]], r: Int, c: Int) -> Bool {
        let rows = grid.count
        let cols = grid[0].count

        // The center must be 'A'
        guard grid[r][c] == "A" else { return false }

        // Coordinates for the diagonals:
        // Main diagonal:     (r-1, c-1), (r, c), (r+1, c+1)
        // Anti-diagonal:     (r-1, c+1), (r, c), (r+1, c-1)

        let mainDiagonal = [(r-1, c-1), (r, c), (r+1, c+1)]
        let antiDiagonal = [(r-1, c+1), (r, c), (r+1, c-1)]

        // Check that all required positions are valid.
        for (x, y) in mainDiagonal + antiDiagonal {
            if !isValidPosition(x: x, y: y, rows: rows, cols: cols) {
                return false
            }
        }

        // Check if both diagonals form "MAS" or "SAM".
        return checkTriplet(grid: grid, coords: mainDiagonal) &&
               checkTriplet(grid: grid, coords: antiDiagonal)
    }

    // Counts how many X-MAS patterns appear in the given grid.
    private func countXMAS(grid: [[Character]]) -> Int {
        let rows = grid.count
        if rows == 0 { return 0 }
        let cols = grid[0].count

        // If the grid is smaller than 3x3, we can't form an X pattern.
        if rows < 3 || cols < 3 {
            return 0
        }

        var totalCount = 0
        for r in 0..<rows {
            for c in 0..<cols {
                if isXMASAtCenter(grid: grid, r: r, c: c) {
                    totalCount += 1
                }
            }
        }

        return totalCount
    }
}
