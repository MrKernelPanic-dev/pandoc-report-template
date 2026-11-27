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

Les options de génération sont rangées dans `defaults/pdf.yaml`, les réglages communs dans `metadata.yaml`, le modèle LaTeX dans `templates/` et les filtres Lua dans `filters/` :

```bash
mkdir -p dist
pandoc -d defaults/pdf.yaml rapport.md -o dist/rapport.pdf
```

## Installation du modèle

`install.sh` copie le modèle, ses partiels et les réglages communs dans le dossier de données de pandoc
(celui qu'indique la ligne `User data directory` de `pandoc --version`) :

```bash
./install.sh
pandoc -d rapport note.md -o note.pdf
```

### Page HTML

La configuration commune à tous les formats n'arrive qu'à l'étape 22. En attendant, les filtres sont passés sur la ligne de commande :

```bash
pandoc -d defaults/html.yaml --metadata-file=metadata.yaml \
  -L filters/include.lua -L filters/comment.lua -L filters/vars.lua \
  -L filters/callout.lua -L filters/pagebreak.lua --citeproc \
  rapport.md -o dist/rapport.html
```

### Document Word

`reference.docx` porte les styles de la charte : titres colorés et style de paragraphe « Encadré » utilisé par `filters/callout.lua`.

```bash
pandoc -d defaults/docx.yaml --metadata-file=metadata.yaml \
  -L filters/include.lua -L filters/comment.lua -L filters/vars.lua \
  -L filters/callout.lua -L filters/pagebreak.lua --citeproc \
  rapport.md -o dist/rapport.docx
```
