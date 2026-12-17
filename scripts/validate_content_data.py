#!/usr/bin/env python3
"""Validate the starter project's runtime JSON examples and basic schemas."""
from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
DATA = ROOT / "prototype" / "data"


def load_object(path: Path) -> dict[str, Any]:
    value = json.loads(path.read_text(encoding="utf-8"))
    if not isinstance(value, dict):
        raise ValueError(f"{path.relative_to(ROOT)}: root must be a JSON object")
    return value


def require(data: dict[str, Any], keys: tuple[str, ...], label: str) -> None:
    missing = [key for key in keys if key not in data]
    if missing:
        raise ValueError(f"{label}: missing required fields: {', '.join(missing)}")


def finite_number(value: Any, label: str, minimum: float | None = None) -> None:
    if isinstance(value, bool) or not isinstance(value, (int, float)):
        raise ValueError(f"{label}: expected a number")
    if minimum is not None and value < minimum:
        raise ValueError(f"{label}: must be >= {minimum}")
    if value != value or value in (float("inf"), float("-inf")):
        raise ValueError(f"{label}: must be finite")


def validate_guard() -> None:
    path = DATA / "enemies" / "cedar_guard.json"
    data = load_object(path)
    require(
        data,
        (
            "id", "schema_version", "health", "patrol_speed", "chase_speed",
            "patrol_distance", "detection_range", "vision_fov_degrees",
            "attack_range", "attack_facing_dot", "attack_windup",
            "attack_cooldown", "investigate_duration",
        ),
        "cedar_guard",
    )
    if not isinstance(data["id"], str) or not data["id"]:
        raise ValueError("cedar_guard.id must be a non-empty string")
    if data["schema_version"] != 1:
        raise ValueError("cedar_guard.schema_version must currently be 1")
    if isinstance(data["health"], bool) or not isinstance(data["health"], int) or data["health"] < 1:
        raise ValueError("cedar_guard.health must be a positive integer")
    for key in (
        "patrol_speed", "chase_speed", "patrol_distance", "detection_range",
        "vision_fov_degrees", "attack_range", "attack_windup",
        "attack_cooldown", "investigate_duration",
    ):
        finite_number(data[key], f"cedar_guard.{key}", 0.01)
    if not 30.0 <= data["vision_fov_degrees"] <= 180.0:
        raise ValueError("cedar_guard.vision_fov_degrees must be in [30, 180]")
    finite_number(data["attack_facing_dot"], "cedar_guard.attack_facing_dot", -1.0)
    if data["attack_facing_dot"] > 1.0:
        raise ValueError("cedar_guard.attack_facing_dot must be <= 1")


def validate_mission() -> None:
    path = DATA / "missions" / "cedar_shrine_clue.json"
    data = load_object(path)
    require(
        data,
        ("id", "schema_version", "title", "world_position", "interaction_range", "checkpoint_offset", "completion_message"),
        "cedar_shrine_clue",
    )
    if data["schema_version"] != 1:
        raise ValueError("cedar_shrine_clue.schema_version must currently be 1")
    for vector_name in ("world_position", "checkpoint_offset"):
        vector = data[vector_name]
        if not isinstance(vector, dict):
            raise ValueError(f"cedar_shrine_clue.{vector_name} must be an object")
        require(vector, ("x", "y", "z"), f"cedar_shrine_clue.{vector_name}")
        for axis in ("x", "y", "z"):
            finite_number(vector[axis], f"cedar_shrine_clue.{vector_name}.{axis}")
    finite_number(data["interaction_range"], "cedar_shrine_clue.interaction_range", 0.1)
    if not isinstance(data["title"], str) or not isinstance(data["completion_message"], str):
        raise ValueError("cedar_shrine_clue title and completion_message must be strings")


def validate_example(path: Path, required_keys: tuple[str, ...]) -> None:
    data = load_object(path)
    require(data, required_keys, path.stem)
    if data.get("schema_version") != 1:
        raise ValueError(f"{path.stem}.schema_version must currently be 1")


def main() -> int:
    try:
        validate_guard()
        validate_mission()
        validate_example(DATA / "items" / "recovery_charm.example.json", ("id", "display_name", "item_type", "effects"))
        validate_example(DATA / "dialogue" / "shrine_keeper.example.json", ("id", "speaker_id", "lines"))
    except (OSError, json.JSONDecodeError, ValueError) as error:
        print(f"Content-data validation FAILED: {error}")
        return 1
    print("Content-data validation passed: guard, shrine mission, item example, and dialogue example.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
