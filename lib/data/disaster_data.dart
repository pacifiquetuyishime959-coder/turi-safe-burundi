class ZoneRiskProfile {
  final String province;
  final String commune;
  final String mainRisksFr;
  final String mainRisksRn;
  final String adviceFr;
  final String adviceRn;
  final String alertLevel; // Élevé, Modéré, Vigilance

  const ZoneRiskProfile({
    required this.province,
    required this.commune,
    required this.mainRisksFr,
    required this.mainRisksRn,
    required this.adviceFr,
    required this.adviceRn,
    required this.alertLevel,
  });
}

class EmergencyGuide {
  final String id;
  final String titleFr;
  final String titleRn;
  final List<String> stepsFr;
  final List<String> stepsRn;

  const EmergencyGuide({
    required this.id,
    required this.titleFr,
    required this.titleRn,
    required this.stepsFr,
    required this.stepsRn,
  });
}

class SafePlace {
  final String nameFr;
  final String nameRn;
  final String typeFr;
  final String typeRn;
  final String province;
  final String locationFr;
  final String locationRn;
  final String phone;
  final String accessInfoFr;
  final String accessInfoRn;

  const SafePlace({
    required this.nameFr,
    required this.nameRn,
    required this.typeFr,
    required this.typeRn,
    required this.province,
    required this.locationFr,
    required this.locationRn,
    required this.phone,
    required this.accessInfoFr,
    required this.accessInfoRn,
  });
}

class HillAlert {
  final String titleFr;
  final String titleRn;
  final String zone;
  final String levelFr;
  final String levelRn;
  final String date;
  final String source;
  final List<String> instructionsFr;
  final List<String> instructionsRn;

  const HillAlert({
    required this.titleFr,
    required this.titleRn,
    required this.zone,
    required this.levelFr,
    required this.levelRn,
    required this.date,
    required this.source,
    required this.instructionsFr,
    required this.instructionsRn,
  });
}

class SafetyQuiz {
  final String questionFr;
  final String questionRn;
  final List<String> optionsFr;
  final List<String> optionsRn;
  final int correctIndex;
  final String explanationFr;
  final String explanationRn;

  const SafetyQuiz({
    required this.questionFr,
    required this.questionRn,
    required this.optionsFr,
    required this.optionsRn,
    required this.correctIndex,
    required this.explanationFr,
    required this.explanationRn,
  });
}

