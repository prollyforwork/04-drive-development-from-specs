# Drive Development From Specs

> **Track:** fundamentals · **Level:** 2 · **Time:** 90m

## The lesson

Spec first, implementation second, verification against the spec third. The discipline that separates 400 lines from 400 correct lines.

## You're done when

Your agent-built implementation passes the spec conformance suite without you having hand-edited the implementation.

Run `./check.sh` to confirm.

## Prerequisites

- Python 3.11+ (standard library only)
- Bash 4.0+ for `./check.sh`
- No model, account, or network access. The reference agent output is local.

## Walkthrough

1. **Read the contract before the code.** Open `spec.md` and identify the
     required behavior for `slugify` and `summarize`. The implementation is
     intentionally incomplete.

2. **Give the spec to an agent.** Ask it to implement `implementation.py`
     from `spec.md`, without editing `spec_tests.py`. The tests are the executable
     conformance suite, not the specification itself.

3. **Run the conformance suite.**

     ```bash
     python spec_tests.py
     ```

     The finished implementation reports six passing tests covering punctuation,
     Unicode, whitespace, ordering, and empty input.

4. **Run the completion check.**

     ```bash
     ./check.sh
     ```

     It checks the suite and confirms the implementation is no longer the starter
     stub.

## What to break

See [BREAK-THIS.md](BREAK-THIS.md). Do not skip it — the deliberate failure is
where the lesson lands.

## Why this matters

A spec gives an agent a stable target before implementation details start to
drift. A conformance suite makes the target executable and catches plausible
code that only satisfies the happy path. Keeping the spec and implementation
separate also makes review narrower.

---

Part of the [prollyforwork](https://github.com/prollyforwork) AI-enhanced development
curriculum. Repo `04-drive-development-from-specs`.
