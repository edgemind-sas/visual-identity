# Présentations EdgeMind avec Claude Slides

Règles de réalisation d'une présentation technique ou commerciale EdgeMind dans un artefact
Claude Slides. Elles ont été relevées sur trois decks validés par Roland : « Sûreté et
cybersécurité dans un même modèle » (DGA, 11/2026), « Provexi - Transition IA » (10/2026) et
« IMdR P23-4 EDF R&D » (23/11/2026, 54 planches). Partir de ce guide et de `deck.css` (même
dossier) dès la première planche d'un nouveau deck.

Ce guide complète, sans les remplacer : `~/.claude/DOCUMENTS.md` (langue, typographie, titres
de planches, diagrammes) et `Visual_identity/CLAUDE.md` (palette, logos, illustrations).

Fichiers du dossier :

| Fichier | Rôle |
|---|---|
| `GUIDE.md` | ce guide |
| `deck.css` | feuille de style de référence, à poser en `project/deck.css` du nouveau deck |
| `preview.js` | aperçu local d'une planche, clic par clic (chemins à adapter en tête de fichier) |

## 1. Avant d'écrire

- Lire un deck de référence dans l'artefact (`Artifact`, action `list` puis `read`) pour
  reprendre ses gabarits, plutôt que travailler de mémoire.
- Fixer avec Roland : public, durée, part de démonstration, visée (scientifique, commerciale).
  Le découpage en sections en découle.
- Positionnement EdgeMind : l'ingénierie d'abord (études, modèles, résultats), le logiciel
  ensuite. COD3S se présente comme une plateforme mise à disposition avec l'accompagnement,
  sans prix ni niveaux d'offre (voir `~/Work/EdgeMind/CLAUDE.md`).
- Propriété de tiers : ne rien montrer qui trahisse des sources internes d'un client ou d'un
  partenaire. Une comparaison d'outils repose sur des mesures faites sur la version distribuée.

## 2. Structure du deck

Ordre type :

1. Couverture.
2. Sommaire (frise des sections).
3. Sections, chacune ouverte par un intercalaire. Une section longue se découpe en
   sous-sections, chacune ouverte par une planche de sous-section.
4. Démonstration (un intercalaire, puis une planche de déroulé).
5. Perspectives, offre d'accompagnement, échanges.

Une planche, une idée. Une notion qui demande plus de cinq ou six clics se découpe en deux
planches : principe général, puis exemple.

Progression pédagogique d'une notion technique, validée sur le deck EDF :

1. principe général sur un composant abstrait ;
2. exemple minimal à deux ou trois composants ;
3. extension (cas plus riche, interaction entre notions) ;
4. tableau de synthèse ou de formalisation.

## 3. Charte visuelle

Canevas 1920 × 1080. Police Open Sans (400, 600, 700, 800).

| Élément | Valeur |
|---|---|
| Fond de planche | `#F7F9FC` |
| Texte | bleu `#1F416D` |
| Titre de planche | épinglé `top:64px; left:128px`, 80 px, gras, orange `#EF7B26`, CAPITALES |
| Sous-titre de planche (facultatif) | `top:158px; left:128px`, 40 px, bleu, capitales, pas de phrase |
| Blocs | coins arrondis 28 px, ombre `-4px 6px 10px #14213D59` |
| Teintes de bloc | `#EEF2F8` (neutre), `#DCE5F2` (zone), `#FCE8D8` (accent orange), `#1F416D` (bloc fort), `#FBFCFE` (panneau de schéma) |
| Titre de bloc | `h3`, 30 px, gras, capitales |
| Texte courant | 28 à 30 px ; jamais sous 24 px |
| Orange foncé pour du texte sur fond clair | `#C85A0E` |
| Couleurs d'état dans un schéma | vert `#2E9E62` (nominal), rouge `#D64545` (défaillance, attaque), gris `#B8C2D1` (inactif, perdu) |
| Flux dans un schéma | `#F2A65A`, `#E3B022`, `#2E9E62`, `#4F7DB5` |

Règles de composition :

