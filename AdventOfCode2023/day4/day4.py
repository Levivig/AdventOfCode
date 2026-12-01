#!/usr/bin/env python3
# coding: utf-8


import os
import time


dirname = os.path.dirname(__file__)
inputfile = os.path.join(dirname, 'input.txt')


def part1(data):
    print('part1:')
    total = 0
    for line in data:
        (winners, own) = line.split(":")[1].split("|")
        winners = [int(x) for x in winners.split(" ") if x]
        own = [int(x) for x in own.strip().split(" ") if x]
        # print(own)
        (winners, own) = (set(winners), set(own))
        # print(winners.intersection(own))
        matches = len(winners.intersection(own))
        score = int(pow(2, matches - 1))
        total += score
    print(total)


def part2(data):
    print('part2:')
    for line in data:
        pass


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
