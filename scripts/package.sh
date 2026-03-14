#!/usr/bin/env bash
set -euo pipefail

# Package the Newsletter Briefing skill for Claude Desktop upload.
# Creates a ZIP containing SKILL.md + skills/ in a wrapping folder.

SKILL_NAME="newsletter-briefing"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DIST_DIR="$PROJECT_ROOT/dist"
STAGE_DIR="$DIST_DIR/$SKILL_NAME"
ZIP_FILE="$DIST_DIR/$SKILL_NAME.zip"

echo "=== Packaging $SKILL_NAME for Claude Desktop ==="
echo ""

# Clean and create staging directory
rm -rf "$STAGE_DIR"
rm -f "$ZIP_FILE"
mkdir -p "$STAGE_DIR"

# Copy SKILL.md
cp "$PROJECT_ROOT/SKILL.md" "$STAGE_DIR/SKILL.md"
echo "Copied SKILL.md"

# Copy skills/ directory
cp -r "$PROJECT_ROOT/skills" "$STAGE_DIR/skills"
echo "Copied skills/"

# Print package contents
echo ""
echo "=== Package contents ==="
find "$STAGE_DIR" -type f | sort | while read -r f; do
  echo "  ${f#"$DIST_DIR/"}"
done

# Verify SKILL.md exists in staging
if [ ! -f "$STAGE_DIR/SKILL.md" ]; then
  echo "ERROR: SKILL.md missing from staging directory"
  exit 1
fi
echo ""
echo "SKILL.md verified."

# Create ZIP from inside dist/ so wrapping folder is at ZIP root
cd "$DIST_DIR"
if command -v zip &>/dev/null; then
  zip -r "$SKILL_NAME.zip" "$SKILL_NAME/"
  echo ""
  echo "=== ZIP contents ==="
  unzip -l "$ZIP_FILE"
elif command -v powershell.exe &>/dev/null; then
  # Windows/MINGW fallback using PowerShell
  DIST_WIN=$(cygpath -w "$DIST_DIR")
  STAGE_WIN=$(cygpath -w "$STAGE_DIR")
  ZIP_WIN=$(cygpath -w "$ZIP_FILE")
  powershell.exe -NoProfile -Command "Compress-Archive -Path '$STAGE_WIN' -DestinationPath '$ZIP_WIN' -Force"
  echo ""
  echo "=== ZIP contents ==="
  powershell.exe -NoProfile -Command "Add-Type -AssemblyName System.IO.Compression.FileSystem; \$zip = [System.IO.Compression.ZipFile]::OpenRead('$ZIP_WIN'); \$zip.Entries | ForEach-Object { Write-Host \$_.FullName }; \$zip.Dispose()"
else
  echo "ERROR: No zip tool available (tried zip, powershell.exe)"
  exit 1
fi

# Success
echo ""
echo "=== Package complete ==="
echo "Output: dist/$SKILL_NAME.zip"
echo "Upload via: Claude.ai > Settings > Features > Skills > Upload"
