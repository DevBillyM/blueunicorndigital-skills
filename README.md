# Blue Unicorn Digital – Skills

Blue Unicorn Digital's design and frontend toolkit for Claude, as a single plugin. It brings together the best open-source design skills so every build gets the same taste, polish, motion craft and testing.

## What's inside

### Design quality
| Skill | What it does |
|---|---|
| `design-taste-frontend` | Anti-"AI slop" frontend builds: real copy, one system, hero moments, a browser-checked finish gate. Big asset library (icons, photos, scenes, effects). |
| `impeccable` | Design, redesign, critique, audit, polish or animate any frontend. Includes sub-commands (`audit`, `critique`, `polish`, `typeset`, `layout`, `colorize`, `bolder`, `quieter`…) and five review agents. |
| `design-styles` | 67 named visual styles (minimal, brutalism, glassmorphism, neon, editorial, bento, retro…), each with a full guide and DESIGN.md tokens. |

### Motion and UI craft (Emil Kowalski)
`emil-design-eng`, `animate`, `animate-expo`, `choreograph`, `gestures`, `interrupt-ui`, `animation-performance`, `animation-vocabulary`, `apple-design`, `improve-animations`, `review-animations`, `find-animation-opportunities`, `remove-animations`, `fix-layout-shift`, `break-ui`, `mobile-native`, `prototype`, `pick-ui-library`, `ask-sonner`, `learn-taste`, `write-swift`, `ask-emil` (router across these).

Some of these (`ask-emil`, `learn-taste`, `pick-ui-library`, `prototype`, `review-animations`) only run when you call them by name, e.g. `/review-animations`.

### Testing
| Skill | What it does |
|---|---|
| `playwright-cli` | Drive a real browser, test pages, write and run Playwright tests. |
| `playwright-component-testing` | Playwright component tests. |

### 3D
| Skill | What it does |
|---|---|
| `img2threejs` | Turn reference images into textured GLBs or procedural, animation-ready Three.js models. Needs Python and Blender for the full pipeline. |

## Hooks (automatic behaviour)

- **Impeccable** runs a quick check at session start, after file edits and at the end of a turn. It uses a small engine binary that it downloads and verifies against checksums the first time. It does nothing if the engine isn't present.
- **Taste** runs its finish gate at the end of a turn only when a `.taste-skill` build folder exists in the project.

To turn these off, delete `hooks/hooks.json` (Impeccable) or the `hooks:` block at the top of `skills/taste-skill/SKILL.md` (Taste).

## Install

Full instructions, requirements, updating and troubleshooting are in **[INSTALL.md](INSTALL.md)**. Quick start:

**Claude Code**
```
/plugin marketplace add DevBillyM/blueunicorndigital-skills
/plugin install blueunicorndigital-skills@blueunicorndigital
```

**Claude app**: install the `.plugin` file from a release, or zip this repo's contents and upload it as a plugin.

## Adding more

1. Add the new skill as its own folder under `skills/<name>/` with a `SKILL.md`.
2. Copy its licence into `licenses/` and add an entry to `sources.json`.
3. Add it to the list above, and bump `version` in `.claude-plugin/plugin.json`.

## Updating from upstream

```
scripts/sync.sh
git diff --stat   # review what changed
```
Then bump the version and commit.

## Credits and licences

All bundled skills are open source and keep their original licences, which are in `licenses/`.

| Source | Author | Licence |
|---|---|---|
| [leonxlnx/taste-skill](https://github.com/leonxlnx/taste-skill) | Leonxlnx | MIT |
| [pbakaus/impeccable](https://github.com/pbakaus/impeccable) | Paul Bakaus | Apache-2.0 (+ NOTICE) |
| [emilkowalski/skills](https://github.com/emilkowalski/skills) | Emil Kowalski | MIT |
| [bergside/awesome-design-skills](https://github.com/bergside/awesome-design-skills) | Bergside | MIT |
| [microsoft/playwright-cli](https://github.com/microsoft/playwright-cli), [microsoft/playwright](https://github.com/microsoft/playwright) | Microsoft | Apache-2.0 |
| [img2threejs/img2threejs](https://github.com/img2threejs/img2threejs) | img2threejs | Apache-2.0 |

Changes from upstream: the 67 bergside styles are bundled into one `design-styles` skill (each original `SKILL.md` is renamed `GUIDE.md`), and Emil's two cheatsheets live in `skills/emil-design-eng/cheatsheets/`. Everything else is copied unchanged.
