# LaTeX ABNT Document Compilation Guide

This repository contains a LaTeX document formatted according to ABNT (Associação Brasileira de Normas Técnicas) standards.

## Files

- `main.tex` - Main LaTeX document
- `main.bib` - Bibliography database (embedded in main.tex)
- `uerj-logo.png` - University logo
- `compile.sh` - Automated compilation script
- `main.pdf` - Generated PDF output

## Requirements

The following LaTeX packages are required:

### Ubuntu/Debian Installation

```bash
sudo apt-get update
sudo apt-get install -y texlive-latex-recommended \
                        texlive-latex-extra \
                        texlive-lang-portuguese \
                        texlive-bibtex-extra \
                        biber
```

### Packages Used

- `babel` - Brazilian Portuguese language support
- `csquotes` - Context-sensitive quotations
- `biblatex` with `abnt` style - ABNT bibliography formatting
- `hyperref` - Hyperlinks and PDF features
- `graphicx` - Image inclusion
- `amsmath`, `amssymb` - Mathematical symbols
- `booktabs` - Professional tables
- `indentfirst` - Indent first paragraph (ABNT requirement)
- `microtype` - Typography improvements
- `float` - Float positioning
- `xcolor` - Color support

## Compilation

### Using the Automated Script (Recommended)

```bash
./compile.sh
```

This script will:
1. Run pdflatex (first pass)
2. Process bibliography with biber
3. Run pdflatex (second pass)
4. Run pdflatex (final pass)

### Manual Compilation

If you prefer to compile manually:

```bash
pdflatex main.tex
biber main
pdflatex main.tex
pdflatex main.tex
```

**Note:** Multiple pdflatex runs are necessary to:
- Resolve cross-references
- Include bibliography entries
- Fix page numbering
- Update table of contents

## Output

The compilation produces `main.pdf` with:
- ABNT formatting standards
- Brazilian Portuguese hyphenation
- Proper bibliography citations
- Hyperlinked references
- 9 pages of content

## Document Structure

The document includes:
- Title page with university logo
- Introduction (Introdução)
- Work Methodology (Metodologia de Trabalho)
  - Phase I: Data Modeling and Preparation
  - Phase II: Classical Approach (Structural Analysis without AI)
  - Phase III: AI Approach (GNNs)
  - Phase IV: Comparative Evaluation
- Literature Review (Revisão da Literatura)
- Conclusion (Conclusão)
- Schedule (Cronograma)
- Bibliography

## Cleaning Auxiliary Files

After compilation, you can clean up auxiliary files:

```bash
rm -f *.aux *.bbl *.bcf *.blg *.log *.out *.run.xml *.toc
```

**Note:** Keep the PDF file: `main.pdf`

## Troubleshooting

### Common Issues

1. **Missing packages**: Install the required LaTeX packages listed above
2. **Bibliography not showing**: Make sure to run `biber` and then `pdflatex` twice
3. **Encoding issues**: The file uses UTF-8 encoding with Brazilian Portuguese characters
4. **Image not found**: Ensure `uerj-logo.png` is in the same directory

### Checking Compilation Errors

```bash
# View the log file for errors
cat main.log | grep -i error

# View the biber log for bibliography issues
cat main.blg
```

## ABNT Compliance

This document follows ABNT standards including:
- `biblatex-abnt` for bibliography formatting
- Brazilian Portuguese language settings
- Proper citation format (author-year)
- First paragraph indentation
- Standard document structure

## License

Academic document - check with the author for usage rights.

## Support

For issues with LaTeX compilation, ensure all required packages are installed and you're using TeX Live 2023 or later.