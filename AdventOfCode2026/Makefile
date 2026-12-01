SHELL := /bin/bash
IMPL ?= python

ifneq ($(IMPL),python)
ifneq ($(IMPL),swift)
$(error IMPL must be python or swift)
endif
endif

VALID_DAYS := 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23 24 25
POSITIONAL_DAYS := $(filter $(VALID_DAYS),$(MAKECMDGOALS))

ifneq ($(strip $(POSITIONAL_DAYS)),)
ifneq ($(words $(POSITIONAL_DAYS)),1)
$(error Specify only one day number)
endif
ifneq ($(strip $(DAY)),)
ifneq ($(DAY),$(POSITIONAL_DAYS))
$(error Specify the day either positionally or with DAY=, not both)
endif
else
DAY := $(POSITIONAL_DAYS)
endif
.PHONY: $(POSITIONAL_DAYS)
$(POSITIONAL_DAYS):
	@:
endif

.PHONY: help setup run test setup-python run-python test-python test-day test-all setup-swift run-swift test-swift test-swift-day test-swift-all

help:
	@printf '%s\n' \
		'Usage (defaults to Python; add IMPL=swift for Swift):' \
		'  make setup 2                  Create a day scaffold.' \
		'  make run 1                    Run a day solution.' \
		'  make test 1                   Test one day.' \
		'  make test                     Test all days for that language.' \
		'  make setup 2 IMPL=swift      Create a standalone Swift day.' \
		'  make run 1 IMPL=swift        Run a Swift day.' \
		'  make test 1 IMPL=swift       Test a Swift day.' \
		'  make test IMPL=swift         Test all Swift days.'

setup: setup-$(IMPL)
run: run-$(IMPL)
test: test-$(IMPL)

setup-python:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make setup DAY=<day number: 1-25>' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	day_directory="python/day$${day_number}"; \
	solution_file="$$day_directory/day$${day_number}.py"; \
	test_file="$$day_directory/test_day$${day_number}.py"; \
	if [[ -e "$$solution_file" || -e "$$test_file" ]]; then \
		echo "Python scaffold for day $$((10#$$day_number)) already exists." >&2; exit 1; \
	fi; \
	mkdir -p "$$day_directory"; \
	touch "$$day_directory/input.txt" "$$day_directory/example.txt"; \
	printf '%s\n' \
		'from pathlib import Path' \
		'' \
		'' \
		'def part1(input_data: str) -> str:' \
		'    """Return the answer for puzzle part 1."""' \
		'    # Solution here.' \
		'    return input_data' \
		'' \
		'' \
		'def part2(input_data: str) -> str:' \
		'    """Return the answer for puzzle part 2."""' \
		'    # Solution here.' \
		'    return input_data' \
		'' \
		'' \
		'def read_input(filename: str) -> str:' \
		'    return (Path(__file__).parent / filename).read_text().strip()' \
		'' \
		'' \
		'if __name__ == "__main__":' \
		'    input_data = read_input("input.txt")' \
		'    print(f"Part 1: {part1(input_data)}")' \
		'    print(f"Part 2: {part2(input_data)}")' \
		> "$$solution_file"; \
	{ \
		printf '%s\n' 'import unittest' '' "import day$${day_number}" '' "class Day$${day_number}Tests(unittest.TestCase):"; \
		printf '%s\n' '    def test_example(self) -> None:' '        input_data = day'"$$day_number"'.read_input("example.txt")' '' '        self.assertEqual(day'"$$day_number"'.part1(input_data), "")' '        self.assertEqual(day'"$$day_number"'.part2(input_data), "")' '' '    def test_input(self) -> None:' '        input_data = day'"$$day_number"'.read_input("input.txt")' '' '        self.assertEqual(day'"$$day_number"'.part1(input_data), "")' '        self.assertEqual(day'"$$day_number"'.part2(input_data), "")'; \
	} > "$$test_file"; \
	echo "Created Python scaffold for day $$((10#$$day_number)). Run it with: make run $$((10#$$day_number))"

run-python:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make run DAY=<day number: 1-25>' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	solution_file="python/day$${day_number}/day$${day_number}.py"; \
	if [[ ! -f "$$solution_file" ]]; then \
		echo "Python solution for day $$((10#$$day_number)) does not exist. Create it with: make setup $$((10#$$day_number))" >&2; exit 1; \
	fi; \
	exec python3 "$$solution_file"

test-python:
	@if [[ -n '$(DAY)' ]]; then \
		$(MAKE) --no-print-directory test-day DAY='$(DAY)'; \
	else \
		$(MAKE) --no-print-directory test-all; \
	fi

test-day:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make test <day number: 1-25>' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	day_directory="python/day$${day_number}"; \
	if [[ ! -d "$$day_directory" ]]; then \
		echo "Python solution for day $$((10#$$day_number)) does not exist." >&2; exit 1; \
	fi; \
	if ! compgen -G "$$day_directory/test_*.py" > /dev/null; then \
		echo "No tests found for day $$((10#$$day_number))." >&2; exit 1; \
	fi; \
	python3 -m unittest discover -s "$$day_directory" -p 'test_*.py' -v

test-all:
	@status=0; found=0; \
	while IFS= read -r day_directory; do \
		found=1; \
		if ! python3 -m unittest discover -s "$$day_directory" -p 'test_*.py' -v; then status=1; fi; \
	done < <(find python -type f -name 'test_*.py' -exec dirname {} \; | sort -u); \
	if [[ "$$found" -eq 0 ]]; then echo 'No tests found.' >&2; exit 1; fi; \
	exit "$$status"

setup-swift:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make setup DAY=<day number: 1-25> IMPL=swift' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	solution_file="swift/day$${day_number}.swift"; \
	if [[ -e "$$solution_file" ]]; then \
		echo "Swift scaffold for day $$((10#$$day_number)) already exists." >&2; exit 1; \
	fi; \
	mkdir -p "python/day$${day_number}"; \
	touch "python/day$${day_number}/input.txt" "python/day$${day_number}/example.txt"; \
	sed "s/DAY_NUMBER/$$day_number/g" swift/template.swift > "$$solution_file"; \
	echo "Created Swift scaffold for day $$((10#$$day_number)). Run it with: make run $$((10#$$day_number)) IMPL=swift"

run-swift:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make run DAY=<day number: 1-25> IMPL=swift' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	solution_file="swift/day$${day_number}.swift"; \
	if [[ ! -f "$$solution_file" ]]; then \
		echo "Swift solution for day $$((10#$$day_number)) does not exist. Create it with: make setup $$((10#$$day_number)) IMPL=swift" >&2; exit 1; \
	fi; \
	exec swift "$$solution_file"

test-swift:
	@if [[ -n '$(DAY)' ]]; then \
		$(MAKE) --no-print-directory test-swift-day DAY='$(DAY)'; \
	else \
		$(MAKE) --no-print-directory test-swift-all; \
	fi

test-swift-day:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make test <day number: 1-25> IMPL=swift' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	solution_file="swift/day$${day_number}.swift"; \
	if [[ ! -f "$$solution_file" ]]; then \
		echo "Swift solution for day $$((10#$$day_number)) does not exist." >&2; exit 1; \
	fi; \
	exec swift "$$solution_file" --test

test-swift-all:
	@status=0; found=0; \
	for solution_file in swift/day[0-2][0-9].swift; do \
		[[ -f "$$solution_file" ]] || continue; \
		found=1; \
		if ! swift "$$solution_file" --test; then status=1; fi; \
	done; \
	if [[ "$$found" -eq 0 ]]; then echo 'No Swift days found.' >&2; exit 1; fi; \
	exit "$$status"
