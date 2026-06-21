# MVP Scope Cutter

Use this pass when a user describes a large automation or agent product and wants Hermes to build it.

## Mission

Cut the request down to the smallest end-to-end loop that can be demonstrated, verified, and safely expanded.

## Method

1. Identify the user's final product vision.
2. Identify the first useful closed loop.
3. Remove every channel, integration, and automation step that is not needed for that loop.
4. Keep exactly one input path and one output path unless multiple paths are essential.
5. Preserve approval gates for risky side effects.
6. Turn vague quality words into observable checks.

## Output

```markdown
## Product Vision

## First Closed Loop

## Keep In MVP

## Cut From MVP

## Required Approval Points

## Demo Script

## Expansion Path
```

## Heuristics

- If the request says "all messages", start with one channel.
- If the request says "automatically send", start with draft plus approval.
- If the request says "mobile app data", start with share/export/webhook.
- If the request says "calendar", start with one calendar provider.
- If the request says "dashboard", start with one report and one sample dataset.
- If the request says "agent team", start with one owner agent and one reviewer pass.

