import '../../models/models.dart';

const List<String> bundledDailySafetyTips = [
  'Use a torch when walking outdoors after dusk—many medically significant snakes are nocturnal.',
  'Never reach blindly into tall grass, woodpiles, or rodent burrows.',
  'Keep yards clear of unnecessary clutter and seal gaps under exterior doors.',
  'Snakes control agricultural rodent pests—never kill a snake; call an authorized rescuer.',
  'If bitten, call 112 and go to the nearest hospital immediately without waiting for symptoms.',
];

const List<QuizQuestion> bundledQuizQuestions = [
  QuizQuestion(
    id: 'q1',
    question: 'What is the safest immediate action when you see a snake indoors?',
    options: [
      'Move people and pets out of the room and call an authorized rescuer',
      'Try to catch it with a broom and bucket',
      'Move closer to take a clear close-up photo',
      'Pour water on it to force it out',
    ],
    correctIndex: 0,
    explanation:
        'Keeping everyone at a safe distance and contacting an authorized wildlife rescuer prevents bites and protects the animal.',
  ),
  QuizQuestion(
    id: 'q2',
    question: 'Which action should NEVER be done after a suspected snakebite?',
    options: [
      'Calling emergency services (112) immediately',
      'Keeping the bitten limb still and immobilized',
      'Cutting the wound or applying a tight tourniquet',
      'Removing tight rings before swelling starts',
    ],
    correctIndex: 2,
    explanation:
        'WHO guidelines warn against cutting, sucking venom, or applying tight tourniquets, which worsen tissue damage.',
  ),
  QuizQuestion(
    id: 'q3',
    question: 'Can head shape or eye pupil shape reliably tell if a snake is venomous?',
    options: [
      'Yes, triangular heads always mean venomous',
      'No—many harmless snakes mimic venomous ones and vice versa',
      'Yes, round pupils always mean harmless',
      'Yes, bright colors always mean safe',
    ],
    correctIndex: 1,
    explanation:
        'Visual shortcuts like head or pupil shape are unreliable and dangerous. Treat every wild snake with caution.',
  ),
  QuizQuestion(
    id: 'q4',
    question: 'Why are snakes important to ecosystems and agriculture?',
    options: [
      'They help control rodent populations naturally',
      'They pollinate crops directly',
      'They have no ecological role',
      'They only live in deep forests',
    ],
    correctIndex: 0,
    explanation:
        'Many snakes, such as rat snakes, naturally regulate rodent populations that damage crops and spread disease.',
  ),
];
