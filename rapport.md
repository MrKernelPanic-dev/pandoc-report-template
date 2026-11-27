---
title: "Spécification de l'API de facturation"
subtitle: "Version publique"
author:
  - Jean Ticien
  - Éva Vouar
date: 2026-11-08
abstract: |
  Ce document décrit les points d'entrée de l'API de facturation,
  les formats d'échange et les codes d'erreur.
bibliography: references.bib
version: "2.3.0"
confidentiality: Interne
logo: images/logo.pdf
revisions:
  - version: "2.3.0"
    date: 2026-11-08
    author: J. Ticien
    changes: Ajout des *webhooks*
  - version: "2.2.0"
    date: 2026-09-14
    author: E. Vouar
    changes: Pagination par curseur
---

# Contexte

::: comment
À vérifier avec l'équipe avant diffusion.
:::

Ce document décrit la version {{version}} de l'API.
Le service de facturation expose une API REST.
Chaque requête est authentifiée par un jeton OAuth 2.0[^oauth],
transmis dans un en-tête HTTP.

[^oauth]: Transmis dans l'en-tête `Authorization`.

::: warning
La version 1 de l'API ne sera plus maintenue après juin 2027.
:::

## Formats

Les échanges se font en JSON,
les exports en CSV.

::: {.note title="Pagination"}
Les listes sont paginées par curseur.
:::

Ce découpage est décrit par @fowler2002.
D'autres approches existent [voir @evans2003, chap. 5].

| Format | Usage     |
|:-------|----------:|
| JSON   | échanges  |
| CSV    | exports   |

: Formats acceptés

## Performances

La durée de traitement croît en $O(n \log n)$.

$$T(n) = 2\,T(n/2) + O(n)$$

Un mot [important]{.surligne} dans la phrase.

# Points d'entrée

```include
chapitres/01-factures.md
chapitres/02-clients.md
```

\newpage

# Références {.unnumbered}

::: {#refs}
:::

# Annexes {#annexes .unnumbered}

![Vue d'ensemble](images/archi.png){width=80%}
