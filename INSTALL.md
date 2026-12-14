# How to install

There are three ways to install this plugin. Pick the one that matches where you use Claude.

- [Claude Code (recommended)](#1-claude-code-recommended)
- [Claude app (desktop or web)](#2-claude-app-desktop-or-web)
- [Manual install (skills only)](#3-manual-install-skills-only)

Then see [Requirements](#requirements), [Updating](#updating), [Turning off the automatic checks](#turning-off-the-automatic-checks) and [Uninstalling](#uninstalling).

---

## 1. Claude Code (recommended)

This repo is also a plugin marketplace, so Claude Code can install it directly from GitHub.

In Claude Code, run:

```
/plugin marketplace add DevBillyM/blueunicorndigital-skills
/plugin install blueunicorndigital-skills@blueunicorndigital
```

**Optional: Remotion video skills.** These come as a second plugin that's pulled straight from Remotion's own repo:

```
/plugin install remotion@blueunicorndigital
```

Then restart Claude Code, or run `/reload-plugins` if your version has it.

**Check it worked:** run `/plugin` and look for `blueunicorndigital-skills` in the installed list, or type `/` and look for skills such as `/impeccable` or `/review-animations`.

**Private repo?** If you make this repo private, Claude Code uses your own git credentials. Check that `git clone https://github.com/DevBillyM/blueunicorndigital-skills` works in your terminal first.

---

## 2. Claude app (desktop or web)

1. Get the plugin file:
   - **From a release:** download `blueunicorndigital-skills.plugin` from the repo's Releases page, if one has been published.
   - **Or build it yourself** from a copy of the repo:
     ```
     git clone https://github.com/DevBillyM/blueunicorndigital-skills
     cd blueunicorndigital-skills
     zip -r ../blueunicorndigital-skills.plugin . -x ".git/*" -x "*.DS_Store"
     ```
2. In the Claude app, open a chat and attach the `.plugin` file, or ask Claude to install it. A plugin card appears.
3. Press the install button on the card.

**Check it worked:** in a new chat, ask "what design skills do you have?" Claude should list skills from this plugin, such as `impeccable`, `design-styles` and `emil-design-eng`.

> **Remotion isn't in the `.plugin` file.** Its skills aren't bundled in this repo (see the README). To use them in the Claude app, run `npx skills add remotion-dev/skills` in your project, or install them in Claude Code as above.

> **21st.dev**: the first time Claude uses the 21st tools, it asks you to sign in to 21st.dev. Approve it to connect.

> The plugin is about 40 MB, mostly Taste's photo and icon library. If an upload limit rejects it, use Claude Code or the manual install instead.

---

## 3. Manual install (skills only)

Use this if you only want the skills, without plugin packaging. This route doesn't install the Impeccable review agents or the automatic checks.

```
git clone https://github.com/DevBillyM/blueunicorndigital-skills
mkdir -p ~/.claude/skills
cp -R blueunicorndigital-skills/skills/* ~/.claude/skills/
```

To make the skills available in one project only, copy them into that project's `.claude/skills/` folder instead.

> Taste's automatic finish check expects its folder to be named `design-taste-frontend` when installed this way. Rename it when copying:
> `mv ~/.claude/skills/taste-skill ~/.claude/skills/design-taste-frontend`

---

## Requirements

Most skills are plain instructions and need nothing extra. A few run tools:

| Skill | Needs |
|---|---|
| `design-taste-frontend` | Node 22+ and Chrome, Edge or Chromium. ffmpeg is optional. |
| `impeccable` | Nothing to install yourself. It downloads its own small engine the first time it runs and checks it against published checksums. |
| `playwright-cli` | Node. Uses the Playwright in your project if there is one (`npx playwright --version`); otherwise `npm install -g @playwright/cli@latest`. |
| `playwright-component-testing` | A project with Playwright installed. |
| `gsap-*`, `lenis`, `threejs-*` | Nothing for the skills themselves. Your project installs `gsap`, `lenis` or `three` from npm as usual. |
| `react-bits` | Internet access: it fetches component code from the React Bits registry each time. |
| `21st-*` | A free 21st.dev account. You sign in on first use, or use an API key from [21st.dev/mcp](https://21st.dev/mcp). |
| `hyperframes` and its skills | Node.js 22.19+, FFmpeg and Chrome. Run `npx hyperframes doctor` to check. Its cloud render needs neither Chrome nor FFmpeg locally. |
| Remotion (optional plugin) | Node. A Remotion company licence if your company is above its free-use size. |
| `img2threejs` | Python 3. The full image-to-GLB pipeline also needs Blender's Python (`bpy`); run `python3 forge/preflight.py` inside the skill folder to check. The "code-only" Three.js route needs no Blender. |

---

## Updating

**Claude Code:**
```
/plugin marketplace update blueunicorndigital
```
Then reinstall or update the plugin from `/plugin`.

**Claude app:** build or download the new `.plugin` file and install it again over the old one.

**Manual install:** `git pull` in your copy of the repo and copy the `skills/` folders across again.

**Pulling in changes from the original authors** (for whoever maintains this repo):
```
scripts/sync.sh
git diff --stat        # review what changed
```
Bump `version` in `.claude-plugin/plugin.json`, then commit and push.

---

## Turning off the automatic checks

Two skills run checks automatically:

- **Impeccable** runs at session start, after file edits and at the end of each turn. To turn it off, delete `hooks/hooks.json`.
- **Taste** runs its finish gate at the end of a turn, but only in projects with a `.taste-skill` build folder. To turn it off, remove the `hooks:` block at the top of `skills/taste-skill/SKILL.md`.

Reinstall the plugin after changing either.

---

## Uninstalling

- **Claude Code:** `/plugin uninstall blueunicorndigital-skills@blueunicorndigital` (and `remotion@blueunicorndigital` if you added it). Optionally also run `/plugin marketplace remove blueunicorndigital`.
- **Claude app:** remove the plugin from your plugins or customise settings.
- **Manual install:** delete the copied folders from `~/.claude/skills/` or your project's `.claude/skills/`.

---

## Troubleshooting

| Problem | Fix |
|---|---|
| `marketplace add` fails | Check the repo name is exactly `DevBillyM/blueunicorndigital-skills` and that you can clone it. |
| Skills don't show up | Restart Claude Code or start a new chat. Skills load at the start of a session. |
| A skill fires when you don't want it | Mention the skill you *do* want by name, e.g. "use design-styles, brutalism". |
| Taste says `gate.mjs not found` | You used the manual install without renaming the folder. See the note in section 3. |
| 21st tools say "not connected" | Sign in when asked, or run `/mcp` in Claude Code and connect `21st`. |
| `hyperframes` render fails | Run `npx hyperframes doctor`. It usually means FFmpeg or Chrome is missing (`npx hyperframes browser ensure`). |
| Impeccable shows "Preparing build session" every time | That's its start-up check. It is quick and safe to ignore, or turn it off (see above). |
