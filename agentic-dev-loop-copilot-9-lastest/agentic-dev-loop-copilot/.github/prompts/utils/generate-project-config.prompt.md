---
mode: agent
model: claude-haiku-4-5
description: Scan project and generate copilot-instructions.md and skills/ files
tools: [codebase, terminal]
---

# Utility: Generate Project Config

Run once on a new project. Generates:
- `.github/copilot-instructions.md` — conventions + project values
- `skills/testing.md` — test framework, runner, annotations
- `skills/entry-points.md` — entry point types used in this project
- `skills/domain-patterns.md` — error handling, auth, DI patterns

---

## Step 1 — Detect Stack

```bash
ls build.gradle.kts pom.xml package.json pyproject.toml go.mod 2>/dev/null
cat build.gradle.kts 2>/dev/null || cat pom.xml 2>/dev/null
```

---

## Step 2 — Detect Structure

```bash
find src/main -type d | sort
find src/main -name "*.kt" -o -name "*.java" -o -name "*.py" -o -name "*.go" | head -10
```

Infer: base_package, layers, naming conventions, DI style

---

## Step 3 — Detect Entry Points

```bash
grep -rn "RestController\|Controller\|Scheduled\|EventListener\|KafkaListener\|RabbitListener" \
  src/main --include="*.kt" --include="*.java" -l 2>/dev/null | head -10
```

Only include entry point types that actually exist in the project.

---

## Step 4 — Detect Test Conventions

```bash
find src/test -name "*Test*" -o -name "*IT*" | head -5
find src/test -name "*Test*" | head -3 | xargs grep -E "^\s+(fun|def|func|void) " 2>/dev/null | head -10
```

Infer: framework, mock library, naming style, runner command

---

## Step 5 — Detect Git Conventions

```bash
git branch -a | head -10
git log --oneline -5
```

---

## Step 6 — Detect Domain Patterns

```bash
grep -rn "sealed class\|Result\|Either\|@PreAuthorize\|@Secured" \
  src/main --include="*.kt" --include="*.java" -l 2>/dev/null | head -5
```

---

## Step 7 — Write Files

Write `.github/copilot-instructions.md`:
```markdown
# Project Conventions

## Project
base_package: {detected}
ticket_url: "{pattern or ask}"
target_branch: {detected or main}
default_reviewers: []

## Stack
...

## Code Rules
...

## Naming / Layers / Git
...

## Skills (attach when needed)
- testing: skills/testing.md
- entry-points: skills/entry-points.md
- domain-patterns: skills/domain-patterns.md
- patterns: docs/patterns/*.md
```

Write `skills/testing.md` — framework, mock, runner, naming
Write `skills/entry-points.md` — only types found in the project
Write `skills/domain-patterns.md` — patterns inferred from code

Mark fields as `# auto-detected` or `# assumed`.

---

## Step 8 — Confirm

> "Review fields marked `assumed`. Correct? ✅"

Write all files after confirmation.
