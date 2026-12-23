---
name: code-review-loop
description: Review changes with /code-review in rounds until a round leaves nothing to fix. Verify each fix by running it before the next round. Use when the user asks for a review loop or to review until clean.
---

# Code review loop

Repeat steps 2 to 4 until a round has no accepted findings. There is no round limit.

## 1. Prepare

Run `git add -N <path>` for each new file in the change, including files that a fix creates. Checks and reviews skip untracked files.

Then record:

- **Scope**: the repos and the changes to review.
- **Intent**: what the change must do.
- **Hazards**: constraints the diff does not show, such as links between repos or files that other tools write to.
- **Baseline**: run the project's full checks and record each failure. Add each failure that the change caused to the round 1 findings.

## 2. Review

Run the review command from the Reviews section of `~/.claude/CLAUDE.md` with the Skill tool. Run it once per repo. Pass a target that names the scope, such as `only uncommitted changes in <absolute path>`. Always include uncommitted changes, because fixes are uncommitted.

The reviewer does not know the intent, the hazards or earlier rounds. Check the hazards yourself, and triage each problem as a finding.

## 3. Triage

Check each finding against the code, the docs or a reproduction. Give it the first mark that fits:

1. **Rejected**, for one of these reasons:
   - The evidence does not hold.
   - It is outside the scope, or conflicts with the intent or a user decision.
   - An earlier round rejected it, and there is no new evidence.
   - It is a corner case that the project does not hit in practice.
   - It is a nit from round 2 or later that no fix caused.
2. **User decision**: the fix is a tradeoff. Ask the user, then accept or reject it.
3. **Accepted**: every other finding.

## 4. Fix and verify

Fix every accepted finding. Then rerun the baseline checks on the working tree, not only on staged content. A fix must not add a failure.

If a fix fails, undo it by hand and write a new one. Do not undo it with git, because git can discard other uncommitted work.

## 5. Report

- Each finding by round: fixed, or rejected with the reason.
- The command and result that verified each fix.
- Checks that still fail.
