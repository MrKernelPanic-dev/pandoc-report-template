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

Les options de génération sont rangées dans `defaults/pdf.yaml`, les réglages communs dans `metadata.yaml`, et le modèle LaTeX dans `templates/` :

```bash
mkdir -p dist
pandoc -d defaults/pdf.yaml --template=templates/rapport.latex -L filters/include.lua -L filters/comment.lua -L filters/callout.lua -L filters/pagebreak.lua -L filters/vars.lua rapport.md -o dist/rapport.pdf
```

## Installation du modèle

`install.sh` copie le modèle, ses partiels et les réglages communs dans le dossier de données de pandoc
(celui qu'indique la ligne `User data directory` de `pandoc --version`) :

```bash
./install.sh
pandoc -d rapport note.md -o note.pdf
```
