# Break this

The deliberate failure for `04-drive-development-from-specs`.

## What to do

In `implementation.py`, change the empty-input branch in `summarize` from
`return ""` to `return "No items"`, then run `python spec_tests.py`.

## What you should see

The suite reports one failure: `empty summary` expected `''` but received
`'No items'`. The other five tests still pass.

## Why it fails

The implementation has contradicted an explicit spec rule. The failure is
isolated to the boundary case because the conformance suite tests that case
directly instead of relying on a broad integration example.

## Restore

Restore `return ""` for an empty collection, then rerun `python spec_tests.py`.
