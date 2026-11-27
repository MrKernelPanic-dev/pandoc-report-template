# document-template

Modèle de rapport technique construit avec Markdown, LaTeX et pandoc.

Ce dépôt accompagne l'article « Construire un modèle de document avec Markdown, LaTeX et pandoc ».
Chaque commit correspond à une étape de l'article : `git log --reverse` permet de suivre la progression.

## Prérequis

- [pandoc](https://pandoc.org/) 3.11 ou plus récent
- une distribution LaTeX avec LuaLaTeX (TeX Live, MacTeX ou MiKTeX)

## Génération

`defaults/commun.yaml` regroupe les options partagées (métadonnées, filtres, citations).
Chaque format ajoute les siennes. `reference.docx` porte les styles Word de la charte, dont le style de paragraphe « Encadré » utilisé par `filters/callout.lua`.

Le `Makefile` ne régénère que ce qui a changé :

```bash
make        # dist/rapport.pdf, dist/rapport.html et dist/rapport.docx
make clean
```

Ce qui revient à :

```bash
mkdir -p dist
pandoc -d defaults/commun.yaml -d defaults/pdf.yaml  rapport.md -o dist/rapport.pdf
pandoc -d defaults/commun.yaml -d defaults/html.yaml rapport.md -o dist/rapport.html
pandoc -d defaults/commun.yaml -d defaults/docx.yaml rapport.md -o dist/rapport.docx
```

## Installation du modèle

`install.sh` copie le modèle, ses partiels et les réglages communs dans le dossier de données de pandoc
(celui qu'indique la ligne `User data directory` de `pandoc --version`) :

```bash
./install.sh
pandoc -d rapport note.md -o note.pdf
```


## Écrire pour Git

Les sources suivent la convention des [retours à la ligne sémantiques](https://sembr.org/) :
une phrase, ou une proposition, par ligne.
Le rendu est identique, et les diffs restent lisibles :

```bash
git diff --word-diff
```

## Génération reproductible

Le `Dockerfile` fige la version de pandoc et ajoute à l'image officielle les paquets LaTeX et les polices du modèle :

```bash
docker build -t pandoc-rapport:3.11 .
docker run --rm -v "$PWD:/data" -u "$(id -u):$(id -g)" pandoc-rapport:3.11 \
  -d defaults/commun.yaml -d defaults/pdf.yaml rapport.md -o dist/rapport.pdf
```

Les fichiers générés, dans `dist/`, ne sont pas versionnés.