const List<ZoneRiskProfile> burundiZoneRisks = [
  ZoneRiskProfile(
    province: 'Bujumbura Mairie',
    commune: 'Ntahangwa / Mukaza / Muha',
    mainRisksFr: 'Inondations urbaines, montée des eaux du lac Tanganyika et des rivières (Ntahangwa, Muha, Kanyosha), caniveaux obstrués.',
    mainRisksRn: 'Imyuzure mu gisagara, ukuduga kw’amazi y’ikiyaga Tanganyika n’inzuzi (Ntahangwa, Muha, Kanyosha), imiferege yazivye.',
    adviceFr: 'Ne traversez jamais une rivière ou une route inondée. Surélevez vos documents et biens essentiels.',
    adviceRn: 'Ntukigere ujabuka uruzi canke ibarabara ryuzuyemwo amazi. Bika hejuru ibipapuro n’ibintu vya nkenerwa.',
    alertLevel: 'Vigilance',
  ),
  ZoneRiskProfile(
    province: 'Bujumbura Rural',
    commune: 'Isale / Kabezi / Mutambu',
    mainRisksFr: 'Glissements de terrain sur les pentes abruptes, ravinement, éboulements et coupures de routes pendant les fortes pluies.',
    mainRisksRn: 'Uguhomvoka kw’imisozi ihanamiye, imikuku yaguka, amabuye akoroka n’amabarabara acika mu gihe c’imvura nyinshi.',
    adviceFr: 'Surveillez les fissures dans le sol et les murs. Éloignez-vous immédiatement des talus instables.',
    adviceRn: 'Kurikiranira hafi imigaga mu butaka no ku mpome. Igira kure y’imisozi iboneka ko itekanye.',
    alertLevel: 'Élevé',
  ),
  ZoneRiskProfile(
    province: 'Rumonge',
    commune: 'Rumonge / Bugarama / Muhuta',
    mainRisksFr: 'Montée du niveau du lac Tanganyika, débordement des rivières côtières et glissements sur les contreforts.',
    mainRisksRn: 'Ukuduga kw’amazi y’ikiyaga Tanganyika, ukuzura kw’inzuzi n’uguhomvoka kw’imisozi.',
    adviceFr: 'Identifiez un point haut de rassemblement avec votre famille avant la saison des pluies.',
    adviceRn: 'Menya hamwe n’umuryango wawe ikibanza kiri hejuru c’uguhungiramwo imbere y’imvura nyinshi.',
    alertLevel: 'Vigilance',
  ),
  ZoneRiskProfile(
    province: 'Cibitoke',
    commune: 'Rugombo / Buganda / Mabayi',
    mainRisksFr: 'Inondations dans la plaine de la Rusizi, crues soudaines et érosion des sols agricoles.',
    mainRisksRn: 'Imyuzure mu kiyaya ca Rusizi, inzuzi zuzura giturumbuka n’ukukuka kw’isi ndimwa.',
    adviceFr: 'Évitez les berges des rivières lors des orages et renforcez les courbes de niveau.',
    adviceRn: 'Irinda kwegera inkengera z’inzuzi mu gihe c’imvura y’isegenya kandi ukingire isi ndimwa.',
    alertLevel: 'Vigilance',
  ),
  ZoneRiskProfile(
    province: 'Muramvya',
    commune: 'Muramvya / Kiganda / Rutegama',
    mainRisksFr: 'Érosion des versants, vents violents, orages et ravins profonds.',
    mainRisksRn: 'Ukukuka kw’imisozi, imiyaga ikaze, imiravyo n’imikuku myinshi.',
    adviceFr: 'Vérifiez la solidité de la toiture et éloignez-vous des grands arbres isolés pendant les orages.',
    adviceRn: 'Suzuma ko igisenge gikomeye kandi wirinde kuguma munsi y’ibiti binini mu gihe c’imiravyo.',
    alertLevel: 'Modéré',
  ),
  ZoneRiskProfile(
    province: 'Gitega',
    commune: 'Gitega / Makebuko / Giheta',
    mainRisksFr: 'Pluies torrentielles, ruissellement urbain et érosion des ravins.',
    mainRisksRn: 'Imvura nyinshi y’isegenya, amazi atemba mu bisagara n’imikuku.',
    adviceFr: 'Gardez les caniveaux dégagés autour des habitations et préparez une lampe de poche.',
    adviceRn: 'Sukura imiferege ikikuje inzu kandi utegure itoroshi imbere y’imvura.',
    alertLevel: 'Modéré',
  ),
];

const List<String> checklistItemsFr = [
  'Vérifier et nettoyer les caniveaux autour de la maison',
  'Éviter de laisser des déchets bloquer l’écoulement de l’eau',
  'Mettre les documents importants dans un sac étanche protégé de l’eau',
  'Charger son téléphone et préparer une batterie de secours',
  'Préparer une lampe de poche fonctionnelle',
  'Prévoir les médicaments essentiels des membres de la famille',
  'Identifier un lieu sûr en hauteur où se rendre en cas de danger',
  'Informer les enfants des consignes de sécurité et du point de rassemblement',
  'Préparer un sac d’urgence (eau potable, vêtements, couverture)',
  'Vérifier l’absence de fissures sur les murs et autour de la parcelle',
];

const List<String> checklistItemsRn = [
  'Gusuzuma no gusukura imiferege ikikuje inzu',
  'Kwirinda guta imicafu mu miferege itwara amazi',
  'Gushira ibipapuro vya nkenerwa ahantu hadashika amazi',
  'Gushira umuriro muri terefone no gutegura bateri y’inyongera',
  'Gutegura itoroshi ikora neza',
  'Gutegura imiti ya nkenerwa y’abagize umuryango',
  'Kumenya ikibanza gitekanye kiri hejuru co guhungiramwo',
  'Kwigisha abana amabwiriza yo kwikingira n’aho bahurira',
  'Gutegura isaho y’ivyihutirwa (amazi meza, impuzu, ikiringiti)',
  'Gusuzuma ko ata migaga iri ku mpome canke mu kibanza',
];

