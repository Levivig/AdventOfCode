import unittest

import day02


class Day02Tests(unittest.TestCase):
    # Part 1: IDs made from a digit sequence repeated exactly twice.
    def test_example(self) -> None:
        input_data = day02.read_input("example.txt")
        self.assertEqual(day02.part1(input_data), 1227775554)
        self.assertEqual(day02.part2(input_data), 4174379265)

    def test_input(self) -> None:
        input_data = day02.read_input("input.txt")
        self.assertEqual(day02.part1(input_data), 24043483400)
        self.assertEqual(day02.part2(input_data), 38262920235)
