/// Lesson content model. Voice-first, Michel Thomas-inspired pedagogy.
///
/// Each lesson is a sequence of "beats" the teacher walks the learner through.
/// A beat may introduce a concept, ask the learner to build a sentence, or
/// reveal the answer. The progression is *additive*: every beat reuses pieces
/// from the previous beats, so the learner constructs full sentences from
/// hour one without ever memorizing vocab lists.
///
/// We honour the original three-in-the-room classroom: the teacher (Marco),
/// two AI study-buddies (Alex and Sam) who model the struggle, and the user
/// as the third seat. Each beat carries a `speaker` so the player UI can
/// render Alex's confident attempt vs Sam's stumble vs Marco's correction.
enum BeatKind {
  /// Teacher introduces an idea or rule.
  teach,

  /// Teacher asks the learner to say something. Voice-first prompt.
  prompt,

  /// Teacher reveals the target sentence.
  reveal,

  /// A short pause / breath beat between sections.
  pause,

  /// One of the AI study-buddies attempts a sentence. Models the struggle,
  /// tees up the teacher's response.
  studentAttempt,

  /// Teacher gently corrects a student's attempt. Re-frames the mistake
  /// without making it feel like failure.
  correction,
}

enum Speaker {
  teacher, // Marco
  alex,    // study-buddy A — the bolder one, often goes first
  sam,     // study-buddy B — the careful one, fumbles more, relatable
  you,     // the user, the third student in the room
}

extension SpeakerLabel on Speaker {
  String get label => switch (this) {
        Speaker.teacher => 'Marco',
        Speaker.alex => 'Alex',
        Speaker.sam => 'Sam',
        Speaker.you => 'You',
      };
}

class LessonBeat {
  const LessonBeat({
    required this.kind,
    required this.teacherSays,
    this.speaker = Speaker.teacher,
    this.englishCue,
    this.targetPhrase,
    this.targetIpa,
    this.note,
  });

  final BeatKind kind;
  final Speaker speaker;

  /// What the speaker says aloud. For [Speaker.teacher] this is Marco's
  /// narration; for [Speaker.alex] / [Speaker.sam] it's the study-buddy's
  /// attempt or thought.
  final String teacherSays;

  /// For prompts: the English meaning the learner should produce.
  final String? englishCue;

  /// For reveals/prompts: the correct target-language phrase.
  final String? targetPhrase;

  /// Optional rough pronunciation hint.
  final String? targetIpa;

  /// Optional teaching note that appears as small ghost text.
  final String? note;
}

/// The three tiers of a language course. Beginner → Intermediate → Advanced.
/// In MT terms: Foundation → Advanced → Mastery.
enum CourseTier { foundation, advanced, mastery }

extension CourseTierLabel on CourseTier {
  String get label => switch (this) {
        CourseTier.foundation => 'Foundation',
        CourseTier.advanced => 'Advanced',
        CourseTier.mastery => 'Mastery',
      };

  String get blurb => switch (this) {
        CourseTier.foundation =>
          "Speak from minute one. Through every major tense by hour eight.",
        CourseTier.advanced =>
          "The four hours that turn ‘I survive’ into ‘I belong’.",
        CourseTier.mastery =>
          "Idiom, register, region, native rhythm. The last 5%.",
      };
}

class Lesson {
  const Lesson({
    required this.id,
    required this.tier,
    required this.number,
    required this.title,
    required this.subtitle,
    required this.minutes,
    required this.objectives,
    required this.beats,
  });

  final String id;
  final CourseTier tier;
  final int number;
  final String title;
  final String subtitle;
  final int minutes;

  /// The concept-block spine for this lesson. Authored before any dialogue.
  /// Even if [beats] is empty (LLM-generated at runtime), the objectives
  /// are fixed so the LLM cannot drift off the curriculum.
  final List<String> objectives;

  /// Optional pre-authored beats. Empty => the runtime LLM generates the
  /// dialogue from [objectives] using the system-prompt template.
  final List<LessonBeat> beats;
}

class LanguageCourse {
  const LanguageCourse({
    required this.code,
    required this.name,
    required this.nativeName,
    required this.flagEmoji,
    required this.tagline,
    required this.lessons,
  });

  final String code;
  final String name;
  final String nativeName;
  final String flagEmoji;
  final String tagline;
  final List<Lesson> lessons;
}
