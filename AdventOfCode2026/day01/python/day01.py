from pathlib import Path
from collections import Counter
from math import prod


def part1(input_data: str) -> int:
    """Return the answer for puzzle part 1."""
    return solve(input_data, reverse=True)


def part2(input_data: str) -> int:
    """Return the answer for puzzle part 2."""
    return solve(input_data, reverse=False)


def solve(input_data: str, reverse: bool = True) -> int:
    """Common function to solve both parts of the puzzle."""
    counts = Counter(int(x) for x in input_data.splitlines())
    common = counts.most_common()

    selected = common[:3] if reverse else common[-3:]
    return prod(key for key, _ in selected)


def read_input(filename: str) -> str:
    return (Path(__file__).parent.parent / filename).read_text().strip()


if __name__ == "__main__":
    input_data = read_input("input.txt")
    print(f"Part 1: {part1(input_data)}")
    print(f"Part 2: {part2(input_data)}")
