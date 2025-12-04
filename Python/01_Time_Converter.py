# 01_Time_Converter.py
"""Convert minutes into human readable format.
Usage:
    python 01_Time_Converter.py 130
Output:
    2 hrs 10 minutes
"""
import sys

def convert_minutes(minutes: int) -> str:
    if minutes < 0:
        raise ValueError("minutes must be non-negative")
    hrs = minutes // 60
    mins = minutes % 60
    parts = []
    if hrs > 0:
        parts.append(f"{hrs} {'hr' if hrs==1 else 'hrs'}")
    if mins > 0 or hrs==0:
        parts.append(f"{mins} {'minute' if mins==1 else 'minutes'}")
    return " ".join(parts)

if __name__ == '__main__':
    if len(sys.argv) > 1:
        try:
            m = int(sys.argv[1])
            print(convert_minutes(m))
        except Exception as e:
            print('Error:', e)
    else:
        # demo
        for t in [130,110,45,0]:
            print(f"{t} -> {convert_minutes(t)}")
