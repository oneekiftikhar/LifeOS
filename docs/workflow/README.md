# How we build LifeOS

This adapts the [Claude Academy AI-native SDLC playbook](https://academy.claude.com/courses/ai-native-sdlc-playbook) for one product owner and a small farm of coding agents. The repo holds intent, decisions, scenarios, and review evidence so a fresh agent can resume from the same context.

## Where the owner steps in

| Review | Read or try | Decide |
| --- | --- | --- |
| Intent | [intent.md](templates/intent.md) | Is this the user problem and smallest outcome worth building? |
| Ready to build | [spec.md](templates/spec.md), [acceptance.feature](templates/acceptance.feature), and [plan.md](templates/plan.md) | Would the scenarios convince me it works? Do I accept the decisions that are costly to undo? |
| Ready to ship | Working demo and [review.md](templates/review.md) | Does it work on realistic examples? Are any gaps acceptable for this release? |

Approve a named revision in chat or on the pull request. Agents can draft adjacent stages in one pass for a small change and batch the review if the scope is already clear. Give human attention to data retention and deletion, access control, public contracts, user data migrations, and actions that spend money or change external systems. Have someone with the relevant technical expertise inspect these changes when product behavior and test evidence alone leave material uncertainty.

## What agents need to get started

Give the coordinator one target user and a real example of the job they want done. State the observable result, which failure would matter, the data or permissions involved, and what can wait. Let agents choose reversible details such as local tooling and component structure. For choices such as canonical data ownership, household access, or external write permissions, ask for the default, what makes it hard to reverse, and the simplest viable exit.

Create a change folder under `docs/changes/<slug>/` and copy templates as the stages need them. Remove prompts that do not apply. Use synthetic data in scenarios and demos. Give each required Gherkin scenario a stable tag such as `@S01` and an observable outcome. Use the project's existing test runner when it can express the check. A `.feature` file becomes executable once a runner and step definitions are wired up. Until then, map every required scenario to an automated test or a reproducible manual check and track the coverage in the review.

## How to run the agent farm

- Start with one coordinator, one builder, and one fresh reviewer. The coordinator owns scope, dependencies, and integration. The reviewer checks the integrated result against the approved scenarios and inspects the diff for regressions and weak tests.
- Land the smallest end-to-end slice first so later workers have a shared path to run and test. Split by independently verifiable outcomes. For example, once the draft-item interface is stable, one agent can work on the capture UI while another implements the fixture-backed parser.
- Start parallel writers from the same baseline in separate worktrees. State each worker's owned paths or interface, prerequisites, check command, and handoff. Serialize changes to shared contracts, migrations, and common configuration. Run the full acceptance path again after integration.
- Builders loop through change, run, diagnose, and rerun. Have the coordinator escalate scope changes, meaningful risks, and repeated failures that yield no new evidence. The review should link to the demo and include expected and actual behavior, the exact tested revision, and any missing evidence.
- Start with local checks and a preview. Put stable checks in GitHub CI once the first slice establishes the commands. Add release automation when there is a release process and its approval conditions can be enforced. Use the first few changes to measure review time and integration rework before adding more concurrent builders.
