pdf := "will_cygan_resume.pdf"
typ := "will_cygan_resume.typ"
typst_flags := "--root . --font-path fonts/source-sans-3 --pdf-standard ua-1"

default:
    @just --list

# Live preview — opens the PDF and runs `typst watch`.
dev:
    open {{ pdf }} 2>/dev/null || xdg-open {{ pdf }} 2>/dev/null || true
    typst watch {{ typst_flags }} {{ typ }} {{ pdf }}

# One-shot compile.
compile:
    typst compile {{ typst_flags }} {{ typ }} {{ pdf }}

# Verify the PDF is 1 page and extracts cleanly with pdftotext.
check: compile
    #!/usr/bin/env bash
    set -euo pipefail
    pages="$(pdfinfo {{ pdf }} | awk '/^Pages:/ { print $2 }')"
    if [ "$pages" != "1" ]; then
        echo "FAIL: expected 1 page, got $pages" >&2
        exit 1
    fi
    text="$(pdftotext -layout {{ pdf }} -)"
    if [ -z "$text" ]; then
        echo "FAIL: pdftotext produced empty output" >&2
        exit 1
    fi
    if printf '%s' "$text" | grep -q $'\uFFFD'; then
        echo "FAIL: replacement character (U+FFFD) found in extracted text" >&2
        exit 1
    fi
    for section in EXPERIENCE PROJECTS EDUCATION SKILLS; do
        if ! printf '%s' "$text" | grep -q "^${section}$"; then
            echo "FAIL: missing section header '$section'" >&2
            exit 1
        fi
    done
    echo "PASS: 1 page, clean text extraction, all sections present."
