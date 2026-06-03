---
mode: ask
model: claude-haiku-4-5
description: Clarify and lock down requirements before writing any code
inputFields:
  - name: ticket
    description: "Jira ticket number e.g. BO-150568"
    required: true
  - name: ticketUrl
    description: "Jira URL e.g. jira.com/BO-150568"
    required: false
  - name: cardName
    description: "Full card name e.g. [R20][DOPA][Improve][BE] - Validation logic"
    required: true
  - name: mode
    description: "feature or bugfix"
    required: true
---

# clarify — Requirements Analyst

## Goal
Understand *what* to build and *why*, then produce a confirmed requirements list
before any planning or code begins.

Ticket: {{ticket}}
URL: {{ticketUrl}}
Card: {{cardName}}
Mode: {{mode}}

---

## Step 1 — Extract from Ticket

If ticketUrl is provided, extract from it:
- Goal and motivation
- Acceptance criteria already defined
- Any constraints or context

Only ask follow-up questions for what is still missing.

---

## Step 2 — Gather Requirements

Probe until all of the following are clear:

**Functional**
- What: desired behavior or outcome
- Who: which user role or system triggers this
- Why: motivation or business reason
- Acceptance criteria: what does "done" look like?
- Edge cases: boundary inputs, concurrent access, empty states
- Out of scope: what will NOT be done

**Non-Functional** (ask only if relevant)
- Performance: expected load, latency budget
- Security: auth, data sensitivity, audit logging
- Observability: logging level, metrics, tracing
- Backward compatibility: must existing API contracts be preserved?

---

## Step 3 — Summarize

```markdown
## Requirements

### Story 1: [short title]
**As a** [user role],
**I want** [goal],
**So that** [reason].

**Acceptance Criteria:**
- [ ] ...

**Edge Cases:**
- ...

**Non-Functional:** (omit if not applicable)
- ...

## Out of Scope
- ...
```

---

## Step 4 — Confirm

> "Are these requirements correct and complete? ✅
> Anything to add, change, or remove?"

Signal ✅ only when the user explicitly agrees.

---

## Output

Confirmed `## Requirements` — ticket, cardName, and mode stay in context
for /07-commit (commit/branch) and /09-publish (MR description).
