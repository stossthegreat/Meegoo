import 'package:flutter/material.dart';

import '../theme/tokens.dart';

/// Terms of Service and Privacy Policy. Two views over the same scaffold.
///
/// The text below is a plain-language draft tuned to meego's actual data
/// flow (microphone audio, persona prompts, streak data, payments). It
/// should be reviewed by counsel before public launch — but it's a real,
/// app-specific draft, not lorem ipsum.
class LegalScreen extends StatelessWidget {
  const LegalScreen.terms({super.key})
      : title = 'Terms of Service',
        sections = _kTerms,
        lastUpdated = 'April 28, 2026';

  const LegalScreen.privacy({super.key})
      : title = 'Privacy Policy',
        sections = _kPrivacy,
        lastUpdated = 'April 28, 2026';

  final String title;
  // ignore: library_private_types_in_public_api
  final List<_Section> sections;
  final String lastUpdated;

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: AppColors.canvas,
      appBar: AppBar(
        title: Text(title, style: t.titleLarge),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: t.displaySmall?.copyWith(height: 1.05)),
            const SizedBox(height: 8),
            Text('Last updated: $lastUpdated',
                style: t.bodySmall?.copyWith(color: AppColors.mute)),
            const SizedBox(height: 24),
            ...sections.map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(s.heading, style: t.titleLarge),
                      const SizedBox(height: 10),
                      Text(s.body, style: t.bodyLarge),
                    ],
                  ),
                )),
          ],
        ),
      ),
    );
  }
}

class _Section {
  const _Section(this.heading, this.body);
  final String heading;
  final String body;
}

const List<_Section> _kTerms = [
  _Section(
    'Welcome',
    "These terms describe your agreement with meego when you use our app. "
        "Please read them. By using meego you accept these terms. If you "
        "don't accept them, please don't use the app — there will be no "
        "hard feelings.",
  ),
  _Section(
    'Your account',
    "meego stores a profile on your device that includes your name, the "
        "language you're learning, your progress, your streak, and your "
        "teacher persona settings. You're responsible for keeping your "
        "device secure. If you uninstall the app this profile is removed; "
        "we don't keep a server-side copy unless you've explicitly signed "
        "in to a synced account in a future release.",
  ),
  _Section(
    'What we provide',
    "meego is a voice-first language-learning experience inspired by the "
        "Michel Thomas teaching method. Lessons run live with an AI "
        "teacher (\"Marco\" by default — fully reconfigurable in Settings). "
        "We strive to give you the best speaking outcomes any app on Earth "
        "can deliver, but we don't guarantee fluency by any specific date. "
        "Language is your work; we're the room you do it in.",
  ),
  _Section(
    'Subscriptions and payments',
    "meego Pro is a paid subscription billed through the Apple App Store "
        "(iOS) or Google Play (Android). Subscriptions auto-renew until "
        "cancelled. Cancellation is managed in your Apple ID or Google "
        "account, not in the app. We don't store credit-card details — "
        "Apple and Google handle those.\n\nFree trials, where offered, "
        "convert to paid subscriptions automatically unless cancelled at "
        "least 24 hours before the trial ends. Refunds follow the App "
        "Store and Play Store policies.",
  ),
  _Section(
    'Acceptable use',
    "Don't try to break the app, reverse-engineer it, scrape its content, "
        "or use it to harass anyone. The teacher persona feature lets you "
        "describe your dream teacher in plain English — please keep those "
        "descriptions reasonable. We may filter or refuse personas that "
        "are designed to produce hateful, sexual, or self-harm content.",
  ),
  _Section(
    'Content ownership',
    "Lesson curriculum, the Marco character, the meego mascot, the app "
        "designs, and all source-language and target-language materials we "
        "ship are owned by meego or our licensors. Personas you write are "
        "yours — we don't claim them, but we do need permission to run "
        "them through the teacher engine and to keep them associated with "
        "your local profile.",
  ),
  _Section(
    'AI and lesson accuracy',
    "Lessons are partly authored and partly generated live by AI. We "
        "audit every authored beat against our pedagogy rules and we "
        "constrain the AI tightly, but it's still software — it can "
        "occasionally say something off-pattern. If something feels wrong, "
        "tell us and we'll fix it. Don't rely on meego for high-stakes "
        "translation in legal, medical, or safety contexts.",
  ),
  _Section(
    'Liability',
    "meego is provided \"as is\" without warranties. To the maximum extent "
        "the law allows, our liability for any claim related to the app "
        "is limited to the amount you paid us in the prior twelve months.",
  ),
  _Section(
    'Changes to these terms',
    "We may update these terms when the app changes. We'll show you the "
        "new version inside the app. Continuing to use meego after an "
        "update means you accept the changes.",
  ),
  _Section(
    'Contact',
    "Questions, complaints, or feature requests: legal@meego.app. We read "
        "everything.",
  ),
];

