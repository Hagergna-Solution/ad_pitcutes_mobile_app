import subprocess
import re

import os

# First, fix the 'Strong' error in home_page.dart
hp_path = "lib/features/home/presentation/pages/home_page.dart"
with open(hp_path, 'r') as f:
    hc = f.read()
# "Theme.of(context).colorScheme.primary.withValues(alpha: 0.16)Strong" -> Theme...withValues(alpha: 0.3)
hc = hc.replace("Theme.of(context).colorScheme.primary.withValues(alpha: 0.16)Strong", "Theme.of(context).colorScheme.primary.withValues(alpha: 0.3)")
with open(hp_path, 'w') as f:
    f.write(hc)

# Run flutter analyze to get output
res = subprocess.run(["flutter", "analyze"], capture_output=True, text=True)
output = res.stdout + "\n" + res.stderr

# Find all error lines like path.dart:line:col
pattern = re.compile(r'(lib/[a-zA-Z0-9_./]+\.dart):(\d+):(\d+)')
matches = pattern.findall(output)

files_to_fix = {}
for m in matches:
    path, line, col = m
    files_to_fix.setdefault(path, set()).add(int(line))

for path, lines in files_to_fix.items():
    if not os.path.exists(path): continue
    
    with open(path, 'r') as f:
        file_lines = f.read().split('\n')
    
    lines_sorted = sorted(list(lines), reverse=True)
    for line_idx in lines_sorted:
        idx = line_idx - 1 # 0-indexed
        
        # look from idx upwards up to 15 lines
        for i in range(idx, max(-1, idx-15), -1):
            if "const " in file_lines[i] or "const\t" in file_lines[i]:
                # replace exact word boundary for const
                file_lines[i] = re.sub(r'\bconst\s+', '', file_lines[i], count=1)
                break
                
    with open(path, 'w') as f:
        f.write('\n'.join(file_lines))

print("Fixed constants successfully!")
