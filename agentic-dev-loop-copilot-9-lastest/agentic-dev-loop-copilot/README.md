# Agentic Dev Loop — Copilot Native

A multi-agent development workflow for GitHub Copilot.
Covers requirements → planning → implementation → testing → review → commit → MR.

Designed to be **language-agnostic** — swap stack by regenerating config and skills.

---

## Structure

```
project-root/
├── .github/
│   ├── copilot-instructions.md          ← auto-loaded every request
│   └── prompts/
│       ├── 01-clarify.prompt.md            ← /01-clarify  · haiku  · Requirements
│       ├── 02-explore.prompt.md            ← /02-explore  · sonnet · Current Behavior
│       ├── 03-plan.prompt.md            ← /03-plan  · sonnet · Planner
│       ├── 04-implement.prompt.md            ← /04-implement  · sonnet · Implementer
│       ├── 05-test.prompt.md            ← /05-test  · sonnet · Tester
│       ├── 06-review.prompt.md            ← /06-review  · sonnet · Reviewer
│       ├── 07-commit.prompt.md            ← /07-commit  · haiku  · Committer
│       ├── 08-sync.prompt.md            ← /08-sync  · haiku  · Codebase Updater
│       ├── 09-publish.prompt.md            ← /09-publish  · haiku  · Push/MR (optional)
│       └── utils/
│           ├── generate-project-config.prompt.md
│           ├── generate-codebase-summary.prompt.md
│           └── explore-sequence-diagram.prompt.md
├── codebase/
│   ├── _index.md                        ← always attach with explore
│   └── {module}.md                      ← deep-dive per module
├── skills/                              ← optional — attach when needed
│   ├── testing.md                       ← test framework, runner, annotations
│   ├── entry-points.md                  ← how features are triggered
│   └── domain-patterns.md              ← error handling, auth, DI style
├── docs/patterns/                       ← optional hints for implement
│   ├── kotlin-patterns.md
│   ├── rest-controller.md
│   ├── db-migration.md
│   └── event-driven.md
└── scripts/
    └── 01-clarify.sh ... 09-publish.sh
```

---

## First Time Setup

```bash
cp -r .github/ codebase/ skills/ docs/ scripts/ your-project/
cd your-project
git add .github/ && git commit -m "chore: add dev loop agents"
/generate-project-config
/generate-codebase-summary
```

---

## Switching Tech Stack

All agents never change. Just regenerate:

```bash
/generate-project-config       # new copilot-instructions.md + skills/
/generate-codebase-summary     # new codebase/
```

Add stack-specific patterns to docs/patterns/ if needed:
```
docs/patterns/react-component.md
docs/patterns/api-route.md
docs/patterns/pydantic-models.md
```

---

## Models

| Prompt | Default Model | Tier |
|-------|-------------|------|
| clarify, commit, sync, publish | claude-haiku-4-5 | light |
| explore, plan, implement, test, review | claude-sonnet-4-6 | standard |

Change anytime by editing `model:` in any `.prompt.md` frontmatter.

---

## Context Loading

| File | When | How |
|------|------|-----|
| `copilot-instructions.md` | Always | Auto |
| `codebase/_index.md` | explore | `#file:` |
| `codebase/{module}.md` | explore | explore asks |
| `skills/entry-points.md` | explore | Optional |
| `skills/testing.md` | test, review | Optional |
| `skills/domain-patterns.md` | implement, review | Optional |
| `docs/patterns/*.md` | implement | Optional |


---
---

# How to Use

---

## 1. Full Feature Loop

```
/01-clarify
  ticket:   BO-150568
  ticketUrl: jira.com/BO-150568
  cardName: [R20][DOPA][Improve][BE] - Validation logic for citizen id
  mode:     feature

/02-explore  #file:codebase/_index.md
          (#file:skills/entry-points.md)  ← optional

/03-plan

/04-implement  (#file:docs/patterns/kotlin-patterns.md)  ← optional
          (#file:docs/patterns/rest-controller.md)   ← optional

/05-test  (#file:skills/testing.md)  ← optional

/06-review  (#file:skills/testing.md)          ← optional
          (#file:skills/domain-patterns.md)  ← optional

/07-commit  → commit
/08-sync  → update codebase index
/09-publish  → push + PR (optional)
```

