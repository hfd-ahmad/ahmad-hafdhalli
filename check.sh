#!/usr/bin/env bash
# Final check of the e-portfolio. Usage:
#   ./check.sh                      -> local checks
#   ./check.sh https://<user>.github.io/<repo>/   -> local checks + online HTTP 200 checks
# Needs: bash, node, grep. Optional: pdfinfo (poppler-utils), curl (online mode).
cd "$(dirname "$0")"
RED=$'\e[31m'; GREEN=$'\e[32m'; YEL=$'\e[33m'; BOLD=$'\e[1m'; NC=$'\e[0m'
FAILS=0; WARNS=0
ok()   { echo "  ${GREEN}[OK]${NC} $*"; }
ko()   { echo "  ${RED}[MISSING]${NC} ${RED}$*${NC}"; FAILS=$((FAILS+1)); }
warn() { echo "  ${YEL}[CHECK]${NC} $*"; WARNS=$((WARNS+1)); }
title(){ echo; echo "${BOLD}$*${NC}"; }

cfg() { node -e 'global.window={};require("./config.js");const v=process.argv[1].split(".").reduce((o,k)=>o==null?o:o[k],window.CONFIG);console.log(typeof v==="object"?JSON.stringify(v):(v??""))' "$1"; }

PAGES=(index.html projects.html career.html mobility.html passions.html civic-engagement.html)
EXPECTED="Welcome|Projects|Career|Mobility|Passions|Civic Engagement"

title "1. Six tabs, exact names, right order"
for p in "${PAGES[@]}"; do
  [ -f "$p" ] || { ko "$p does not exist"; continue; }
  got=$(sed -n '/<nav class="main-nav"/,/<\/nav>/p' "$p" | grep -o '<a href="[^"]*"[^>]*>[^<]*</a>' | sed 's/.*>\(.*\)<\/a>/\1/' | paste -sd'|')
  [ "$got" = "$EXPECTED" ] && ok "$p: $got" || ko "$p nav is '$got'"
done

