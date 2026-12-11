import sys

from y2026 import day2
from y2026.aoc import Solver, run_day

# Register day modules here as you add `solve(part: Part, text: str)` functions:
#   from y2026 import day2
#   DAYS: dict[int, Solver] = {2: day2.solve}
DAYS: dict[int, Solver] = {2: day2.solve}


def main() -> None:
    match sys.argv[1:]:
        case [day_arg, part_arg, filename]:
            try:
                day = int(day_arg)
            except ValueError:
                sys.exit(f"Invalid day: {day_arg!r}")
            solver = DAYS.get(day)
            if solver is None:
                sys.exit(f"Day {day} is not registered")
            run_day(solver, part_arg, filename)
        case _:
            sys.exit("Usage: y2026 <day> <part1|part2> <filename>")
