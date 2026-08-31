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

## Two pieces

### 1. A standards corpus, split into atomic documents

One file, one concern. Not a 4,000-line CONTRIBUTING.md that nobody reads and
no agent can route through.

```
standards/
  INDEX.md          routing table: symptom -> document
  error-handling.md
  testing.md
  naming.md
  _TEMPLATE.md
```

Atomic matters for a reason that only shows up later. When a rule changes, you
edit one file and every repository gets it on the next submodule bump. When an
agent needs a rule, it loads 60 lines instead of the whole corpus. And when two
rules contradict each other, atomic files make it obvious. A monolithic
document hides the contradiction.

`INDEX.md` is the part people skip and the part that does the work. It maps a
situation to a document, so neither a new hire nor an agent has to guess which
file to open.

### 2. Skills that encode operations, not code generation

The skills in `skills/` are the boring end of the job:

| Skill | What it does |
|---|---|
| `release-notes` | Diffs two refs and writes the release document |
| `incident` | Takes a symptom, cross-references logs, queues and source, returns a diagnosis |
| `review-pr` | Reviews a pull request against the acceptance criteria of its ticket |

`release-notes` works in any git repository with no setup. Start there.

The other two have placeholders where your log provider and your queue broker
go. That is deliberate: half an hour of filling those in gives you a skill that
knows your infrastructure, which is worth more than anything generic I could
ship you.

## Distribution: a git submodule

```bash
git submodule add https://github.com/USER/agent-ops .agents/shared
```

One corpus, N repositories, one source of truth. A repository pins the commit
it trusts and bumps when it wants to. Sixteen repositories, one place to fix a
rule.

The alternative is copy-paste, and copy-paste means that six months from now
four repositories disagree about error handling and nobody knows which one is
right.

## What this is not

It is not an autonomous agent, an MCP server, or a way to ship code without
reviewing it. It is the unglamorous layer underneath: shared rules that humans
and agents both follow, and a handful of read-only skills that do the part of
operations nobody enjoys.

See [ADOPTION.md](ADOPTION.md) for the five-day version.

---

Built by [Fernando Valdez](https://ferlogs.com). MIT licensed — take it apart.
