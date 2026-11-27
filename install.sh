#!/bin/sh
# Installe le modèle dans le dossier de données de pandoc.
# Usage : ./install.sh [dossier]  (par défaut, celui qu'affiche pandoc --version)
set -eu

cd "$(dirname "$0")"
target="${1:-$(pandoc --version | sed -n 's/^User data directory: //p')}"

mkdir -p "$target/defaults" "$target/metadata" "$target/templates" "$target/filters"
cp userdata/defaults/rapport.yaml "$target/defaults/rapport.yaml"
cp metadata.yaml "$target/metadata/rapport.yaml"
cp templates/rapport.latex templates/titlepage.latex templates/historique.latex "$target/templates/"
cp filters/*.lua "$target/filters/"

echo "Modèle installé dans $target"
