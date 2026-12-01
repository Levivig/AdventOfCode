# AdventOfCode2026

Python and Swift solutions for the [2026 Advent of Code](https://adventofcode.com/2026) challenges.

Each day keeps its inputs and both languages together:

```text
day01/
├── example.txt
├── input.txt
├── python/
│   ├── day01.py
│   └── test_day01.py
└── swift/
    └── main.swift
```

Run these commands from `AdventOfCode2026/`:

```sh
make setup 2                  # scaffold a Python day (default)
make setup 2 IMPL=swift       # scaffold Swift for the same day
make run 1                    # run Python
make run 1 IMPL=swift         # run Swift
make test 1                   # test one Python day
make test 1 IMPL=swift        # test one Swift day
make test                     # test all Python and Swift days
make test IMPL=python         # test only Python days
make test IMPL=swift          # test only Swift days
```

Use `DAY=2` instead of a positional day if you prefer. You can scaffold Python and Swift in either order; setup will not overwrite existing solutions or input files. Both years use the starter files in [`../.templates/`](../.templates/) and the common Make rules in [`../aoc-shared/Makefile.days`](../aoc-shared/Makefile.days).

Python uses the standard-library `unittest` module. Swift uses a small Swift package (no Xcode project); each day imports `readInput`, `check`, `testCase`, `runTests`, and `runDay` from the single local [`AoCHelpers` package](../aoc-shared/). Swift tests run in release configuration and print named `test_example` and `test_input` results, plus a timed summary (`make run ... IMPL=swift` still uses debug). The Makefile syncs `Package.swift` with existing `dayNN/swift/main.swift` files before Swift runs and tests, so deleting a day removes its target too. If you add or remove a day and then run Swift without Make, run `make sync-swift-days` first; then use `swift run Day01` or `swift run -c release Day01 --test`.

## Links

- [Advent of Code](https://adventofcode.com/)
- [Awesome Advent of Code](https://github.com/Bogdanp/awesome-advent-of-code)
