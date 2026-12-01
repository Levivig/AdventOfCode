import unittest

import day01


class Day01Tests(unittest.TestCase):
    def test_example(self) -> None:
        input_data = day01.read_input("example.txt")
        self.assertEqual(day01.part1(input_data), "3")
        self.assertEqual(day01.part2(input_data), "6")

    def test_input(self) -> None:
        input_data = day01.read_input("input.txt")
        self.assertEqual(day01.part1(input_data), "1071")
        self.assertEqual(day01.part2(input_data), "6700")
