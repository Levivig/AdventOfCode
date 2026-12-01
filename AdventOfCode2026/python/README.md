# Python solutions

Day 1 lives at `python/day01/`. Run it from the repository root:

```sh
make run 1
```

Create later day scaffolds with:

```sh
make setup 2
```

Each day contains a `dayNN.py` solution plus `input.txt` and `example.txt`. Solutions expose `part1(input_data: str)` and `part2(input_data: str)`; use `example.txt` while developing and put your puzzle input in `input.txt`. Swift days read these same files; you can create the Python scaffold before or after `make setup N IMPL=swift`.

Use the standard-library `unittest` module for tests. Run a day's tests from the repository root, for example:

```sh
make test 1
```
Run every day's tests with:

```sh
make test
```
