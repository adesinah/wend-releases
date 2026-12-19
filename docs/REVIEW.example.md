# How we review this repository

wend reads all of this. The AI follows the prose.
The headings below also rate each path, before any AI runs.

## Always needs a human
- .github/workflows/
- internal/auth/
- internal/billing/**
- go.mod

## Low risk
- docs/
- **/*_gen.go
- testdata/

Nit cap: 3

## What matters here
- Errors are wrapped with context, never swallowed or only logged.
- A change to the public API needs a CHANGELOG entry.
- A new config option needs a default, docs and a test.
- Anything that touches money is rounded once, at the edge.

## Don't comment on
- Formatting: gofmt and the linter handle it.
- Naming, unless a name is misleading.
