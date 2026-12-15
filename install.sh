#!/bin/bash
# Installs the CORE One INDX slicer profiles from this repository into the slicers' data folders (macOS / Linux).
# Usage (close the slicers first):  ./install.sh --ps3 | --ps2 | --orca [--orca-machines] | --all
#   --ps3-dir <folder>   PrusaSlicer 3 data folder, if not found automatically
#   --orca-user <name>   OrcaSlicer user folder under user/ (default: default)
# Files that already exist are copied to _backup_install_<date> before they are overwritten.
set -e
REPO="$(cd "$(dirname "$0")" && pwd)"
PS2=0; PS3=0; ORCA=0; ORCAM=0; PS3DIR=""; OUSER=default
while [ $# -gt 0 ]; do case "$1" in
  --ps2) PS2=1;; --ps3) PS3=1;; --orca) ORCA=1;; --orca-machines) ORCA=1; ORCAM=1;; --all) PS2=1; PS3=1; ORCA=1;;
  --ps3-dir) PS3DIR="$2"; shift;; --orca-user) OUSER="$2"; shift;;
  *) echo "unknown option $1"; exit 1;; esac; shift; done
[ $((PS2+PS3+ORCA)) -eq 0 ] && { echo "Nothing selected. Use --ps2, --ps3, --orca (--orca-machines) or --all."; exit 1; }
if [ "$(uname)" = Darwin ]; then BASE="$HOME/Library/Application Support"; else BASE="${XDG_CONFIG_HOME:-$HOME/.config}"; fi
if pgrep -if 'prusa-?slicer|orca-?slicer' >/dev/null; then echo "Close the slicer first."; exit 1; fi
STAMP=$(date +%Y%m%d_%H%M%S)
copy() { # src dst glob backuproot
  local src="$1" dst="$2" glob="$3" bak="$4" n=0
  [ -d "$src" ] || { echo "  missing in repository: $src"; return; }
  mkdir -p "$dst"
  for f in "$src"/$glob; do [ -f "$f" ] || continue
    b="$(basename "$f")"
    if [ -f "$dst/$b" ]; then mkdir -p "$bak/$(basename "$dst")"; cp -p "$dst/$b" "$bak/$(basename "$dst")/"; fi
    cp -p "$f" "$dst/$b"; n=$((n+1)); done
  echo "  $(basename "$dst"): $n files"; }
if [ $PS2 = 1 ]; then D="$BASE/PrusaSlicer"; echo "PrusaSlicer 2.x -> $D"
  if [ ! -f "$D/vendor/PrusaResearch.ini" ]; then echo "  Prusa profiles not installed: run PrusaSlicer once and add the CORE One INDX printer, then run this again."
  else for s in filament print printer; do copy "$REPO/slicers/prusaslicer-2.x/$s" "$D/$s" '*.ini' "$D/_backup_install_$STAMP"; done; fi; fi
if [ $PS3 = 1 ]; then D="$PS3DIR"
  if [ -z "$D" ]; then for c in PrusaSlicer3-dev PrusaSlicer3 PrusaSlicer-3; do [ -d "$BASE/$c/presets" ] && { D="$BASE/$c"; break; }; done; fi
  if [ -z "$D" ] || [ ! -d "$D" ]; then echo "PrusaSlicer 3: data folder not found. Start PrusaSlicer 3 once, or pass --ps3-dir <folder>."
  else echo "PrusaSlicer 3 -> $D"
    copy "$REPO/slicers/prusaslicer-3-alpha/mixed-nozzles/user-presets" "$D/presets/user/stauc-indx-mixed/StaucINDXMixed" '*.yaml' "$D/_backup_install_$STAMP"
    copy "$REPO/slicers/prusaslicer-3-alpha/presets/user/prusa-research-fff/PrusaResearch" "$D/presets/user/prusa-research-fff/PrusaResearch" '*.yaml' "$D/_backup_install_$STAMP"
    Z=$(ls "$REPO"/slicers/prusaslicer-3-alpha/mixed-nozzles/stauc-indx-mixed_offline_*.zip 2>/dev/null | sort -V | tail -1)
    [ -n "$Z" ] && { echo; echo "  Next, in PrusaSlicer 3: Configuration > Preset Sources and Updates > Add Zip, pick:"; echo "    $Z"; echo "  Enable it, add the printer \"CORE One INDX Mixed 8T\" and set the nozzle of each tool."; }
  fi; fi
if [ $ORCA = 1 ]; then D="$BASE/OrcaSlicer/user/$OUSER"; echo "OrcaSlicer -> $D"
  if [ ! -d "$BASE/OrcaSlicer" ]; then echo "  OrcaSlicer data folder not found. Start OrcaSlicer once, then run this again."
  else subs="filament process"; [ $ORCAM = 1 ] && subs="$subs machine"
    for s in $subs; do copy "$REPO/slicers/orcaslicer/$s" "$D/$s" '*.json' "$D/_backup_install_$STAMP"
      for f in "$REPO/slicers/orcaslicer/$s"/*.json; do i="$D/$s/$(basename "$f" .json).info"
        [ -f "$i" ] || printf 'sync_info = create\nuser_id = \nsetting_id = \nbase_id = \nupdated_time = %s\n' "$(date +%s)" > "$i"; done; done
    [ $ORCAM = 1 ] && echo "  Machine presets: fill in host, API key / Connect id again in OrcaSlicer."
  fi; fi
echo; echo "Done. Start the slicer again."
