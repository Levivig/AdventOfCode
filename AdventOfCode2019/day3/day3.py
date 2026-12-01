#!/usr/bin/env python3
# coding: utf-8


import os


dirname = os.path.dirname(__file__)
inputfile = os.path.join(dirname, 'input.txt')


def part1(data):
    grid = {}
    w1 = data[0].split(",")
    w2 = data[1].split(",")
    point = (0,0)

    idx = 0
    grid[point] = 1
    while len(w1) > idx:

        count = int(w1[idx][1:])

        if w1[idx][0] == "L":
            current = int(point[0])
            for jdx in range(current, current - count - 1, -1):
                point = (jdx, point[1])
                grid[point] = 1
        elif w1[idx][0] == "R":
            current = int(point[0])
            for jdx in range(current, current + count + 1):
                point = (jdx, point[1])
                grid[point] = 1
        elif w1[idx][0] == "U":
            current = int(point[1])
            for jdx in range(current, current + count + 1):
                point = (point[0],jdx)
                grid[point] = 1
        elif w1[idx][0] == "D":
            current = int(point[1])
            for jdx in range(current, current - count - 1, -1):
                point = (point[0],jdx)
                grid[point] = 1

        idx += 1

    idx = 0
    point = (0,0)
    while len(w2) > idx:

        count = int(w2[idx][1:])

        if w2[idx][0] == "L":
            current = int(point[0])
            for jdx in range(current, current - count - 1, -1):
                point = (jdx, point[1])
                if point in grid and grid[point] != 2:
                    grid[point] = 3
                else:
                    grid[point] = 2
        elif w2[idx][0] == "R":
            current = int(point[0])
            for jdx in range(current, current + count + 1):
                point = (jdx, point[1])
                if point in grid and grid[point] != 2:
                    grid[point] = 3
                else:
                    grid[point] = 2
        elif w2[idx][0] == "U":
            current = int(point[1])
            for jdx in range(current, current + count + 1):
                point = (point[0],jdx)
                if point in grid and grid[point] != 2:
                    grid[point] = 3
                else:
                    grid[point] = 2
        elif w2[idx][0] == "D":
            current = int(point[1])
            for jdx in range(current, current - count - 1, -1):
                point = (point[0],jdx)
                if point in grid and grid[point] != 2:
                    grid[point] = 3
                else:
                    grid[point] = 2

        idx += 1

    minval = 50000
    for key in grid:
        if grid[key] >= 3:
            val = abs(key[0]) + abs(key[1])
            if val < minval and not (key[0] == 0 and key[1] == 0):
                minval = val
                # print(key)

    print(minval)
    # print(grid)


def part2(data):
    grid = {}
    w1 = data[0].split(",")
    w2 = data[1].split(",")
    point = (0,0)

    idx = 0
    grid[point] = (1,0,0)
    while len(w1) > idx:

        count = int(w1[idx][1:])

        doubleStep = 0
        if w1[idx][0] == "L":
            current = int(point[0])
            for jdx in range(current, current - count - 1, -1):
                steps = grid[point][1]
                point = (jdx, point[1])
                if grid[point][1] == None or grid[point][1] == 0:
                    if doubleStep != 0:
                        grid[point] = (1, doubleStep + 1, 0)
                        doubleStep = 0
                    else:
                        grid[point] = (1, steps + 1, 0)
                else:
                    doubleStep = steps + 1
        elif w1[idx][0] == "R":
            current = int(point[0])
            for jdx in range(current, current + count + 1):
                steps = grid[point][1]
                point = (jdx, point[1])
                if grid[point][1] == None or grid[point][1] == 0:
                    if doubleStep != 0:
                        grid[point] = (1, doubleStep + 1, 0)
                        doubleStep = 0
                    else:
                        grid[point] = (1, steps + 1, 0)
                else:
                    doubleStep = steps + 1
        elif w1[idx][0] == "U":
            current = int(point[1])
            for jdx in range(current, current + count + 1):
                steps = grid[point][1]
                point = (point[0],jdx)
                if grid[point][1] == None or grid[point][1] == 0:
                    if doubleStep != 0:
                        grid[point] = (1, doubleStep + 1, 0)
                        doubleStep = 0
                    else:
                        grid[point] = (1, steps + 1, 0)
                else:
                    doubleStep = steps + 1
        elif w1[idx][0] == "D":
            current = int(point[1])
            for jdx in range(current, current - count - 1, -1):
                steps = grid[point][1]
                point = (point[0],jdx)
                if grid[point][1] == None or grid[point][1] == 0:
                    if doubleStep != 0:
                        grid[point] = (1, doubleStep + 1, 0)
                        doubleStep = 0
                    else:
                        grid[point] = (1, steps + 1, 0)
                else:
                    doubleStep = steps + 1

        idx += 1

    idx = 0
    point = (0,0)
    while len(w2) > idx:

        count = int(w2[idx][1:])

        if w2[idx][0] == "L":
            current = int(point[0])
            for jdx in range(current, current - count - 1, -1):
                steps = grid[point][2]
                point = (jdx, point[1])
                if point in grid and grid[point] != 2:
                    grid[point] = (3, grid[point][1], steps + 1)
                    print(grid[point])
                    return
                else:
                    grid[point] = (2, grid[point][1], steps + 1)
                    print(grid[point])
                    return
        elif w2[idx][0] == "R":
            current = int(point[0])
            for jdx in range(current, current + count + 1):
                point = (jdx, point[1])
                if point in grid and grid[point] != 2:
                    grid[point] = (3, grid[point][1], steps + 1)
                    print(grid[point])
                    return
                else:
                    grid[point] = (2, grid[point][1], steps + 1)
                    print(grid[point])
                    return
        elif w2[idx][0] == "U":
            current = int(point[1])
            for jdx in range(current, current + count + 1):
                point = (point[0],jdx)
                if point in grid and grid[point] != 2:
                    grid[point] = (3, grid[point][1], steps + 1)
                    print(grid[point])
                    return
                else:
                    grid[point] = (2, grid[point][1], steps + 1)
                    print(grid[point])
                    return
        elif w2[idx][0] == "D":
            current = int(point[1])
            for jdx in range(current, current - count - 1, -1):
                point = (point[0],jdx)
                if point in grid and grid[point] != 2:
                    grid[point] = (3, grid[point][1], steps + 1)
                    print(grid[point])
                    return
                else:
                    grid[point] = (2, grid[point][1], steps + 1)
                    print(grid[point])
                    return

        idx += 1

    minval = 50000
    for key in grid:
        if grid[key] >= 3:
            val = abs(key[0]) + abs(key[1])
            if val < minval and not (key[0] == 0 and key[1] == 0):
                minval = val
                # print(key)

    print(minval)
    # print(grid)


def main():
    with open(inputfile) as f:
        data = f.read().splitlines()
    # part1(data)
    part2(data)


if __name__ == "__main__":
    main()
