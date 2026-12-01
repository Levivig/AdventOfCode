# AdventOfCode2025

Python and Swift solutions for the [2025 Advent of Code](https://adventofcode.com/2025) challenges.

Each day keeps its shared inputs alongside its language-specific solutions:

```text
day01/
├── example.txt
├── input.txt
├── python/
│   ├── day01.py
│   └── test_day01.py
└── swift/                 # created when you scaffold Swift for the day
    └── main.swift
```

Day 1 has a completed Python solution. Day 2's Python solution is still in progress; its part-1 example and input tests currently fail until `is_valid` is implemented. Run these commands from `AdventOfCode2025/`:

```sh
make run 1                    # run Python (default)
make test 1                   # test one Python day
make test                     # test all available Python and Swift days
make setup 3                  # scaffold a new Python day
make setup 1 IMPL=swift       # scaffold Swift for an existing day
make run 1 IMPL=swift         # after scaffolding and solving it
make test IMPL=swift          # test all Swift days
```

Use `DAY=1` instead of a positional day if you prefer. You can scaffold Python and Swift in either order; setup will not overwrite existing solutions or input files. Both years use the starter files in [`../.templates/`](../.templates/) and the common Make rules in [`../aoc-shared/Makefile.days`](../aoc-shared/Makefile.days).

Python uses the standard-library `unittest` module. Swift uses a small Swift package (no Xcode project); each day imports `AoCHelpers` from the single local package in [`../aoc-shared/`](../aoc-shared/). Swift tests run in release configuration and print named results with a timed summary. The Makefile keeps `Package.swift` in sync with existing `dayNN/swift/main.swift` files. If you add or remove a Swift day and use `swift run` directly, run `make sync-swift-days` first.

## Links

- [Advent of Code](https://adventofcode.com/)
- [Awesome Advent of Code](https://github.com/Bogdanp/awesome-advent-of-code)
