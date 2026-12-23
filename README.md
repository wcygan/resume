# Resume

A one-page Typst resume backed by JSON content and pinned Source Sans 3 fonts.

## Files

- `will_cygan_resume-data.json` — authoritative resume content.
- `template.typ` — Typst layout and rendering rules.
- `will_cygan_resume.typ` — thin entry point loading the JSON.
- `will_cygan_resume.pdf` — compiled one-page artifact.
- `work-experience/` — raw supporting career notes.
- `fonts/source-sans-3/` — pinned font cuts for reproducible builds.

## Commands

Requires Typst, Poppler (`pdfinfo`, `pdftotext`), and `just`.

```sh
just compile   # build will_cygan_resume.pdf
just dev       # open PDF and run typst watch
just check     # compile, assert 1 page, and sanity-check pdftotext output
```
