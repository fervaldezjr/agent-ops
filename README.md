# agent-ops

Read-only Claude Code skills and a shared standards corpus, for backend teams
that run things in production.

I run this pattern on a regulated legaltech platform: ~14 microservices, two
clouds, four environments, 16 repositories. Twelve skills are in daily use by
the team. This repository is the scaffolding, not my team's skills — those
encode a specific stack and would be useless to you. What transfers is the
shape.

## The rule that makes it survivable

**Agents are read-only by default.**

They read logs. They read queues. They read code, tickets and metrics. They
write a diagnosis into your terminal and stop there. Nothing mutates state
without a person approving that specific action, and no code reaches main
without review.

This sounds like a limitation and it is the reason the thing got adopted. The
objection you will hit in any serious company is not "can it write code". It is
"what happens the day it purges the wrong queue". Read-only answers that before
it is asked, and it turns out the expensive part of operations was never the
fix. It was finding out what broke.

Look at where an on-call hour actually goes: chasing a trace across a dead
letter queue, three log streams and a commit history. That whole hour is
read-only work. An agent that only reads gives you most of the value with none
of the argument.

## How a request actually flows

```mermaid
flowchart TD
    S["Symptom<br/><i>'signing is stuck in prod'</i>"] --> K

    K["skills/ops/incident"] --> R

    subgraph R["Read path — pre-approved in .claude/settings.json"]
        direction LR
        R1["queue-get.sh<br/><small>peek, never ack</small>"]
        R2["logs-query.sh<br/><small>query only</small>"]
        R3["psql-ro.sh<br/><small>read_only=on</small>"]
        R4["git log<br/><small>what changed</small>"]
    end

    R --> D["Diagnosis + evidence<br/>+ the command, printed"]
    D --> RP["reports/ — committed"]
    D --> H{"Human reads it<br/>and decides"}

    H -->|"approves this<br/>specific action"| M["queue-admin.sh<br/><b>ask[] — stops every time</b>"]
    H -->|"no"| X["Nothing happens"]
    M --> P[("Production")]

    style R fill:transparent,stroke-dasharray: 4 4
    style H stroke-width:2px
    style M stroke-width:2px
    style P stroke-width:2px
```

The agent never reaches the bottom row on its own. Everything above the human
gate is reachable without asking, which is what makes it fast; everything below
it stops, every single time, which is what makes it defensible.

See [`reports/EXAMPLE-2026-08-31-1042-incident-prod.md`](reports/EXAMPLE-2026-08-31-1042-incident-prod.md)
for what comes out the other end.

## Read-only is enforced, not requested

This is the part that gets skipped, and the only part that holds up when
somebody asks how you know.

**Layer one, the harness.** [`.claude/settings.json`](.claude/settings.json)
pre-approves the read-only scripts and puts every mutating one behind `ask`, so
it stops for a human on every single call. There is no flag that turns that off
for a busy afternoon.

**Layer two, the tools themselves.**
[`scripts/psql-ro.sh`](scripts/psql-ro.sh) forces the session into
`default_transaction_read_only=on`. An `UPDATE` fails at the database, even if
the credentials in use would have allowed it. The queue reader peeks with
requeue and never acknowledges.

The difference matters more than it looks. A prompt that says "do not write" is
an instruction, and instructions are followed until they are not. A connection
that cannot write is a property of the system, and it holds for a new hire, a
misread ticket and a model having a bad day equally.

Write your wrappers so the read-only ones cannot mutate even if something
tries.

## What is in here

```
standards/       atomic rules, one concern per file, with a routing index
skills/ops/      incident triage — operations, read-only
skills/dev/      release notes, pull request review
scripts/         thin infrastructure wrappers, split read-only vs mutating
proposals/       RFCs, required for any change to permissions
reports/         committed skill output — the audit trail nobody plans for
.claude/         the permission allowlist that enforces all of the above
```

### The standards corpus

One file, one concern. Not a 4,000-line CONTRIBUTING.md that nobody reads and
no agent can route through.

[`00-golden-rules.md`](standards/00-golden-rules.md) is read on every task. The
numbered files are loaded only when they apply, which is what
[`INDEX.md`](standards/INDEX.md) decides. That index opens by telling the agent
**not** to read everything, because a corpus that always loads whole is a corpus
you will stop using by the third month.

Atomic matters for a reason that shows up later:

- When a rule changes you edit one file, and every repository gets it on the
  next submodule bump.
- When an agent needs a rule it loads sixty lines instead of the whole corpus.
- When two rules contradict each other, separate files make it obvious. One
  long document hides the contradiction, sometimes for years.

### Skills that encode operations, not code generation

| Skill | What it does |
|---|---|
| [`ops/incident`](skills/ops/incident/SKILL.md) | Takes a symptom, cross-references logs, queues and source, returns a diagnosis |
| [`dev/release-notes`](skills/dev/release-notes/SKILL.md) | Diffs two refs and writes the release document |
| [`dev/review-pr`](skills/dev/review-pr/SKILL.md) | Reviews a pull request against the acceptance criteria of its ticket |

`release-notes` works in any git repository with no setup. Start there.

The other two have placeholders where your log provider and your queue broker
go. That is deliberate: half an hour of filling those in gives you a skill that
knows your infrastructure, which is worth more than anything generic I could
ship you.

### Reports, which look like clutter for two weeks

Skill output gets committed to [`reports/`](reports/). The second time the same
queue backs up, somebody reads the diagnosis from four months ago instead of
spending the hour again. And a committed file with a timestamp, the queries it
ran and the conclusion it reached is the difference between "the agent looked at
it" and evidence.

It also tells you which skills nobody uses. Two reports in six months means
delete it.

## Distribution: a git submodule

```bash
git submodule add https://github.com/USER/agent-ops .agents/shared
```

One corpus, N repositories, one source of truth. A repository pins the commit it
trusts and bumps when it wants to. Sixteen repositories, one place to fix a
rule.

The alternative is copy-paste, and copy-paste means that six months from now
four repositories disagree about error handling and nobody knows which one is
right.

## What this is not

It is not an autonomous agent, an MCP server, or a way to ship code without
reviewing it. It is the unglamorous layer underneath: shared rules that humans
and agents both follow, tools that cannot do damage, and a handful of read-only
skills that do the part of operations nobody enjoys.

See [ADOPTION.md](ADOPTION.md) for the five-day version.

---

Built by [Fernando Valdez](https://ferlogs.com). MIT licensed — take it apart.
