#!/bin/bash

# ci_check_tailwind.sh
# Script om de codebase te scannen op verboden Tailwind CSS-syntax.
# Faalt (exit 1) als er Tailwind-patronen worden gevonden.
# Slaagt (exit 0) als de codebase schoon is.
# Ref: INFO-FLATCHAT360, sectie 0.1.1

# Definieer de te scannen bestandstypes
# We richten ons op frontend component- en stijlingsbestanden.
FILE_PATTERN="\.(jsx|tsx|vue|js|ts|html|scss|css)$"

# Definieer de verboden Tailwind-patronen.
# Dit is een mix van @-rules, veelvoorkomende utility-classes en configuratie-gerelateerde termen.
# De regex zoekt naar losstaande woorden om false positives te minimaliseren (bv. 'flex' in 'flexible').
FORBIDDEN_PATTERNS=(
    "@apply"
    "@tailwind"
    "tailwindcss"
    "tailwind.config.js"
    # Regex voor losstaande utility classes
    "\b(flex|grid|block|inline|hidden)\b"
    "\b(p-|m-|px-|py-|pt-|pr-|pb-|pl-)[0-9]+\b" # Padding/Margin
    "\b(w-|h-)(full|screen|[0-9])\b" # Width/Height
    "\b(text|bg|border)-(xs|sm|md|lg|xl|[0-9]xl)\b" # Text/Color sizes
    "\b(text|bg|border)-(slate|gray|zinc|neutral|stone|red|orange|amber|yellow|lime|green|emerald|teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose)-[0-9]{2,3}\b" # Kleuren
    "\b(font|text)-(thin|extralight|light|normal|medium|semibold|bold|extrabold|black)\b" # Font weight
    "\b(rounded|rounded-md|rounded-lg|rounded-full)\b" # Border radius
    "\b(shadow|shadow-md|shadow-lg|shadow-xl)\b" # Box shadow
    "\b(items-center|justify-center|justify-between)\b" # Flex/Grid alignment
)

# Converteer de array naar een enkele regex-string voor grep
# Elke term wordt gezocht, hoofdletterongevoelig (-i).
GREP_PATTERN=$(IFS="|"; echo "${FORBIDDEN_PATTERNS[*]}")

echo "INFO: Starten van Tailwind CSS-syntax scan..."
echo "INFO: Zoekpatroon: '$GREP_PATTERN'"
echo "INFO: Scannen van bestanden die eindigen op: '$FILE_PATTERN'"

# Voer de scan uit.
# -r: recursief
# -E: gebruik extended regex
# -i: hoofdletterongevoelig
# -l: toon alleen de bestandsnamen die een match hebben
# We negeren de node_modules map en dit script zelf.
MATCHING_FILES=$(grep -rEil "$GREP_PATTERN" . --exclude-dir=node_modules --exclude-dir=.git --exclude-dir=dist --exclude=ci_check_tailwind.sh | grep -E "$FILE_PATTERN")

# Controleer het resultaat
if [ -n "$MATCHING_FILES" ]; then
    echo "======================================================================="
    echo "!! FOUT: Tailwind CSS-syntax gedetecteerd! Build wordt gestopt. !!"
    echo "======================================================================="
    echo "Het strikte Tailwind-verbod (protocol 0.1.1) is overtreden."
    echo "De volgende bestanden bevatten verboden utility-classes, @apply-regels of andere Tailwind-specifieke syntax:"
    echo "$MATCHING_FILES"
    echo "-----------------------------------------------------------------------"
    echo "Actie: Verwijder alle Tailwind-syntax en gebruik de semantische klassen en CSS-variabelen uit de STYLING-FLATCHAT360 gids."
    echo "======================================================================="
    exit 1
else
    echo "======================================================================="
    echo "✓ SUCCES: Geen Tailwind CSS-syntax gevonden."
    echo "======================================================================="
    exit 0
fi
