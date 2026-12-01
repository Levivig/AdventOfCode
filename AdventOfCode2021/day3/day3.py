#!/usr/bin/env python3
# coding: utf-8


import os
import time


dirname = os.path.dirname(__file__)
inputfile = os.path.join(dirname, 'input.txt')


def part1(data):
    print('part1:')
    lineLenght = 0
    bits = {}
    for line in data:
        if lineLenght == 0:
            lineLenght = len(line)
            for idx in range(0, lineLenght):
                bits[idx] = []
        number = list(line)
        for idx in range(0, lineLenght):
            bits[idx].append(int(number[idx]))
    # print(bits)
    gamma = ''
    epsilon = ''
    for idx in range(0, lineLenght):
        zeros = bits[idx].count(0)
        ones = bits[idx].count(1)
        if zeros > ones:
            gamma += '0'
            epsilon += '1'
        else:
            gamma += '1'
            epsilon += '0'
    gamma = int(gamma, 2)
    epsilon = int(epsilon, 2)
    print(gamma * epsilon)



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
