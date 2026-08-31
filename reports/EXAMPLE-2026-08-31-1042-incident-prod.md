> **This is an example**, committed so you can see the shape of what a skill
> produces before you run one. Real reports go in this directory with the same
> naming: `<date>-<time>-<skill>-<env>.md`. Names and ids here are invented.

# Incident — document signing stuck in prod

**Run:** 2026-08-31 10:42 · `skills/ops/incident` · env `prod`
**Operator:** fvaldez · **Duration:** 6 min

## Symptom

Reported: "signatures are not completing since this morning". Observable: the
final certificate never reaches the client, and the request stays in
`SIGNING` indefinitely. No error surfaces to the user.

## Timeline

| Time | What |
|---|---|
| 03:12 | `document.signature.requested.dlq` goes from 0 to 1 message |
| 03:12–10:30 | Depth grows to 418, steady, no plateau |
| 10:38 | First user report |

The queue was already failing seven hours before anyone noticed. The absence of
a plateau says this is not a burst, it is every message.

## Root cause

The TSP timestamping provider is returning `503` and the error is being thrown
as a bare `RuntimeException`, so the consumer treats it as terminal and dead
letters immediately instead of retrying.

The provider outage is transient. Our error typing turned it into permanent
failure, which is the failure mode `standards/01-error-handling.md` exists to
prevent.

## Evidence

- `scripts/queue-get.sh prod document.signature.requested.dlq` — 418 messages,
  every one with `x-death.reason: rejected`
- Logs, 03:11–03:15: `TspClient` — `503 Service Unavailable` ×37
- `TimestampService:88` throws `RuntimeException`, not `RecoverableError`
- `git log --since='2026-08-24'` — no deploy in the window. Not ours.

## Recommended action — for a human to run

```bash
# 1. Confirm the provider recovered before replaying anything
curl -sS -o /dev/null -w '%{http_code}\n' "$TSP_HEALTH_URL"

# 2. Then, and only then, replay the dead letter queue
scripts/queue-admin.sh prod replay document.signature.requested.dlq
```

`queue-admin.sh` is in `ask`. It will stop and wait for you.

## What would prevent a repeat

Type the TSP failure as recoverable so it retries with backoff instead of dead
lettering on the first `503`. One line, plus a test that a `503` does not
terminate the message.

Second, quieter finding: nothing alerted on a dead letter queue growing for
seven hours. The fix above prevents this incident. An alert prevents the next
unrelated one.
