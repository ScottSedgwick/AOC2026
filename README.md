# aoc2026

[![Hackage](https://img.shields.io/hackage/v/aoc2026.svg?logo=haskell)](https://hackage.haskell.org/package/aoc2026)
[![MIT license](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)

Advent of Code 2026.

## Quick start

Build the project (including tests):

```sh
cabal build --enable-tests
```

Run the test suite with direct output:

```sh
cabal test --test-show-details=direct
```

Run the executable:

```sh
cabal run aoc2026
```

## Project layout

This project follows a per-day structure:

- `src/DayXX/Lib.hs` — pure parsing/solver logic for a day
- `src/DayXX/Input.hs` — input file path resolution via `Paths_aoc2026`
- `data/DayXX/Test.txt` — sample input for tests
- `data/DayXX/Data.txt` — real puzzle input
- `test/DayXXSpec.hs` — Hspec tests for that day
- `test/Spec.hs` — Hspec discover entrypoint

For Day 1 specifically:

- Solver: `src/Day01/Lib.hs`
- Input paths: `src/Day01/Input.hs`
- Inputs: `data/Day01/Test.txt`, `data/Day01/Data.txt`
- Tests: `test/Day01Spec.hs`
