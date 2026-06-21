# Design Notes

## Why this repository exists

Most prompt packs optimize phrasing. This project optimizes delegation.

The target user is someone who has a rough idea and wants an agent such as Hermes, Claude Code, Codex, or another execution system to do real work. The hard part is not making the sentence sound polished. The hard part is turning intent into an executable contract.

## Design distinction

### General Metaprompt Design Engine

Use `METAPROMPT.md` when the user wants a strong prompt for any model.

It focuses on:

- role pressure
- output contracts
- bottleneck analysis
- pressure testing
- prompt variants

### Hermes Brief Factory

Use `prompts/hermes-brief-factory.md` when the output should become a task for an execution agent.

It adds:

- MVP scope cutting
- operational assumptions
- approval gates
- data contracts
- environment variables
- verification criteria
- fallback plans

## Why the Hermes mode is stricter

Execution agents can do external actions. That makes ambiguity more dangerous.

The brief must therefore identify:

- which data enters the system
- which system acts on the data
- which actions require approval
- which integrations are real versus mocked
- what proves that the task is complete

## Recommended expansion

Add example packs by domain:

- customer support
- personal assistant
- sales lead triage
- content production
- research assistant
- scheduling and calendar workflows
- coding agent handoff

Each pack should include:

- rough input
- ambiguity table
- compiled Hermes brief
- final prompt
- demo checklist

