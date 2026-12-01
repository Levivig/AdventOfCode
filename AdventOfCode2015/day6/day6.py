#!/usr/bin/env python3
# coding: utf-8

def toggle(light):
    if light == 0:
        light = 1
    elif light == 1:
        light = 0
    return light


def turnOff(light):
    light = 0
    return light


def turnOn(light):
    light = 1
    return light


def toggleRange(start,end, grid):
    s = start.split(",")
    x1 = int(s[0])
    y1 = int(s[1])

    e = end.split(",")
    x2 = int(e[0]) + 1
    y2 = int(e[1]) + 1

    for x in range(x1,x2):
        for y in range(y1,y2):
            grid[x][y] = toggle(grid[x][y])


def turnOffRange(start,end, grid):
    s = start.split(",")
    x1 = int(s[0])
    y1 = int(s[1])

    e = end.split(",")
    x2 = int(e[0]) + 1
    y2 = int(e[1]) + 1

    for x in range(x1,x2):
        for y in range(y1,y2):
            grid[x][y] = turnOff(grid[x][y])


def turnOnRange(start,end, grid):
    s = start.split(",")
    x1 = int(s[0])
    y1 = int(s[1])

    e = end.split(",")
    x2 = int(e[0]) + 1
    y2 = int(e[1]) + 1

    for x in range(x1,x2):
        for y in range(y1,y2):
            grid[x][y] = turnOn(grid[x][y])


def part1():
    grid = [[0 for col in range(1000)] for row in range(1000)]
    with open('input.txt') as file:
        for line in file:
            commands = line.split()
            if commands[0] == "toggle":
                toggleRange(commands[1],commands[3], grid)
            elif commands[1] == "on":
                turnOnRange(commands[2], commands[4], grid)
            elif commands[1] == "off":
                turnOffRange(commands[2], commands[4], grid)
    print(sum(sum(grid,[])))


def part2():
    grid = [[0 for col in range(1000)] for row in range(1000)]
    with open('input.txt') as file:
        for line in file:
            commands = line.split()
            if commands[0] == "toggle":
                doubleIncreaseRange(commands[1],commands[3], grid)
            elif commands[1] == "on":
                brighterRange(commands[2], commands[4], grid)
            elif commands[1] == "off":
                lowerRange(commands[2], commands[4], grid)
    print(sum(sum(grid,[])))


def main():
    part1()
    part2()


if __name__ == "__main__":
    main()