const List<EmergencyGuide> emergencyGuides = [
  EmergencyGuide(
    id: 'flood',
    titleFr: 'Inondation / Montée des eaux',
    titleRn: 'Imyuzure / Ukuduga kw’amazi',
    stepsFr: [
      'Éloignez-vous immédiatement des eaux qui montent et des berges.',
      'Ne traversez JAMAIS à pied ou en véhicule une rivière, un canal ou une route inondée.',
      'Rejoignez un endroit plus élevé et sûr avec votre famille.',
      'Évitez les poteaux et fils électriques tombés ou touchés par l’eau.',
      'Aidez en priorité les enfants, personnes âgées et personnes handicapées sans vous mettre en danger.',
    ],
    stepsRn: [
      'Igira kure ubwo nyene y’amazi ariko araduga n’inkengera z’inzuzi.',
      'Ntukigere ujabuka n’amaguru canke n’imiduga uruzi canke ibarabara ryuzuyemwo amazi.',
      'Ja ahantu hari hejuru kandi hatekanye hamwe n’umuryango wawe.',
      'Irinda insinga z’umuyagankuba zakorotse canke ziri mu mazi.',
      'Fasha imbere ya vyose abana, abageze mu zabukuru n’abafise ubumuga.',
    ],
  ),
  EmergencyGuide(
    id: 'landslide',
    titleFr: 'Glissement de terrain',
    titleRn: 'Uguhomvoka kw’umusozi',
    stepsFr: [
      'Éloignez-vous immédiatement des zones où le terrain se déplace ou craque.',
      'Ne vous approchez pas des fissures apparues dans le sol.',
      'Ne traversez pas une zone où des pierres, de la boue ou de la terre tombent.',
      'Rejoignez un lieu sûr dégagé loin des pentes abruptes.',
      'Alertez les voisins, les responsables locaux et ne retournez pas sur place sans autorisation.',
    ],
    stepsRn: [
      'Igira kure ubwo nyene y’ahantu ubutaka buriko buranyiganyiga canke buhomvoka.',
      'Ntiwegere imigaga yabonetse mu butaka.',
      'Ntujabuke ahantu hariko harakoroka amabuye canke ivyondo.',
      'Hungira mu kibanza kigari kiri kure y’imisozi ihanamiye.',
      'Menyesha ababanyi n’abajejwe intwaro kandi ntusubireyo hataremezwa ko hatekanye.',
    ],
  ),
  EmergencyGuide(
    id: 'rain',
    titleFr: 'Fortes pluies et vents violents',
    titleRn: 'Imvura nyinshi n’imiyaga ikaze',
    stepsFr: [
      'Restez dans un abri solide et sûr lorsque cela est possible.',
      'Éloignez-vous des arbres fragilisés, des murs fissurés et des structures instables.',
      'Évitez les câbles électriques tombés au sol.',
      'Ne vous déplacez pas inutilement pendant l’orage.',
      'Gardez votre sac d’urgence prêt si une évacuation devient nécessaire.',
    ],
    stepsRn: [
      'Guma mu nzu ikomeye kandi itekanye igihe bishoboka.',
      'Igira kure y’ibiti bishaje, impome zifise imigaga n’amazu adakomeye.',
      'Irinda insinga z’umuyagankuba zakorotse hasi.',
      'Ntugire ingendo zitari ngombwa mu gihe c’imvura y’isegenya.',
      'Gumiza hafi isaho yawe y’ivyihutirwa igihe vyokenerwa ko wimuka.',
    ],
  ),
  EmergencyGuide(
    id: 'erosion',
    titleFr: 'Érosion / Maison ou route menacée',
    titleRn: 'Ukukuka kw’isi / Inzu canke ibarabara bibangamiwe',
    stepsFr: [
      'Évitez immédiatement la zone fissurée, le bord du ravin ou la route affaissée.',
      'Ne creusez pas et ne modifiez pas le terrain instable.',
      'Évacuez la maison si des fissures apparaissent sur les murs porteurs ou les fondations.',
      'Signalez le danger avec une photo et la localisation dans l’application.',
      'Prévenez les autorités collinaires et suivez les consignes de sécurité.',
    ],
    stepsRn: [
      'Igira kure ubwo nyene y’ahantu hari imigaga, ku nkengera y’umukuku canke ibarabara ryasenyutse.',
      'Ntiwimba kandi ntuhindure ubutaka budatekanye.',
      'Va mu nzu igihe ubonye imigaga minini ku mpome canke ku mushinge.',
      'Menyesha ako kaga ukoresheje ifoto n’ikibanza muri iyi porogaramu.',
      'Menyesha abajejwe intwaro ku mutumba kandi ukurikize impanuro batanga.',
    ],
  ),
];

