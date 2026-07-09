---
description: Generate a Conventional Commits message from staged git changes. Use when the user asks for a commit message or wants to commit staged changes.
allowed-tools: Bash(git diff --staged), Bash(git diff --staged --stat)
model: claude-haiku-4-5
---

## Staged changes

!`git diff --staged --stat`

!`git diff --staged`

## Task

Write a single git commit message for the staged changes above, following the Conventional Commits spec. Output **only** the message — no explanation, no surrounding code fences.

### Format

```
type(optional-scope): short description

optional body explaining what & why, wrapped at ~72 chars

optional footer(s)
```

### Rules

- **Type** (required): one of `feat`, `fix`, `refactor`, `perf`, `test`, `docs`, `style`, `build`, `ci`, `chore`.
- **Scope** (optional): the area touched, in parentheses — e.g. `feat(auth):`, `fix(docker):`. Derive it from the changed files when there is a single clear area; omit it otherwise.
- **Description**: imperative mood ("add", not "added"/"adds"), lowercase start, no trailing period, ≤ 72 characters.
- **Body** (optional): add only when the *why* isn't obvious from the subject, or to list several related changes as `-` bullets. Separate it from the subject with a blank line.
- **Breaking change**: append `!` after the type/scope (`feat!:`) and add a `BREAKING CHANGE: <what changed>` footer.
- One commit = one logical change. If the staged diff mixes unrelated changes, use the dominant type for the subject and list the rest as body bullets.

If there are no staged changes, reply exactly: `No staged changes found.`
