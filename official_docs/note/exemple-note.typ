// Minimal example of the EdgeMind note template.
// Build: typst compile --root . exemple-note.typ

#import "edgemind-note.typ": *

#show: edgemind-note.with(
  title: "Titre de la note",
  kind: "Note technique",
  subtitle: "Sous-titre facultatif",
  header-text: [Contexte facultatif, aligné à droite \ (appel à projets, client, programme)],
  meta: [Prénom Nom, EdgeMind · 30 novembre 2026],
  reference: "EM-N2026000",
)

Chapeau de la note : l'objet du document en deux ou trois phrases.

= Première section

Corps de texte justifié. Les sigles sont développés à leur première apparition et repris dans le glossaire final.

#table(
  columns: (3.8cm, 1fr),
  fill: note-striped,
  table.header(note-header-cell[Élément], note-header-cell[Description]),
  [Ligne 1], [Contenu de la première ligne.],
  [Ligne 2], [Contenu de la deuxième ligne.],
)

== Sous-section

- Premier point.
- Second point.

= Glossaire

#note-glossary((
  ("COD3S", [Méthodologie et plateforme de modélisation et de simulation des systèmes développées par EdgeMind.]),
  ("MBSE", [Ingénierie système fondée sur les modèles (_Model-Based Systems Engineering_).]),
))
