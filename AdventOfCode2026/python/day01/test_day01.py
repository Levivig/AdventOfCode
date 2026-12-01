import unittest

import day01


class Day01Tests(unittest.TestCase):
    def test_example(self) -> None:
        input_data = day01.read_input("example.txt")

        self.assertEqual(day01.part1(input_data), 186276)
        self.assertEqual(day01.part2(input_data), 193050)

    def test_input(self) -> None:
        input_data = day01.read_input("input.txt")

        self.assertEqual(day01.part1(input_data), 11420235)
        self.assertEqual(day01.part2(input_data), 54025476)


if __name__ == "__main__":
    unittest.main()
