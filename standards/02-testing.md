# Testing

**Applies to:** all backend services
**Last reviewed:** 2026-08-31

## The rule

Anything that talks to infrastructure is tested against that infrastructure in
a container, not against a mock of it.

## Why

Mocks encode what you believe the database does. Production runs what it
actually does. The gap between those two is where the incidents live: a
migration that locks a table, a driver that truncates silently, an index that
never gets used.

Containers are slower. The tradeoff has been worth it every time.

## Wrong

```groovy
def repository = Mock(DocumentRepository)
repository.findById(_) >> Optional.of(new Document())
```

This tests that your mock returns what you told it to return.

## Right

```groovy
@Shared PostgreSQLContainer db = new PostgreSQLContainer("postgres:16")
```

Real schema, real migrations, real constraint violations.

## Exceptions

Pure domain logic with no I/O should be tested with no containers at all. If a
class needs infrastructure to be tested and it has no business needing it, the
test is telling you the class is wrong.
