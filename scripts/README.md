# scripts

Thin wrappers around infrastructure. Two categories, and the split is the whole
point.

| Script | Category | Enforcement |
|---|---|---|
| `psql-ro.sh` | read-only | Forces `default_transaction_read_only=on`. Writes fail at the database. |
| `logs-query.sh` | read-only | Query only. No API surface that mutates. |
| `queue-get.sh` | read-only | Peeks messages with requeue. Never acks. |
| `queue-admin.sh` | mutating | Purge, requeue, delete. Lives in `ask[]`. Stops for a human every time. |

The read-only ones are pre-approved in `.claude/settings.json`, so an agent uses
them without asking and the session stays fast. The mutating one is never
pre-approved, and there is no flag to make it so.

**Write the scripts so that the read-only ones cannot mutate even if something
tries.** A wrapper that merely promises not to write is a comment, not a
control.
