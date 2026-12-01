#!/usr/bin/env python3
# coding: utf-8


import os
import time


dirname = os.path.dirname(__file__)
inputfile = os.path.join(dirname, 'input.txt')


def range_subset(range1, range2):
    """Whether range1 is a subset of range2."""
    if len(range1) == 1:
        return range1.start in range2
    if len(range2) == 1:
        return range2.start in range1
    if len(range1) > 1 and range1.step % range2.step:
        return False  # must have a single value or integer multiple step
    return range1.start in range2 and range1[-1] in range2


def part1(data):
    print('part1:')
    res = 0
    for line in data:
        ranges = line.split(",")
        ranges = [r.split("-") for r in ranges]
        ranges = [range(int(x[0]), int(x[1]) + 1) for x in ranges]
        if range_subset(ranges[0], ranges[1]):
            res += 1
        elif range_subset(ranges[1], ranges[0]):
            res += 1

    print(res)

def part2(data):
    print('part2:')
    res = 0
    for line in data:
        ranges = line.split(",")
        ranges = [r.split("-") for r in ranges]
        ranges = [range(int(x[0]), int(x[1]) + 1) for x in ranges]
        if len(set(ranges[0]).intersection(ranges[1])) > 0:
            res += 1
    print(res)


def main():
    currentDay = os.path.basename(__file__).split('.')[0]
    print(currentDay)
    with open(inputfile) as f:
        data = f.read().splitlines()
        part1(data)
        part2(data)


if __name__ == "__main__":
    start_time = time.time()
    main()
    print("--- %s seconds ---" % (time.time() - start_time))
