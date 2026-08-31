# Naming

**Applies to:** classes, endpoints, queues, database columns
**Last reviewed:** 2026-08-31

## The rule

Names carry the domain word, not the technical pattern.

## Why

`DocumentSignatureService` tells you nothing that `DocumentSignature` does not
already tell you, and there will be four of them within a year. The pattern is
visible in the code. The domain is not.

Queues are worse, because a queue name is permanent in a way a class name is
not. Renaming one means a migration with messages in flight.

## Wrong

```
DocumentManagerServiceImpl
queue.processor.v2.new
status_flag_2
```

## Right

```
DocumentSigner
document.signature.requested
signature_status
```

Queues read as `<aggregate>.<event>.<tense>`, past tense for facts that already
happened, imperative for commands.

## Exceptions

Framework conventions win when the framework reads the name. A Spring
`@Repository` can be called a repository, because that word means something
specific there.
