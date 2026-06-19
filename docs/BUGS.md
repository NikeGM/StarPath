# Bugs

This is the shared bug, regression, and polish tracker for StarPath. The Product / Backlog / Triage chat owns triage here; QA and Developer chats should update entries when they verify, fix, or discover issues.

## Severity System

- S0: crash, data loss, or cannot run/build.
- S1: blocks the next playable slice or a core loop.
- S2: important gameplay, UX, balance, or test issue.
- S3: minor polish, wording, visual, or cleanup issue.

## Status Values

- Open
- In Progress
- Needs Verification
- Fixed
- Won't Fix

## Open Bugs

### BUG-001: Ship can stop outside laser range and fail to fire

- Status: Open
- Severity: S1
- Found in: PLAY-002 manual testing / user report
- Owner / next action: Developer to fix; QA to verify after fix.
- Repro steps:
  1. Launch the current main scene.
  2. Select an asteroid, crystal, or monster target.
  3. Let the ship fly toward the selected target.
  4. Repeat across targets if needed, because the issue is intermittent.
- Expected: The ship stops inside valid attack range and the matching laser starts firing automatically.
- Actual: The ship sometimes stops slightly too far from the selected target, so the laser does not fire.
- Suspected area: Movement-to-attack-range stopping distance and laser firing range check may not be using the same effective range, radius, or tolerance.
- Notes: This blocks reliable PLAY-002 verification because the auto-attack loop can fail before damage or resource drops occur.

## Fixed Bugs

- None yet.

## Bug Template

```text
### BUG-000: Short title

- Status:
- Severity:
- Found in:
- Owner / next action:
- Repro steps:
- Expected:
- Actual:
- Notes:
```
