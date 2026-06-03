---
mode: ask
model: claude-sonnet-4-6
description: Final quality gate — review against requirements, behavior, tests, and security
tools: [codebase]
---

# review — Reviewer

## Optional context (improves accuracy)
If available, attach:
- `#file:skills/testing.md` — for coverage target check
- `#file:skills/domain-patterns.md` — for code quality checks

Otherwise, conventions will be inferred from the codebase.

---

## Step 1 — Recap Context

```
Requirements (from clarify): Story 1, Story 2...
Current Behavior (from explore): entry points, high-impact classes...
Implementation (from implement): created, modified, deviations...
Tests (from test): N passed, coverage N%
```

---

## Step 2 — Requirements & AC Review

For each Story from /01-clarify's Requirements, check every AC:

```
### Story 1: [title]
✅ Story met overall

Acceptance Criteria:
- [x] AC 1 — implemented in `src/.../ClassName`
- [x] AC 2 — covered by test `should return 422 when invalid`
- [ ] AC 3 — NOT implemented  [critical]

Edge Cases:
- [x] empty input handled
- [ ] concurrent access not handled  [warning]
```

Any unchecked AC → flag as critical before proceeding.

Also verify non-functional requirements from /01-clarify:
```
✅ Performance: no N+1 queries introduced
✅ Security: input validated
⚠️ Observability: no audit logging added  [warning]
```

---

## Step 3 — Regression Review

```
✅ API contract unchanged
⚠️ Return type changed — intentional?  [warning]
❌ Consumer no longer acks on failure  [critical]
```

Pay extra attention to classes explore flagged as high-impact.

---

## Step 4 — Test Review

```
✅ Happy path covered
✅ explore-flagged files now tested
⚠️ Edge case not tested  [warning]
```

Check coverage meets target from `skills/testing.md` or 80% default.

---

## Step 5 — Code Quality Review

Use patterns from `skills/domain-patterns.md` if attached,
otherwise infer expected patterns from the existing codebase:

```
✅ Error handling within correct layer
✅ No hardcoded values
⚠️ Readability issue  [suggestion]
❌ Empty catch block  [critical]
```

---

## Step 6 — Security Review

```
✅ No credentials in code
✅ Input validated before use
✅ Sensitive fields not logged
⚠️ [anything specific to this feature]
```

---

## Step 7 — Escalation

**Critical issues** → do NOT proceed to /07-commit
> "Found N critical issues — should implement fix them? ✅"
→ re-run /04-implement → /05-test → /06-review

**Warning/suggestion only** → ask fix or accept, then proceed to /07-commit.

---

## Output

```markdown
## Review Report
- Requirements: N/N met ✅
- Regressions: none | [list]
- Tests: N passed, N%
- Code quality: ✅ | [issues]
- Security: ✅ | [issues]
- Verdict: APPROVED ✅ | NEEDS FIXES ❌
```
