/**
 * Traductions des produits de démonstration Bio-savane (db/sql/20261215-01-produits-demonstration.sql).
 * Clé : le texte français exact (nom, description courte ou paragraphe). Un produit modifié dans l'admin
 * n'a plus de correspondance : il s'affiche alors en français (ou avec le texte italien saisi).
 */
import { SUPPLIER_TEXTS } from "./supplier-products";

type Pair = { en: string; it: string };

export const DEMO_TEXTS: Record<string, Pair> = {
  // Noms
  "Miel de mangrove": { en: "Mangrove honey", it: "Miele di mangrovia" },
  "Fonio précuit": { en: "Pre-cooked fonio", it: "Fonio precotto" },
  "Couscous de mil": { en: "Millet couscous", it: "Cuscus di miglio" },
  "Mangues Kent bio": { en: "Organic Kent mangoes", it: "Mango Kent bio" },
  "Panier de légumes": { en: "Organic vegetable basket", it: "Cesto di verdure bio" },
  "Huile de baobab": { en: "Baobab oil", it: "Olio di baobab" },
  "Beurre de karité pur": { en: "Pure shea butter", it: "Burro di karité puro" },
  "Huile de coco vierge": { en: "Virgin coconut oil", it: "Olio di cocco vergine" },
  "Jus de bouye": { en: "Bouye (baobab fruit) juice", it: "Succo di bouye (frutto del baobab)" },
  "Jus de bissap": { en: "Bissap juice", it: "Succo di bissap" },
  "Jus de gingembre": { en: "Ginger juice", it: "Succo di zenzero" },
  "Kinkéliba": { en: "Kinkeliba", it: "Kinkéliba" },
  "Feuilles de moringa": { en: "Moringa leaves", it: "Foglie di moringa" },
  "Savon noir au karité": { en: "Black soap with shea", it: "Sapone nero al karité" },
  "Savon au curcuma": { en: "Turmeric soap", it: "Sapone alla curcuma" },
  "Baume karité baobab": { en: "Shea and baobab balm", it: "Balsamo karité e baobab" },
  "Poudre de baobab": { en: "Baobab powder", it: "Polvere di baobab" },
  "Poudre de moringa": { en: "Moringa powder", it: "Polvere di moringa" },
  "Spiruline locale": { en: "Local spirulina", it: "Spirulina locale" },

  // Descriptions courtes
  "Baume nourrissant pour les peaux sèches.": { en: "Nourishing balm for dry skin.", it: "Balsamo nutriente per pelli secche." },
  "Karité brut, non raffiné, pour la peau et les cheveux.": { en: "Raw, unrefined shea for skin and hair.", it: "Karité grezzo, non raffinato, per pelle e capelli." },
  "Thiéré de mil roulé à la main.": { en: "Hand-rolled millet thiéré.", it: "Thiéré di miglio rullato a mano." },
  "Feuilles séchées, en tisane ou en cuisine.": { en: "Dried leaves, for tea or cooking.", it: "Foglie essiccate, in tisana o in cucina." },
  "Céréale ancestrale, sans gluten, prête en 5 minutes.": { en: "Ancient grain, gluten-free, ready in 5 minutes.", it: "Cereale ancestrale, senza glutine, pronto in 5 minuti." },
  "Pressée à froid, pour la peau et les cheveux.": { en: "Cold-pressed, for skin and hair.", it: "Spremuto a freddo, per pelle e capelli." },
  "Pour la cuisine et le soin.": { en: "For cooking and body care.", it: "Per la cucina e la cura del corpo." },
  "Fleurs d'hibiscus, peu sucré, sans colorant.": { en: "Hibiscus flowers, lightly sweetened, no colouring.", it: "Fiori di ibisco, poco zuccherato, senza coloranti." },
  "Pulpe de pain de singe, onctueux.": { en: "Baobab fruit pulp, smooth and creamy.", it: "Polpa di frutto del baobab, cremoso." },
  "Gingembre frais pressé, relevé et désaltérant.": { en: "Freshly pressed ginger, spicy and refreshing.", it: "Zenzero fresco spremuto, piccante e dissetante." },
  "Feuilles séchées pour la tisane du matin.": { en: "Dried leaves for the morning tea.", it: "Foglie essiccate per la tisana del mattino." },
  "Mangues Kent de Casamance, récoltées à maturité.": { en: "Kent mangoes from Casamance, picked ripe.", it: "Mango Kent della Casamance, raccolti maturi." },
  "Miel brut récolté dans les mangroves du Saloum.": { en: "Raw honey harvested in the Saloum mangroves.", it: "Miele grezzo raccolto nelle mangrovie del Saloum." },
  "Légumes de saison de nos maraîchers des Niayes.": { en: "Seasonal vegetables from our Niayes market gardeners.", it: "Verdure di stagione dei nostri orticoltori delle Niayes." },
  "Pulpe de pain de singe en poudre.": { en: "Powdered baobab fruit pulp.", it: "Polpa di frutto del baobab in polvere." },
  "Feuilles de moringa en poudre fine.": { en: "Finely powdered moringa leaves.", it: "Foglie di moringa in polvere fine." },
  "Savon doux au curcuma et au miel.": { en: "Gentle soap with turmeric and honey.", it: "Sapone delicato alla curcuma e al miele." },
  "Savon traditionnel saponifié à froid.": { en: "Traditional cold-process soap.", it: "Sapone tradizionale saponificato a freddo." },
  "Spiruline cultivée au Sénégal.": { en: "Spirulina grown in Senegal.", it: "Spirulina coltivata in Senegal." },

  // Descriptions longues
  "Baume fondant au karité et à l'huile de baobab, pour nourrir les peaux sèches, les mains et les talons.": {
    en: "A melting balm with shea and baobab oil, to nourish dry skin, hands and heels.",
    it: "Balsamo fondente al karité e all'olio di baobab, per nutrire pelli secche, mani e talloni.",
  },
  "Beurre de karité 100 % pur, extrait de façon artisanale par des coopératives de femmes. Il nourrit et protège la peau et les cheveux secs.": {
    en: "100% pure shea butter, extracted by hand by women's cooperatives. It nourishes and protects dry skin and hair.",
    it: "Burro di karité puro al 100 %, estratto in modo artigianale da cooperative di donne. Nutre e protegge pelle e capelli secchi.",
  },
  "Couscous de mil (thiéré) roulé et séché de façon traditionnelle, pour le thiéré au poulet ou le lakh.": {
    en: "Millet couscous (thiéré), rolled and dried the traditional way, for chicken thiéré or lakh.",
    it: "Cuscus di miglio (thiéré) rullato ed essiccato in modo tradizionale, per il thiéré al pollo o il lakh.",
  },
  "Feuilles de moringa séchées à basse température, à infuser ou à ajouter aux sauces et aux bouillies.": {
    en: "Moringa leaves dried at low temperature, to infuse or add to sauces and porridges.",
    it: "Foglie di moringa essiccate a bassa temperatura, da mettere in infusione o aggiungere a salse e pappe.",
  },
  "Le fonio, petite céréale cultivée depuis des millénaires en Afrique de l'Ouest, riche en fibres et naturellement sans gluten. Précuit à la vapeur, il se prépare en quelques minutes.": {
    en: "Fonio, a small grain grown in West Africa for thousands of years, is rich in fibre and naturally gluten-free. Steam pre-cooked, it is ready in a few minutes.",
    it: "Il fonio, piccolo cereale coltivato da millenni in Africa occidentale, ricco di fibre e naturalmente senza glutine. Precotto al vapore, si prepara in pochi minuti.",
  },
  "Huile vierge de graines de baobab, pressée à froid. Légère et nourrissante, elle convient au visage, au corps et aux pointes sèches.": {
    en: "Virgin oil from baobab seeds, cold-pressed. Light and nourishing, it suits the face, the body and dry hair ends.",
    it: "Olio vergine di semi di baobab, spremuto a freddo. Leggero e nutriente, è adatto a viso, corpo e punte secche.",
  },
  "Huile de coco vierge, extraite à froid de noix fraîches. En cuisine comme en soin pour la peau et les cheveux.": {
    en: "Virgin coconut oil, cold-extracted from fresh nuts. For cooking as well as for skin and hair care.",
    it: "Olio di cocco vergine, estratto a freddo da noci fresche. In cucina come nella cura di pelle e capelli.",
  },
  "Infusion de fleurs d'hibiscus séchées, légèrement sucrée et parfumée à la menthe. Sans colorant ni conservateur, à boire bien frais.": {
    en: "An infusion of dried hibiscus flowers, lightly sweetened and flavoured with mint. No colourings or preservatives; serve well chilled.",
    it: "Infuso di fiori di ibisco essiccati, leggermente zuccherato e aromatizzato alla menta. Senza coloranti né conservanti, da bere ben fresco.",
  },
  "Le jus de bouye, préparé avec la pulpe du fruit du baobab (pain de singe), est onctueux et naturellement riche en vitamine C.": {
    en: "Bouye juice, made with the pulp of the baobab fruit (monkey bread), is smooth and naturally rich in vitamin C.",
    it: "Il succo di bouye, preparato con la polpa del frutto del baobab (pane delle scimmie), è cremoso e naturalmente ricco di vitamina C.",
  },
  "Jus de gingembre frais pressé, citronné et légèrement sucré : piquant, désaltérant, à servir très frais.": {
    en: "Freshly pressed ginger juice with lemon, lightly sweetened: spicy and refreshing, to serve very cold.",
    it: "Succo di zenzero fresco spremuto, al limone e leggermente zuccherato: piccante, dissetante, da servire molto fresco.",
  },
  "Feuilles de kinkéliba récoltées et séchées à l'ombre, pour la tisane traditionnelle du petit-déjeuner.": {
    en: "Kinkeliba leaves harvested and dried in the shade, for the traditional breakfast tea.",
    it: "Foglie di kinkéliba raccolte ed essiccate all'ombra, per la tisana tradizionale della colazione.",
  },
  "Des mangues Kent juteuses et parfumées, cultivées sans pesticides de synthèse en Casamance et cueillies à maturité.": {
    en: "Juicy, fragrant Kent mangoes, grown without synthetic pesticides in Casamance and picked ripe.",
    it: "Mango Kent succosi e profumati, coltivati senza pesticidi di sintesi in Casamance e raccolti maturi.",
  },
  "Un miel ambré, doux et fleuri, récolté à la main par des apiculteurs du delta du Saloum. Non chauffé, non filtré : il garde toutes ses saveurs.": {
    en: "An amber, mild and floral honey, harvested by hand by beekeepers of the Saloum delta. Unheated and unfiltered, it keeps all its flavour.",
    it: "Un miele ambrato, dolce e floreale, raccolto a mano dagli apicoltori del delta del Saloum. Non riscaldato, non filtrato: conserva tutti i suoi sapori.",
  },
  "Un assortiment de légumes de saison (tomates, carottes, aubergines, oignons, salade…) cultivés en agriculture biologique dans la zone des Niayes.": {
    en: "An assortment of seasonal vegetables (tomatoes, carrots, aubergines, onions, lettuce…) grown organically in the Niayes area.",
    it: "Un assortimento di verdure di stagione (pomodori, carote, melanzane, cipolle, insalata…) coltivate in agricoltura biologica nella zona delle Niayes.",
  },
  "Pulpe du fruit du baobab séchée et réduite en poudre, à ajouter aux jus, yaourts et bouillies.": {
    en: "Dried baobab fruit pulp ground into powder, to add to juices, yoghurts and porridges.",
    it: "Polpa del frutto del baobab essiccata e ridotta in polvere, da aggiungere a succhi, yogurt e pappe.",
  },
  "Feuilles de moringa séchées et finement moulues, à mélanger aux plats, jus et smoothies.": {
    en: "Dried and finely ground moringa leaves, to mix into dishes, juices and smoothies.",
    it: "Foglie di moringa essiccate e finemente macinate, da mescolare a piatti, succhi e frullati.",
  },
  "Savon artisanal au curcuma et au miel, pour une peau nette et éclatante.": {
    en: "Handmade soap with turmeric and honey, for clear, radiant skin.",
    it: "Sapone artigianale alla curcuma e al miele, per una pelle pulita e luminosa.",
  },
  "Savon noir traditionnel au beurre de karité, saponifié à froid. Doux pour le visage et le corps.": {
    en: "Traditional black soap with shea butter, cold-processed. Gentle on face and body.",
    it: "Sapone nero tradizionale al burro di karité, saponificato a freddo. Delicato per viso e corpo.",
  },
  "Spiruline cultivée au Sénégal, séchée à basse température. À intégrer à l'alimentation.": {
    en: "Spirulina grown in Senegal, dried at low temperature. To add to your meals.",
    it: "Spirulina coltivata in Senegal, essiccata a bassa temperatura. Da integrare nell'alimentazione.",
  },
};

/** Texte de démonstration traduit, ou undefined si le texte n'en fait pas partie. */
export function demoText(text: string, locale: "en" | "it"): string | undefined {
  return DEMO_TEXTS[text]?.[locale] ?? SUPPLIER_TEXTS[text]?.[locale];
}
