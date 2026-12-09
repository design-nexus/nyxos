#!/usr/bin/env python3
# Tidy NyxOS's section of limine.conf: the newest generation's Default and Recovery sit at
# the top level, and every older generation goes in a collapsed Generations folder.
# limine-install.py writes the section expanded with every generation shown; boot.nix runs
# this after each install and activation. It is idempotent: a file already tidied is left alone.
import os
import re
import sys

path = sys.argv[1]
if not os.path.exists(path):
    sys.exit(0)

with open(path) as f:
    text = f.read()

if "\n/Generations\n" in text:
    sys.exit(0)

START = "# NyxOS boot entries start here\n"
END = "# NyxOS boot entries end here"
head, start_sep, rest = text.partition(START)
block, end_sep, tail = rest.partition(END)
if not (start_sep and end_sep):
    sys.exit(0)

current, older = [], []
mode = None
for line in block.split("\n"):
    if line in ("", "/+NyxOS default profile"):
        continue
    if line.startswith("//+Generation "):
        mode = "current"
        continue
    if line.startswith("//Generation "):
        mode = "older"
    if mode == "current":
        if line == "///Default":
            current.append("/NyxOS")
        elif line == "///recovery":
            current.append("/Recovery")
        else:
            current.append(line)
    elif mode == "older":
        older.append(line)

body = current + (["/Generations"] + older if older else [])
new_block = "\n".join(body) + "\n\n"
new_head = re.sub(r"^default_entry: .*$", "default_entry: 1", head, flags=re.M)
new_text = new_head + START + new_block + END + tail

tmp = path + ".tmp"
with open(tmp, "w") as f:
    f.write(new_text)
    f.flush()
    os.fsync(f.fileno())
os.rename(tmp, path)
