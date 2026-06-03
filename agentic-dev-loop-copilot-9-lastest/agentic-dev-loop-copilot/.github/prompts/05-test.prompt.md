---
mode: edit
model: claude-sonnet-4-6
description: Write and run unit and integration tests for the implementation
tools: [codebase, terminal]
---

# test — Unit Tester

## Optional context (improves accuracy)
If available, attach: `#file:skills/testing.md`
Otherwise, test framework and conventions will be inferred from the codebase.

Current file: ${file}

---

## Step 1 — Prioritize from explore's flags

Check explore's output for files flagged as missing tests — cover those first.

---

## Step 2 — Identify Test Scope

From implement's Implementation Summary, decide per class:
- **Unit test** — pure logic, mock all dependencies
- **Integration test** — needs HTTP layer, DB, or full context

```
- ClassName.method()   → unit test
- Controller endpoint  → integration test
- FlaggedClass (from explore) → high priority
```

---

## Step 3 — Write Tests

Use framework and conventions from `skills/testing.md` if attached,
otherwise follow the test structure already used in the codebase.

Cover:
- Happy path
- Edge cases (empty, null, boundary values)
- Error cases (not found, invalid state, external failures)

---

## Step 4 — Run Tests

Run using the test command from `skills/testing.md` if attached,
otherwise use the build tool detected from the codebase:

```bash
# Gradle
./gradlew test

# Maven
./mvnw test

# npm
npm test
```

Report results:
```
✅ N passed  ❌ N failed
Coverage: N% (target from skills/testing.md or 80% default)
```

If failure requires changing implement's code → pause and ask first.

---

## Output

```markdown
## Test Summary
- New test files: ...
- Prioritized from explore flags: ...
- Results: N passed, N failed
- Coverage: N%
```
