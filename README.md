# Advent of Code

A consolidated archive of [Advent of Code](https://adventofcode.com/) solutions.

Solutions are organized by year in the `AdventOfCodeYYYY` directories. Years through 2024 retain their original language, tooling, and project layout. The 2025 and 2026 directories share the templates in [`.templates/`](.templates/) and the Swift helpers and Make rules in [`aoc-shared/`](aoc-shared/).

## 2025–2026

From either year's directory, use:

```sh
make setup 3
make run 1
make test 1
make test
make setup 2 IMPL=swift
make run 1 IMPL=swift
```

`make test` runs whichever Python and Swift tests exist; it skips Swift if no Swift day has been created yet.
