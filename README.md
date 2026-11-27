# document-template

Modèle de rapport technique construit avec Markdown, LaTeX et pandoc.

Ce dépôt accompagne l'article « Construire un modèle de document avec Markdown, LaTeX et pandoc ».
Chaque commit correspond à une étape de l'article : `git log --reverse` permet de suivre la progression.

## Prérequis

- [pandoc](https://pandoc.org/) 3.11 ou plus récent
- une distribution LaTeX avec LuaLaTeX (TeX Live, MacTeX ou MiKTeX)

## Génération

```bash
pandoc rapport.md -o rapport.pdf
pandoc rapport.md -s -o rapport.html
pandoc rapport.md -o rapport.docx
```

À partir de l'étape 6, les polices du système exigent LuaLaTeX, et l'étape 7 résout les citations avec `--citeproc` :

```bash
pandoc rapport.md --citeproc --pdf-engine=lualatex -o rapport.pdf
```
