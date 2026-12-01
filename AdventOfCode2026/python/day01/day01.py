from pathlib import Path


def part1(input_data: str) -> int:
    """Return the answer for puzzle part 1."""
    data = process_data(input_data)

    sorted_dict = sort_data(data, reverse=True)

    a,b,c = [int(x) for x in get_first_n_keys(sorted_dict, 3)]
    return a * b * c


def part2(input_data: str) -> int:
    """Return the answer for puzzle part 2."""
    data = process_data(input_data)
    
    sorted_dict = sort_data(data, reverse=False)

    a,b,c = [int(x) for x in get_first_n_keys(sorted_dict, 3)]
    return a * b * c


def process_data(input_data: str) -> dict[str, int]:
    data: dict[str, int] = {}
    for line in input_data.splitlines():
        if line in data:
            data[line] += 1
        else:
            data[line] = 1
    return data


def sort_data(data: dict[str, int], reverse: bool = True) -> dict[str, int]:
    return {key: value for key, value in sorted(data.items(), key=lambda item: item[1], reverse=reverse)}


def get_first_n_keys(data: dict[str, int], n: int) -> list[str]:
    return list(data.keys())[:n]


def read_input(filename: str) -> str:
    return (Path(__file__).parent / filename).read_text().strip()


if __name__ == "__main__":
    input_data = read_input("input.txt")
    print(f"Part 1: {part1(input_data)}")
    print(f"Part 2: {part2(input_data)}")
