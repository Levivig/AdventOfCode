public struct Day06 {
    

    func solve(example: Bool = false) -> String {
        let grid = processInput(example: example)

        guard let startState = findGuardStartPositionAndDirection(in: grid) else {
            return "0"
        }

        let visitedPositions = simulateGuard(
            grid: grid,
            startState: startState
        )

        let part2 = par2(startState: startState, grid: grid)

        return "\(visitedPositions.count) \(part2)"

    }

    private func par2(startState: State, grid: [[Character]]) -> Int {
        // 1. Run an initial simulation to find relevant cells
        let relevantCells = simulateGuardRecordRelevance(
            grid: grid,
            startState: startState
        )

        // 2. Find candidate positions: '.' cells that are relevant and not the start
        let candidates = findCandidatePositions(
            grid: grid,
            startPos: startState.position,
            relevantCells: relevantCells
        )

        var loopCount = 0
        for candidate in candidates {
            var modifiedGrid = grid
            modifiedGrid[candidate.x][candidate.y] = "#"

            if simulateGuardDetectingLoop(
                grid: modifiedGrid,
                startState: startState
            ) {
                loopCount += 1
            }
        }

        return loopCount
    }

    private func processInput(example: Bool = false) -> [[Character]] {
        let input = example ? Self.exampleInput : Self.input

        var grid: [[Character]] = []
        for line in input.components(separatedBy: "\n") {
            let characters = Array(line)
            grid.append(characters)
        }

        return grid
    }

    /// Finds the guard's starting position and direction in the map.
    /// The guard's initial position is indicated by one of ^, v, <, >.
    /// Returns (row, col, direction).
    func findGuardStartPositionAndDirection(in grid: [[Character]]) -> State? {
        for r in 0..<grid.count {
            for c in 0..<grid[r].count {
                let ch = grid[r][c]
                switch ch {
                case "^":
                    return State(
                        position: Position(x: r, y: c),
                        direction: .up
                    )

                case "v":
                    return State(
                        position: Position(x: r, y: c),
                        direction: .down
                    )

                case "<":
                    return State(
                        position: Position(x: r, y: c),
                        direction: .left
                    )

                case ">":
                    return State(
                        position: Position(x: r, y: c),
                        direction: .right
                    )

                default:
                    continue
                }
            }
        }
        return nil
    }

    // MARK: - Movement and Checking

    /// Checks if a given position (r, c) is within the map boundaries.
    func isInsideGrid(position: Position, rows: Int, cols: Int) -> Bool {
        return 0 <= position.x && position.x < rows &&
        0 <= position.y && position.y < cols
    }

    /// Given the guard's current position and direction, returns the position of the cell in front.
    func frontCellPosition(state: State) -> Position {
        let (dr, dc) = state.direction.deltas
        return Position(x: state.position.x + dr, y: state.position.y + dc)
    }

    /// Checks what is in front of the guard:
    /// - If the cell in front is out of bounds or a '#', then the guard must turn right.
    /// - If it is a '.' or one of the guard symbols (only at start), it's free to move.
    func canMoveForward(grid: [[Character]], state: State) -> Bool {
        let rows = grid.count
        let cols = grid[0].count
        let position = frontCellPosition(state: state)

        // Check if out of the grid:
        if !isInsideGrid(
            position: position,
            rows: rows,
            cols: cols
        ) {
            return false
        }

        // Check if there's an obstacle:
        return grid[position.x][position.y] != "#"
    }

    // MARK: - Simulation

    /// Simulates the guard's movement until the guard leaves the mapped area.
    /// Returns the set of visited positions.
    func simulateGuard(grid: [[Character]], startState: State) -> Set<Position> {
        var state = startState

        var visited = Set<Position>()
        visited.insert(state.position)

        // We'll run until guard tries to leave the mapped area.
        // "Leaving the mapped area" means the guard would step outside the grid.
        // According to rules:
        //  - If blocked in front, turn right and don't move this turn.
        //  - Else move forward.
        // Repeat this until a forward step would go out of the grid.

        let rows = grid.count
        let cols = grid[0].count

        while true {
            // Check forward cell:
            let newPosition = frontCellPosition(state: state)

            // If stepping forward goes outside the map, the guard would leave.
            // We stop here, because we do not include outside-of-map positions.
            if !isInsideGrid(position: newPosition, rows: rows, cols: cols) {
                // The guard is about to leave the map area.
                break
            }

            // The forward cell is inside grid, check if obstacle:
            if grid[newPosition.x][newPosition.y] == "#" {
                // Blocked, turn right and retry.
                state.direction = state.direction.turnedRight()
                // After turning right, continue the loop from the top to re-check.
                // Maybe multiple turns are needed. Let's try up to 4 turns if needed.
                // We'll handle multiple turns by looping a limited number of times:
                var turnsCount = 0
                while !canMoveForward(
                    grid: grid,
                    state: state
                ) {
                    state.direction = state.direction.turnedRight()
                    turnsCount += 1
                    if turnsCount == 4 {
                        // If after 4 turns we still can't move, it means completely blocked.
                        // The guard would presumably leave if possible. Since we can't proceed,
                        // we end the simulation.
                        return visited
                    }
                }
                // Now we found a direction we can move forward. The loop will continue.
                continue
            }

            // If we reach here, the forward cell is inside and not '#', so it's free.
            // Step forward:
            state.position = newPosition
            visited.insert(state.position)
        }

        return visited
    }

    // MARK: - Part Two: Loop-Detecting Simulation

    /// Simulate guard once with the original map to find all cells that are relevant.
    /// Relevant cells: those visited OR ever checked as a forward cell.
    func simulateGuardRecordRelevance(grid: [[Character]], startState: State) -> Set<Position> {
        var state = startState

        var relevant = Set<Position>()
        relevant.insert(state.position)

        let rows = grid.count
        let cols = grid[0].count

        outerLoop: while true {
            let fPos = frontCellPosition(state: state)

            // Record the front cell check as well
            if isInsideGrid(position: fPos, rows: rows, cols: cols) {
                relevant.insert(fPos)
            }

            if !isInsideGrid(position: fPos, rows: rows, cols: cols) {
                // Guard leaves
                break
            }

            if grid[fPos.x][fPos.y] == "#" {
                state.direction = state.direction.turnedRight()
                var turnsCount = 0
                while !canMoveForward(grid: grid, state: state) {
                    state.direction = state.direction.turnedRight()
                    turnsCount += 1
                    if turnsCount == 4 {
                        // Stuck
                        break outerLoop
                    }
                }
                continue
            }

            // Move forward
            state.position = fPos
            relevant.insert(state.position)
        }

        return relevant
    }

    // MARK: - Candidate Filtering

    func findCandidatePositions(grid: [[Character]], startPos: Position, relevantCells: Set<Position>) -> [Position] {
        var candidates: [Position] = []
        for r in 0..<grid.count {
            for c in 0..<grid[r].count {
                let pos = Position(x: r, y: c)
                if pos == startPos {
                    continue
                }
                if grid[r][c] == "." && relevantCells.contains(pos) {
                    candidates.append(pos)
                }
            }
        }
        return candidates
    }

    // MARK: - Loop Detecting Simulation

    /// Simulate guard with loop detection and step limit. Returns true if a loop is detected.
    func simulateGuardDetectingLoop(grid: [[Character]], startState: State) -> Bool {
        var state = startState

        var visitedStates = Set<State>()
        visitedStates.insert(startState)

        let rows = grid.count
        let cols = grid[0].count

        // Step limit: guard can't take more than rows*cols*4 steps without leaving or looping
        let stepLimit = rows * cols * 4
        var steps = 0

        while steps < stepLimit {
            steps += 1

            let fPos = frontCellPosition(state: state)

            if !isInsideGrid(position: fPos, rows: rows, cols: cols) {
                // Guard leaves, no loop
                return false
            }

            if grid[fPos.x][fPos.y] == "#" {
                state.direction = state.direction.turnedRight()
                var turnsCount = 0
                while !canMoveForward(grid: grid, state: state) {
                    state.direction = state.direction.turnedRight()
                    turnsCount += 1
                    if turnsCount == 4 {
                        // Stuck in place = loop
                        return true
                    }
                }
                continue
            }

            // Move forward
            state.position = fPos
            if visitedStates.contains(state) {
                // Loop detected
                return true
            }
            visitedStates.insert(state)
        }

        // If we hit stepLimit, assume a loop (or at least no exit)
        return true
    }
}
