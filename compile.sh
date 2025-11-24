#!/bin/bash

# LaTeX ABNT Compilation Script
# This script compiles a LaTeX document with ABNT formatting using pdflatex and biber

# Set the main file name (without extension)
MAIN_FILE="main"

echo "=========================================="
echo "Compiling LaTeX document in ABNT format"
echo "=========================================="

# First pass - generate auxiliary files
echo ""
echo "[1/4] Running pdflatex (first pass)..."
pdflatex -interaction=nonstopmode "${MAIN_FILE}.tex" > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "ERROR: First pdflatex pass failed. Check ${MAIN_FILE}.log for details."
    exit 1
fi

# Process bibliography with biber
echo "[2/4] Running biber for bibliography..."
biber "${MAIN_FILE}" > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "WARNING: Biber encountered issues. Check ${MAIN_FILE}.blg for details."
fi

# Second pass - incorporate bibliography
echo "[3/4] Running pdflatex (second pass)..."
pdflatex -interaction=nonstopmode "${MAIN_FILE}.tex" > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "ERROR: Second pdflatex pass failed. Check ${MAIN_FILE}.log for details."
    exit 1
fi

# Third pass - resolve cross-references
echo "[4/4] Running pdflatex (final pass)..."
pdflatex -interaction=nonstopmode "${MAIN_FILE}.tex" > /dev/null 2>&1
if [ $? -ne 0 ]; then
    echo "ERROR: Final pdflatex pass failed. Check ${MAIN_FILE}.log for details."
    exit 1
fi

echo ""
echo "=========================================="
echo "Compilation successful!"
echo "Output file: ${MAIN_FILE}.pdf"
echo "=========================================="

# Display file size
if [ -f "${MAIN_FILE}.pdf" ]; then
    FILE_SIZE=$(ls -lh "${MAIN_FILE}.pdf" | awk '{print $5}')
    echo "PDF size: ${FILE_SIZE}"
fi

echo ""
echo "To clean auxiliary files, run: rm -f *.aux *.bbl *.bcf *.blg *.log *.out *.run.xml *.toc"