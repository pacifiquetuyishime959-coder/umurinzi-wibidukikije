class UmurinziIssue {
  final String id;
  final String icon;
  final String labelFr;
  final String labelRn;
  final String actionFr;
  final String actionRn;

  const UmurinziIssue({
    required this.id,
    required this.icon,
    required this.labelFr,
    required this.labelRn,
    required this.actionFr,
    required this.actionRn,
  });
}

class UmurinziPlanItem {
  final String id;
  final String issueFr;
  final String issueRn;
  final String actionFr;
  final String actionRn;
  final String stepsFr;
  final String stepsRn;
  int status; // 0 = À commencer, 1 = En cours, 2 = Réalisée

  UmurinziPlanItem({
    required this.id,
    required this.issueFr,
    required this.issueRn,
    required this.actionFr,
    required this.actionRn,
    required this.stepsFr,
    required this.stepsRn,
    this.status = 0,
  });
}

class UmurinziWasteGuide {
  final String icon;
  final String titleFr;
  final String titleRn;
  final String tipFr;
  final String tipRn;

  const UmurinziWasteGuide({
    required this.icon,
    required this.titleFr,
    required this.titleRn,
    required this.tipFr,
    required this.tipRn,
  });
}

const List<UmurinziIssue> umurinziIssues = [
  UmurinziIssue(
    id: 'water',
    icon: '💧',
    labelFr: 'Manque d’eau / sécheresse',
    labelRn: 'Ikena ry’amazi / uruzuba',
    actionFr: 'Étudier la récupération de l’eau de pluie',
    actionRn: 'Kwiga uburyo bwo gufata amazi y’imvura',
  ),
  UmurinziIssue(
    id: 'erosion',
    icon: '⛰️',
    labelFr: 'Érosion / glissement de terrain',
    labelRn: 'Inkukura / igihuhuta',
    actionFr: 'Planter des haies anti-érosives (avec avis technique)',
    actionRn: 'Gutera ibiti birwanya inkukura ku misozi',
  ),
  UmurinziIssue(
    id: 'plastic',
    icon: '♻️',
    labelFr: 'Déchets plastiques',
    labelRn: 'Imyanda y’amaplastiki',
    actionFr: 'Mettre en place le tri à la maison',
    actionRn: 'Gutandukanya imyanda mu nzu',
  ),
  UmurinziIssue(
    id: 'flood',
    icon: '🌊',
    labelFr: 'Inondations / fortes pluies',
    labelRn: 'Imyuzure / imvura nyinshi',
    actionFr: 'Préparer un plan familial de sécurité',
    actionRn: 'Gutegura integuro y’umuryango yo kwikingira',
  ),
  UmurinziIssue(
    id: 'forest',
    icon: '🌳',
    labelFr: 'Dégradation de la végétation',
    labelRn: 'Gucibwa kw’amashamba',
    actionFr: 'Rejoindre une campagne de reboisement',
    actionRn: 'Kwitaba igikorwa co gutera ibiti',
  ),
];

final List<UmurinziPlanItem> initialUmurinziPlan = [
  UmurinziPlanItem(
    id: 'P1',
    issueFr: 'Manque d’eau',
    issueRn: 'Ikena ry’amazi',
    actionFr: 'Installer une récupération d’eau de pluie',
    actionRn: 'Gushiraho uburyo bwo gufata amazi y’imvura',
    stepsFr: 'Mesurer le toit, estimer le volume avec le calculateur, prévoir gouttière et réservoir propre.',
    stepsRn: 'Pima igisenge, harura amazi ashobora gukusanywa, utegure ikigega gisukuye.',
    status: 0,
  ),
  UmurinziPlanItem(
    id: 'P2',
    issueFr: 'Déchets plastiques',
    issueRn: 'Imyanda y’amaplastiki',
    actionFr: 'Trier les bouteilles et emballages plastiques',
    actionRn: 'Gutandukanya amacupa n’amashashi',
    stepsFr: 'Séparer les plastiques propres des déchets organiques et les remettre à un point de collecte vérifié.',
    stepsRn: 'Tandukanya amaplastiki n’imyanda ibora, uyashikane aho begeranyiriza.',
    status: 1,
  ),
  UmurinziPlanItem(
    id: 'P3',
    issueFr: 'Érosion des sols',
    issueRn: 'Inkukura mu mirima',
    actionFr: 'Protéger le sol contre le ruissellement',
    actionRn: 'Gukingira isi ku mazi y’imvura',
    stepsFr: 'Pratiquer le paillage, entretenir les courbes de niveau et demander l’avis d’un agronome sur pente.',
    stepsRn: 'Sasa ivyatsi mu mirima kandi urondere impanuro z’umuhinga w’uburimyi.',
    status: 0,
  ),
];

const List<UmurinziWasteGuide> umurinziWasteGuides = [
  UmurinziWasteGuide(
    icon: '🧴',
    titleFr: 'Bouteilles plastiques (PET)',
    titleRn: 'Amacupa ya plastiki',
    tipFr: 'Vider, rincer si possible et écraser pour gagner de la place avant le dépôt au recyclage.',
    tipRn: 'Kura amazi, ufyonde kugira bikwirwe neza imbere yo kubitwara aho bikorwa.',
  ),
  UmurinziWasteGuide(
    icon: '🛍️',
    titleFr: 'Sacs et emballages plastiques',
    titleRn: 'Amashashi n’ibifuniko',
    tipFr: 'Ne jamais jeter dans les caniveaux ni brûler à l’air libre (fumées toxiques).',
    tipRn: 'Ntute mu migende y’amazi kandi ntuturire hanze.',
  ),
  UmurinziWasteGuide(
    icon: '🍃',
    titleFr: 'Déchets organiques',
    titleRn: 'Imyanda ibora',
    tipFr: 'Valoriser en compost pour fertiliser les sols agricoles et retenir l’humidité.',
    tipRn: 'Bikoreshe mu gukora ifumbire yo kurumbura imirima.',
  ),
];
