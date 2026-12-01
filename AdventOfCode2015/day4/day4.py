#!/usr/bin/env python3
# coding: utf-8


import hashlib
import time


text = "bgvyzdsv"


def part1():
    start_time = time.time()
    idx = 1
    while True:
        _text = text + str(idx)
        out = hashlib.md5(_text.encode('utf-8')).hexdigest()
        # print("in: {}\tout: {}".format(_text, out))
        if out[:5] == "00000":
            print("Part1: {}".format(idx))
            print("--- %s seconds ---" % (time.time() - start_time))
            break
        idx += 1


def part2():
    start_time = time.time()
    idx = 1
    while True:
        _text = text + str(idx)
        out = hashlib.md5(_text.encode('utf-8')).hexdigest()
        # print("in: {}\tout: {}".format(_text, out))
        if out[:6] == "000000":
            print("Part2: {}".format(idx))
            print("--- %s seconds ---" % (time.time() - start_time))
            break
        idx += 1


def main():
    part1()
    part2()


if __name__ == "__main__":
    main()
