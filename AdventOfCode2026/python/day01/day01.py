from pathlib import Path
from functools import reduce
from operator import mul


def part1(input_data: str) -> int:
    """Return the answer for puzzle part 1."""
    return solve(input_data, reverse=True)


def part2(input_data: str) -> int:
    """Return the answer for puzzle part 2."""
    return solve(input_data, reverse=False)


def solve(input_data: str, reverse: bool = True) -> int:
    """Common function to solve both parts of the puzzle."""
    data = process_data(input_data)

    sorted_dict = sort_data(data, reverse=reverse)

    return reduce(mul, get_first_n_keys(sorted_dict, 3))


def process_data(input_data: str) -> dict[str, int]:
    """Count the occurrences of each line in the input data and return a dictionary."""
    data: dict[str, int] = {}
    for line in input_data.splitlines():
        if line in data:
            data[line] += 1
        else:
            data[line] = 1
    return data


def sort_data(data: dict[str, int], reverse: bool = True) -> dict[str, int]:
    """Sort the dictionary by its values and return a new dictionary."""
    return {key: value for key, value in sorted(data.items(), key=lambda item: item[1], reverse=reverse)}


def get_first_n_keys(data: dict[str, int], n: int) -> list[int]:
    """Get the first n keys from the dictionary and return them as a list of integers."""
    return [int(x) for x in list(data.keys())[:n]]


def read_input(filename: str) -> str:
    return (Path(__file__).parent / filename).read_text().strip()


if __name__ == "__main__":
    input_data = read_input("input.txt")
    print(f"Part 1: {part1(input_data)}")
    print(f"Part 2: {part2(input_data)}")
