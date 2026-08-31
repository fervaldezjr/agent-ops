# Standards index

Routing table. Find the situation, open that file, ignore the rest.

Both people and agents read this file first. If a rule is not reachable from
here, it does not exist.

| When you are… | Read |
|---|---|
| Throwing, catching or mapping an error | [error-handling.md](error-handling.md) |
| Writing a test, or deciding what to test | [testing.md](testing.md) |
| Naming a class, endpoint, queue or column | [naming.md](naming.md) |
| Adding a new standard | [_TEMPLATE.md](_TEMPLATE.md) |

## Rules about the rules

1. **One concern per file.** If a file needs an "and" in its title, split it.
2. **Under 100 lines.** Past that nobody reads it and every agent loading it
   pays for the whole thing.
3. **Every rule shows the wrong version too.** A rule without a counterexample
   gets interpreted four different ways by four people.
4. **No rule without a reason.** "Because we agreed" is not a reason. The next
   person will disagree, and they deserve to know what they are overturning.
5. **This index is updated in the same commit** as the file it points to.
