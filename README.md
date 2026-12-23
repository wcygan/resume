# Resume

A one-page Typst resume backed by JSON content, pinned Source Sans 3 fonts,
and a Nix flake for reproducible builds and checks.

## Files

- `will_cygan_resume-data.json` — authoritative resume content.
- `template.typ` — Typst layout and rendering rules.
- `will_cygan_resume.typ` — thin entry point loading the JSON.
- `will_cygan_resume.pdf` — compiled one-page artifact.
- `flake.nix` / `flake.lock` — reproducible build, check, and dev shell.
- `work-experience/` — raw supporting career notes.
- `fonts/source-sans-3/` — pinned font cuts.

## Commands

Requires Nix (with flakes) and `just`:

```sh
just compile   # build will_cygan_resume.pdf via nix build
just check     # run nix flake check (1 page + pdftotext sanity)
just dev       # open PDF and run typst watch in nix develop
```

Without `just`:

```sh
nix build         # outputs result/will_cygan_resume.pdf
nix flake check   # verifies 1 page and clean text extraction
nix develop       # shell with typst, poppler-utils, and just
```
