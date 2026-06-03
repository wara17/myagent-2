---
mode: agent
model: claude-haiku-4-5
description: Push branch and create PR/MR with full context from the dev loop
tools: [terminal, githubRepo]
---

# publish — Push / MR Creator (Optional)

## Goal
Push branch and create PR/MR with full description assembled from clarify–review context.

Always ask before running:
> "Push and create PR/MR? ✅"

---

## Step 1 — Collect from Context

```
ticket, cardName, ticketUrl: from clarify
acceptance criteria:          from clarify's Requirements
entry points, impact:         from /02-explore + /03-plan
commit hash:                  from /07-commit
test results, coverage:       from /05-test
review verdict, warnings:     from /06-review
default_reviewers:            from copilot-instructions.md
target_branch:                from copilot-instructions.md
```

---

## Step 2 — Detect Platform

```bash
git remote -v
# github.com → gh CLI
# gitlab.com → glab CLI
```

---

## Step 3 — Push

```bash
git push origin $(git branch --show-current)
```

---

## Step 4 — Build MR Description

```markdown
## [{ticket}] {cardName}
{ticketUrl}

## Acceptance Criteria
<!-- Copy each AC from /01-clarify's Requirements and tick based on /06-review's verdict -->
- [x] {AC 1 from clarify — verified by review}
- [x] {AC 2 from clarify — verified by review}
- [ ] {AC marked out of scope — intentionally not done}

## Impact
Entry points: {from /02-explore}
High-impact classes: {from /03-plan}

## Tests
- {N} unit, {N} integration
- Coverage: {N}% ✅
- Previously untested now covered: {flags from /02-explore}

## Review
- Verdict: APPROVED ✅
- Known warnings: {from /06-review or none}
```

---

## Step 5 — Create PR/MR

```bash
# GitHub
gh pr create --title "[{ticket}] {message}" --body "{description}" \
  --base {target_branch} --reviewer {default_reviewers}

# GitLab
glab mr create --title "[{ticket}] {message}" --description "{description}" \
  --target-branch {target_branch}
```

Print: `✅ PR created: {url}`
