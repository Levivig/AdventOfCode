//
//  main.swift
//  Day3
//
//  Created by Levente Vig on 2018. 12. 03..
//  Copyright © 2018. Levente Vig. All rights reserved.
//

import Foundation

// MARK: Get input data
let input = read(file: "data", of: "txt")

//print(input)


class Square {
    var id: Int
    var coord: Coord
    var width: Int
    var height: Int
    
    var overlapping: Bool = false
    
    init(_ id: Int, x: Int, y: Int, width: Int, height: Int) {
        self.id = id
        self.coord = Coord(x: x, y: y)
        self.width = width
        self.height = height
    }
    
    init() {
        self.id = 0
        self.coord = Coord(x: 0, y: 0)
        self.width = 0
        self.height = 0
    }
    
    convenience init(input: String) {
        let raw = input.split(separator: " ")
        guard raw.count == 4 else {
            self.init()
            return
        }
        let id = raw[0].toInt()
        let coords = raw[2].split(separator: ",")
        let x = coords[0].toInt()
        let y = coords[1].toInt()
        let size = raw[3].split(separator: "x")
        let width = size[0].toInt()
        let height = size[1].toInt()
        self.init(id, x: x, y: y, width: width, height: height)
    }
    
    func toString() -> String {
        return "id: \(self.id) x: \(self.coord.x) y: \(self.coord.y) width: \(self.width) height: \(self.height)"
    }
}

class Coord: Hashable {
    static func == (lhs: Coord, rhs: Coord) -> Bool {
        return lhs.x == rhs.x && lhs.y == rhs.y
    }
    
    func hash(into hasher: inout Hasher) {
        hasher.combine(x)
        hasher.combine(y)
    }
    
    var x: Int
    var y: Int
    
    init(x: Int, y: Int) {
        self.x = x
        self.y = y
    }
    
    func toString() -> String {
        return "x: \(self.x) y: \(self.y)"
    }
}

var squares = [Square]()

for line in input {
    let square = Square(input: line)
    squares.append(square)
}

func checkOccupied(_ square: Square) -> [Coord] {
    var res = [Coord]()
    guard square.width > 0, square.height > 0 else {
        return res
    }
    
    for idx in square.coord.x..<(square.coord.x+square.width) {
        for jdx in square.coord.y..<(square.coord.y+square.height) {
            let coord = Coord(x: idx, y: jdx)
            res.append(coord)
        }
    }
    
    return res
}

func isInside(coord:  Coord, square: Square) -> Bool {
    guard square.width > 0, square.height > 0 else {
        return false
    }
    
    for idx in square.coord.x..<(square.coord.x+square.width) {
        for jdx in square.coord.y..<(square.coord.y+square.height) {
            let co = Coord(x: idx, y: jdx)
            if coord == co {
                return true
            }
        }
    }
    
    return false
}

var occupied = [Coord]()

squares.forEach {
    occupied.append(contentsOf: checkOccupied($0))
}

var occurances = [Coord:Int]()

var totalCount = 0

for item in occupied {
    occurances[item] = (occurances[item] ?? 0) + 1
}

for (c, count) in occurances {
    if count >= 2 {
        totalCount += 1
        squares.forEach { s in
            if isInside(coord: c, square: s) {
                s.overlapping = true
            }
        }
    } else {
        
    }
}

print("Part 1: \(totalCount)")

squares.forEach { s in
    if !s.overlapping {
        print(s.id)
    }
}
