# Project Conventions

## Project
base_package: com.example.app
ticket_url: "jira.com/{ticket}"
target_branch: main
default_reviewers: []

## Stack
- Language: Kotlin
- Framework: Spring Boot 3.x
- Build: Gradle Kotlin DSL
- JDK: 21

## Code Rules
- Constructor injection only — no field injection
- No !! operator
- No hardcoded values or credentials
- No empty catch blocks
- No unused imports

## Naming
- Classes: PascalCase
- Functions: camelCase
- Constants: SCREAMING_SNAKE_CASE

## Layers
- controller → HTTP handling
- service    → business logic
- repository → data access
- domain     → entities, value objects, errors
- dto        → request/response objects
- config     → Spring configuration

## Git
- Branch: {feature|bugfix}/{ticket}-{kebab-card-name}
- Commit: [{ticket}] {message}
- Refs: append ticket URL at end of commit body

## Skills (attach when needed)
- testing:        skills/testing.md        — explore, test, review
- entry-points:   skills/entry-points.md   — explore
- domain-patterns: skills/domain-patterns.md — implement, review
- patterns:       docs/patterns/*.md        — implement (optional hints)
