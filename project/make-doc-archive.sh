#!/bin/bash

# SPDX-FileCopyrightText : 2026 by Gilles Caulier  <caulier dot gilles at gmail dot com>
# SPDX-License-Identifier: BSD-3-Clause
#
# make-doc-archive.sh
# Variant of make-source-archive.sh for the digikam-doc repository (Sphinx/RST).
# Differences:
#   - archive named digikam-doc-* instead of digikam-*;
#   - webp screen-shots are excluded (tons of files, useless for RST text
#     work; the documentation is 100% webp since the network transfer
#     optimization conversion);
#   - generates an ordered list of the archived files
#     (digikam-doc-<branch>-<date>-files.txt) for the digikam-project topic.
#
# Usage:
#   ./make-doc-archive.sh [doc_repo_path] [output_dir] [block_size]
# Example:
#   ./make-doc-archive.sh /home/gilles/devel/GIT/digikam-doc ~/digikam-doc-blocks
#
# The script generate the manifest and the .part.NN.txt blocks in numeric order.
#

set -euo pipefail

SRC_DIR="${1:-.}"
OUT_DIR="${2:-digikam-doc-blocks}"
BLOCK_SIZE="${3:-10M}"

BRANCH="$(git -C "$SRC_DIR" rev-parse --abbrev-ref HEAD 2>/dev/null || echo "unknown")"
COMMIT="$(git -C "$SRC_DIR" rev-parse --short=12 HEAD 2>/dev/null || echo "unknown")"
STAMP="$(date +%Y-%m-%d)"

ARCHIVE="digikam-doc-${BRANCH}-${STAMP}.tar.xz"
MANIFEST="${ARCHIVE}.manifest.txt"
FILES="${ARCHIVE%.tar.xz}-files.txt"

mkdir -p "$OUT_DIR"
rm -f "$OUT_DIR/${ARCHIVE}" "$OUT_DIR/${ARCHIVE}.part."* "$OUT_DIR/$MANIFEST" "$OUT_DIR/$FILES"

echo ">> Creating ${ARCHIVE} from ${SRC_DIR} (branch ${BRANCH}, commit ${COMMIT})..."
tar -cJf "$OUT_DIR/${ARCHIVE}" \
    --exclude='./.git' \
    --exclude='./build' \
    --exclude='./locale' \
    --exclude='./LICENSE' \
    --exclude='*.webp' \
    -C "$SRC_DIR" .

echo ">> Generating file list..."
tar -tf "$OUT_DIR/${ARCHIVE}" | sort > "$OUT_DIR/$FILES"

echo ">> Splitting into base64 blocks of ${BLOCK_SIZE}..."
base64 -w 76 "$OUT_DIR/${ARCHIVE}" | split -d -b "$BLOCK_SIZE" - "$OUT_DIR/${ARCHIVE}.part."

for f in "$OUT_DIR/${ARCHIVE}.part."*; do
    mv "$f" "$f.txt"
done

SHA256="$(sha256sum "$OUT_DIR/${ARCHIVE}" | cut -d' ' -f1)"

{
    echo "archive: ${ARCHIVE}"
    echo "branch:  ${BRANCH}"
    echo "commit:  ${COMMIT}"
    echo "date:    ${STAMP}"
    echo "sha256:  ${SHA256}"
    echo "size:    $(stat -c '%s' "$OUT_DIR/${ARCHIVE}") bytes"
    echo "files:   $(wc -l < "$OUT_DIR/$FILES") (see ${FILES})"
    echo "blocks:  $(ls "$OUT_DIR/${ARCHIVE}.part."*.txt | wc -l)"
    echo ""
    echo "Block          SHA256"
    for f in "$OUT_DIR/${ARCHIVE}.part."*.txt; do
        printf '%s  %s\n' "$(basename "$f")" "$(sha256sum "$f" | cut -d' ' -f1)"
    done
} > "$OUT_DIR/$MANIFEST"

echo ">> Done: $(ls "$OUT_DIR/${ARCHIVE}.part."*.txt | wc -l) blocks + manifest + file list in ${OUT_DIR}/"
echo ">> Upload order: ${MANIFEST} first, then .part.NN.txt in numeric order."
