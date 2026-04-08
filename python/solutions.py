# ============================================================
# PYTHON SOLUTIONS
# ============================================================


# Q1: Convert minutes to human-readable form
def minutes_to_human_readable(total_minutes):
    """
    Converts number of minutes into a human-readable string.

    Examples:
        130 -> "2 hrs 10 minutes"
        110 -> "1 hr 50 minutes"
        60  -> "1 hr"
        45  -> "45 minutes"
    """
    if total_minutes < 0:
        raise ValueError("Minutes cannot be negative")

    hours = total_minutes // 60
    minutes = total_minutes % 60

    if hours == 0:
        return f"{minutes} minutes"
    elif minutes == 0:
        hr_label = "hr" if hours == 1 else "hrs"
        return f"{hours} {hr_label}"
    else:
        hr_label = "hr" if hours == 1 else "hrs"
        return f"{hours} {hr_label} {minutes} minutes"


# Q2: Remove duplicates from a string using a loop
def remove_duplicates(input_string):
    """
    Removes duplicate characters using a loop.
    Preserves the order of first occurrence.

    Examples:
        "programming" -> "progamin"
        "hello"       -> "helo"
    """
    seen = []
    result = []

    for char in input_string:
        if char not in seen:
            seen.append(char)
            result.append(char)

    return "".join(result)


# ============================================================
# MAIN — Run and print examples
# ============================================================
if __name__ == "__main__":

    print("=== Q1: Minutes to Human Readable ===")
    test_cases = [130, 110, 60, 45, 0, 75, 120, 1440]
    for m in test_cases:
        print(f"  {m:4d} minutes  ->  {minutes_to_human_readable(m)}")

    print()

    print("=== Q2: Remove Duplicates from String ===")
    test_strings = ["programming", "hello", "aabbcc", "abcabc", "python"]
    for s in test_strings:
        print(f"  '{s}'  ->  '{remove_duplicates(s)}'")