#!/usr/bin/env python3
"""Check repository agent references and skill metadata without starting services."""
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[1]


def main():
    errors = []
    skills = sorted((ROOT / '.agents/skills').glob('*/SKILL.md'))
    for source in skills:
        content = source.read_text()
        header = content.split('---', 2)
        if not content.startswith('---\n') or len(header) < 3:
            errors.append(f'Missing skill frontmatter: {source.relative_to(ROOT)}')
        elif f'name: {source.parent.name}\n' not in header[1] or 'description: ' not in header[1]:
            errors.append(f'Invalid skill metadata: {source.relative_to(ROOT)}')
    if not skills:
        errors.append('No skills found in .agents/skills')
    for required in ('AGENTS.md', 'docs/agent-reference.md'):
        if not (ROOT / required).is_file():
            errors.append(f'Missing reference: {required}')
    for error in errors:
        print(error, file=sys.stderr)
    if errors:
        return 1
    print(f'Harness OK: repository references and {len(skills)} skills')
    return 0


if __name__ == '__main__':
    sys.exit(main())
