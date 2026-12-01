from pathlib import Path


def part1(input_data: str) -> str:
    """Return the answer for puzzle part 1."""
    # Solution here.
    return input_data


def part2(input_data: str) -> str:
    """Return the answer for puzzle part 2."""
    # Solution here.
    return input_data


def read_input(filename: str) -> str:
    return (Path(__file__).parent.parent / filename).read_text().strip()


if __name__ == "__main__":
    input_data = read_input("input.txt")
    print(f"Part 1: {part1(input_data)}")
    print(f"Part 2: {part2(input_data)}")
