#!/usr/bin/env bash
# Re-pull every upstream source into this plugin. Review the diff before committing.
# Usage: scripts/sync.sh   (run from the repo root; needs git and python3)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
TMP="$(mktemp -d)"; trap 'rm -rf "$TMP"' EXIT
clone() { git clone -q --depth 1 "https://github.com/$1.git" "$TMP/${1//\//_}"; }
replace() { rm -rf "$ROOT/$2"; mkdir -p "$(dirname "$ROOT/$2")"; cp -R "$1" "$ROOT/$2"; }

clone leonxlnx/taste-skill
# Folder renamed to match the skill's name (design-taste-frontend); point its gate hook at the new folder.
replace "$TMP/leonxlnx_taste-skill/skills/taste-skill" skills/design-taste-frontend
sed -i.bak 's#$CLAUDE_PLUGIN_ROOT/skills/taste-skill/scripts/gate.mjs#$CLAUDE_PLUGIN_ROOT/skills/design-taste-frontend/scripts/gate.mjs#' "$ROOT/skills/design-taste-frontend/SKILL.md" && rm -f "$ROOT/skills/design-taste-frontend/SKILL.md.bak"
cp "$TMP/leonxlnx_taste-skill/LICENSE" "$ROOT/licenses/taste-skill.LICENSE"

clone pbakaus/impeccable
I="$TMP/pbakaus_impeccable"
replace "$I/plugin/skills/impeccable" skills/impeccable
rm -f "$ROOT"/agents/impeccable-*.md; cp "$I"/plugin/agents/*.md "$ROOT/agents/"
cp "$I/plugin/hooks/hooks.json" "$ROOT/hooks/hooks.json"
cp "$I/LICENSE" "$ROOT/licenses/impeccable.LICENSE"; cp "$I/NOTICE.md" "$ROOT/licenses/impeccable.NOTICE.md"

clone emilkowalski/skills
for d in "$TMP"/emilkowalski_skills/skills/*/; do replace "$d" "skills/$(basename "$d")"; done
mkdir -p "$ROOT/skills/emil-design-eng/cheatsheets"; cp "$TMP"/emilkowalski_skills/*cheatsheet.md "$ROOT/skills/emil-design-eng/cheatsheets/"
cp "$TMP/emilkowalski_skills/LICENSE" "$ROOT/licenses/emilkowalski-skills.LICENSE"

clone bergside/awesome-design-skills
rm -rf "$ROOT/skills/design-styles/styles"; mkdir -p "$ROOT/skills/design-styles/styles"
for d in "$TMP"/bergside_awesome-design-skills/skills/*/; do
  n="$(basename "$d")"; mkdir -p "$ROOT/skills/design-styles/styles/$n"
  cp "$d/SKILL.md" "$ROOT/skills/design-styles/styles/$n/GUIDE.md"
  [ -f "$d/DESIGN.md" ] && cp "$d/DESIGN.md" "$ROOT/skills/design-styles/styles/$n/"
done
cp "$TMP/bergside_awesome-design-skills/LICENSE" "$ROOT/licenses/awesome-design-skills.LICENSE"
echo "design-styles: styles refreshed. If styles were added or removed, update the table in skills/design-styles/SKILL.md."

clone microsoft/playwright-cli
replace "$TMP/microsoft_playwright-cli/skills/playwright-cli" skills/playwright-cli
cp "$TMP/microsoft_playwright-cli/LICENSE" "$ROOT/licenses/playwright.LICENSE"
git clone -q --depth 1 --filter=blob:none --sparse https://github.com/microsoft/playwright.git "$TMP/pw"
git -C "$TMP/pw" sparse-checkout set packages/playwright-core/src/tools/skills/playwright-component-testing
replace "$TMP/pw/packages/playwright-core/src/tools/skills/playwright-component-testing" skills/playwright-component-testing

clone img2threejs/img2threejs
G="$TMP/img2threejs_img2threejs"; rm -rf "$ROOT/skills/img2threejs"; mkdir -p "$ROOT/skills/img2threejs"
for f in SKILL.md CLAUDE.md README.md forge grimoire runtime docs scripts integrations assets bin skills package.json; do
  [ -e "$G/$f" ] && cp -R "$G/$f" "$ROOT/skills/img2threejs/"; done
cp "$G/LICENSE" "$ROOT/licenses/img2threejs.LICENSE"

clone greensock/gsap-skills
for d in "$TMP"/greensock_gsap-skills/skills/*/; do replace "$d" "skills/$(basename "$d")"; done
cp "$TMP/greensock_gsap-skills/LICENSE" "$ROOT/licenses/gsap-skills.LICENSE"

clone cloudai-x/threejs-skills
for d in "$TMP"/cloudai-x_threejs-skills/skills/*/; do replace "$d" "skills/$(basename "$d")"; done
cp "$TMP/cloudai-x_threejs-skills/LICENSE" "$ROOT/licenses/threejs-skills.LICENSE"

clone darkroomengineering/lenis
replace "$TMP/darkroomengineering_lenis/skills/lenis" skills/lenis
cp "$TMP/darkroomengineering_lenis/LICENSE" "$ROOT/licenses/lenis.LICENSE"

clone philotheephilix/reactbits.dev-skill
replace "$TMP/philotheephilix_reactbits.dev-skill/react-bits" skills/react-bits
cp "$TMP/philotheephilix_reactbits.dev-skill/LICENSE" "$ROOT/licenses/reactbits-skill.LICENSE"

GIT_LFS_SKIP_SMUDGE=1 git clone -q --depth 1 --filter=blob:none --sparse https://github.com/heygen-com/hyperframes.git "$TMP/hf"
git -C "$TMP/hf" sparse-checkout set --no-cone '/skills/' '/LICENSE'
for s in hyperframes hyperframes-cli hyperframes-registry media-use reverse-any-video style-sampling figma slideshow remotion-to-hyperframes; do
  replace "$TMP/hf/skills/$s" "skills/$s"; done
cp "$TMP/hf/LICENSE" "$ROOT/licenses/hyperframes.LICENSE"

clone 21st-dev/magic-mcp
for d in "$TMP"/21st-dev_magic-mcp/skills/*/; do replace "$d" "skills/$(basename "$d")"; done
# Upstream mcp.json lacks "type": "http", which Claude Code needs for URL servers; add it.
python3 -I -c 'import json,sys; d=json.load(open(sys.argv[1])); [s.setdefault("type","http") for s in d["mcpServers"].values() if "url" in s]; json.dump(d,open(sys.argv[2],"w"),indent=2); open(sys.argv[2],"a").write("\n")' "$TMP/21st-dev_magic-mcp/mcp.json" "$ROOT/.mcp.json"
cp "$TMP/21st-dev_magic-mcp/LICENSE" "$ROOT/licenses/21st.LICENSE"

# Remotion is not copied: it is listed as its own plugin in .claude-plugin/marketplace.json

find "$ROOT" -name node_modules -prune -exec rm -rf {} + ; find "$ROOT" -name .DS_Store -delete
rm -f "$ROOT/skills/llms.txt"
# Make every SKILL.md pass the Claude app's upload checks (no <tags> in descriptions, valid YAML, name = folder).
python3 "$ROOT/scripts/fix-skills.py" "$ROOT"
echo "Done. Review with: git status && git diff --stat. Then bump the version in .claude-plugin/plugin.json."