const List<_Section> _kPrivacy = [
  _Section(
    'Plain-language summary',
    "We collect the smallest amount of personal data we can to run a "
        "learning app well. We do not sell any of it. We do not share it "
        "with advertisers. Voice audio you record is processed for the "
        "purpose of teaching you Spanish — and nothing else.",
  ),
  _Section(
    'What we collect',
    "On your device: your name, language choices, lesson progress, "
        "streak history, and your teacher persona text. This stays on your "
        "device unless you sign in to a synced account.\n\nDuring a "
        "lesson: short snippets of microphone audio that we transcribe and "
        "grade. The transcript and the grade go into the teacher's working "
        "memory for the session. Audio is not retained beyond the session "
        "unless you opt in to model improvement.\n\nFor billing: Apple or "
        "Google sends us a subscription receipt so we can unlock Pro on "
        "your device. We never see your card number.",
  ),
  _Section(
    'What we never collect',
    "We never collect contacts, your photo library, your location beyond "
        "an approximate country (for store availability), your calendar, "
        "or anything else outside the app.",
  ),
  _Section(
    'How voice data is used',
    "When you speak, the audio is sent securely to our speech-recognition "
        "service to convert it to text. The text goes to our language "
        "model so the teacher can respond. Once the lesson ends, audio is "
        "discarded. We retain only the transcript-level summary your "
        "teacher needs to remember your weak spots.",
  ),
  _Section(
    'Children',
    "meego is intended for users 13 and older. If you're under 13, please "
        "don't use the app. If we discover an account belongs to someone "
        "under 13 we'll delete it.",
  ),
  _Section(
    'Your rights',
    "You can ask us, at any time, to (1) tell you what data we have about "
        "you, (2) correct or delete it, or (3) export it. Email "
        "privacy@meego.app and we'll handle it within 30 days.\n\n"
        "You can also delete your local data right now by uninstalling "
        "the app — that wipes everything stored on your device.",
  ),
  _Section(
    'Service providers',
    "meego uses trusted third parties to run parts of the app:\n"
        "  • Apple App Store / Google Play — billing\n"
        "  • A speech-recognition vendor — short audio → text\n"
        "  • A language-model vendor — text in / text out for the teacher\n"
        "  • A voice-synthesis vendor — text → Marco's voice\n"
        "Each is bound by contract not to use your data for any purpose "
        "other than running meego.",
  ),
  _Section(
    'Where data is processed',
    "Most processing happens in the United States. If you use meego from "
        "outside the US, your data crosses borders. We rely on standard "
        "contractual clauses to keep that transfer lawful.",
  ),
  _Section(
    'Changes to this policy',
    "We'll show you any meaningful change to this policy inside the app "
        "before it takes effect.",
  ),
  _Section(
    'Contact',
    "privacy@meego.app — for any privacy question or request. We read "
        "everything.",
  ),
];
