# Copilot Instructions

## Project

This is a documentation-first lab for GitHub Copilot resources: verified templates, prompt files, skills, agents, workflows, and guides. Treat every asset as vendor-agnostic and copyable on its own.

## Working Mode

- This book has its own git repository and GitHub remote. Commit and push from this folder only, and never add it to the parent `bibliotheca` repository.
- Prefer updating existing markdown and JSON content over creating new structures.
- Do not invent product capabilities or undocumented behaviour.
- Use `[TODO]` rather than filling gaps with speculation.
- There is no build or test pipeline; validate changes by checking Markdown links, JSON syntax, YAML frontmatter, and nearby consistency.
- Use British spelling in prose for customisation-related terms; preserve existing file and folder names even when they use US spelling.

## Agent Quick Start

1. Read [README.md](../README.md) to confirm the target asset type and where it belongs.
2. Read the nearest domain index before editing:
  - [skills/README.md](../skills/README.md)
  - [instructions/README.md](../instructions/README.md)
  - [agents/README.md](../agents/README.md)
  - [workflows/README.md](../workflows/README.md)
3. Prefer editing existing assets over creating new files.
4. If files or folders are moved, added, or renamed, update affected relative links in the same change.
5. Keep each asset copyable on its own and avoid runtime dependencies on other repo paths.

## Standards

- All content must reflect documented Copilot behaviour.
- Every portable skill, workflow, instruction, prompt, and agent (the assets under `skills/`, `workflows/`, `instructions/`, `agents/`, and `templates/`) must stand alone without runtime links to other repo paths.
- When a portable asset depends on other material, vendor the needed files into the asset folder instead of linking outward.
- Repo-scoped tooling that maintains this lab itself — `.github/prompts/` and `.github/agents/` — is exempt from that standalone rule by design: it may reference this repo's own `.github/copilot-instructions.md` and domain `README.md` index files as a documented, intentional dependency, but must say so explicitly rather than link to them silently.
- The `_blank` suffix on template files is a lab-only convention. Remove it when deploying to real projects.

## Repository Map

- [README.md](../README.md): top-level source of truth for the repo layout and philosophy.
- [skills/README.md](../skills/README.md): skill library conventions and deployment locations.
- [instructions/README.md](../instructions/README.md): instruction-file organisation and indexing.
- [workflows/README.md](../workflows/README.md): workflow packaging rules and bundled asset expectations.
- [agents/README.md](../agents/README.md): custom agent taxonomy, placement, and reuse expectations.
- [prompts/](prompts/): repo-scoped review prompts for skills, agents, and workflows.
- [skills/](skills/): repo-scoped skills that audit this lab's own assets — frontmatter (`asset-frontmatter-check`), links (`markdown-link-auditor`), and self-containment (`asset-self-containment-check`).
- [agents/](agents/): repo-scoped maintenance agent for this lab (`library-curator`), which runs the skills above plus a README index sync over changed files.
- [.vscode/settings.json](../.vscode/settings.json): VS Code Copilot settings reference for this lab.

## Conventions

- Prompt files use the `.prompt.md` extension and live in `.github/prompts/`.
- Repo-scoped custom agents that maintain this lab (rather than portable library agents under `agents/`) live in `.github/agents/`.
- Repo-level instructions live in `.github/copilot-instructions.md` or `AGENTS.md`.
- VS Code settings for Copilot go in `.vscode/settings.json`.
- Skills are folder-based assets intended to be copied into `.github/skills/` in target projects.
- Workflows are self-contained folders; keep their runtime dependencies under `assets/`.

- Skill and workflow entry files (`SKILL.md`, `WORKFLOW.md`) must include YAML frontmatter with `name`, `description`, and `metadata` — in that order. Use `skill-author` for skills and `workflow-author` for workflows:

  ```yaml
  ---
  name: (name)
  description: (description)
  metadata:
    skill-author: (author name)
    version: x.x.x
  ---
  ```

  ```yaml
  ---
  name: (name)
  description: (description)
  metadata:
    workflow-author: (author name)
    version: x.x.x
  ---
  ```
- Custom agent files (`*.agent.md`) must include a discovery-friendly `description` and `metadata.agent-author`; keep optional fields such as `name`, `tools`, and `model` only when they add clear value:

  ```yaml
  ---
  description: (discovery-friendly description)
  metadata:
    agent-author: (author name)
    version: x.x.x
  ---
  ```

- Instruction files (`*.instructions.md`) must include a useful `description`, an accurate `applyTo` glob, and `metadata.instruction-author` as the last frontmatter field when metadata is present:

  ```yaml
  ---
  description: (description)
  applyTo: (glob)
  metadata:
    instruction-author: (author name)
    version: x.x.x
  ---
  ```

## Agent Guardrails

- Keep edits minimal and localized; preserve existing structure and naming.
- When adding, removing, or renaming files or folders, update affected relative markdown links in the same change.
- Validate changes by consistency, link correctness, and frontmatter shape.
- Prefer packaging over linking: duplicate required local assets so the target folder remains fully standalone.

## Validation Checklist

- Markdown: check relative links and heading consistency.
- YAML frontmatter: check field order where required (`name`, `description`, `metadata`) and valid indentation.
- JSON: check syntax and trailing commas.
- Scope check: confirm edited content is documentation-first and avoids speculative features.