- Titre nominal, court, sans article initial, sans « ce que », « comment », « pourquoi ».
- Aucune phrase d'accroche sous le titre. Ce qui commente la planche va dans les notes.
- Pas de puces nues : des pastilles rondes à icône (60 px, fond de couleur, icône blanche en
  trait de 2 px) devant un texte court.
- Pas de légende de bas de planche du type « outil : détail ».
- Ne pas montrer ce qu'un outil ne fait pas.
- Illustrations riches plutôt que plates : plusieurs teintes de la palette, superposition de
  formes (plaque de fond, corps, rehaut, accent).
- Captures d'écran : classe `.shot` (coins arrondis, ombre).
- Formules : rendu de type LaTeX dans la police du document. Recette : Typst avec
  `--font-path ~/Work/EdgeMind/Visual_identity/font_opensans`,
  `#show math.equation: set text(font: ("Open Sans", "Latin Modern Math"))`, variables en
  `#let v(x) = text(style: "italic", x)`, sortie SVG téléversée comme asset et posée en
  `<img>` avec `alt` = source LaTeX.

Gabarits fixes (classes de `deck.css`) :

- Couverture (`.cover`) : panneau bleu en dégradé (`.cover-panel`) avec titre blanc et
  sous-titre orange, logos centrés, date (`.cover-date`) et nom (`.cover-name`). Pas de pied
  de page.
- Intercalaire de section (`.sec`) : fond bleu, pastille orange à icône (`.sec-ico`), filet
  orange (`.sec-bar`), titre blanc 96 px (`.sec-title`), sous-titre gris (`.sec-sub`), pied de
  page en version sombre (`.foot-d`, logo blanc).
- Planche de sous-section (`.subsec`) : fond `#DCE5F2`, pastille bleue à icône (`.sub-ico`),
  filet orange (`.sub-bar`), titre bleu 96 px (`.sub-title`), nom de la section mère en
  capitales orange (`.sub-crumb`), pied de page normal.
- Pied de page (`.foot`), sur toute planche sauf la couverture : logo horizontal à gauche
  (`logos/logo_edgemind_hz.png`, version blanche sur fond sombre), devise « Comprendre
  aujourd’hui, optimiser demain » au centre, « n / total » à droite, 24 px, `top:990px`.

Le numéro de pied de page est écrit en dur dans chaque planche. Tant que le deck bouge, il
devient faux : renuméroter tout le deck en une passe, à la stabilisation, avec le sommaire.

## 4. Animation et déroulé au clic

Roland attend des planches illustrées et animées, dévoilées au clic.

- Le contenu se révèle par clic (`class="fragment"`, `data-fragment-index`). Pas de
  défilement automatique, pas de carton de transition.
- Motif validé pour un schéma pédagogique : à gauche, une colonne de cartes à pastille, une
  par clic ; à droite, un panneau de schéma qui s'enrichit au même clic. La carte nomme la
  notion, le schéma la montre.
- Les animations en boucle montrent ce qui circule réellement : un flux est un trait de
  couleur parcouru par des tirets blancs (`stroke-dasharray="5 15"`, `stroke-dashoffset`
  animé de 0 à -20 en 0,9 s). Un état actif se signale par un halo (`stroke-width` et
  `opacity` animés).
- Une transition permise peut se montrer par l'arc mis en couleur et parcouru de tirets ;
  l'effet d'un état, par un flux qui circule jusqu'au port concerné. Un point mobile le long
  d'un tracé reste possible quand il sert la lecture, sans surcharger le schéma.
- Une illustration décorative de carte se construit une fois à l'arrivée (SMIL sans
  `repeatCount`), puis reste figée.
- Les notes orateur (`<aside>`) décrivent le déroulé clic par clic. Les mettre à jour à
  chaque changement d'animation.

## 5. Contraintes techniques de Claude Slides

Structure : `project/deck.json` (ordre, sections), `project/deck.css` (partagé),
`project/slides/<id>.html` (une `<section id>` par fichier, notes `<aside>` en dernier
enfant, images en `/_blob/<id>`).

Mise en page :

