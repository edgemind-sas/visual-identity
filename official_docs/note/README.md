# Note EdgeMind

Gabarit des documents courts de quelques pages : note technique, fiche projet, appel à idées.
Pour un livrable avec page de garde, utiliser le rapport (`../report/`).

## Gabarit Typst

`edgemind-note.typ` (refonte du 16/12/2026) : bande bleue en haut de page, titre aligné à gauche
avec le filet orange, titres de section bleus à repère orange, tableaux à en-tête bleu.

| Paramètre | Rôle |
|---|---|
| `title` | titre de la note |
| `kind` | facultatif, ligne en petites capitales au-dessus du titre (« Note technique ») |
| `subtitle` | facultatif, ligne sous le filet orange |
| `meta` | facultatif, auteur et date sous le titre |
| `header-text` | facultatif, contexte aligné à droite dans l'en-tête |
| `reference` | facultatif, référence au centre du pied de page |

Helpers : `note-striped` et `note-header-cell` (tableaux), `note-glossary`,
`note-callout[À retenir][Texte.]` (encadré, `kind: "info"` pour la teinte bleue).

Usage : copier `edgemind-note.typ` et `logos/` à côté du document. Exemple : `exemple-note.typ`.

```bash
cd official_docs/note
typst compile --root . exemple-note.typ
```

L'ancien gabarit LaTeX `edgemind-note.cls` reste disponible.
