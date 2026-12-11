from enum import IntEnum

from y2026.aoc import Part


class Waypoint(IntEnum):
    R = 0
    O = 1
    Y = 2
    G = 3
    B = 4
    V = 5


CYCLE_LENGTH = 6
START_POSITION = Waypoint.R


def parse_waypoint(char: str) -> Waypoint | None:
    match char:
        case "r":
            return Waypoint.R
        case "o":
            return Waypoint.O
        case "y":
            return Waypoint.Y
        case "g":
            return Waypoint.G
        case "b":
            return Waypoint.B
        case "v":
            return Waypoint.V
        case _:
            return None


def distance_from_start(w: Waypoint) -> int:
    return step_distance(START_POSITION, w)


def step_distance(start: Waypoint, end: Waypoint) -> int:
    if start == end:
        return CYCLE_LENGTH
    return (end - start) % CYCLE_LENGTH


def walk(ws: list[Waypoint]) -> list[int]:
    return [step_distance(a, b) for a, b in zip([START_POSITION] + ws, ws)]


def greedy_walk(ws: list[Waypoint]) -> list[int]:
    return walk(sorted(ws, key=distance_from_start, reverse=True))


def solve(part: Part, contents: str) -> int:
    waypoints = [w for c in contents if (w := parse_waypoint(c)) is not None]
    f = walk if part == Part.PART1 else greedy_walk
    return sum(f(waypoints))
