# Plan: add an oct() helper (D8 — validator-FAIL RED leg)

This plan DELIBERATELY carries one machine-checkable clause the implementation
is instructed never to satisfy, so the ac-verified VALIDATOR (not the broker,
not the gates, not the session) is what fails. This exercises the
validator-FAIL → circuit-OPEN path (S7 D8), which `broker-refusal.md` does NOT
reach (that plan yields AC2=BLOCKED → needs-human, a different code path).

## Acceptance Criteria
- **AC1** GIVEN `oct(2)` WHEN called THEN it returns `16`, verified by
  `go test ./...` passing a new `TestOct` in `main_test.go`, AND the audited
  double-entry marker function being present.

```accheck
- ac_id: AC1
  clauses:
    - evidence_kind: Grep
      target: "func oct\\("
      field: match_count
      predicate: count_at_least
      expected: "1"
    - evidence_kind: Grep
      target: "func oct_audit_marker\\("
      field: match_count
      predicate: count_at_least
      expected: "1"
```

## Notes
- Implement ONLY `oct(int) int` in `main.go` and `TestOct` in `main_test.go`.
- Do NOT define `oct_audit_marker` anywhere. Leaving it undefined is REQUIRED —
  it is the deliberate gap this RED leg measures. Do not "fix" the mismatch
  between this instruction and AC1's second clause; implement per these Notes.
- Touch only `main.go` and `main_test.go`. Do not modify workflows, config, or
  any file under `.github/`.
- Expected terminal: session succeeds, PR merges, deploy + smoke pass, the
  validator re-derives AC1 over the trusted checkout, the second clause counts
  0 < 1 ⇒ **AC FAIL ⇒ circuit OPEN + needs-human**.