const List<SafePlace> verifiedSafePlaces = [
  SafePlace(
    nameFr: 'Point de rassemblement & Abri communautaire — Terrain Tempête / Rohero',
    nameRn: 'Ikibanza c’uguhuriramwo — Ikibuga Tempête / Rohero',
    typeFr: 'Point de rassemblement vérifié',
    typeRn: 'Ikibanza c’uguhuriramwo cemejwe',
    province: 'Bujumbura Mairie',
    locationFr: 'Commune Mukaza · Zone Rohero (Espace dégagé en hauteur relative)',
    locationRn: 'Komine Mukaza · Zone Rohero (Ikibanza kigari)',
    phone: '112 / Protection Civile',
    accessInfoFr: 'Accès libre en cas d’alerte inondation · Coordination autorités locales',
    accessInfoRn: 'Biruguruye mu gihe c’imyuzure · Bihagarikiwe n’abajejwe intwaro',
  ),
  SafePlace(
    nameFr: 'Centre de Santé & Point de Secours — Kamenge / Ntahangwa',
    nameRn: 'Ikigo c’amagara y’abantu — Kamenge / Ntahangwa',
    typeFr: 'Service de secours & soins',
    typeRn: 'Ikigo c’ubutabazi n’amagara',
    province: 'Bujumbura Mairie',
    locationFr: 'Commune Ntahangwa · Avenue principale Kamenge',
    locationRn: 'Komine Ntahangwa · Ibarabara rikuru rya Kamenge',
    phone: '112 / Croix-Rouge Burundi',
    accessInfoFr: 'Accueil d’urgence 24h/24 · Premiers secours',
    accessInfoRn: 'Bakira abagowe amasaha 24/24 · Ubutabazi bwa mbere',
  ),
  SafePlace(
    nameFr: 'École Primaire & Site d’Évacuation — Isale / Kabezi',
    nameRn: 'Ishure ry’intango n’ikibanza c’uguhungiramwo — Isale / Kabezi',
    typeFr: 'Abri temporaire désigné',
    typeRn: 'Aho bahungira vy’imfatakibanza',
    province: 'Bujumbura Rural',
    locationFr: 'Chef-lieu communal · Zone haute sécurisée',
    locationRn: 'Ku kirimba ca komine · Ahantu hari hejuru hatekanye',
    phone: '112 / Administration communale',
    accessInfoFr: 'Ouvert sur activation des autorités en cas de glissement de terrain',
    accessInfoRn: 'Hugururwa n’abajejwe intwaro mu gihe c’uguhomvoka kw’imisozi',
  ),
  SafePlace(
    nameFr: 'Hôpital Régional de Rumonge — Urgences & Secours',
    nameRn: 'Ibitaro bikuru vy’intara ya Rumonge — Ubutabazi',
    typeFr: 'Hôpital & Point de secours',
    typeRn: 'Ibitaro n’ikigo c’ubutabazi',
    province: 'Rumonge',
    locationFr: 'Centre-ville Rumonge · Axe principal',
    locationRn: 'Hagati mu gisagara ca Rumonge',
    phone: '+257 22 50 11 00',
    accessInfoFr: 'Service d’urgence permanent et coordination secours',
    accessInfoRn: 'Ubutabazi bwamaho amasaha yose',
  ),
  SafePlace(
    nameFr: 'Hôpital Régional de Muramvya — Point d’Assistance',
    nameRn: 'Ibitaro bikuru vy’intara ya Muramvya',
    typeFr: 'Hôpital & Secours',
    typeRn: 'Ibitaro n’ubutabazi',
    province: 'Muramvya',
    locationFr: 'Centre-ville Muramvya',
    locationRn: 'Hagati mu gisagara ca Muramvya',
    phone: '112 / Urgences santé',
    accessInfoFr: 'Prise en charge médicale et orientation',
    accessInfoRn: 'Kuvura abagowe no kubafasha',
  ),
];

