import implementation


def check(name, actual, expected):
    if actual != expected:
        raise AssertionError(f"{name}: expected {expected!r}, got {actual!r}")


def main():
    cases = [
        ("basic slug", implementation.slugify("  Summer Sale  "), "summer-sale"),
        ("punctuation", implementation.slugify("Café & Tea"), "café-tea"),
        ("runs", implementation.slugify("one---two"), "one-two"),
        ("summary order", implementation.summarize([{"name": "red"}, {"name": "blue"}]), "red, blue"),
        ("summary names", implementation.summarize([{"name": "North"}]), "North"),
        ("empty summary", implementation.summarize([]), ""),
    ]
    for name, actual, expected in cases:
        check(name, actual, expected)
        print(f"PASS {name}")


if __name__ == "__main__":
    main()
