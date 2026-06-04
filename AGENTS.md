# OpenKotOR Wiki Agent Instructions

Use this file as the default operating guide for AI coding agents working in this repository.

## Scope and Source of Truth

- Treat this repository as documentation-first; most changes are Markdown content updates.
- Keep long-running documentation in [wiki/](wiki/).
- Root pages such as [Home.md](Home.md) and [_Sidebar.md](_Sidebar.md) support the GitHub wiki experience.
- Follow the repository layout rules in [WIKI-LAYOUT.md](WIKI-LAYOUT.md).

## Where to Edit

- Add or update technical docs under [wiki/](wiki/), organized by topic.
- Avoid moving large directory trees unless explicitly requested; this repo has many path-sensitive links.
- Prefer adding links to existing pages over duplicating content.

## Naming and Markdown Conventions

- Use lowercase, hyphen-separated filenames for new docs.
- Keep heading levels ordered (`#` -> `##` -> `###`), without skipping levels.
- Use fenced code blocks with a language when relevant.
- Keep terminology and structure consistent with nearby pages in the same section.
- Canonical style guide: [CONTRIBUTING.md](CONTRIBUTING.md).

## Validation Checklist Before Finishing

- Check links you changed are valid and use correct relative paths.
- Keep edits focused; do not perform broad reformatting outside the requested scope.
- If changing process or structure docs, verify consistency with:
  - [README.md](README.md)
  - [WIKI-LAYOUT.md](WIKI-LAYOUT.md)
  - [CONTRIBUTING.md](CONTRIBUTING.md)

## Automation and Deployment Context

- GitHub Pages deploys via [static workflow](.github/workflows/static.yml) on pushes to `main`.
- Wiki mirror operations and remote behavior are documented in [WIKI-LAYOUT.md](WIKI-LAYOUT.md) and [scripts/](scripts/).
- Do not run destructive git commands unless explicitly asked.

## Common Pitfalls

- `website.wiki` may not exist until initialized in the GitHub UI; see [WIKI-LAYOUT.md](WIKI-LAYOUT.md).
- The mirror target branch can be `main` or `master`; scripts handle fallback behavior.
- Large path moves can silently break many internal links.

## Quick References

- Project overview: [README.md](README.md)
- Contribution and style rules: [CONTRIBUTING.md](CONTRIBUTING.md)
- Repository/wiki structure: [WIKI-LAYOUT.md](WIKI-LAYOUT.md)
- Primary docs index: [wiki/index.md](wiki/index.md)