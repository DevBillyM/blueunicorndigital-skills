# Blue Unicorn Digital – Skills

Blue Unicorn Digital's design, motion and video toolkit for Claude. It brings together the best open-source design, animation, 3D and video skills so every build gets the same taste, polish, motion craft and testing.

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

### Animation and scroll
| Skill | What it does |
|---|---|
| `gsap-core`, `gsap-timeline`, `gsap-scrolltrigger`, `gsap-plugins`, `gsap-utils`, `gsap-react`, `gsap-frameworks`, `gsap-performance` | GreenSock's official GSAP skills: tweens, timelines, ScrollTrigger, plugins (Flip, SplitText, Draggable…), React/Vue/Svelte, performance. |
| `lenis` | Darkroom's official Lenis smooth-scroll skill: setup, GSAP ScrollTrigger sync, React/Next/Vue/Nuxt, nested scroll, reduced motion. |

### Components
| Skill | What it does |
|---|---|
| `react-bits` | Adds React Bits animated components, text effects and backgrounds by fetching their real current source, not guessing it. |
| `21st-ui-build`, `21st-ui-explore`, `21st-ui-reference`, `21st-ui-review`, `21st-registry`, `21st-design-sync`, `21st-ai`, `21st-cli-use`, `21st-video` | 21st.dev's official skills plus the 21st MCP server: search 10,000+ React/Tailwind components, pull their code, generate UI. |

### 3D
| Skill | What it does |
|---|---|
| `threejs-fundamentals`, `-geometry`, `-materials`, `-lighting`, `-textures`, `-loaders`, `-animation`, `-interaction`, `-shaders`, `-postprocessing`, `-performance`, `-asset-pipeline`, `-react-three-fiber` | Three.js API and patterns for WebGL and WebGPU, including React Three Fiber. |
| `img2threejs` | Turn reference images into textured GLBs or procedural, animation-ready Three.js models. Needs Python and Blender for the full pipeline. |

### Video
| Skill | What it does |
|---|---|
| `hyperframes` (+ `hyperframes-cli`, `hyperframes-registry`, `media-use`, `reverse-any-video`, `style-sampling`, `figma`, `slideshow`, `remotion-to-hyperframes`) | HeyGen's HyperFrames: write HTML, render video. Launch films, explainers, captions, charts, slideshows, Figma-to-motion. |
| **Remotion** (separate plugin, see below) | Remotion's official video-in-React skills. |

### Testing
| Skill | What it does |
|---|---|
| `playwright-cli` | Drive a real browser, test pages, write and run Playwright tests. |
| `playwright-component-testing` | Playwright component tests. |

## Remotion is a separate plugin

Remotion's skills repo publishes no licence, so its files aren't copied into this repo. Instead this marketplace lists it as a second plugin, `remotion`, that Claude Code pulls straight from `remotion-dev/skills`, so it always stays up to date. Install it alongside the main plugin (see [INSTALL.md](INSTALL.md)).

Remotion itself is free for individuals and small teams, but larger companies need a paid company licence. Check [remotion.dev/license](https://www.remotion.dev/license) before using it on client work.

## Connections and usage notes

- **21st.dev**: the plugin adds the 21st MCP server. The first time it's used, a 21st.dev sign-in page opens. Approve it to connect. Clients without sign-in support can use a free API key from [21st.dev/mcp](https://21st.dev/mcp) instead.
- **HyperFrames**: some of its skills offer to send HeyGen a usage note. They ask first, and you can say no. Its Pro plan unlocks hosted AI video, voice and music models, but the open-source renderer works without it.
- **React Bits**: the components are MIT + Commons Clause. You can use them in client sites, but you can't resell the components themselves.

## Hooks (automatic behaviour)

- **Impeccable** runs a quick check at session start, after file edits and at the end of a turn. It uses a small engine binary that it downloads and verifies against checksums the first time. It does nothing if the engine isn't present.
- **Taste** runs its finish gate at the end of a turn only when a `.taste-skill` build folder exists in the project.

To turn these off, delete `hooks/hooks.json` (Impeccable) or the `hooks:` block at the top of `skills/design-taste-frontend/SKILL.md` (Taste).

## Install

Full instructions, requirements, updating and troubleshooting are in **[INSTALL.md](INSTALL.md)**. Quick start:

**Claude Code**
```
/plugin marketplace add DevBillyM/blueunicorndigital-skills
/plugin install blueunicorndigital-skills@blueunicorndigital
/plugin install remotion@blueunicorndigital      # optional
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
| [greensock/gsap-skills](https://github.com/greensock/gsap-skills) | GreenSock | MIT |
| [cloudai-x/threejs-skills](https://github.com/cloudai-x/threejs-skills) | CloudAI-X | MIT |
| [darkroomengineering/lenis](https://github.com/darkroomengineering/lenis) | Darkroom Engineering | MIT |
| [philotheephilix/reactbits.dev-skill](https://github.com/philotheephilix/reactbits.dev-skill) | Philotheephilix | MIT |
| [heygen-com/hyperframes](https://github.com/heygen-com/hyperframes) | HeyGen | Apache-2.0 |
| [21st-dev/magic-mcp](https://github.com/21st-dev/magic-mcp) | 21st.dev | ISC |
| [remotion-dev/skills](https://github.com/remotion-dev/skills) | Remotion | linked, not bundled |

Changes from upstream: the 67 bergside styles are bundled into one `design-styles` skill (each original `SKILL.md` is renamed `GUIDE.md`), and Emil's two cheatsheets live in `skills/emil-design-eng/cheatsheets/`. Everything else is copied unchanged.
