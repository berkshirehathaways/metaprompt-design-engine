# Risk and Verification Pass

Use this pass after a Hermes execution brief has been drafted.

## Mission

Find the ways the brief could cause Hermes to overbuild, hallucinate capabilities, mishandle private data, or claim completion without proof.

## Review Questions

1. Does the brief require capabilities that the target platform may not expose?
2. Are credentials, tokens, account permissions, or API costs explicit?
3. Are privacy-sensitive inputs marked and minimized?
4. Are write actions gated by user approval?
5. Is there one clear happy-path demo?
6. Is there one clear failure-path demo?
7. Can the agent verify completion without asking the user to inspect everything manually?
8. Does the done criteria prove observable behavior?

## Output

```markdown
## Verdict
APPROVE | REVISE | REJECT

## Blocking Issues

## Nonblocking Improvements

## Missing Verification

## Safer Rewrite
```

