from collections.abc import Iterable, Iterator
from pathlib import Path


def product_ids(input_data: str) -> Iterator[int]:
    """Yield every ID in the input ranges, including their endpoints."""
    for id_range in input_data.split(","):
        start, end = map(int, id_range.split("-"))
        yield from range(start, end + 1)


def part1(input_data: str) -> int:
    """Return the answer for the first puzzle part."""
    return sum(number for number in product_ids(input_data) if has_double(number))


def part2(input_data: str) -> int:
    """Return the answer for the second puzzle part."""
    return sum(number for number in product_ids(input_data) if has_any_repetition(number))


def has_double(number: int) -> bool:
    """Check whether the ID consists of exactly two matching groups."""
    digits = str(number)
    return len(digits) % 2 == 0 and has_repeated_digits(digits, [len(digits) // 2])


def has_any_repetition(number: int) -> bool:
    """Check whether the ID consists of a group repeated at least twice."""
    digits = str(number)
    return has_repeated_digits(digits, range(1, len(digits) // 2 + 1))


def has_repeated_digits(digits: str, group_sizes: Iterable[int]) -> bool:
    """Return whether any given group size repeats across the entire ID."""
    for size in group_sizes:
        if size <= 0 or size > len(digits) // 2 or len(digits) % size != 0:
            continue

        first_group = digits[:size]
        if all(digits[j:j + size] == first_group for j in range(size, len(digits), size)):
            return True

    return False



def read_input(filename: str) -> str:
    return (Path(__file__).parent.parent / filename).read_text().strip()


if __name__ == "__main__":
    print(part1(read_input("input.txt")))
    print(part2(read_input("input.txt")))
