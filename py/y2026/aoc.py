import sys
from collections.abc import Callable
from enum import StrEnum
from pathlib import Path

INPUTS_DIR = Path("inputs")


class Part(StrEnum):
    PART1 = "part1"
    PART2 = "part2"


type Solver = Callable[[Part, str], object]


def parse_part(arg: str) -> Part:
    try:
        return Part(arg)
    except ValueError:
        sys.exit(f"Invalid part: {arg!r} (expected 'part1' or 'part2')")


def run_day(solve: Solver, part_arg: str, filename: str) -> None:
    part = parse_part(part_arg)
    contents = (INPUTS_DIR / filename).read_text()
    print(solve(part, contents))
