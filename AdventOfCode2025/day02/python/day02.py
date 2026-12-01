from pathlib import Path


def solve(input_data: str) -> int:
    """Return the answers for both puzzle parts."""
    # Solution here.

    res = 0

    for id_range in input_data.split(","):
        start, end = map(int, id_range.split("-"))

        for i in range(start, end + 1):
            if not is_valid(i):
                res += i

    return res

def is_valid(number: int) -> bool:
    """Check if the number is valid according to the puzzle rules."""
    digits = [int(d) for d in str(number)]
    has_double = False

    

    return not has_double


def read_input(filename: str) -> str:
    return (Path(__file__).parent.parent / filename).read_text().strip()


if __name__ == "__main__":
    print(solve(read_input("input.txt")))
