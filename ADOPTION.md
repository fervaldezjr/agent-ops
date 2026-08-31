# Adopting this in a real team

Five days, one hour a day. The order matters: every step produces something
useful on its own, so you can stop after any of them and still be ahead.

## Day 1 — One skill, one person, zero meetings

Copy `skills/release-notes/` into your repository under `.claude/skills/` and
run it on your next release. Nothing to configure.

Do not announce it. Do not open a discussion about AI strategy. Use it once and
see whether it saved you twenty minutes.

Most adoption attempts die here, at a kickoff meeting about a thing nobody has
tried yet.

## Day 2 — Write down three rules that already exist

Not new rules. Three arguments your team has already had and settled: how
errors cross boundaries, what gets a test, how queues are named.

Use `standards/_TEMPLATE.md`. One file each, under 100 lines, each with a wrong
example next to the right one.

The wrong example is the part that does the work. A rule stated in the abstract
gets four readings from four people.

## Day 3 — The routing index

Write `INDEX.md`: situation on the left, file on the right.

This is what turns three markdown files into something an agent can use, and
what stops a new hire asking which document applies. If a rule cannot be
reached from the index, assume it does not exist.

## Day 4 — Make it a submodule

```bash
git submodule add <your-standards-repo> .agents/shared
```

Add it to your second repository the same day. The value of a shared corpus is
invisible with one consumer and obvious with two, and it is the step people
postpone until four repositories have already drifted.

## Day 5 — One skill that knows your infrastructure

Take `skills/incident/` and fill in the four placeholders: log query, queue
inspection, service map, environments.

This is the one with real payback, because it encodes the thing that only lives
in the heads of whoever has been on call longest. It is also the one you must
keep read-only, permanently and without exceptions.

## What to expect

The skills that survive are the ones that automate a task you did on a
Wednesday and hated. The ones that die are the ones written because they
sounded impressive.

Expect roughly half of what you write to be abandoned. That is a normal rate,
not a failed rollout — write them cheaply enough that abandoning one costs
nothing.

## The one thing not to compromise on

Read-only by default, with human approval for anything that mutates state.

You will be tempted the first week, when a fix is obvious and the agent could
just apply it. The moment an agent can change production on its own judgement,
the conversation in your company stops being about time saved and becomes a
risk review. Six months of goodwill go with it.
