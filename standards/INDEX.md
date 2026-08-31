# Standards index

You are working in a codebase that has agreed rules. Follow them strictly.
Do not invent patterns that are not here. If a request conflicts with a rule
below, say so and explain which rule, rather than quietly complying.

## How to use this index

**Do not read every file.** That is the point of the index, and loading the
whole corpus for a two-line change wastes the context you will need later.

1. **Always read [`00-golden-rules.md`](00-golden-rules.md).** Every task. No
   exceptions.
2. Then read **only** the files the table below routes you to.
3. If nothing matches, read the golden rules and ask. Guessing which standard
   applies is how a corpus starts being ignored.

## Routing

| When you are… | Read |
|---|---|
| Doing anything at all | [00-golden-rules.md](00-golden-rules.md) |
| Throwing, catching or mapping an error | [01-error-handling.md](01-error-handling.md) |
| Writing a test, or deciding what to test | [02-testing.md](02-testing.md) |
| Naming a class, endpoint, queue or column | [03-naming.md](03-naming.md) |
| Adding a new standard | [_TEMPLATE.md](_TEMPLATE.md) |
| Changing a rule that affects every repository | [../proposals/](../proposals/) |

## Rules about the rules

1. **One concern per file.** If a file needs an "and" in its title, split it.
2. **Under 100 lines.** Past that nobody reads it, and every agent that loads
   it pays for the whole thing.
3. **Every rule shows the wrong version too.** A rule stated in the abstract
   gets four readings from four people.
4. **No rule without a reason.** "Because we agreed" is not a reason. Whoever
   comes next deserves to know what they would be overturning.
5. **This index is updated in the same commit** as the file it points to. An
   unreachable standard does not exist.
