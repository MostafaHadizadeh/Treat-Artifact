#!/usr/bin/env python3
import re
import statistics
import sys


def main():
    if len(sys.argv) < 2:
        print(f"Usage: {sys.argv[0]} <log_file>")
        sys.exit(1)

    filepath = sys.argv[1]
    pattern = re.compile(r"Average Time:\s*([+-]?\d+(?:\.\d+)?)")
    values = []

    try:
        with open(filepath, "r", encoding="utf-8") as f:
            for line in f:
                for match in pattern.findall(line):
                    values.append(float(match))
    except FileNotFoundError:
        print(f"Error: File '{filepath}' not found.")
        sys.exit(1)

    if not values:
        print("No 'Average Time:' values found.")
        sys.exit(0)

    avg = statistics.mean(values)
    med = statistics.median(values)
    gmean = (
        statistics.geometric_mean(values)
        if all(v > 0 for v in values)
        else float("nan")
    )
    std = statistics.stdev(values) if len(values) > 1 else 0.0

    print(f"Count:   {len(values)}")
    print(f"Average: {avg:.6f}")
    print(f"GMean:   {gmean:.6f}")
    print(f"Median:  {med:.6f}")
    print(f"Stdev:   {std:.6f}")


if __name__ == "__main__":
    main()
