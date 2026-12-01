import unittest

import dayDAY_NUMBER

class DayDAY_NUMBERTests(unittest.TestCase):
    def test_example(self) -> None:
        input_data = dayDAY_NUMBER.read_input("example.txt")

        self.assertEqual(dayDAY_NUMBER.part1(input_data), "")
        self.assertEqual(dayDAY_NUMBER.part2(input_data), "")

    def test_input(self) -> None:
        input_data = dayDAY_NUMBER.read_input("input.txt")

        self.assertEqual(dayDAY_NUMBER.part1(input_data), "")
        self.assertEqual(dayDAY_NUMBER.part2(input_data), "")
