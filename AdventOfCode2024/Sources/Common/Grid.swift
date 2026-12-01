//
//  Grid.swift
//  AdventOfCode2024
//
//  Created by Levente Vig on 08.12.24.
//

struct Position: Hashable {
    let x: Int
    let y: Int

    func isInside(grid: [String]) -> Bool {
        0 <= x && x < grid.first?.count ?? 0 &&
        0 <= y && y < grid.count
    }
}

struct State: Hashable {
    var position: Position
    var direction: Direction
}


enum Direction: CaseIterable {
    case up, right, down, left

    /// Returns the direction obtained by turning right 90 degrees.
    func turnedRight() -> Direction {
        switch self {
        case .up:
            return .right

        case .right:
            return .down

        case .down:
            return .left

        case .left:
            return .up
        }
    }

    /// Returns the row and column deltas for a given direction.
    /// For example, facing up means row - 1, column doesn't change.
    var deltas: (dr: Int, dc: Int) {
        switch self {
        case .up:
            return (-1, 0)

        case .right:
            return (0, 1)

        case .down:
            return (1, 0)

        case .left:
            return (0, -1)
        }
    }
}
