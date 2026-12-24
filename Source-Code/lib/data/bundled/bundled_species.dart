import '../../models/models.dart';

/// Verified offline encyclopedia of commonly encountered Indian snake species.
/// Sources: WHO Snakebite Guidelines, Reptile Database, Wildlife Institute of India.
const List<SnakeSpecies> bundledSpeciesList = [
  SnakeSpecies(
    id: 'indian_cobra',
    commonName: 'Indian Cobra',
    scientificName: 'Naja naja',
    regionalNames: ['Nalla Pambu (Tamil)', 'Nag (Hindi)'],
    venomClassification: VenomClassification.medicallySignificantVenomous,
    description:
        'A medically significant neurotoxic elapid widely distributed across the Indian subcontinent.',
    habitat: 'Agricultural fields, scrubland, forests, and near human settlements.',
    distribution: 'Throughout India (except high Himalayan elevations and Andaman & Nicobar).',
    behaviour: 'Primarily active at dusk and night; raises hood defensively when threatened.',
    safetyRecommendations:
        'Maintain at least 3 meters distance. Keep children and pets indoors and contact an authorized wildlife rescuer.',
    sources: ['WHO Snakebite Envenoming Guidelines', 'The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'common_krait',
    commonName: 'Common Krait',
    scientificName: 'Bungarus caeruleus',
    regionalNames: ['Kattu Viriyan (Tamil)', 'Karait (Hindi)'],
    venomClassification: VenomClassification.medicallySignificantVenomous,
    description:
        'A nocturnal, highly venomous elapid responsible for many painless night-time bites.',
    habitat: 'Grasslands, farmland, rodent burrows, and occasionally inside rural homes.',
    distribution: 'Widespread across peninsular and northern India.',
    behaviour: 'Docile during the day but active and defensive at night.',
    safetyRecommendations:
        'Sleep on raised beds with tucked mosquito nets in endemic areas. Never reach into dark spaces; seek immediate hospital care for any suspected bite.',
    sources: ['WHO Snakebite Envenoming Guidelines', 'NCDC India'],
  ),
  SnakeSpecies(
    id: 'russells_viper',
    commonName: "Russell's Viper",
    scientificName: 'Daboia russelii',
    regionalNames: ['Kannadi Viriyan (Tamil)', 'Daboia (Hindi)'],
    venomClassification: VenomClassification.medicallySignificantVenomous,
    description:
        'A heavy-bodied, medically significant viper with potent hemotoxic and cytotoxic venom.',
    habitat: 'Open grasslands, farmland, scrub, and rocky terrain.',
    distribution: 'Throughout mainland India.',
    behaviour: 'Ambush predator; produces a loud hiss when disturbed and strikes rapidly.',
    safetyRecommendations:
        'Wear sturdy boots and use a torch at night. Never attempt to move or kill it.',
    sources: ['WHO Snakebite Envenoming Guidelines', 'NCDC India'],
  ),
  SnakeSpecies(
    id: 'saw_scaled_viper',
    commonName: 'Saw-scaled Viper',
    scientificName: 'Echis carinatus',
    regionalNames: ['Suruttai Pambu (Tamil)', 'Phoorsa (Hindi)'],
    venomClassification: VenomClassification.medicallySignificantVenomous,
    description:
        'A small but medically significant viper that rubs its keeled scales together to produce a warning rasp.',
    habitat: 'Dry rocky regions, scrublands, sandy areas, and agricultural edges.',
    distribution: 'Widespread in arid and semi-arid regions of India.',
    behaviour: 'Active at dusk and night; quick to strike if stepped on or cornered.',
    safetyRecommendations:
        'Use footwear and lighting outdoors at night. Seek immediate hospital care if bitten.',
    sources: ['WHO Snakebite Envenoming Guidelines', 'The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'king_cobra',
    commonName: 'King Cobra',
    scientificName: 'Ophiophagus hannah',
    regionalNames: ['Raaja Naagam (Tamil)', 'Nagraj (Hindi)'],
    venomClassification: VenomClassification.medicallySignificantVenomous,
    description:
        'The largest venomous snake in the world, preying primarily on other snakes.',
    habitat: 'Dense rainforests, bamboo thickets, and Western Ghats / Northeast India.',
    distribution: 'Western Ghats, Northeast India, Odisha, and parts of Uttarakhand.',
    behaviour: 'Generally shy and avoids humans unless cornered or guarding a nest.',
    safetyRecommendations:
        'Keep far away and alert state forest department wildlife authorities immediately.',
    sources: ['Wildlife Institute of India', 'The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'banded_krait',
    commonName: 'Banded Krait',
    scientificName: 'Bungarus fasciatus',
    regionalNames: ['Pattai Viriyan (Tamil)', 'Ahiraj (Hindi)'],
    venomClassification: VenomClassification.medicallySignificantVenomous,
    description:
        'A large nocturnal elapid with alternating dark and yellow bands.',
    habitat: 'Moist forests, wetlands, and agricultural fields near water.',
    distribution: 'Eastern and Northeastern India.',
    behaviour: 'Nocturnal and sluggish by day, but venom is medically significant.',
    safetyRecommendations:
        'Do not approach or handle even if it appears calm. Contact local forest authorities.',
    sources: ['The Reptile Database', 'NCDC India'],
  ),
  SnakeSpecies(
    id: 'indian_pit_viper',
    commonName: 'Malabar Pit Viper',
    scientificName: 'Craspedocephalus malabaricus',
    regionalNames: ['Malabar Kuzhi Viriyan (Tamil)'],
    venomClassification: VenomClassification.medicallySignificantVenomous,
    description:
        'An arboreal and terrestrial pit viper endemic to the Western Ghats.',
    habitat: 'Humid forests, plantations, and streamside vegetation.',
    distribution: 'Western Ghats of Kerala, Karnataka, Tamil Nadu, Goa, and Maharashtra.',
    behaviour: 'Ambush predator often resting on low branches or rocks.',
    safetyRecommendations:
        'Watch carefully when walking through plantation foliage and never handle.',
    sources: ['The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'indian_rat_snake',
    commonName: 'Indian Rat Snake',
    scientificName: 'Ptyas mucosa',
    regionalNames: ['Saarai Pambu (Tamil)', 'Dhaman (Hindi)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A fast-moving, non-venomous colubrid that plays a vital role in rodent control.',
    habitat: 'Farmland, gardens, urban fringes, and wetlands.',
    distribution: 'Throughout India.',
    behaviour: 'Diurnal and swift; flees rapidly when approached.',
    safetyRecommendations:
        'Leave undisturbed or allow it to exit safely. Never attempt to catch or kill.',
    sources: ['The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'common_sand_boa',
    commonName: 'Common Sand Boa',
    scientificName: 'Eryx conicus',
    regionalNames: ['Mannuli Pambu (Tamil)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A stout, non-venomous burrowing boa often mistaken for a viper.',
    habitat: 'Sandy soils, scrubland, and agricultural fields.',
    distribution: 'Widespread across mainland India.',
    behaviour: 'Nocturnal burrower; feeds on rodents and small vertebrates.',
    safetyRecommendations:
        'Because it can be confused with venomous vipers, keep distance and call a rescuer.',
    sources: ['The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'indian_rock_python',
    commonName: 'Indian Rock Python',
    scientificName: 'Python molurus',
    regionalNames: ['Malai Pambu (Tamil)', 'Ajgar (Hindi)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A large non-venomous constrictor protected under Indian wildlife law.',
    habitat: 'Forests, rocky hills, wetlands, and scrubland.',
    distribution: 'Across mainland India.',
    behaviour: 'Slow-moving constrictor; can deliver a painful mechanical bite if provoked.',
    safetyRecommendations:
        'Keep people and pets away and notify the Forest Department for safe relocation.',
    sources: ['Wildlife Protection Act 1972 (India)', 'The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'checkered_keelback',
    commonName: 'Checkered Keelback',
    scientificName: 'Fowlea piscator',
    regionalNames: ['Thanni Pambu (Tamil)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A common semi-aquatic non-venomous snake found near freshwater bodies.',
    habitat: 'Ponds, paddy fields, canals, and streams.',
    distribution: 'Throughout India.',
    behaviour: 'Active day and night; flattens neck defensively when cornered.',
    safetyRecommendations:
        'Keep distance; defensive posture can look intimidating even though non-venomous.',
    sources: ['The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'common_wolf_snake',
    commonName: 'Common Wolf Snake',
    scientificName: 'Lycodon aulicus',
    regionalNames: ['Suvar Pambu (Tamil)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A small nocturnal non-venomous snake frequently confused with the Common Krait.',
    habitat: 'Gardens, stone walls, and residential premises.',
    distribution: 'Throughout India.',
    behaviour: 'Nocturnal climber feeding on geckos and skinks.',
    safetyRecommendations:
        'Do not attempt to distinguish it from a krait up close; treat unknown banded snakes with caution.',
    sources: ['The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'red_sand_boa',
    commonName: 'Red Sand Boa',
    scientificName: 'Eryx johnii',
    regionalNames: ['Iru Thalai Mannuli (Tamil)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A harmless burrowing boa with a blunt tail, protected against illegal wildlife trade.',
    habitat: 'Dry plains, sandy scrub, and farmland.',
    distribution: 'Dry and semi-arid regions of India.',
    behaviour: 'Nocturnal and docile; hides underground during the day.',
    safetyRecommendations:
        'Protected species—leave undisturbed and report illegal trade to wildlife authorities.',
    sources: ['Wildlife Protection Act 1972 (India)', 'The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'common_trinket_snake',
    commonName: 'Common Trinket Snake',
    scientificName: 'Coelognathus helena',
    regionalNames: ['Kaatu Pambu (Tamil)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A slender, non-venomous colubrid that helps control household rodents.',
    habitat: 'Forest edges, gardens, and rural outbuildings.',
    distribution: 'Throughout mainland India.',
    behaviour: 'Diurnal and crepuscular; coils into an S-shape when threatened.',
    safetyRecommendations:
        'Give it space to move away or call a local rescuer if indoors.',
    sources: ['The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'common_kukri_snake',
    commonName: 'Common Kukri Snake',
    scientificName: 'Oligodon arnensis',
    regionalNames: ['Vellai Pambu (Tamil)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A small non-venomous snake named for its curved rear teeth adapted for eating eggs.',
    habitat: 'Gardens, leaf litter, and residential yards.',
    distribution: 'Throughout mainland India.',
    behaviour: 'Mostly nocturnal and secretive.',
    safetyRecommendations:
        'Observe from a safe distance; never handle wild snakes.',
    sources: ['The Reptile Database'],
  ),
  SnakeSpecies(
    id: 'brahminy_blind_snake',
    commonName: 'Brahminy Blind Snake',
    scientificName: 'Indotyphlops braminus',
    regionalNames: ['Sevvi Pambu (Tamil)'],
    venomClassification: VenomClassification.nonVenomous,
    description:
        'A tiny, worm-like non-venomous burrowing snake that feeds on ant and termite larvae.',
    habitat: 'Moist soil, flowerpots, leaf litter, and gardens.',
    distribution: 'Throughout India.',
    behaviour: 'Fossorial and harmless; often mistaken for an earthworm.',
    safetyRecommendations:
        'Harmless to humans; leave in garden soil where it benefits ecosystems.',
    sources: ['The Reptile Database'],
  ),
];
