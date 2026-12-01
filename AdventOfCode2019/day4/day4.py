#!/usr/bin/env python3
# coding: utf-8


import os


dirname = os.path.dirname(__file__)
inputfile = os.path.join(dirname, 'input.txt')


def hasDouble(num):
    string = str(num)
    occurances = {}
    for char in string:
        if char in occurances:
            return True
        else:
            occurances[char] = 1
    for item in occurances.items():
        if item[1] == 2:
            return True
    return False


def isIncreasing(num):
    string = str(num)
    for idx in range(0, len(string) - 1):
        if int(string[idx]) > int(string[idx+1]):
            return False
    return True


def notManyMatching(num):
    string = str(num)
    occurances = {}
    for char in string:
        if char in occurances:
            occurances[char] += 1
        else:
            occurances[char] = 1
    for item in occurances.items():
        if item[1] == 2:
            return True
    return False


def part1(data):
    for line in data:
        start = int(line.split('-')[0])
        end = int(line.split('-')[1])
        count = 0
        for num in range(start, end):
            if hasDouble(num) and isIncreasing(num):
                count += 1
        print(count)


def part2(data):
    for line in data:
        start = int(line.split('-')[0])
        end = int(line.split('-')[1])
        count = 0
        for num in range(start, end):
            if hasDouble(num) and isIncreasing(num) and notManyMatching(num):
                count += 1
        print(count)


def main():
    with open(inputfile) as f:
        data = f.read().splitlines()
    part1(data)
    part2(data)


if __name__ == "__main__":
    main()
