---
name: lifeos-delivery
description: Guide LifeOS MVP planning and user-facing feature delivery using repository intent, Gherkin acceptance scenarios, scoped agent tasks, verification loops, and owner review.
---

# LifeOS delivery

Read [the workflow and templates](../../docs/workflow/README.md), the [product direction](../../README.md), and any existing artifacts for this change. Use `docs/changes/<slug>/` as the source of truth. Continue from the latest approved artifact and carry forward decisions. Record approval as an owner message or PR decision linked to the revision or named version. An agent may record approval the owner actually gave.

1. **Plan.** Draft `intent.md` and ask the owner to approve the user, outcome, first complete journey, scope, and constraints. Mark assumptions and ask only questions that affect the next decision. For MVP planning, propose the smallest journey worth trying and identify deferred product ideas.
2. **Design and plan the build.** Draft `spec.md`, `acceptance.feature`, and `plan.md` together. Specify the user-visible failure and recovery behavior. Identify hard-to-reverse decisions, a reversible starting point, and who decides. Link every required scenario to a check and every task to its dependencies. Ask for one build-readiness review covering all three drafts.
3. **Build and test.** The coordinator assigns ready tasks with a baseline, owned files or interfaces, scenario IDs, verification commands, and a handoff. Isolate parallel writers by branch or worktree. Resolve shared contracts and schema changes before splitting dependent work. Builders run checks, diagnose failures, fix in scope, and rerun. When reruns stop producing new evidence or the contract needs to change, report the blocker with the last result. Ask the owner before revising approved behavior or materially expanding scope.
4. **Prepare delivery.** Integrate changes, rerun the relevant checks against the integrated revision, and have a fresh reviewer assess the diff and reproduce critical checks where available and authorized. If independent review is unavailable, record that and identify the resulting review gap. Fill out `review.md` with the exact revision, scenario results, repeatable demo, unresolved findings, and release or rollback details where applicable. Flag any required scenario without passing evidence as incomplete. Send the owner the demo and decision points. Get release authorization within the approved scope.
5. **Maintain.** For a released change, use the agreed signal and follow-up criteria in `review.md`. Turn meaningful misses or recurring problems into a new intent. For the first few slices, record elapsed time, owner interventions, and where parallel work added rework or saved time.

For an agent or model-assisted feature, use representative synthetic inputs with a deterministic fixture path and a separate evaluation for live model quality. Define expected behavior, failure thresholds, and review criteria before tuning. Rerun the relevant evaluation when model, prompt, tools, or context change.
