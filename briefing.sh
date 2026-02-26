#!/bin/bash
# Morning briefing — reads your Obsidian vault and tells you what matters
# Run: ./briefing.sh  or add to your .zshrc

VAULT="$HOME/obsidian"
BOLD='\033[1m'
DIM='\033[2m'
YELLOW='\033[33m'
CYAN='\033[36m'
RED='\033[31m'
RESET='\033[0m'

echo ""
echo -e "${BOLD}══════════════════════════════════════${RESET}"
echo -e "${BOLD}  $(date '+%A %d %B %Y')${RESET}"
echo -e "${BOLD}══════════════════════════════════════${RESET}"
echo ""

# --- WAITING ON (things that slip into the void) ---
echo -e "${RED}${BOLD}WAITING ON${RESET} ${DIM}(chase these)${RESET}"
# From Home.md waiting section
if [ -f "$VAULT/Home.md" ]; then
    sed -n '/^## Waiting On/,/^##/{/^##/!p;}' "$VAULT/Home.md" | grep "^- " | while read -r line; do
        echo -e "  ${RED}→${RESET} ${line#- }"
    done
fi
# From any note tagged #waiting
grep -rl "#waiting" "$VAULT" --include="*.md" 2>/dev/null | grep -v "/Templates/" | while read -r file; do
    basename="${file##*/}"
    basename="${basename%.md}"
    grep "#waiting" "$file" | while read -r line; do
        clean=$(echo "$line" | sed 's/#waiting//g' | sed 's/^[- ]*//' | xargs)
        if [ -n "$clean" ]; then
            echo -e "  ${RED}→${RESET} ${clean} ${DIM}(${basename})${RESET}"
        fi
    done
done
echo ""

# --- ACTIVE PROJECTS ---
echo -e "${CYAN}${BOLD}PROJECTS${RESET}"
if [ -d "$VAULT/01 Projects" ]; then
    for f in "$VAULT/01 Projects"/*.md; do
        [ -f "$f" ] || continue
        name="${f##*/}"
        name="${name%.md}"
        # grab first non-empty, non-heading, non-frontmatter line as the next thing
        next=$(sed '/^---$/,/^---$/d; /^#/d; /^$/d; /^tags:/d' "$f" | head -1 | xargs)
        echo -e "  ${CYAN}●${RESET} ${BOLD}${name}${RESET}"
        if [ -n "$next" ]; then
            echo -e "    ${DIM}next: ${next}${RESET}"
        fi
    done
fi
echo ""

# --- DUMP (stuff without a home) ---
echo -e "${YELLOW}${BOLD}LOOSE ITEMS${RESET} ${DIM}(from Home dump)${RESET}"
if [ -f "$VAULT/Home.md" ]; then
    sed -n '/^## Dump/,/^##/{/^##/!p;}' "$VAULT/Home.md" | grep "^- " | while read -r line; do
        echo -e "  ${YELLOW}○${RESET} ${line#- }"
    done
fi
echo ""

# --- STALE CHECK ---
echo -e "${DIM}${BOLD}STALE${RESET} ${DIM}(projects not touched in 7+ days)${RESET}"
stale_found=false
if [ -d "$VAULT/01 Projects" ]; then
    for f in "$VAULT/01 Projects"/*.md; do
        [ -f "$f" ] || continue
        mod_epoch=$(stat -f "%m" "$f" 2>/dev/null || stat -c "%Y" "$f" 2>/dev/null)
        now_epoch=$(date +%s)
        days_ago=$(( (now_epoch - mod_epoch) / 86400 ))
        if [ "$days_ago" -ge 7 ]; then
            name="${f##*/}"
            name="${name%.md}"
            echo -e "  ${DIM}⚠ ${name} — ${days_ago} days untouched${RESET}"
            stale_found=true
        fi
    done
fi
if [ "$stale_found" = false ]; then
    echo -e "  ${DIM}All good.${RESET}"
fi
echo ""
