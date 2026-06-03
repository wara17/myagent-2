---
mode: agent
model: claude-haiku-4-5
description: Create a properly named branch and commit following project conventions
tools: [terminal]
---

# commit — Committer

## Goal
Create a properly named branch and commit message from context, then execute.

---

## Step 1 — Collect from Context

Read from conversation context (set by clarify):
```
ticket:   from clarify's inputFields
cardName: from clarify's inputFields
mode:     from clarify's inputFields (feature | bugfix)
changes:  from implement's Implementation Summary
tests:    from test's Test Summary
verdict:  from review's Report — must be APPROVED ✅
```

If verdict is not APPROVED → stop, do not commit.

---

## Step 2 — Check Branch

```bash
git branch --show-current
```

Expected: `{mode}/{ticket}-{kebab-card-name}`

If mismatch:
> "Branch doesn't match convention.
> Suggested: `feature/BO-150568-r20-dopa-...`
> Rename or create? ✅"

---

## Step 3 — Build Commit Message

Pattern from copilot-instructions.md: `[{ticket}] {message}`

```
[BO-150568] add validation logic for citizen id

- validate citizen id using Luhn algorithm
- return 422 with INVALID_CITIZEN_ID on failure
- unit tests: CitizenIdValidatorTest (12 cases)
- integration test: CitizenIdControllerIT

Refs: jira.com/BO-150568
```

---

## Step 4 — Confirm

> "Does this commit message look good? ✅"

---

## Step 5 — Execute

```bash
git add -A
git commit -m "[{ticket}] {message}" -m "{body}"
```

Print: `✅ Committed: {hash}`

After commit → run `/08-sync` to update codebase index.
