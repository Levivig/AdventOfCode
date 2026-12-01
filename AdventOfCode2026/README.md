# AdventOfCode2026

Python and Swift solutions for the [2026 Advent of Code](https://adventofcode.com/2026) challenges.

## Python

Day 1 is ready to run:

```sh
make run 1
```

Create and run another day from the repository root:

```sh
make setup 2
make run 2
```

Run one day's tests or all tests:

```sh
make test 1
make test
```

See [`python/README.md`](python/README.md) for the Python layout.

## Swift

Swift uses standalone scripts (no Xcode project or Swift package). Install the Swift command-line tools, then from `AdventOfCode2026/`:

```sh
make run 1 IMPL=swift
make test 1 IMPL=swift
make test IMPL=swift          # test all Swift days
make setup 2 IMPL=swift       # create swift/day02.swift
```

`IMPL` defaults to `python`; `IMPL=python` is also accepted explicitly. You can use `DAY=2` instead of a positional day. Each `swift/dayNN.swift` has `part1`, `part2`, `readInput`, and `test` functions. Its `readInput` reads the **same** `python/dayNN/example.txt` and `python/dayNN/input.txt` as Python, regardless of the current working directory. Swift setup creates these two files only if they do not already exist. Fill in the expected answers in `test()` as you solve the puzzle.

Run a script without Make if you prefer:

```sh
swift swift/day01.swift
swift swift/day01.swift --test
```

You can scaffold Python and Swift in either order for the same day (`make setup 2` and `make setup 2 IMPL=swift`); neither command replaces existing inputs or solutions. The starter files for both languages live in `.templates/`.

## Links

- [Advent of Code](https://adventofcode.com/)
- [Awesome Advent of Code](https://github.com/Bogdanp/awesome-advent-of-code)
