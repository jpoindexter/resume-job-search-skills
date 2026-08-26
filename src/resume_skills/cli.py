"""Terminal dispatcher for the resume skill pack."""

from __future__ import annotations

import argparse
import json
import re
import sys
from importlib import resources
from typing import Iterable


def load_routes() -> list[dict[str, object]]:
    route_file = resources.files("resume_skills").joinpath("routes.json")
    return json.loads(route_file.read_text(encoding="utf-8"))


def score_route(task: str, route: dict[str, object]) -> int:
    normalized = re.sub(r"\s+", " ", task.lower()).strip()
    score = 0
    for keyword in route["keywords"]:
        candidate = str(keyword).lower()
        if " " in candidate:
            matched = candidate in normalized
        else:
            matched = re.search(rf"\b{re.escape(candidate)}\b", normalized) is not None
        if matched:
            score += 2 if " " in candidate else 1
    return score


def route_task(task: str, limit: int = 4) -> list[dict[str, object]]:
    ranked = [
        (score_route(task, route), index, route)
        for index, route in enumerate(load_routes())
    ]
    ranked = [item for item in ranked if item[0] > 0]
    ranked.sort(key=lambda item: (-item[0], item[1]))
    if not ranked:
        names = {"resume-role-targeting", "resume-evidence-ledger"}
        return [route for route in load_routes() if route["name"] in names]
    selected = [item[2] for item in ranked[:limit]]
    if any(
        route["name"] in {"resume-tailoring", "resume-impact-bullets", "resume-risk-framing"}
        for route in selected
    ):
        ledger = next(route for route in load_routes() if route["name"] == "resume-evidence-ledger")
        if all(route["name"] != ledger["name"] for route in selected):
            selected.insert(1, ledger)
            if limit > 1:
                selected = selected[:limit]
    return selected


def print_routes(routes: Iterable[dict[str, object]]) -> None:
    for route in routes:
        print(f"{route['name']}: {route['summary']}")


def build_parser() -> argparse.ArgumentParser:
    parser = argparse.ArgumentParser(
        prog="resume-skills",
        description="Route resume and job-search work to grounded, modular skills.",
    )
    parser.add_argument("--version", action="version", version="%(prog)s 0.1.0")
    subparsers = parser.add_subparsers(dest="command")

    subparsers.add_parser("list", help="List all installed package routes.")

    route_parser = subparsers.add_parser("route", help="Select skills for a task.")
    route_parser.add_argument("task", nargs="+", help="Task to route.")
    route_parser.add_argument("--limit", type=int, default=4, choices=range(1, 7))

    prompt_parser = subparsers.add_parser("prompt", help="Print a ready-to-paste dispatcher prompt.")
    prompt_parser.add_argument("task", nargs="+", help="Task to route and execute.")
    return parser


def main(argv: list[str] | None = None) -> int:
    parser = build_parser()
    args = parser.parse_args(argv)
    if args.command is None:
        parser.print_help()
        return 0
    if args.command == "list":
        print_routes(load_routes())
        return 0

    task = " ".join(args.task).strip()
    selected = route_task(task, getattr(args, "limit", 4))
    if args.command == "route":
        print(f"Task: {task}")
        print("Selected skills:")
        print_routes(selected)
        return 0
    if args.command == "prompt":
        skill_names = ", ".join(f"${route['name']}" for route in selected)
        print(f"Use $resume to handle this task: {task}")
        print(f"Load these routed skills: {skill_names}.")
        print("Keep every claim evidence-grounded and report executed verification separately from assumptions.")
        return 0
    parser.error(f"unknown command: {args.command}")
    return 2


if __name__ == "__main__":
    sys.exit(main())
