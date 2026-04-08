# ============================================================
# TESTS for solutions.py
# ============================================================
from solutions import minutes_to_human_readable, remove_duplicates


def test_minutes_to_human_readable():
    assert minutes_to_human_readable(130)  == "2 hrs 10 minutes"
    assert minutes_to_human_readable(110)  == "1 hr 50 minutes"
    assert minutes_to_human_readable(60)   == "1 hr"
    assert minutes_to_human_readable(120)  == "2 hrs"
    assert minutes_to_human_readable(45)   == "45 minutes"
    assert minutes_to_human_readable(0)    == "0 minutes"
    assert minutes_to_human_readable(75)   == "1 hr 15 minutes"
    assert minutes_to_human_readable(1440) == "24 hrs"
    print("All Q1 tests passed!")


def test_remove_duplicates():
    assert remove_duplicates("hello")       == "helo"
    assert remove_duplicates("programming") == "progamin"
    assert remove_duplicates("aabbcc")      == "abc"
    assert remove_duplicates("abcabc")      == "abc"
    assert remove_duplicates("")            == ""
    assert remove_duplicates("python")      == "python"
    print("All Q2 tests passed!")


if __name__ == "__main__":
    test_minutes_to_human_readable()
    test_remove_duplicates()