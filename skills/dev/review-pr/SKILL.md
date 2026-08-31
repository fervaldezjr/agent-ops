---
name: review-pr
description: Reviews a pull request against the acceptance criteria of its ticket, plus the standards corpus, and reports findings ranked by severity. Use when the user asks to review a PR or merge request.
---

# Review PR

Read-only. Reads the diff and the ticket, writes findings. Never pushes, never
approves, never merges.

## Steps

1. **Get the ticket first.** A review without acceptance criteria is a style
   review, which is the least valuable kind. Pull the ticket referenced in the
   branch name or PR title.

   ```bash
   gh pr view <n> --json title,body,headRefName,files
   gh pr diff <n>
   ```

2. **Check each acceptance criterion against the diff, one at a time.** Say
   which line satisfies it. A criterion with no corresponding code is the most
   valuable finding in the whole review, and the one automated tools miss.

3. **Then the standards** in `standards/INDEX.md` — route by what the diff
   touches, do not load the whole corpus.

4. **Then correctness**, in this order: error handling across boundaries,
   missing test for a new branch of logic, N+1 queries, unbounded loops over
   external calls, secrets in code, migrations that lock a table.

## Output

Ranked by severity, worst first. For each:

```
<file>:<line> — <one sentence: the defect>
Fails: <what breaks, with concrete inputs>
```

Then, separately, a `Criteria not covered` list.

## Rules

- **Every finding must have a failure scenario.** Concrete inputs, wrong
  output. If you cannot write one, it is a preference and belongs under a
  "minor" heading or nowhere.
- Do not report what the linter already reports.
- No finding invented to fill a report. "Nothing blocking" is a real result and
  a review that says it stays trustworthy.
