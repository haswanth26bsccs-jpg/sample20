/// Centralized English ('en') and Tamil ('ta') translations.
/// Note: Tamil medical and first-aid translations require professional medical
/// review before public production deployment.
class AppStrings {
  final String localeCode;
  const AppStrings(this.localeCode);

  bool get isTamil => localeCode == 'ta';

  String get appTitle => 'SnakeSafe';
  String get tagline => isTamil
      ? 'அடையாளம் காண்க. பாதுகாப்பாக இருங்கள். வனவிலங்கைப் பாதுகாப்போம்.'
      : 'Identify. Stay Safe. Protect Wildlife.';

  String get home => isTamil ? 'முகப்பு' : 'Home';
  String get identify => isTamil ? 'அடையாளம்' : 'Identify';
  String get encyclopedia => isTamil ? 'கலைக்களஞ்சியம்' : 'Encyclopedia';
  String get rescue => isTamil ? 'மீட்பு' : 'Rescue';
  String get profile => isTamil ? 'சுயவிவரம்' : 'Profile';

  String get emergencyAssistance =>
      isTamil ? 'அவசர உதவி (112)' : 'Emergency Assistance (112)';
  String get snakebiteFirstAid =>
      isTamil ? 'பாம்புக்கடி முதலுதவி' : 'Snakebite First Aid';
  String get encounterSafety =>
      isTamil ? 'பாம்பு சந்திப்பு பாதுகாப்பு' : 'Encounter Safety';
  String get findRescuer =>
      isTamil ? 'பாம்பு மீட்பரைக் கண்டறி' : 'Find a Snake Rescuer';
  String get identifySnake =>
      isTamil ? 'பாம்பை அடையாளம் காண்க' : 'Identify a Snake';
  String get settings => isTamil ? 'அமைப்புகள்' : 'Settings';
  String get language => isTamil ? 'மொழி' : 'Language';
  String get offlineAvailable =>
      isTamil ? 'ஆஃப்லைனில் கிடைக்கும்' : 'Available Offline';
}
