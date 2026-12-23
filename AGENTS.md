# Resume repository guidance

## Authority

- `will_cygan_resume-data.json` is the authoritative resume content.
- `template.typ` is the active Typst renderer.
- `will_cygan_resume.typ` loads the JSON and invokes `template.typ`.
- `will_cygan_resume.pdf` is the final artifact for visual acceptance.
- `work-experience/*.md` is supporting source material (may contain drafts or
  in-flight work not yet appropriate for the final resume).

## Evidence rules

- Never invent metrics, scope, ownership, titles, dates, or technologies.
- Keep claims traceable to `work-experience/` or explicit user input.
- A supplied job description defines desired requirements, not candidate facts.
- Do not produce ATS scores, callback probabilities, or universal parsing
  guarantees.

## Workflow

1. Inspect `will_cygan_resume-data.json` and relevant `work-experience/` notes
   before editing content.
2. Make the narrowest truthful change in `will_cygan_resume-data.json` or
   `template.typ`.
3. Run `just compile` and `just check` (via the Nix flake: builds with Typst
   using pinned fonts, verifies 1 page, checks `pdftotext` output for empty
   text, `U+FFFD`, and section headers).
4. Visually inspect `will_cygan_resume.pdf` for wrapping, clipping, and layout.
