# Modifications du 30/11/2026 — Maison Clovali

Travail réalisé par Valérie avec Claude (assistant IA), à la suite de `MODIFICATIONS_28-11-2026.md`.
**Ce dossier est la version de référence** pour la mise en ligne.

Le site se construit sans erreur (`npm run build`, 13 pages). Le rendu a été contrôlé de 390 px à 1920 px de large, sans débordement horizontal.

---

## 1. Structure du site et menu

- **Nouveau menu** : Accueil · À propos · **Notre accompagnement** (menu déroulant) · **Actualités** · Contact.
  - Le menu déroulant contient deux pages : **Location saisonnière** (`/location-saisonniere/`) et **Résidences secondaires** (`/residences-secondaires/`).
  - Desktop : ouverture au survol, au focus clavier ou au clic (`data-submenu`). Mobile : sous-liste en retrait.
  - Code : `src/data/site.ts` (type `NavItem` avec `children`) et `src/components/Header.astro`.
- **Pages supprimées** : `notre-accompagnement.astro` et `prestations-et-tarifs.astro`.
  - Leurs textes sont archivés dans `docs/ARCHIVE_PAGE_*.md`.
  - Les anciennes adresses sont redirigées en 301 dans `public/.htaccess` :
    - `/formules-et-tarifs/` et `/prestations-et-tarifs/` → `/location-saisonniere/#prestations`
    - `/nos-engagements/` et `/notre-accompagnement/` → `/residences-secondaires/`
- **« Blog » renommé « Actualités »** dans le menu, le pied de page, le titre de la page, la meta description et le fil d'Ariane (JSON-LD). **L'adresse reste `/blog/`**, ce qui évite de casser les liens existants.
- Vocabulaire : le mot « gestion » est volontairement évité au profit de « accompagnement ». Valérie n'a pas de carte G (loi Hoguet).

## 2. Nouvelles pages

- **Location saisonnière** : introduction, 3 étapes, prestations en accordéon et message tarifs.
  - Accordéon (`src/components/Accordion.astro`, basé sur `<details>`) : Préparation de la maison / Accompagnement des séjours voyageurs / Remise en état après la location.
- **Résidences secondaires** : introduction, missions en accordéon, message tarifs et encart vers la page Location saisonnière.
  - Missions : Pendant vos absences / Pour une arrivée sereine.
- **Messages tarifs** (textes validés par Valérie) :
  - Location saisonnière : prestations à la carte sur devis. Imprévu pendant un séjour = le propriétaire est prévenu avant toute intervention.
  - Résidences secondaires : un nombre de visites de contrôle par mois. Seuls les déplacements supplémentaires liés à un imprévu peuvent s'ajouter ; le propriétaire est prévenu avant, sauf urgence pour protéger la maison.
  - **À reporter dans les devis et les CGV** de Valérie pour que le site et le contrat disent la même chose.
- **Photo du haut** : elle prend la hauteur du bloc texte et environ 38 % de la largeur (50 % à partir de 1536 px), avec un fondu progressif (`mask-image`).

## 3. Accueil

- **Séparation texte / photo** : courbe relevée point par point sur la maquette de Valérie.
  - Technique : un calque SVG ivoire (`viewBox 0 0 26 100`, hauteur 100 % et largeur proportionnelle) posé sur le bord gauche de la photo, avec un liseré translucide.
  - Avantages : la photo n'est ni découpée ni déformée, et la courbe garde ses proportions sur tous les écrans à partir de 1248 px. En dessous, la photo est un bandeau droit.
- **Blocs sous le sous-titre** : « Locations saisonnières » à gauche (activité principale au démarrage), « Résidences secondaires » à droite.
  - Nouvelles phrases, chacune sur 2 lignes.
  - Icônes à la même hauteur. Nouvelle image `atout-locations-recadre.png` : la clé recadrée, sans marge transparente.
- Un seul bouton d'action : « Échanger sur votre projet » (vers `/contact/`).
- JSON-LD `LocalBusiness` : catalogue de 3 prestations, sans prix. « Intendance annuelle » est retirée.

## 4. Contact

- **Formulaire** (`src/components/ContactForm.astro`) :
  - **Type d'hébergement** (bouton radio, obligatoire) : Location saisonnière / Résidence secondaire.
  - **Services souhaités** (cases à cocher, au moins une obligatoire, contrôle en JavaScript) : les 5 prestations du site. Les cases cochées sont envoyées sur une seule ligne, séparées par des virgules.
  - Téléphone et commune facultatifs. Choix « recontacté(e) par » facultatif.
  - Délai de réponse affiché : **48 h** (page Contact, message de succès, page Merci).
- **Page Contact** : encart vert compact, avec en dessous un bloc « Et ensuite ? » en 3 étapes (premier échange sous 48 h, visite de votre maison, proposition sur mesure).

## 5. À faire avant la mise en ligne

1. ~~Clé Web3Forms~~ : **fait le 30/11/2026**. La clé est dans `src/data/site.ts` (formulaire « Contact Maison Clovali » créé par Valérie sur web3forms.com, domaine déclaré : `maisonclovali.fr`). **Les messages du formulaire arrivent sur contact@maisonclovali.fr**, adresse liée et confirmée dans Web3Forms puis choisie comme destinataire du formulaire. Le compte Web3Forms reste au nom de Valérie, avec son adresse personnelle. Dans les réglages du formulaire, les champs « Email Subject », « Sender Name » et « Redirect URL » sont laissés vides : le site envoie déjà le sujet, le nom d'expéditeur et la redirection (champs cachés de `ContactForm.astro`). Si le site est publié sous un autre domaine, mettre à jour ce réglage dans l'espace Web3Forms.
2. **Mentions légales** : ajouter le numéro SIRET de la micro-entreprise.
3. **Avis clients** : les 2 avis de `Testimonials.astro` sont des **exemples** à remplacer par de vrais avis, ou à retirer.
4. **Articles d'Actualités** : faire relire l'article sur les obligations des propriétaires (contenu juridique).
5. **Test indispensable une fois en ligne** : envoyer un message depuis la page Contact et vérifier que Valérie le reçoit (penser aux spams).
6. Optionnel : supprimer les images qui ne sont plus utilisées dans `public/images/`. Ce sont des restes des anciennes pages, sans effet sur le site :
   `atout-locations.png`, `branche-olivier.webp`, `engagements-interieur.webp`, `fond-tarifs.webp`, `notre-accompagnement.webp`, `notre-accompagnement-fondu.webp`, `olivier.webp`, `prestation-preparation.webp`, `prestation-remise-en-etat.webp`, `prestation-sejours.webp`, `territoire-bandeau.webp`, `valeur-*.png`.
