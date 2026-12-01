#!/usr/bin/env python3
# coding: utf-8


class Coord:
    def __init__(self, x, y): 
        self.x = x
        self.y = y

    def __str__(self):
        return "x: {}, y: {}".format(self.x,self.y)

    def __hash__(self):
        return hash((self.x, self.y))

    def __eq__(self, other):
        return (self.x, self.y) == (other.x, other.y)

    def __ne__(self, other):
        # Not strictly necessary, but to avoid having both x==y and x!=y
        # True at the same time
        return not(self == other)   


def north(pos):
    return Coord(pos.x, pos.y + 1)


def south(pos):
    return Coord(pos.x, pos.y - 1)


def east(pos):
    return Coord(pos.x + 1, pos.y)


def west(pos):
    return Coord(pos.x - 1, pos.y)


def part1():
    pos = Coord(0,0)
    grid = {}
    grid[pos] = 1
    with open('input.txt') as file:  # Use file to refer to the file object
        while True:
            c = file.read(1)
            if not c:
                break
            if c == "^":
                pos = north(pos)
            elif c == "v":
                pos = south(pos)
            elif c == ">":
                pos = east(pos)
            elif c == "<":
                pos = west(pos)
            if pos in grid:
                grid[pos] += 1
            else:
                grid[pos] = 1

    print("Part1: {res}".format(res=len(grid)))


def part2():
    pos = Coord(0,0)
    robopos = Coord(0,0)
    grid = {}
    grid[pos] = 1
    grid[robopos] = 1
    idx = 0
    with open('input.txt') as file:  # Use file to refer to the file object
        while True:
            c = file.read(1)
            if not c:
                break
            if c == "^":
                if idx % 2 == 0:
                    pos = north(pos)
                else:
                    robopos = north(robopos)
            elif c == "v":
                if idx % 2 == 0:
                    pos = south(pos)
                else:
                    robopos = south(robopos)
            elif c == ">":
                if idx % 2 == 0:
                    pos = east(pos)
                else:
                    robopos = east(robopos)
            elif c == "<":
                if idx % 2 == 0:
                    pos = west(pos)
                else:
                    robopos = west(robopos)
            if pos in grid:
                grid[pos] += 1
            else:
                grid[pos] = 1
            if robopos in grid:
                grid[robopos] += 1
            else:
                grid[robopos] = 1
            idx += 1

    print("Part2: {res}".format(res=len(grid)))


def main():
    part1()
    part2()


if __name__ == "__main__":
    main()