---

## 2. Bugfix Loop

Same as feature — mode: bugfix changes focus:

```
/01-clarify
  mode: bugfix
  ticket: BO-150999
  cardName: [R20][DOPA][Fix][BE] - Citizen ID accepts invalid format

→ clarify gathers: reproduction steps, expected vs actual

/02-explore  #file:codebase/_index.md
→ Focus on ROOT CAUSE — trace exactly where bug occurs

/03-plan
→ Plan fix + regression prevention

/04-implement → implement fix

/05-test
→ Write regression test FIRST that reproduces the bug
→ Verify fix makes it pass

/06-review → /07-commit (bugfix/ branch) → /08-sync → /09-publish
```

---

## 3. Investigate Current Behavior

Use explore standalone — no full loop needed.

```
/02-explore  #file:codebase/_index.md
          #file:skills/entry-points.md

"analyze the payment module"
```

B will:
- Read index → identify relevant modules
- Ask to attach specific module files
- Map entry points, dependency chain, data flow
- Flag untested files
- Generate Mermaid diagram if flow is complex

Use cases:
- Onboarding: "explain how auth works"
- Pre-refactor: "map everything that touches OrderService"
- Debugging: "trace what happens when POST /orders fails"
- Impact analysis: "what breaks if I change PaymentClient?"

---

## 4. Discuss Current Behavior with Team

```
Step 1 — /02-explore  #file:codebase/_index.md
         "map the order lifecycle flow"

Step 2 — explore produces:
         - Entry points map
         - Dependency diagram
         - Mermaid sequence diagram
         - Test coverage status

Step 3 — Share ## Current Behavior output to:
         - PR description
         - Confluence / Notion
         - Architecture decision record
```

Mermaid diagrams render natively in GitHub, GitLab, and Notion.

---

## 5. Standalone Usage

Any prompt works independently:

```
# Understand a file
/02-explore  #file:codebase/_index.md
${file}
"what does this class do and what depends on it?"

# Write tests for existing code
/05-test  #file:skills/testing.md
${file}
"write unit tests for this class"

# Review a diff
/06-review  #file:skills/domain-patterns.md
"review these changes: [paste diff]
against these requirements: [paste requirements]"

# Commit with correct format
/07-commit
"commit staged changes — feature for BO-150568"

# Update index after manual changes
/08-sync
"just added PaymentRefundService — update codebase index"
```

---

## Skills as Add-ons per Stack

Add skills without touching any prompt.

### Next.js
```
skills/testing.md        → Jest + RTL, npm test, *.test.tsx
skills/entry-points.md   → app/api/route.ts, pages/api, server actions
docs/patterns/react-component.md
docs/patterns/api-route.md
```

### Python FastAPI
```
skills/testing.md        → pytest, httpx, pytest-asyncio
skills/entry-points.md   → @router.get, @router.post, Depends()
docs/patterns/pydantic-models.md
docs/patterns/dependency-injection.md
```

### Go
```
skills/testing.md        → testing.T, testify, go test ./...
skills/entry-points.md   → http.HandleFunc, chi.Router, gRPC handlers
docs/patterns/repository-pattern.md
docs/patterns/error-handling.md
```

---

## CLI Usage

```bash
# Feature loop
./scripts/01-clarify.sh "BO-150568" "jira.com/BO-150568" "[R20][DOPA] - Validation logic" "feature"
./scripts/02-explore.sh "citizen id validation area"
./scripts/03-plan.sh
./scripts/04-implement.sh "implement the plan"
./scripts/05-test.sh
./scripts/06-review.sh
./scripts/07-commit.sh "BO-150568" "add validation logic for citizen id"
./scripts/08-sync.sh
./scripts/09-publish.sh "BO-150568" "main"

# Investigate
./scripts/02-explore.sh "how does the payment flow work?"

# Standalone test
./scripts/05-test.sh "write tests for CitizenIdValidator"
```
