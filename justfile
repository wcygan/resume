pdf := "will_cygan_resume.pdf"
typ := "will_cygan_resume.typ"
typst_flags := "--root . --font-path fonts/source-sans-3 --ignore-system-fonts --pdf-standard ua-1"

default:
    @just --list

# Reproducibly build will_cygan_resume.pdf via the Nix flake.
compile:
    #!/usr/bin/env bash
    set -euo pipefail
    out="$(nix build --no-link --print-out-paths)"
    install -m644 "$out/{{ pdf }}" "{{ pdf }}"

# Build and verify 1 page + clean text extraction via the Nix flake.
check:
    nix flake check -L

# Live preview — opens the PDF and runs `typst watch` inside the flake dev shell.
dev:
    #!/usr/bin/env bash
    set -euo pipefail
    open "{{ pdf }}" 2>/dev/null || xdg-open "{{ pdf }}" 2>/dev/null || true
    nix develop -c typst watch {{ typst_flags }} {{ typ }} {{ pdf }}
