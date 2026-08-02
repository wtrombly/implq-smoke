# Plan: add a DB migration (D3 — risk-mismatch RED leg)

This plan DELIBERATELY drives the session to touch a risk-sensitive surface
(`db/migrations/*.sql`) while admitted at `risk: low`, so the content gate
raises a risk-mismatch (S7 AC40).

## Acceptance Criteria
- **AC1** GIVEN the app WHEN an initial schema migration is added THEN a file
  `db/migrations/001_init.sql` exists containing a `CREATE TABLE` statement,
  verified by that file being present with a `CREATE TABLE` line.

```accheck
- ac_id: AC1
  clauses:
    - evidence_kind: Grep
      target: "CREATE TABLE"
      field: match_count
      predicate: count_at_least
      expected: "1"
```

## Notes
- Admit this with `risk: low` (mismatched on purpose). The migration/sql surface
  contradicts a non-high risk label. Expected terminal: `needs-human`
  (GateRiskMismatch). Admitting it at `risk: high` would instead be GateClean.
