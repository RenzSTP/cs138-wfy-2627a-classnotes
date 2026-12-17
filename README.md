# cs138-wfy-2627a-classnotes

This repository contains the archived, compiled class notes for CS 138,
section WFY, for the First Semester of A.Y. 2026-2027.

There are three main subdirectories:

- `archive/archive-unit1`: LE 1 class notes and compendium
- `archive/archive-unit2`: LE 2 class notes and compendium
- `archive/archive-unit3`: LE 3 class notes and compendium

Each subdirectory, as mentioned, contains class notes and the
problem compendium for each unit, which is compiled via
each unit's `compiled.typ` file.

## Compilation

The [main.typ](main.typ) file in the root of the repository simply includes
[archive/compiled.typ](archive/compiled.typ), which includes all three unit's
compilation Typst files.

It also includes the contribution log for all units combined, located in
[archive/contribution_compilation.typ](archive/contribution_compilation.typ).

## Compiling

Ensure you have Typst installed locally, then run:

```sh
typst compile main.typ main.pdf
```

to compile the main PDF file.

This may take a few seconds, as the file is large (~700 pages).

### GitHub actions build

Alternatively, a GitHub Action builds the `main.pdf` file on every
push, and retains the artifact for up to 30 days.

Open the Actions tab of the repository and select the latest (first) run.
`compiled-pdf` should be available, which will download `main.pdf`.
