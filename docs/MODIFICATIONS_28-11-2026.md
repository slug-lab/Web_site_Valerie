# Modifications du 28/11/2026 — Maison Clovali

Travail réalisé par Valérie avec Claude (assistant IA), directement dans ce dossier.
**Ce dossier est la version de référence** : repartir de lui pour la mise en ligne (reporter ici d'éventuels changements faits ailleurs depuis le 22/11).

Le site se construit sans erreur (`npm run build`) et a été contrôlé de 360 px à 1920 px de large (aucun débordement horizontal).

---

## 1. SEO (référencement)

- **Balises `<title>`** : nouvelle prop `seoTitle` dans `BaseLayout.astro` (le `title` reste utilisé pour le fil d'Ariane).
  | Page | Title |
  |---|---|
  | Accueil | Conciergerie privée Aix-en-Provence \| Maison Clovali |
  | À propos | À propos : Valérie Deron, fondatrice \| Maison Clovali |
  | Notre accompagnement | Comment fonctionne notre conciergerie ? \| Maison Clovali |
  | Prestations & tarifs | Tarifs conciergerie et intendance \| Maison Clovali *(à revoir : les tarifs sont passés « Sur devis »)* |
  | Notre territoire | Conciergerie autour d'Aix et du sud Luberon \| Maison Clovali |
  | Contact | Contact conciergerie à Meyrargues \| Maison Clovali |
  | Blog | Conseils aux propriétaires en Provence \| Maison Clovali |
- **Données structurées (JSON-LD)**
  - Accueil : `LocalBusiness` enrichi (`@id`, logo, image, 10 communes en `areaServed`, fondatrice, catalogue des 4 prestations **sans prix**).
  - Toutes les pages sauf accueil / 404 / merci : `BreadcrumbList` (dans `BaseLayout.astro`).
  - Articles : `BlogPosting` (auteur, dates) dans `blog/[slug].astro`.
- **Blog** : champ `datePublished` (et `dateModified` optionnel) dans `src/data/blog.ts`, affiché sous le titre (« Publié le 28 novembre 2026 »).
- Espaces insécables avant les « ? » (titres d'articles, bloc contact).

## 2. Textes modifiés (validés par Valérie)

- Accueil, sous-titre du hero : « Conciergerie privée et intendance de maisons autour d'Aix-en-Provence et du Sud Luberon. »
- Accueil, H2 : « Votre conciergerie privée près d'Aix-en-Provence » (au lieu de « Bienvenue chez Maison CLOVALI »).
- Accueil, signature : retour à la ligne avant « en toute sérénité » ; « De l'accueil… » en début de ligne (écrans ≥ md).
- Notre territoire : « …autour d'Aix-en-Provence et du sud du Luberon. »
- Prestations : les 4 tarifs remplacés par **« Sur devis »** (encarts à retravailler plus tard).
- Prestations : les 4 cartes suivent la même structure (phrase d'introduction + liste à puces dorées) :
  - Préparation : « Avant la mise en location, nous vous aidons à : » Ranger et organiser vos affaires personnelles / Sécuriser vos effets personnels / Préparer une maison prête à accueillir vos voyageurs.
  - Remise en état : « Après le départ des voyageurs, nous assurons : » Remise en ordre de votre maison / Replacement de vos affaires personnelles / Reprise de votre lieu de vie en toute tranquillité.
  - Intendance annuelle : liste à puces + nouvel élément « Envoi de rapports de visite et d'intervention ».

## 3. Visuel et mise en page

**Général**
- `global.css` : nouvelles couleurs `sage-deep` (#8E9786), `gold-deep` (#B28E63) pour le texte blanc sur aplats, et `gold-text` (#86663F) pour les liens dorés.
- Menu (`Header.astro`) : le filet part du premier jambage du « A » de CLOVALI (nav en `-ml-[56px]`, pointer-events gérés pour garder le logo cliquable).
- Pied de page (`Footer.astro`) : environ un tiers moins haut (espacements réduits, tailles de texte conservées).
- Filets décoratifs (`Divider`) allongés sur toutes les pages.
- Avis (`Testimonials.astro`) : fond ivoire, coins arrondis.
- `ContactStrip.astro` : nouvelle option `compact`.
- `Icon.astro` : nouveau picto `pin`.

**Accueil** : photo plus large (colonnes 46/54 → 40/60 selon la largeur d'écran), hauteur plein écran, démarcation en vague à deux courbes (clipPath SVG `vague-photo` / `vague-voile`), bloc texte agrandi, blocs « Résidences / Locations » centrés et rapprochés, boutons descendus.

**Notre accompagnement** : premier écran en hauteur d'écran (« Nos engagements » visible au défilement), photo collée au bord droit, paragraphe élargi, titre et texte agrandis, cartes plus espacées, trait centré sous le paragraphe, bloc « Vous souhaitez parler de votre projet ? » raccourci.

**Prestations & tarifs** : voile clair renforcé derrière le titre, titres des prestations en Raleway semi-gras alignés sur la même hauteur, cartes plus espacées, nouvelle photo pour l'Intendance annuelle.

**Notre territoire** : mise en page élargie, carte dégagée des deux côtés, bloc contact à gauche sous la carte, phrase « Vous ne trouvez pas votre commune ? » à droite avec picto, photo en fondu vers #F6F3EE.

**Blog** : photo d'en-tête en fondu, cartes d'articles agrandies et plus espacées, liens « Lire l'article » en doré foncé souligné, boutons du bas remontés. Articles : bloc contact centré.

**Contact** : coordonnées agrandies et centrées, formulaire sur fond #F7F1ED avec halo.

**À propos** : espace entre les paragraphes, lien « Découvrir notre territoire » en doré foncé souligné.

## 4. Nouvelles images (`public/images/`)

- `prestation-intendance.webp` : remplacée par la photo fournie par Valérie (clés sur le seuil, jardin).
- `notre-accompagnement-fondu.webp`, `blog-olivier-fondu.webp`, `territoire-bandeau-fondu.webp` : copies recadrées sans la bande blanche intégrée, pour permettre le fondu. Les originaux sont conservés.

## 5. Reste à faire avant la mise en ligne

1. **Avis clients** : 2 avis d'exemple (`example: true`) toujours présents dans `Testimonials.astro` → à remplacer par de vrais avis avant publication (Valérie s'en occupe).
2. **Formulaire** : clé Web3Forms à renseigner dans `src/data/site.ts`.
3. **Mentions légales** : SIRET et champs entre crochets.
4. **Encarts « Sur devis »** et title de la page Prestations : à revoir avec Valérie.
5. Article « obligations » : contenu juridique à faire vérifier.
6. Après mise en ligne : activer les redirections https/www dans `.htaccess`, déclarer le site dans Google Search Console, créer la fiche Google Business Profile.
