import '../models/lesson.dart';
import 'spanish_advanced.dart';
import 'spanish_foundation.dart';
import 'spanish_mastery.dart';

/// Courses registry. Spanish is the launch pair (English → Spanish).
/// Other languages exist as cards but their lessons fill in once the
/// curriculum spine is authored for each target.
List<LanguageCourse> kCourses = [
  LanguageCourse(
    code: 'es',
    name: 'Spanish',
    nativeName: 'Español',
    flagEmoji: '🇪🇸',
    tagline: 'Real sentences in your first session.',
    lessons: [
      ...kSpanishFoundation,
      ...kSpanishAdvanced,
      ...kSpanishMastery,
    ],
  ),
  const LanguageCourse(
    code: 'fr',
    name: 'French',
    nativeName: 'Français',
    flagEmoji: '🇫🇷',
    tagline: 'The most musical language in the world. Made simple.',
    lessons: [],
  ),
  const LanguageCourse(
    code: 'it',
    name: 'Italian',
    nativeName: 'Italiano',
    flagEmoji: '🇮🇹',
    tagline: 'Sing your way through Rome by hour six.',
    lessons: [],
  ),
  const LanguageCourse(
    code: 'de',
    name: 'German',
    nativeName: 'Deutsch',
    flagEmoji: '🇩🇪',
    tagline: 'Logical, powerful, and closer to English than you think.',
    lessons: [],
  ),
  const LanguageCourse(
    code: 'pt',
    name: 'Portuguese',
    nativeName: 'Português',
    flagEmoji: '🇧🇷',
    tagline: 'Brazil-flavoured. Warm, rhythmic, alive.',
    lessons: [],
  ),
  const LanguageCourse(
    code: 'ja',
    name: 'Japanese',
    nativeName: '日本語',
    flagEmoji: '🇯🇵',
    tagline: 'Speak before you read a single character.',
    lessons: [],
  ),
  const LanguageCourse(
    code: 'zh',
    name: 'Mandarin',
    nativeName: '中文',
    flagEmoji: '🇨🇳',
    tagline: 'Tones unlocked. One billion new conversations.',
    lessons: [],
  ),
  const LanguageCourse(
    code: 'ar',
    name: 'Arabic',
    nativeName: 'العربية',
    flagEmoji: '🇸🇦',
    tagline: 'The language of poetry. Spoken from day one.',
    lessons: [],
  ),
];
