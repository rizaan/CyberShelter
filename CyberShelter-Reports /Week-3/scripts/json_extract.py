#!/usr/bin/env python3
"""json_extract.py - pull nested fields from JSON by path, without hardcoding values.

Usage: python3 json_extract.py --file response.json --fields "user.name" "items.0.id"
"""
import argparse
import json
import sys


def get_path(data, path: str):
    """Follow a dotted path like 'owner.login' or 'items.0.name' through dicts and lists."""
    current = data
    for key in path.split("."):
        if isinstance(current, list):
            current = current[int(key)]       # list index
        elif isinstance(current, dict):
            current = current[key]            # dict key
        else:
            raise KeyError(key)
    return current


def main() -> int:
    parser = argparse.ArgumentParser(description="Extract nested fields from a JSON file.")
    parser.add_argument("--file", required=True, help="JSON file to read")
    parser.add_argument("--fields", nargs="+", required=True, help="dotted paths, e.g. owner.login items.0.id")
    args = parser.parse_args()

    try:
        with open(args.file, encoding="utf-8") as handle:
            data = json.load(handle)
    except FileNotFoundError:
        print(f"Error: '{args.file}' not found", file=sys.stderr)
        return 1
    except json.JSONDecodeError as err:
        print(f"Error: invalid JSON - {err}", file=sys.stderr)
        return 1

    for path in args.fields:
        try:
            print(f"{path:<30}: {get_path(data, path)}")
        except (KeyError, IndexError, ValueError):
            print(f"{path:<30}: <not found>")
    return 0


if __name__ == "__main__":
    sys.exit(main())