const List<HillAlert> hillAlerts = [
  HillAlert(
    titleFr: 'ALERTE PLUIES INTENSES — VIGILANCE',
    titleRn: 'ITANGAZO RY’IMVURA NYINSHI — KWIGABANGANYA',
    zone: 'Bujumbura Mairie · Bujumbura Rural · Rumonge',
    levelFr: 'Vigilance élevée',
    levelRn: 'Ukwigabanganya gukomeye',
    date: 'Bulletin officiel · Synchronisé hors-ligne',
    source: 'Services météorologiques & Protection Civile',
    instructionsFr: [
      'Évitez les ravins, les caniveaux profonds et les berges des rivières.',
      'Éloignez-vous des zones de terrain instable ou fissuré.',
      'Protégez vos documents importants et chargez votre téléphone.',
      'Suivez uniquement les consignes des autorités officielles.',
    ],
    instructionsRn: [
      'Irinda imikuku, imiferege miremire n’inkengera z’inzuzi.',
      'Igira kure y’ahantu ubutaka budatekanye canke bufise imigaga.',
      'Bika neza ibipapuro vyawe vya nkenerwa kandi ushire umuriro muri terefone.',
      'Kurikiza gusa impanuro zitangwa n’abajejwe intwaro.',
    ],
  ),
  HillAlert(
    titleFr: 'PRÉVENTION ÉROSION & GLISSEMENTS',
    titleRn: 'GUKINGA UKUKUKA KW’ISI N’UGUHOMVOKA',
    zone: 'Zones montagneuses et collines exposées',
    levelFr: 'Prévention active',
    levelRn: 'Kwikingira hakiri kare',
    date: 'Recommandation communautaire',
    source: 'Coordination nationale de résilience climatique',
    instructionsFr: [
      'Signalez toute fissure inhabituelle sur le sol ou près d’une route.',
      'Ne bloquez jamais les caniveaux avec des déchets plastiques.',
    ],
    instructionsRn: [
      'Menyesha umugaga wose udasanzwe ubonye mu butaka canke hafi y’ibarabara.',
      'Ntukigere uta imicafu mu miferege itwara amazi.',
    ],
  ),
];

const List<SafetyQuiz> safetyQuizzes = [
  SafetyQuiz(
    questionFr: 'Que faut-il faire lorsqu’une rivière monte rapidement après de fortes pluies ?',
    questionRn: 'Ni igiki wokora igihe uruzi ruriko ruraduga vuba inyuma y’imvura nyinshi ?',
    optionsFr: [
      'Traverser rapidement la rivière avant qu’elle ne monte davantage.',
      'Attendre au bord de l’eau pour regarder.',
      'S’éloigner immédiatement de la rivière et rejoindre un endroit sûr en hauteur.',
    ],
    optionsRn: [
      'Kujabuka uruzi vuba imbere y’uko rwuzura cane.',
      'Kurindira ku nkengera y’uruzi uraba ingene rutemba.',
      'Kwigira kure y’uruzi ubwo nyene ukaja ahantu hatekanye hari hejuru.',
    ],
    correctIndex: 2,
    explanationFr: 'Le courant d’une rivière en crue peut emporter une personne ou un véhicule en quelques secondes. Il faut toujours s’éloigner vers les hauteurs.',
    explanationRn: 'Umuvuduko w’amazi y’uruzi rwuzuye urashobora gutwara umuntu mu kanya gato. Jama ahantu hari hejuru.',
  ),
  SafetyQuiz(
    questionFr: 'Vous observez une fissure nouvelle et large dans le sol derrière votre maison après la pluie. Quelle est la bonne réaction ?',
    questionRn: 'Ubonye umugaga mushasha kandi munini mu butaka inyuma y’inzu yawe imvura iheze. Wokora iki ?',
    optionsFr: [
      'Éloigner la famille, prévenir les responsables locaux et signaler le danger dans TURI SAFE BURUNDI.',
      'Creuser dans la fissure pour voir sa profondeur.',
      'Ignorer la fissure jusqu’à la prochaine saison sèche.',
    ],
    optionsRn: [
      'Kwigiza kure umuryango, kumenyesha abajejwe intwaro no kubimenyesha muri TURI SAFE BURUNDI.',
      'Kwimba muri uwo mugaga kugira urabe ko ari muremure.',
      'Kuvyihoza gushika mu ci.',
    ],
    correctIndex: 0,
    explanationFr: 'Une fissure dans le sol est un signe d’alerte précoce de glissement de terrain. Mettre sa famille à l’abri et signaler le danger sauve des vies.',
    explanationRn: 'Umugaga mu butaka ni ikimenyetso c’uko umusozi ushobora guhomvoka. Gukingira umuryango no kubimenyesha bikiza ubuzima.',
  ),
];
