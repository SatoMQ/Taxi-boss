# Safe Code Modification Rules

## Core principle
Preserve existing behavior before improving it.

## Before changing code
- Inspect the relevant code and its call sites first.
- Identify the root cause before implementing a fix.
- Identify existing behavior and invariants that must remain unchanged.
- For non-trivial changes, briefly state the implementation plan before editing.

## Modification rules
- Prefer the smallest change that correctly solves the problem.
- Do not refactor unrelated code.
- Do not rename, reorganize, or rewrite working systems unless explicitly requested.
- Do not change public APIs or existing behavior outside the requested scope.
- Reuse existing architecture and utilities when possible.
- Do not "fix" behavior that was not part of the request.

## After changing code
- Review the diff for unintended changes.
- Inspect affected call sites and dependencies.
- Run relevant tests, checks, or the project's existing verification commands.
- If tests are unavailable, perform a targeted manual verification.
- Report what changed, what was verified, and any remaining risks.

## When uncertain
- Do not guess about important existing behavior.
- Ask for clarification when requirements conflict.
- If a requested fix requires changing unrelated behavior, explain why before doing it.

## Large tasks
For large or risky changes:
1. Analyze the existing system.
2. Identify affected components and invariants.
3. Propose a short plan.
4. Implement incrementally.
5. Verify after each logical change.
6. Perform a final regression check.