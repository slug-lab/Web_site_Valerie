export const site = {
  name: 'Maison Clovali',
  tagline: 'Conciergerie privée',
  description:
    'Maison CLOVALI : conciergerie spécialisée dans l’accompagnement des locations saisonnières et l’intendance de résidences secondaires, entre Aix-en-Provence et le Luberon.',
  phone: '07 85 74 25 96',
  phoneHref: '+33785742596',
  email: 'contact@maisonclovali.fr',
  town: 'Meyrargues',
  // Clé d'accès Web3Forms (formulaire de contact). Publique par conception : elle ne permet que d'envoyer
  // des messages vers l'adresse associée. Créée le 30/11/2026 par Valérie sur https://web3forms.com
  // (formulaire « Contact Maison Clovali », domaine maisonclovali.fr).
  web3formsKey: '9026c1ad-a7d4-47fc-85cf-03a8eaa22eef',
};

// Menu de la référence du 22/11/2026 (6 entrées). « Formules » devient « Prestations » : la cliente ne propose
// plus de formules mais des prestations à la carte (retour du 22/11). Notre territoire : lien depuis À propos et le pied de page.
// 30/11/2026 : « Notre accompagnement » devient un menu déroulant vers 2 pages. L'ancienne page /notre-accompagnement/
// a été supprimée (ses textes sont archivés dans docs/ARCHIVE_PAGE_NOTRE_ACCOMPAGNEMENT.md).
// 30/11/2026 : page Prestations & tarifs supprimée, prestations intégrées aux 2 pages (archive : docs/ARCHIVE_PAGE_PRESTATIONS_ET_TARIFS.md).
export type NavItem = { label: string; href: string; children?: { label: string; href: string }[] };
export const navItems: NavItem[] = [
  { label: 'Accueil', href: '/' },
  { label: 'À propos', href: '/a-propos/' },
  {
    label: 'Notre accompagnement',
    href: '/location-saisonniere/',
    children: [
      { label: 'Location saisonnière', href: '/location-saisonniere/' },
      { label: 'Résidences secondaires', href: '/residences-secondaires/' },
    ],
  },
  { label: 'Actualités', href: '/blog/' },
  { label: 'Contact', href: '/contact/' },
];
