#!/usr/bin/env python3
# coding: utf-8


def numberOfVowelsIn(text):
    vowels = "aeiou"
    count = 0
    for v in vowels:
        count += text.lower().count(v)
    return count


def hasDoubleCharacters(text):
    for idx in range(1,len(text) - 1):
        if text[idx-1] == text[idx]:
            return True
    return False



def containsBadString(text):
    if "ab" in text:
        return True
    if "cd" in text:
        return True
    if "pq" in text:
        return True
    if "xy" in text:
        return True
    return False



def part1():
    total = 0
    with open('input.txt') as file:
        for line in file:
            if numberOfVowelsIn(line) >= 3 and hasDoubleCharacters(line) and not containsBadString(line):
                total += 1

    print(total)


def containsPairs(text):
    for idx in range(0,len(text) - 1):
        for idx1 in range(idx+2,len(text) - 1):
            if text[idx] == text[idx1] and text[idx+1] == text[idx1+1]:
                return True
    return False


def hasPattern(text):
    for idx in range(0,len(text) - 2):
        if text[idx] == text[idx+2]:
            return True
    return False


def part2():
    total = 0
    with open('input.txt') as file:
        for line in file:
            print("{} {} {}".format(line,containsPairs(line),hasPattern(line)))
            if containsPairs(line) and hasPattern(line):
                total += 1

    print(total)


def main():
    print(hasPattern("xyx"))
    part1()
    part2()


if __name__ == "__main__":
    main()
