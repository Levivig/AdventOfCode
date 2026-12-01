#!/usr/bin/env python3
# coding: utf-8


class Operation:
    def __init__(self, left, right, operand): 
        self.left = left
        self.right = right
        self.operand = operand

    def __str__(self):
        return "{l} {op} {r}".format(l=self.left, op=self.operand, r=self.right)

    def __hash__(self):
        return hash(self.left, self.operand, self.right)

    def __eq__(self, other):
        return (self.left, self.operand, self.right) == (other.left, other.operand,other.right)

    def __ne__(self, other):
        # Not strictly necessary, but to avoid having both x==y and x!=y
        # True at the same time
        return not(self == other)


def part1():
    out = {}
    while True:
        with open('input.txt') as file:
            for line in file:
                parts = line.split()
                if len(parts) == 3:
                    out[parts[-1]] = parts[0]
            
                if parts[0] == "NOT":
                    if parts[1] in out:
                        if parts[1].isdigit():
                            out[parts[-1]] = ~parts[1]
                        else:
                            out[parts[-1]] = ~out[parts[-1]][1]
                    else:
                        out[parts[-1]] = ["NOT", parts[1]]
                if parts[1] == "AND":
                    if parts[0] in out and parts[3] in out or parts[0] in out and parts[3].isdigit() or parts[3] in out and parts[0].isdigit():
                        out[parts[-1]] = parts[0] & parts[3]
                    else:
                        out[parts[-1]] = ["AND",parts[0],parts[3]]
                if parts[1] == "OR":
                    if parts[0] in out and parts[3] in out or parts[0] in out and parts[3].isdigit() or parts[3] in out and parts[0].isdigit():
                        out[parts[-1]] = parts[0] | parts[3]
                    else:
                        out[parts[-1]] = ["OR",parts[0],parts[3]]
                if parts[1] == "RSHIFT":
                    if parts[0] in out:
                        out[parts[-1]] = parts[0] >> parts[3]
                    else:
                        out[parts[-1]] = ["RSHIFT",parts[0],parts[3]]
                if parts[1] == "LSHIFT":
                    if parts[0] in out:
                        out[parts[-1]] = parts[0] << parts[3] 
                    else:
                        out[parts[-1]] = ["LSHIFT",parts[0],parts[3]]
                print(out)


def part2():
    pass


def main():
    part1()
    part2()


if __name__ == "__main__":
    main()
