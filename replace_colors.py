import os
import re
import subprocess

replacements = {
    "AppColors.bgDeep": "Theme.of(context).scaffoldBackgroundColor",
    "AppColors.backgroundDark": "Theme.of(context).scaffoldBackgroundColor",
    "AppColors.surfaceContainerLowestDark": "Theme.of(context).colorScheme.surfaceContainerLowest",
    "AppColors.surfaceContainerLow": "Theme.of(context).colorScheme.surfaceContainerLow",
    "AppColors.surfaceContainerDark": "Theme.of(context).colorScheme.surfaceContainer",
    "AppColors.surfaceContainerHighestDark": "Theme.of(context).colorScheme.surfaceContainerHighest",
    "AppColors.surfaceVariantDark": "Theme.of(context).colorScheme.surfaceVariant",
    "AppColors.cardSolid": "Theme.of(context).colorScheme.surfaceContainerHighest",
    "AppColors.cardOverlay": "(Theme.of(context).cardTheme.color ?? Theme.of(context).colorScheme.surfaceContainerHighest)",
    "AppColors.textPrimary": "Theme.of(context).colorScheme.onSurface",
    "AppColors.onSurfaceDark": "Theme.of(context).colorScheme.onSurface",
    "AppColors.textMute": "Theme.of(context).colorScheme.onSurfaceVariant",
    "AppColors.onSurfaceVariantDark": "Theme.of(context).colorScheme.onSurfaceVariant",
    "AppColors.textDim": "Theme.of(context).colorScheme.onSurfaceVariant.withValues(alpha: 0.5)",
    "AppColors.outlineDark": "Theme.of(context).colorScheme.outline",
    "AppColors.outlineVariantDark": "Theme.of(context).colorScheme.outlineVariant",
    "AppColors.faint": "Theme.of(context).colorScheme.outlineVariant",
    "AppColors.accentBorder": "Theme.of(context).colorScheme.primary.withValues(alpha: 0.16)",
    "AppColors.accentGlow": "Theme.of(context).colorScheme.primary.withValues(alpha: 0.3)",
    "AppColors.accentSoft": "Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)",
    "AppColors.accent": "Theme.of(context).colorScheme.primary",
    "AppColors.bgSoft": "Theme.of(context).colorScheme.surfaceContainer",
    "AppColors.primaryGold": "Theme.of(context).colorScheme.primary",
    "AppColors.brandRed": "Theme.of(context).colorScheme.primary",
    "AppColors.onPrimaryGold": "Theme.of(context).colorScheme.onPrimary",
    "AppColors.ink": "Theme.of(context).colorScheme.onSurface",
    "AppColors.hairline": "(Theme.of(context).dividerTheme.color ?? Theme.of(context).colorScheme.outlineVariant)",
}

def process_file(filepath):
    if not filepath.endswith(".dart"): return
    # Skip theme and colors files to not replace token definitions
    if "app_theme.dart" in filepath or "app_colors.dart" in filepath: return
    
    with open(filepath, "r") as f:
        content = f.read()
        
    modified = False
    for k, v in replacements.items():
        if k in content:
            content = content.replace(k, v)
            modified = True
            
    if modified:
        with open(filepath, "w") as f:
            f.write(content)
        print(f"Replaced in {filepath}")

for root, _, files in os.walk("lib/"):
    for f in files:
        process_file(os.path.join(root, f))

print("Done with string replacements.")
