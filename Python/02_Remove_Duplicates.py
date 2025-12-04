# 02_Remove_Duplicates.py
"""Remove duplicate characters from a string using a loop.
Usage:
    python 02_Remove_Duplicates.py "mississippi"
Output:
    misp
"""
import sys

def remove_duplicates(s: str) -> str:
    result = []
    seen = set()
    for ch in s:
        if ch not in seen:
            result.append(ch)
            seen.add(ch)
    return ''.join(result)

if __name__ == '__main__':
    if len(sys.argv) > 1:
        inp = sys.argv[1]
        print(remove_duplicates(inp))
    else:
        # demo
        for s in ['banana','mississippi','aabbcc','']:
            print(f"{s} -> {remove_duplicates(s)}")
