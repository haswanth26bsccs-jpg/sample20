class SafetyScenario {
  final String id;
  final String title;
  final String summary;
  final List<String> steps;

  const SafetyScenario({
    required this.id,
    required this.title,
    required this.summary,
    required this.steps,
  });
}

const List<SafetyScenario> bundledSafetyScenarios = [
  SafetyScenario(
    id: 'house',
    title: 'Snake Inside a House',
    summary: 'Keep people and pets out of the room and call an authorized rescuer.',
    steps: [
      'Remain calm and move everyone, especially children and pets, out of the room.',
      'Close the door if safe to do so and place a rolled towel under the gap.',
      'Watch from a safe distance or through a window without blocking its exit.',
      'Never attempt to catch, trap, or kill the snake.',
      'Contact an authorized wildlife rescuer or local forest helpline.',
    ],
  ),
  SafetyScenario(
    id: 'garden',
    title: 'Snake in a Garden',
    summary: 'Give the snake space to move away on its own.',
    steps: [
      'Step back slowly to at least 3 meters away.',
      'Bring children and pets indoors immediately.',
      'Do not spray water, throw objects, or poke at the snake.',
      'If it remains near doorways or walkways, contact a rescuer.',
    ],
  ),
  SafetyScenario(
    id: 'children',
    title: 'Snake Near Children',
    summary: 'Prioritize calm, immediate supervision and distance.',
    steps: [
      'Calmly instruct children to freeze, then step back slowly toward you.',
      'Do not run or scream in a way that startles children toward the snake.',
      'Move all children indoors and keep the area clear.',
      'Contact an authorized rescuer if the snake remains near play areas.',
    ],
  ),
  SafetyScenario(
    id: 'pets',
    title: 'Snake Near Pets',
    summary: 'Recall or leash pets safely without reaching near the snake.',
    steps: [
      'Call pets away from the area without stepping between the pet and the snake.',
      'Secure pets indoors immediately.',
      'If you suspect a pet was bitten, contact a veterinarian urgently.',
    ],
  ),
  SafetyScenario(
    id: 'walking',
    title: 'Encounter While Walking',
    summary: 'Pause, step back, and let the snake pass.',
    steps: [
      'Stop moving and locate the snake clearly.',
      'Step back slowly along the path you came from.',
      'Use a flashlight at night and wear closed shoes in tall grass.',
    ],
  ),
  SafetyScenario(
    id: 'agriculture',
    title: 'Agricultural Land',
    summary: 'Avoid concealed burrows, bunds, and tall grass without protection.',
    steps: [
      'Wear protective boots and carry a torch during dawn, dusk, and night work.',
      'Never reach blindly into holes, grain sacks, or haystack piles.',
      'Keep emergency number 112 and nearest hospital route saved offline.',
    ],
  ),
  SafetyScenario(
    id: 'garage',
    title: 'Garage or Storage Area',
    summary: 'Do not reach behind clutter; keep exits clear.',
    steps: [
      'Back out slowly and keep the outer door open if safe.',
      'Do not lift boxes, tarps, or stored equipment with bare hands.',
      'Contact an authorized rescuer if the snake does not leave.',
    ],
  ),
];