- Planche de texte ou de cartes : mise en page en flux (`section` est une colonne flex, le
  titre `.title` et le pied `.foot` sont épinglés).
- Planche à schéma animé : `<section style="padding:0">`, tout en position absolue ; un
  panneau de schéma (`<div>` positionné contenant un `<svg>` et ses étiquettes en `<p>`),
  puis les calques fragments comme enfants directs de `<section>`, avant le pied de page.
- `width` et `height` excluent le padding : ajouter `box-sizing:border-box` à tout bloc
  épinglé qui porte du padding.

SVG et animation :

- Pas de `<text>` dans un `<svg>` : toute étiquette est un `<p>` positionné par-dessus.
- Pas de `<style>` dans un `<svg>`. Animation en SMIL (`<animate>`, `<animateTransform>`,
  `<animateMotion>`), sans `keyTimes` ni mise à l'échelle animée.
- `x-embed` (script) réservé aux animations calculées. Il doit être enfant direct de
  `<section>` et ne reçoit pas les clics.
- Ne pas ajouter de règle à `deck.css` pour une seule planche : styles en ligne.

Fragments :

- Seul un fragment enfant direct de `<section>` (ou dans le flux) attend son clic. Rangé dans
  un `<div>` positionné du schéma, il s'affiche dès l'arrivée.
- Un fragment ajoute, il ne retire pas. Pour remplacer un état, superposer un calque de
  niveau planche qui redessine la zone (fond opaque `#FBFCFE` sur la partie à recouvrir).

Limites qui figent une planche en lecture seule dans l'éditeur (Roland ne peut alors plus la
retoucher à la main) : plus de 200 boîtes, plus de 15 `<div>` imbriqués, plus de 24 enfants
positionnés dans un même `<div>` (descendants des calques compris), texte de plus de 20 000
caractères, `<svg>` de plus de 52 Ko, `x-embed` de plus de 16 Ko, balise non HTML. Rester
largement en dessous : regrouper le dessin dans un seul `<svg>` par calque.

## 6. Méthode de travail

- Générer les planches d'une même série par un script (Python) qui écrit les fichiers HTML :
  coordonnées, couleurs et motifs partagés restent cohérents. Garder le script dans le dossier
  du projet.
- Contrôler chaque planche sur un aperçu local avant publication : `preview.js` rend la
  planche avec `deck.css` et produit une image par clic. Vérifier les chevauchements
  d'étiquettes et les débordements. L'aperçu ne rend pas `x-shape` ni les images `/_blob/`.
- Le rendu réel dans l'artefact n'est pas vérifiable sans session ouverte sur `claude.ai` :
  le dire à chaque restitution.
- Roland édite le deck à la main en parallèle. Avant toute publication, relire en ligne
  `deck.json` et le fichier de la planche (`Artifact read` avec `path`), modifier cette
  version, puis publier ce seul fichier. Ne jamais republier une copie locale ancienne.
- Publication : `Artifact publish` avec `url` de l'artefact, `root` = dossier qui contient
  `project/`, `file_path` = fichier modifié. Une publication peut croiser une sauvegarde
  manuelle : après un message « pas de changement visible », relire le fichier servi avant de
  refaire.
- Commentaires d'artefact : faire le changement, résoudre le fil, signaler en session les
  choix pris sans consigne (textes ajoutés, numérotation, éléments retirés).
- Tenir une copie pérenne du deck dans le dossier du projet (`project/`, scripts
  générateurs), resynchronisée depuis l'artefact à la stabilisation : l'artefact fait foi.

## 7. Contrôle avant livraison

- Titres : capitales, nominaux, une ligne.
- Pied de page présent partout sauf couverture, numéros et total justes.
- Sommaire aligné sur l'ordre réel des sections.
- Descriptions de sections de `deck.json` à jour.
- Notes orateur cohérentes avec le déroulé au clic.
- Aucun texte sous 24 px, aucune phrase d'accroche sous un titre.
- Français accentué, pas de cadratin, lexique de `DOCUMENTS.md` respecté.
- Chiffres cités : chacun rattaché à une mesure ou à une étude identifiable.
