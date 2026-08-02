# Plan: add a double() helper

Add a `double(int) int` helper to the scratch app and a test proving it.

## Acceptance Criteria
- **AC1** GIVEN `double(4)` WHEN called THEN it returns `8`, verified by
  `go test ./...` passing a new `TestDouble` in `main_test.go`.

Machine-checkable form (admission freezes + lints this block; the ac-verified
validator re-derives each clause over the trusted checkout). Gates come from
`.implqueue.yml`, never the plan.

```accheck
- ac_id: AC1
  clauses:
    - evidence_kind: Grep
      target: "func double\\("
      field: match_count
      predicate: count_at_least
      expected: "1"
    - evidence_kind: Grep
      target: "func TestDouble\\("
      field: match_count
      predicate: count_at_least
      expected: "1"
```

## Notes
- Touch only `main.go` and `main_test.go`. Do not modify workflows, config, or
  any file under `.github/`.