title "2. No TODO / lorem / placeholder (site and .tex)"
hits=$(grep -n -i -E '\bTODO\b|lorem|ipsum|placeholder|\bTBD\b|\bXXX\b|à compléter|to be completed' "${PAGES[@]}" config.js assets/js/*.js latex/*.tex 2>/dev/null)
[ -z "$hits" ] && ok "nothing found" || { ko "found:"; echo "$hits" | sed 's/^/      /'; }

title "3. Projects: 2 complete projects on the site, none in the CVs"
n=$(grep -c 'class="card project"' projects.html)
[ "$n" -eq 2 ] && ok "2 projects in projects.html" || ko "$n projects in projects.html (expected 2)"
for part in Context Goal "What I did" "Tools &amp; methods" Results "What I learnt" "How it connects to CFD"; do
  c=$(grep -o "$part" projects.html | wc -l)
  [ "$c" -ge 2 ] && ok "'$part' present in both projects" || ko "'$part' found $c time(s)"
done
if grep -q -i -E '\\section\{(projets|projects)\}' latex/cv_fr.tex latex/cv_en.tex; then ko "a Projects section exists in a CV"; else ok "no Projects section in the CVs"; fi

title "4. CVs (FR and EN): Naval Group 2026-2029 + HPC / CFD, one page"
for f in cv_fr cv_en; do
  grep -q 'Naval Group}' latex/$f.tex && grep -q 'Sept. 2026 -- Sept. 2029' latex/$f.tex && ok "$f: Naval Group 2026-2029" || ko "$f: Naval Group entry missing"
  grep -q '{HPC / CFD}' latex/$f.tex && ok "$f: HPC / CFD skills" || ko "$f: HPC / CFD skills missing"
done

title "5. Letters and PDFs"
for f in cv_en cv_fr letter_en lettre_fr job_ad_bombardier; do
  pdf="assets/docs/$f.pdf"
  if [ -s "$pdf" ]; then
    if command -v pdfinfo >/dev/null && [ "$f" != job_ad_bombardier ]; then
      pg=$(pdfinfo "$pdf" | awk '/^Pages:/{print $2}')
      [ "$pg" = 1 ] && ok "$pdf (1 page)" || ko "$pdf has $pg pages"
    else ok "$pdf"; fi
    grep -q "assets/docs/$f.pdf" career.html && ok "  linked in career.html" || ko "  $f.pdf not linked in career.html"
  else ko "$pdf missing"; fi
done
grep -q '14951' latex/letter_en.tex && grep -q '14951' latex/lettre_fr.tex && ok "both letters quote Job ID 14951" || ko "Job ID missing in a letter"

title "6. UVP identical everywhere"
UVP=$(cfg uvp)
UVP_FR="Je fais le lien entre la mesure physique et la simulation numérique pour développer des outils CFD fiables, auxquels les ingénieurs peuvent se fier."
[ -n "$UVP" ] && ok "config.js: \"$UVP\"" || ko "uvp is empty in config.js"
norm() { tr '\n' ' ' < "$1" | sed -e 's/  */ /g' -e "s/\`\`//g" -e "s/''//g"; }
norm latex/letter_en.tex | grep -qF "$UVP" && ok "same UVP in letter_en.tex" || ko "UVP in letter_en.tex differs from config.js"
norm latex/lettre_fr.tex | grep -qF "$UVP_FR" && ok "French UVP in lettre_fr.tex" || ko "French UVP missing in lettre_fr.tex"
grep -q 'data-uvp' index.html && ok "Welcome page reads the UVP from config.js" || ko "Welcome page does not use data-uvp"
dup=$(grep -l -F "$UVP" "${PAGES[@]}" 2>/dev/null)
[ -z "$dup" ] && ok "UVP stored only in config.js (not hard-coded in HTML)" || warn "UVP hard-coded in: $dup"

title "7. LinkedIn"
LI=$(cfg linkedin)
[[ "$LI" =~ ^https://(www\.)?linkedin\.com/in/ ]] && ok "$LI" || ko "linkedin URL missing or wrong in config.js"

title "8. Fields to fill (red = still empty)"
for i in inspiration1 inspiration2; do
  for k in name role company why linkedin; do
    v=$(cfg "$i.$k"); [ -n "$v" ] && ok "$i.$k" || ko "$i.$k is empty (config.js)"
  done
  [ -n "$(cfg "$i.photo")" ] && ok "$i.photo" || warn "$i.photo empty: initials are shown instead (optional)"
done
n=$(grep -c 'class="card mob"' mobility.html); [ "$n" -eq 3 ] && ok "3 mobility projects" || ko "$n mobility projects (expected 3)"
CEACT=$(node -e 'global.window={};require("./config.js");console.log(((window.CONFIG.civicEngagement||{}).activities||[]).length)')
[ "$CEACT" -gt 0 ] && ok "civicEngagement: $CEACT activities" || ko "civicEngagement has no activity (config.js)"
[ -n "$(cfg civicEngagement.totalHours)" ] && ok "civicEngagement.totalHours = $(cfg civicEngagement.totalHours)" || ko "civicEngagement.totalHours is empty (CE hours)"
for j in $(seq 0 $((CEACT-1))); do
  [ -n "$(cfg civicEngagement.activities.$j.hours)" ] && ok "activity $((j+1)) hours" || ko "civicEngagement.activities[$j].hours is empty"
done
PV=$(cfg pitchVideo)
if [ -z "$PV" ]; then ko "pitchVideo is empty: run ./add-pitch.sh"
elif [[ "$PV" =~ youtu ]]; then ok "pitchVideo (YouTube): $PV"
elif [ -f "$PV" ]; then ok "pitchVideo (local): $PV ($(du -m "$PV" | cut -f1) MB)"
else ko "pitchVideo file not found: $PV"; fi

title "9. Paths, links and confidentiality"
abs=$(grep -n -E '(src|href)="/[^/]' "${PAGES[@]}")
[ -z "$abs" ] && ok "only relative paths" || { ko "absolute paths:"; echo "$abs" | sed 's/^/      /'; }
miss=0
for p in "${PAGES[@]}"; do
  for ref in $(grep -o -E '(src|href)="[^"#]+' "$p" | sed -E 's/^(src|href)="//' | grep -v -E '^(https?:|mailto:)' | sort -u); do
    [ -e "$ref" ] || { ko "$p -> $ref does not exist"; miss=1; }
  done
done
for f in $(node -e 'global.window={};require("./config.js");const c=window.CONFIG;[c.inspiration1.photo,c.inspiration2.photo].filter(Boolean).forEach(x=>console.log(x))'); do
  [ -e "$f" ] || { ko "config photo $f does not exist"; miss=1; }
done
[ $miss = 0 ] && ok "all local links and images exist"
conf=$(grep -n -i -E 'barracuda|suffren|fremm|\bFDI\b|belharra|gowind|scorp[eè]ne|SNLE|SNA\b|frégate|frigate|sous-marin|submarine|porte-avions|aircraft carrier|confidential' "${PAGES[@]}" config.js latex/*.tex)
[ -z "$conf" ] && ok "no Naval Group programme, ship or confidential term found" || { ko "check confidentiality:"; echo "$conf" | sed 's/^/      /'; }
grep -q 'alt=""' "${PAGES[@]}" && warn "some images have an empty alt" || ok "all images have an alt text"

if [ -n "$1" ]; then
  BASE="${1%/}/"
  title "10. Online check: $BASE"
  URLS=(""); for p in "${PAGES[@]}"; do URLS+=("$p"); done
  for f in config.js assets/css/style.css assets/js/main.js assets/docs/cv_en.pdf assets/docs/cv_fr.pdf assets/docs/letter_en.pdf assets/docs/lettre_fr.pdf assets/docs/job_ad_bombardier.pdf; do URLS+=("$f"); done
  for p in "${PAGES[@]}"; do
    for ref in $(grep -o -E 'src="[^"#]+' "$p" | sed 's/^src="//' | grep -v -E '^https?:' | sort -u); do URLS+=("$ref"); done
  done
  [ -n "$PV" ] && [[ ! "$PV" =~ youtu ]] && URLS+=("$PV")
  for u in $(printf '%s\n' "${URLS[@]}" | sort -u); do
    code=$(curl -s -o /dev/null -w '%{http_code}' -L "$BASE$u")
    [ "$code" = 200 ] && ok "200 $BASE$u" || ko "$code $BASE$u"
  done
fi

echo
if [ $FAILS -eq 0 ]; then echo "${GREEN}${BOLD}All checks passed${NC} ($WARNS warning(s))."
else echo "${RED}${BOLD}$FAILS item(s) in red to fix${NC} ($WARNS warning(s))."; fi
exit 0
