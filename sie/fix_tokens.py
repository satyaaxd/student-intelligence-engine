import os
import glob

replacements = {
    'AppSpacing.xs': 'AppSpacing.s4',
    'AppSpacing.sm': 'AppSpacing.s8',
    'AppSpacing.md': 'AppSpacing.s16',
    'AppSpacing.lg': 'AppSpacing.s24',
    'AppSpacing.xl': 'AppSpacing.s32',
    'AppSpacing.xxl': 'AppSpacing.s48',
    'AppRadius.sm': 'AppRadius.r4',
    'AppRadius.md': 'AppRadius.r8',
    'AppRadius.lg': 'AppRadius.r16',
    'AppRadius.xl': 'AppRadius.r24',
    'AppRadius.xxl': 'AppRadius.r32',
    'AppColors.accent1': 'AppColors.accent',
    'AppColors.accent2': 'AppColors.information',
    'AppColors.accent3': 'AppColors.supporting',
}

def replace_in_file(filepath):
    with open(filepath, 'r') as f:
        content = f.read()
    
    original = content
    for old, new in replacements.items():
        content = content.replace(old, new)
        
    if content != original:
        with open(filepath, 'w') as f:
            f.write(content)
        print(f"Updated {filepath}")

for root, dirs, files in os.walk('/Users/satyaa/sie/lib'):
    for file in files:
        if file.endswith('.dart'):
            replace_in_file(os.path.join(root, file))
