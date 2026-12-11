# Advent of Code 2026

Haskell (`hs/`) and Python (`py/`) solutions for Advent of Code 2026.

## Haskell

```sh
cabal build all
cabal run y2026 -- <day> <part1|part2> <filename>
```

Input files are resolved relative to `inputs/` from the repo root. Example:

```sh
cabal run y2026 -- 4 part1 day4.txt
```

## Python

```sh
uv run --project py y2026 <day> <part1|part2> <filename>
```

Example:

```sh
uv run --project py y2026 2 part1 day2.txt
```
