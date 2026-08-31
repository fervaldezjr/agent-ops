# Error handling

**Applies to:** all backend services
**Last reviewed:** 2026-08-31

## The rule

An error crossing a service boundary is typed as recoverable or terminal, and
never as a bare string.

## Why

Retry logic reads the type. Without it, every consumer invents its own guess at
whether to retry, and a permanently malformed message gets retried forever
while a transient network blip gets dropped on the first attempt. Both failures
look identical in a dashboard.

## Wrong

```java
throw new RuntimeException("could not sign document: " + e.getMessage());
```

The caller has one option: retry blindly or give up. It picks wrong.

## Right

```java
throw new TerminalError(DOCUMENT_MALFORMED, documentId, e);   // do not retry
throw new RecoverableError(TSP_UNREACHABLE, documentId, e);   // retry, backoff
```

## Exceptions

Inside a single service, where the throw and the catch are in the same
deployable unit, a plain exception is fine. The rule is about boundaries.
