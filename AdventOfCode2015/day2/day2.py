#!/usr/bin/env python3
# coding: utf-8


def getAreaFrom(input):
    splitted = input.split('x')
    l = int(splitted[0])
    w = int(splitted[1])
    h = int(splitted[2])

    side1 = 2*l*w
    side2 = 2*w*h
    side3 = 2*h*l

    array = [side1,side2,side3]
    smallest = min(array) / 2

    return side1 + side2 + side3 + smallest


def part1():
    total = 0
    with open('input.txt') as file:
        for line in file:
            total += getAreaFrom(line)
    print("Part1: {t}".format(t=total))



def getRibbonLength(input):
    total = 0

    splitted = input.split('x')
    l = int(splitted[0])
    w = int(splitted[1])
    h = int(splitted[2])

    lengths = [l,w,h]
    lengths.sort()

    side1 = lengths[0]
    side2 = lengths[1]

    total = (2*side1 + 2*side2) + l*w*h
    return total


def part2():
    total = 0
    with open('input.txt') as file:
        for line in file:
            total += getRibbonLength(line)
    print("Part2: {t}".format(t=total))


def main():
    part1()
    part2()


if __name__ == "__main__":
    main()
