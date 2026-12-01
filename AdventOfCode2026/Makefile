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
endif

TEST_IMPLS := $(IMPL)
ifeq ($(origin IMPL),file)
ifeq ($(strip $(DAY)),)
TEST_IMPLS := python swift
endif
endif

.PHONY: $(POSITIONAL_DAYS)
$(POSITIONAL_DAYS):
	@:

.PHONY: help setup run test setup-python run-python test-python test-day test-all setup-swift run-swift test-swift test-swift-day test-swift-all sync-swift-days

help:
	@printf '%s\n' \
		'Usage (setup/run default to Python; add IMPL=swift for Swift):' \
		'  make setup 2                  Create a day scaffold.' \
		'  make run 1                    Run a day solution.' \
		'  make test 1                   Test one day.' \
		'  make test                     Test all Python and Swift days.' \
		'  make test IMPL=python         Test only Python days.' \
		'  make setup 2 IMPL=swift      Create a standalone Swift day.' \
		'  make run 1 IMPL=swift        Run a Swift day.' \
		'  make test 1 IMPL=swift       Test a Swift day.' \
		'  make test IMPL=swift         Test all Swift days.'

setup: setup-$(IMPL)
run: run-$(IMPL)
test:
	@status=0; \
	for impl in $(TEST_IMPLS); do \
		$(MAKE) --no-print-directory "test-$$impl" DAY='$(DAY)' || status=1; \
	done; \
	exit "$$status"

setup-python:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make setup DAY=<day number: 1-25>' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	day_directory="day$${day_number}"; \
	python_directory="$$day_directory/python"; \
	solution_file="$$python_directory/day$${day_number}.py"; \
	test_file="$$python_directory/test_day$${day_number}.py"; \
	if [[ -e "$$solution_file" || -e "$$test_file" ]]; then \
		echo "Python scaffold for day $$((10#$$day_number)) already exists." >&2; exit 1; \
	fi; \
	mkdir -p "$$python_directory"; \
	touch "$$day_directory/input.txt" "$$day_directory/example.txt"; \
	cp .templates/day.py "$$solution_file"; \
	sed "s/DAY_NUMBER/$$day_number/g" .templates/test_day.py > "$$test_file"; \
	echo "Created Python scaffold for day $$((10#$$day_number)). Run it with: make run $$((10#$$day_number))"

run-python:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make run DAY=<day number: 1-25>' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	solution_file="day$${day_number}/python/day$${day_number}.py"; \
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
	day_directory="day$${day_number}/python"; \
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
	done < <(find . -type f -path './day[0-2][0-9]/python/test_*.py' -exec dirname {} \; | sort -u); \
	if [[ "$$found" -eq 0 ]]; then echo 'No tests found.' >&2; exit 1; fi; \
	exit "$$status"

setup-swift:
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make setup DAY=<day number: 1-25> IMPL=swift' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	day_directory="day$${day_number}"; \
	swift_directory="$$day_directory/swift"; \
	solution_file="$$swift_directory/main.swift"; \
	if [[ -e "$$swift_directory" ]]; then \
		echo "Swift scaffold for day $$((10#$$day_number)) already exists." >&2; exit 1; \
	fi; \
	mkdir -p "$$swift_directory"; \
	touch "$$day_directory/input.txt" "$$day_directory/example.txt"; \
	sed "s/DAY_NUMBER/$$day_number/g" .templates/day.swift > "$$solution_file"; \
	$(MAKE) --no-print-directory sync-swift-days || exit $$?; \
	echo "Created Swift scaffold for day $$((10#$$day_number)). Run it with: make run $$((10#$$day_number)) IMPL=swift"

sync-swift-days:
	@python3 scripts/sync-swift-days.py

run-swift: sync-swift-days
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make run DAY=<day number: 1-25> IMPL=swift' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	solution_file="day$${day_number}/swift/main.swift"; \
	if [[ ! -f "$$solution_file" ]]; then \
		echo "Swift solution for day $$((10#$$day_number)) does not exist. Create it with: make setup $$((10#$$day_number)) IMPL=swift" >&2; exit 1; \
	fi; \
	exec swift run --quiet "Day$${day_number}"

test-swift:
	@if [[ -n '$(DAY)' ]]; then \
		$(MAKE) --no-print-directory test-swift-day DAY='$(DAY)'; \
	else \
		$(MAKE) --no-print-directory test-swift-all; \
	fi

test-swift-day: sync-swift-days
	@day='$(DAY)'; \
	if [[ ! "$$day" =~ ^([1-9]|1[0-9]|2[0-5])$$ ]]; then \
		echo 'Usage: make test <day number: 1-25> IMPL=swift' >&2; exit 1; \
	fi; \
	day_number=$$(printf '%02d' "$$day"); \
	solution_file="day$${day_number}/swift/main.swift"; \
	if [[ ! -f "$$solution_file" ]]; then \
		echo "Swift solution for day $$((10#$$day_number)) does not exist." >&2; exit 1; \
	fi; \
	exec swift run --configuration release --quiet "Day$${day_number}" --test

test-swift-all: sync-swift-days
	@status=0; found=0; \
	for solution_file in day[0-2][0-9]/swift/main.swift; do \
		[[ -f "$$solution_file" ]] || continue; \
		found=1; \
		day_number=$${solution_file#day}; day_number=$${day_number%/swift/main.swift}; \
		if ! swift run --configuration release --quiet "Day$${day_number}" --test; then status=1; fi; \
	done; \
	if [[ "$$found" -eq 0 ]]; then echo 'No Swift days found.' >&2; exit 1; fi; \
	exit "$$status"
