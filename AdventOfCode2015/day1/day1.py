#!/usr/bin/env python3
# coding: utf-8


def part1():
    floor = 0
    with open('input.txt') as file:  # Use file to refer to the file object
        while True:
            c = file.read(1)
            if not c:
                print("End of file")
                break
            if(c=="("):
                floor += 1
            elif(c==")"):
                floor -= 1

    print("Part1: {f}".format(f=floor))


def part2():
    position = 1
    floor = 0
    with open('input.txt') as file:  # Use file to refer to the file object
        while True:
            c = file.read(1)
            if not c:
                print("End of file")
                break
            if(c=="("):
                floor += 1
            elif(c==")"):
                floor -= 1
            if(floor == -1):
                print("Part2: {p}".format(p=position))
                break
            position += 1



def main():
    part1()
    part2()


if __name__ == "__main__":
    main()
