# reports

Committed output from the read-only skills: incident diagnoses, queue reviews,
database alert triage. One file per run, named `<date>-<time>-<skill>-<env>.md`.

This directory looks like clutter for about two weeks. Then it becomes the most
useful thing in the repository, for three reasons.

**The same failure comes back.** The second time a queue backs up the same way,
somebody greps this directory and reads the diagnosis from four months ago
instead of spending the hour again.

**It is a record of what the agent said, when.** In a regulated environment
that turns out to matter more than anyone expects. "The agent looked at it" is
not evidence. A committed file with a timestamp, the queries it ran and the
conclusion it reached is.

**It shows you which skills are actually used.** A skill with two reports in six
months is telling you to delete it. This is the cheapest usage metric you will
ever get, and it comes free with git.

Reports contain production diagnostics. Keep this repository private, or write
the skills to emit identifiers rather than payloads. Preferably both.
