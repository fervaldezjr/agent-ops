# Golden rules

**Applies to:** everything. This file is read on every task, without exception.
**Last reviewed:** 2026-08-31

Keep this list short. Everything that is merely important lives in a numbered
file and gets loaded when it applies. What is here is what cannot be missed on
any task, by a person or by an agent.

1. **Read-only unless a human approved this specific action.** Not this kind of
   action. This one.
2. **Never invent a fact.** No ticket reference, no metric, no root cause
   without something a colleague can go and check themselves. "I do not know
   yet" is an acceptable answer and a confident wrong one is not.
3. **Show the evidence next to the claim.** A diagnosis without the query, log
   line or commit that produced it cannot be verified, and an unverifiable
   diagnosis is worth nothing in a review.
4. **No third-party data leaves the system.** Identifiers, never names. Never a
   payload containing personal data, in a report, a commit or a paste.
5. **Stop at the boundary of what was asked.** A task to diagnose is not a task
   to fix. A task to fix one thing is not permission to tidy the file.
