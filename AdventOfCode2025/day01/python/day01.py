from pathlib import Path

def part1(input_data: str) -> str:
    """Return the answers for both puzzle parts."""

    current = 50
    res = 0

    for line in input_data.splitlines():
        (direction, distance) = line[0], int(line[1:])
        if direction == "L":
            current = (current - distance) % 100
        elif direction == "R":
            current = (current + distance) % 100

        if current == 0:
            res += 1

    return str(res)

def part2(input_data: str) -> str:
    """Return the answer for puzzle part 2."""

    current = 50
    res = 0

    for line in input_data.splitlines():
        (direction, distance) = line[0], int(line[1:])

        while distance > 0:
            if direction == "L":
                current = (current - 1) % 100
            elif direction == "R":
                current = (current + 1) % 100

            if current == 0:
                res += 1
            distance -= 1

    return str(res)



def read_input(filename: str) -> str:
    return (Path(__file__).parent.parent / filename).read_text().strip()


if __name__ == "__main__":
    input_data = read_input("input.txt")
    print(f"Part 1: {part1(input_data)}")
    print(f"Part 2: {part2(input_data)}")
