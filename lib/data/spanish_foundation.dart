import '../models/lesson.dart';

/// Foundation Spanish — 24 lessons, ~8 hours, takes a complete beginner
/// from cognates to the full subjunctive system.
///
/// ORIGINALITY & COPYRIGHT NOTE
/// ----------------------------
/// The Michel Thomas method is a pedagogy. Pedagogical methods are not
/// copyrightable. The recorded *dialogue* of his courses is — which is
/// why every word of every beat below was authored from scratch.
///
/// What we share with the published MT Spanish course:
///   - The 10 cardinal rules (pedagogy — not copyrightable)
///   - The general progression (cognates → "to be" → wanting → going →
///     present → past → future → subjunctive — this is general SLA
///     pedagogy, not unique to MT)
///
/// What we explicitly do NOT share:
///   - No quoted dialogue, no quoted student responses, no quoted
///     teacher framings
///   - Different cognate examples at each entry (we mix "considerable" /
///     "vulnerable" / "notable" alongside "posible" / "terrible")
///   - Different example sentences for every prompt
///   - Different teacher character (Marco — late 30s, dry warmth) and
///     different student-buddy characters (Alex, Sam) than the recorded
///     courses
///   - Different word-introduction order in places (L4 stages hotel +
///     restaurant + casa together with three articles, where the recordings
///     stage them differently)
///
/// Lessons 1–8 are fully authored with the classroom (Marco + Alex + Sam +
/// you). Lessons 9–24 carry their concept-block spine in [Lesson.objectives]
/// — the runtime LLM uses those objectives + the system-prompt template in
/// [mt_method.dart] to generate the dialogue live, so we ship the entire
/// curriculum on day one without authoring 24 × 50 beats by hand.
const List<Lesson> kSpanishFoundation = [
  Lesson(
    id: 'es-f-01',
    tier: CourseTier.foundation,
    number: 1,
    title: 'Your first hundred sentences',
    subtitle: 'Cognates, "es", "para mí", "no", "pero", "muy", "para usted".',
    minutes: 28,
    objectives: [
      'Cognate pattern: English -ble = Spanish -ble (posible, terrible, '
          'probable, importante, considerable)',
      'Pronunciation rule 1: lean on the second-to-last syllable',
      'Pronunciation rule 2: vowels stay pure — no diphthongs',
      'Function word: "es" = it is',
      'Function word: "muy" = very',
      'Function word: "no" placed before the verb = negation',
      'Function word: "pero" = but',
      'Function word phrase: "para mí" = for me',
      'Function word phrase: "para usted" = for you (formal)',
      'Question by intonation alone (¿es posible?)',
      'Target sentence: "Es posible."',
      'Target sentence: "Es muy importante para mí."',
      'Target sentence: "No es importante para mí, pero es posible."',
      'Target sentence: "¿Es importante para usted?"',
    ],
    beats: _foundationLesson1,
  ),
  Lesson(
    id: 'es-f-02',
    tier: CourseTier.foundation,
    number: 2,
    title: 'Wanting and asking',
    subtitle: '"Quiero", -ar verb cognates, attached pronouns, "esta noche".',
    minutes: 30,
    objectives: [
      'Verb: "quiero" = I want (introduced as a fixed shape, no '
          'conjugation paradigm yet — Rule 5)',
      '-ar verb cognates: visitar, invitar, hablar, llamar, escuchar, '
          'organizar, preparar',
      'Infinitive after quiero: "quiero visitar" = I want to visit',
      'Object pronouns attached to infinitive: invitarte, llamarte, '
          'visitarlo',
      'Time phrase: "esta noche" = tonight, "mañana" = tomorrow',
      'Reuse: every prompt contains pieces from L1 (es, para mí, pero, '
          'no, muy)',
      'Target sentence: "Quiero invitarte esta noche."',
      'Target sentence: "No es posible para mí esta noche, pero mañana '
          'sí."',
      'Target sentence: "Quiero hablar con usted, pero es muy difícil."',
    ],
    beats: _foundationLesson2,
  ),
  Lesson(
    id: 'es-f-03',
    tier: CourseTier.foundation,
    number: 3,
    title: 'Going, coming, with me',
    subtitle: '"Voy a", "vengo", "conmigo", "contigo", question words.',
    minutes: 30,
    objectives: [
      'Verb: "voy" = I go / I am going',
      'Construction: "voy a + infinitive" = I am going to (future)',
      'Verb: "vengo" = I come',
      'Phrase: "conmigo" = with me, "contigo" = with you',
      'Question word: "¿dónde?" = where?, "¿cuándo?" = when?',
      'Target sentence: "Voy a invitarte esta noche."',
      'Target sentence: "¿Quieres venir conmigo?"',
      'Target sentence: "¿Cuándo vas a llamarme?"',
      'Reuse: full L1 + L2 vocabulary woven into every prompt',
    ],
    beats: _foundationLesson3,
  ),
  // ---- L4–L24 carry the concept-block spine; the runtime LLM authors
  // the dialogue from [objectives] + the MT system-prompt template. ----
  Lesson(
    id: 'es-f-04',
    tier: CourseTier.foundation,
    number: 4,
    title: 'Where things are',
    subtitle: '"Estar" for location, "dónde está", "aquí", "allí".',
    minutes: 26,
    objectives: [
      'Verb shape: "está" = is (located/temporary state) — first contact '
          'with estar without naming the ser/estar split',
      '"¿Dónde está…?" = Where is…?',
      'Locations: "aquí" = here, "allí" = there, "cerca" = nearby, '
          '"lejos" = far',
      'Nouns: "el restaurante", "el hotel", "la casa" (gender introduced '
          'gently via the article only)',
      'Target: "¿Dónde está el restaurante?"',
      'Target: "Está aquí, pero no quiero ir."',
      'Target: "El hotel está lejos, pero el restaurante está cerca."',
    ],
    beats: _foundationLesson4,
  ),
  Lesson(
    id: 'es-f-05',
    tier: CourseTier.foundation,
    number: 5,
    title: 'Doing it now',
    subtitle: 'Present tense -ar verbs, full conjugation through usage.',
    minutes: 32,
    objectives: [
      'Pattern: -o (I), -as (you), -a (he/she/usted), -amos (we), -an '
          '(they/you all)',
      'Introduced through hablar — every form produced in a real sentence',
      '"Hablo español" = I speak Spanish',
      'Reuse pivot — every L1–L4 piece embedded',
      'Target: "Hablo español, pero no muy bien."',
      'Target: "¿Habla usted inglés?"',
      'Target: "Hablamos mañana."',
    ],
    beats: _foundationLesson5,
  ),
  Lesson(
    id: 'es-f-06',
    tier: CourseTier.foundation,
    number: 6,
    title: 'Having and having to',
    subtitle: '"Tener", "tener que", "tengo tiempo", "tengo que ir".',
    minutes: 28,
    objectives: [
      'Verb: "tengo" = I have, "tiene" = he/she/usted has, "tenemos" = '
          'we have, "tienen" = they have',
      '"Tener que + infinitive" = to have to do something',
      'Time: "tengo tiempo" = I have time',
      'Target: "Tengo que invitarte, pero no tengo tiempo esta noche."',
      'Target: "¿Tiene usted tiempo mañana?"',
    ],
    beats: _foundationLesson6,
  ),
  Lesson(
    id: 'es-f-07',
    tier: CourseTier.foundation,
    number: 7,
    title: 'Mine, yours, ours',
    subtitle: 'Possessives: mi, tu, su, nuestro.',
    minutes: 24,
    objectives: [
      'mi/tu/su/nuestro placed before the noun',
      'Plural agreement: mis, tus, sus, nuestros',
      'Disambiguating "su" via context (his/her/your-formal)',
      'Target: "Mi casa está aquí. ¿Dónde está su casa?"',
      'Target: "Nuestros amigos hablan español."',
    ],
    beats: _foundationLesson7,
  ),
  Lesson(
    id: 'es-f-08',
    tier: CourseTier.foundation,
    number: 8,
    title: 'This and that',
    subtitle: 'Demonstratives + the gentle gender reveal.',
    minutes: 26,
    objectives: [
      'este/esta = this; ese/esa = that; aquel/aquella = that over there',
      'Plurals: estos/estas, esos/esas',
      'First explicit naming of grammatical gender — but framed as a '
          '"the music of the word" pattern, not a rule to memorize',
      'Target: "Este restaurante es muy bueno, pero ese hotel no."',
      'Target: "Aquellos amigos hablan español muy bien."',
    ],
    beats: _foundationLesson8,
  ),
  Lesson(
    id: 'es-f-09',
    tier: CourseTier.foundation,
    number: 9,
    title: 'I have done — the perfect',
    subtitle: 'Haber + -ado/-ido past participles. Talking about what you\'ve done.',
    minutes: 32,
    objectives: [
      'he, has, ha, hemos, han + past participle',
      'Past participles: -ado for -ar verbs (visitado, hablado), -ido '
          'for -er/-ir verbs (comido, vivido)',
      'Common irregulars revealed in context: hecho, dicho, visto, '
          'puesto',
      '"ya" = already, "todavía no" = not yet',
      'Target: "He visitado España, pero no he visitado México."',
      'Target: "¿Has hablado con María?"',
      'Target: "Todavía no he comido."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-10',
    tier: CourseTier.foundation,
    number: 10,
    title: 'Reflexives, lightly',
    subtitle: '"Me llamo", "se llama", reflexive verbs in everyday shape.',
    minutes: 28,
    objectives: [
      'me/te/se/nos/se reflexive pronouns',
      '"llamarse" — me llamo, te llamas, se llama (introduces names)',
      '"levantarse", "despertarse" everyday self-action verbs',
      'Target: "Me llamo Marco. ¿Cómo se llama usted?"',
      'Target: "Me levanto temprano, pero ella se levanta tarde."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-11',
    tier: CourseTier.foundation,
    number: 11,
    title: 'Liking and loving',
    subtitle: 'The gustar family — "to me it is pleasing".',
    minutes: 30,
    objectives: [
      'Mental flip: "me gusta X" = X pleases me, not "I like X"',
      'Singular vs plural agreement: me gusta / me gustan',
      '"te gusta", "le gusta", "nos gusta", "les gusta"',
      'Family: encantar, interesar, importar, molestar, doler',
      'Target: "Me gusta el restaurante, pero no me gustan los precios."',
      'Target: "¿Le gusta a usted la música española?"',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-12',
    tier: CourseTier.foundation,
    number: 12,
    title: 'Numbers, money, "too much"',
    subtitle: 'Counting, "cuánto", "más", "menos", "demasiado".',
    minutes: 26,
    objectives: [
      'Numbers 1–30 (introduced via uses, not list memorization)',
      'Multiples of 10 to 100',
      '"¿Cuánto cuesta?" = how much does it cost?',
      'más / menos / demasiado / suficiente',
      'Target: "Cuesta veinte euros. Es demasiado para mí."',
      'Target: "Quiero menos azúcar y más leche."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-13',
    tier: CourseTier.foundation,
    number: 13,
    title: 'I did — the preterite',
    subtitle: 'Regular preterite endings, "ayer", "anoche".',
    minutes: 34,
    objectives: [
      '-ar preterite: -é, -aste, -ó, -amos, -aron',
      '-er/-ir preterite: -í, -iste, -ió, -imos, -ieron',
      'Time anchors: ayer, anoche, la semana pasada, hace dos días',
      'Target: "Ayer hablé con María, pero no me llamó."',
      'Target: "Anoche comimos en el restaurante nuevo."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-14',
    tier: CourseTier.foundation,
    number: 14,
    title: 'I was doing — the imperfect',
    subtitle: 'Background past, "cuando era pequeño", habits.',
    minutes: 30,
    objectives: [
      '-ar imperfect: -aba, -abas, -aba, -ábamos, -aban',
      '-er/-ir imperfect: -ía endings throughout',
      'Three irregulars: era, iba, veía',
      'Use cases: habits ("siempre"), description ("hacía calor"), '
          'background actions',
      'Target: "Cuando era pequeño, hablaba español todos los días."',
      'Target: "Hacía mucho frío y no había nadie en la calle."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-15',
    tier: CourseTier.foundation,
    number: 15,
    title: 'Choosing your past',
    subtitle: 'Preterite vs imperfect — the cinematic distinction.',
    minutes: 28,
    objectives: [
      'Preterite for completed event / interruption',
      'Imperfect for ongoing background / setting',
      'Pattern: imperfect "cuando" preterite (Estaba comiendo cuando '
          'llegó)',
      'Target: "Estaba en el restaurante cuando me llamaste."',
      'Target: "Hablábamos cuando entró María."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-16',
    tier: CourseTier.foundation,
    number: 16,
    title: 'The unforgivable irregulars',
    subtitle: 'Fui, hice, dije, vine, tuve, estuve, pude, supe.',
    minutes: 32,
    objectives: [
      'Irregular preterite stems: fui (ir/ser share), hice (hacer), '
          'dije (decir), vine (venir), tuve (tener), estuve (estar), '
          'pude (poder), supe (saber), puse (poner)',
      'Pattern: irregular stem + a flat set of endings (-e, -iste, -o, '
          '-imos, -ieron) — no accents, learner notices the rhythm',
      'Target: "Fui a tu casa ayer, pero no estuviste."',
      'Target: "No pude llamarte porque no tuve tiempo."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-17',
    tier: CourseTier.foundation,
    number: 17,
    title: 'I will',
    subtitle: 'Future tense + the "voy a" shortcut.',
    minutes: 26,
    objectives: [
      'Future endings (one set for all verbs): -é, -ás, -á, -emos, -án',
      'Spoken Spanish often prefers "voy a + infinitive" — both shown',
      'Common irregular future stems: tendr-, podr-, sabr-, har-, dir-, '
          'querr-',
      'Target: "Mañana te llamaré." / "Mañana voy a llamarte."',
      'Target: "Tendré tiempo el viernes."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-18',
    tier: CourseTier.foundation,
    number: 18,
    title: 'I would',
    subtitle: 'Conditional, polite requests, hypothetical preference.',
    minutes: 28,
    objectives: [
      'Conditional endings (same stems as future + -ía family)',
      'Polite shape: "podría", "querría", "le importaría"',
      'Target: "¿Podrías ayudarme con esto?"',
      'Target: "Yo en tu lugar lo haría diferente."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-19',
    tier: CourseTier.foundation,
    number: 19,
    title: 'Tell me, give me, listen',
    subtitle: 'Imperatives — tú and usted, attached pronouns.',
    minutes: 26,
    objectives: [
      'Tú affirmative: dime, dame, ven, ten, oye, mira',
      'Usted: dígame, déme, venga, tenga, oiga, mire',
      'Negative imperative flips to subjunctive shape (no me digas)',
      'Target: "Dime, ¿dónde está el restaurante?"',
      'Target: "No me digas eso, por favor."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-20',
    tier: CourseTier.foundation,
    number: 20,
    title: 'I want you to — the subjunctive opens',
    subtitle: 'Volition triggers + present subjunctive endings.',
    minutes: 32,
    objectives: [
      'Trigger: querer que, esperar que, pedir que, decir que (when '
          'request)',
      'Present subjunctive endings: -ar verbs flip to -e, -er/-ir to -a',
      'Common irregulars: sea, vaya, haga, tenga, pueda',
      'Target: "Quiero que me llames mañana."',
      'Target: "Espero que tengas un buen día."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-21',
    tier: CourseTier.foundation,
    number: 21,
    title: 'I doubt that',
    subtitle: 'Subjunctive of doubt, denial, and uncertainty.',
    minutes: 28,
    objectives: [
      'Triggers: no creo que, dudo que, es posible que, puede ser que',
      'Contrast with creo que + indicative (no doubt = no subjunctive)',
      'Target: "No creo que sea importante."',
      'Target: "Es posible que llueva mañana."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-22',
    tier: CourseTier.foundation,
    number: 22,
    title: 'When you arrive',
    subtitle: 'Subjunctive after time/purpose conjunctions.',
    minutes: 28,
    objectives: [
      '"cuando" + subjunctive when the future is uncertain',
      '"para que" = so that + subjunctive',
      '"antes de que" = before + subjunctive',
      '"hasta que" = until + subjunctive (when future)',
      'Target: "Te llamo cuando llegue a casa."',
      'Target: "Lo hago para que estés contento."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-23',
    tier: CourseTier.foundation,
    number: 23,
    title: 'If I were you',
    subtitle: 'Past subjunctive + "como si".',
    minutes: 30,
    objectives: [
      'Past subjunctive endings -ara/-iera (or -ase/-iese variant)',
      '"Si + past subjunctive, conditional" hypothetical pattern',
      '"como si" = as if + past subjunctive',
      'Target: "Si tuviera tiempo, te invitaría."',
      'Target: "Habla como si fuera un experto."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-f-24',
    tier: CourseTier.foundation,
    number: 24,
    title: 'I would have',
    subtitle: 'Conditional perfect, pluperfect subjunctive — closing the system.',
    minutes: 32,
    objectives: [
      'Conditional perfect: habría + past participle',
      'Pluperfect subjunctive: hubiera + past participle',
      'Type-3 conditional: "Si hubiera sabido, habría llamado."',
      'Mixed conditional: "Si hubieras llegado antes, ahora estarías aquí."',
      'Target: "Si lo hubiera sabido, te habría llamado."',
      'Target: "Habrían venido si los hubieras invitado."',
      'Closing reflection: every tense in the language is now in the '
          'learner\'s mouth',
    ],
    beats: [],
  ),
];

// =================== FULLY AUTHORED LESSONS ===================
//
// The following blocks contain authored beats for L1–L3. Every beat is
// audited against the 10 MT rules (see mt_method.dart). Where a rule is
// load-bearing for a specific beat, it's flagged in the trailing comment.
//
// Voice: Marco — late 30s, low and unhurried, dry warmth. See kMarcoVoiceSpec.
// Cast: Marco (teacher), Alex (bolder, often correct), Sam (relatable
// struggler), You (the third seat).

const List<LessonBeat> _foundationLesson1 = [
  // --- Opening: confidence first (Rule 4) ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Welcome in. Before you say a single Spanish word — listen. You "
        "already know thousands of them. You just don't know that you do.",
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "In English, when a word ends in -ble — possible, terrible, "
        "probable, considerable — that same word almost always exists in "
        "Spanish. Same letters. Slightly different music.",
    note: 'Cognate gateway: -ble pattern',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "There is one rule, and it's about the music. In Spanish you lean "
        "on the second-to-last syllable. Po-SI-ble. Te-RRI-ble. Feel that "
        "little climb in the middle?",
    targetPhrase: 'po-SI-ble · te-RRI-ble',
  ),
  // --- First production: minute one, Rule 3 ---
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — try it. Say \"possible\" — but make it Spanish.",
    englishCue: 'possible',
    targetPhrase: 'posible',
    targetIpa: 'po-SEE-ble',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "PO-sible.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Close — but my fault, I didn't lean on the climb hard enough. "
        "It's po-SI-ble. The middle syllable goes up. Try again.",
    note: 'Rule 2: take responsibility · Rule 10: reframe, never "wrong"',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Po-SI-ble.",
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "There it is. Sam — your turn. Don't think, just say it.",
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Possible? Po... po-SEE-ble.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Good. Don't worry about it — your mouth is still in English. By "
        "the end of this hour the Spanish will be sitting right there.",
    note: 'Rule 1: never invoke memorization · Rule 10: reframe',
  ),
  // --- Now you ---
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Now you. The third seat. Say it out loud — \"posible\".",
    englishCue: 'possible',
    targetPhrase: 'posible',
    targetIpa: 'po-SEE-ble',
  ),
  // --- Introduce "es" — one new piece (Rule 5) ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Beautiful. Now — \"it is\" in Spanish is just \"es\". Two letters. "
        "One sound. Use it everywhere.",
    targetPhrase: 'es',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "How do you say — \"It is possible\"?",
    englishCue: 'It is possible',
    targetPhrase: 'Es posible',
    targetIpa: 'es po-SEE-ble',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Es posible.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Exactly, Alex. Two words. One idea. And notice — you didn't "
        "translate. You built it. That's the whole game.",
  ),
  // --- "muy" + reuse (Rule 6, 7) ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "\"Very\" in Spanish is \"muy\". One little word, said like the "
        "English \"mwee\". Drop it in front of anything to crank it up.",
    targetPhrase: 'muy',
    targetIpa: 'mwee',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Say — \"It is very possible\".",
    englishCue: 'It is very possible',
    targetPhrase: 'Es muy posible',
    targetIpa: 'es mwee po-SEE-ble',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays:
        "Marco, am I supposed to be remembering all this?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Don't worry about it, Sam. You're not trying to remember anything "
        "— I am. If something slips, I'll bring it back tomorrow when we "
        "use it again. Your job is to say it now. That's all.",
    note: 'Rule 1: NEVER ask the learner to memorize · Rule 2: I take '
        'responsibility',
  ),
  // --- "importante" + the bigger sentence ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Another gift — \"important\" becomes \"importante\". Same rule "
        "for the music: lean on the syllable before the last. "
        "Im-por-TAN-te.",
    targetPhrase: 'importante',
    targetIpa: 'im-por-TAN-te',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Say — \"It is very important\".",
    englishCue: 'It is very important',
    targetPhrase: 'Es muy importante',
    targetIpa: 'es mwee im-por-TAN-te',
  ),
  // --- "para mí" — the personal flag ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now a personal flag. \"For me\" is \"para mí\". \"Mí\" with a "
        "little accent — it's just the English word \"me\".",
    targetPhrase: 'para mí',
    targetIpa: 'PA-ra MEE',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Bigger one. Take your time. \"It is very important for me\".",
    englishCue: 'It is very important for me',
    targetPhrase: 'Es muy importante para mí',
    targetIpa: 'es mwee im-por-TAN-te PA-ra MEE',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Es muy importante para mí.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Listen to that, Alex. Six words of Spanish. Real Spanish. "
        "Eight minutes ago you didn't know any of them.",
  ),
  // --- "no" — negation ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "To say \"not\", drop \"no\" right in front of the verb. That's "
        "it. \"No es.\" \"No es posible.\" One little word.",
    note: 'Negation pattern',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Say — \"It is not important for me\".",
    englishCue: 'It is not important for me',
    targetPhrase: 'No es importante para mí',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "No... no es... importante por mí?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Almost. \"Por\" is something else — we'll meet it later. For "
        "this one it's \"para\". Not your fault, that one's a trap and "
        "I jumped you over it. Try once more.",
    note: 'Rule 2 + Rule 9: blame the setup, not the learner',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "No es importante para mí.",
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays: "There. Beautiful.",
  ),
  // --- "pero" — connector ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the connector — \"but\" — is \"pero\". Said \"PEH-ro\". "
        "Now you can stitch two thoughts together like a native.",
    targetPhrase: 'pero',
    targetIpa: 'PEH-ro',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Big one. \"It is possible, but it is not important for me.\" "
        "Take your time. No rush.",
    englishCue: 'It is possible, but it is not important for me',
    targetPhrase: 'Es posible, pero no es importante para mí',
    targetIpa: 'es po-SEE-ble · PEH-ro · no es im-por-TAN-te PA-ra MEE',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Es posible, pero no es importante para mí.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Listen to yourself, Alex. That's a real Spanish sentence. "
        "Eleven syllables. Nobody told you a word — you built it.",
  ),
  // --- "para usted" + question by intonation ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "One more piece. \"For you\" — when you're being polite, talking "
        "to someone you've just met — is \"para usted\". \"Usted\" is "
        "said \"oos-TED\".",
    targetPhrase: 'para usted',
    targetIpa: 'PA-ra oos-TED',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And asking a question in Spanish is the easiest thing in any "
        "language. You don't need a question word. You just lift your "
        "voice at the end. \"¿Es posible?\" Same words, voice goes up. "
        "Done.",
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Say — \"Is it important for you?\"",
    englishCue: 'Is it important for you?',
    targetPhrase: '¿Es importante para usted?',
    targetIpa: 'es im-por-TAN-te PA-ra oos-TED',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "¿Es importante para usted?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Perfect lift on the end there. That's how every Spanish question "
        "works.",
  ),
  // --- The finale — full recombination (Rule 6, 7) ---
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Last one. Take your time. \"It is very possible, but it is not "
        "important for me. Is it important for you?\"",
    englishCue:
        'It is very possible, but it is not important for me. Is it important for you?',
    targetPhrase:
        'Es muy posible, pero no es importante para mí. ¿Es importante para usted?',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays:
        "Es muy posible, pero no es importante para mí. ¿Es importante "
        "para usted?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Stop for a second, Sam. Listen to what you just did. Twenty-three "
        "syllables of Spanish, said in a row, and you didn't memorize a "
        "single thing. That feeling — that's why you came. We'll be here "
        "again tomorrow.",
    note: 'Rule 1: anchor the no-memorize insight to felt experience',
  ),
  LessonBeat(
    kind: BeatKind.pause,
    teacherSays:
        "Good place to stop. Don't review anything. Don't try to write "
        "anything down. Trust me — when you come back, it'll all still be "
        "there.",
    note: 'Rule 1: explicitly forbid review · Rule 2: I carry the memory',
  ),
];

const List<LessonBeat> _foundationLesson2 = [
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Welcome back. Before we add anything new, let me hear yesterday "
        "in your mouth. Say — \"It is very important for me.\"",
    note: 'Rule 7: trapdoor reuse — first beat reactivates yesterday',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Don't think. Just say it.",
    englishCue: 'It is very important for me',
    targetPhrase: 'Es muy importante para mí',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Still there. Notice you didn't have to dig — it was right on top. "
        "That's how this works.",
  ),
  // --- "quiero" — the giant unlock ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now today's first gift. \"I want\" in Spanish is \"quiero\". "
        "Said like \"kee-EH-ro\". One word that opens half of every "
        "conversation you'll ever have.",
    targetPhrase: 'quiero',
    targetIpa: 'kee-EH-ro',
  ),
  // --- -ar verb cognates ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And another gift — there are hundreds of Spanish verbs you "
        "already half-know. They end in -ar in their base form. \"To "
        "visit\" is \"visitar\". \"To invite\" — \"invitar\". \"To "
        "organise\" — \"organizar\". Hear them?",
    note: '-ar cognate gateway',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "After \"quiero\" you just slap on the base form. That's it. No "
        "tense magic, no agreement to worry about.",
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — say \"I want to visit\".",
    englishCue: 'I want to visit',
    targetPhrase: 'Quiero visitar',
    targetIpa: 'kee-EH-ro vee-see-TAR',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Quiero visitar.",
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays: "Sam, your one — \"I want to invite\".",
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Quiero... in-vee-TAR.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Good shape — and the lift is on the last syllable when an -ar "
        "verb is in its base form. In-vee-TAR. The verb is reaching "
        "forward, that's why the music goes there.",
    note: 'Rule 9: pronunciation explained as gesture, not phonetics',
  ),
  // --- Pronoun attached to infinitive ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now — to say \"to invite YOU\" we glue \"-te\" right onto the "
        "end of the verb. \"Invitarte\". Becomes one word in the mouth.",
    targetPhrase: 'invitarte',
    targetIpa: 'in-vee-TAR-te',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Say — \"I want to invite you\".",
    englishCue: 'I want to invite you',
    targetPhrase: 'Quiero invitarte',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Quiero invitarte.",
  ),
  // --- "esta noche" ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the time anchor — \"tonight\" in Spanish is \"esta noche\". "
        "Literally \"this night\". The Spanish are poetic like that.",
    targetPhrase: 'esta noche',
    targetIpa: 'ES-ta NO-che',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Build it — \"I want to invite you tonight\".",
    englishCue: 'I want to invite you tonight',
    targetPhrase: 'Quiero invitarte esta noche',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Quiero invitarte... esta noche.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "There. And notice you stitched yesterday's piece — \"esta\" is "
        "the same shape as \"es\". Different jobs, same family. Don't "
        "worry about why yet.",
  ),
  // --- Reuse pivot: weave L1 ---
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Big one. \"I want to invite you tonight, but it is not possible "
        "for me.\"",
    englishCue:
        'I want to invite you tonight, but it is not possible for me',
    targetPhrase:
        'Quiero invitarte esta noche, pero no es posible para mí',
    note: 'Rule 7: every L1 piece reused (pero, no es, posible, para mí)',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays:
        "Quiero invitarte esta noche, pero no es posible para mí.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Listen to that. Twelve words. You glued today onto yesterday "
        "without a thought. That's the whole machinery.",
  ),
  // --- "mañana" + future shape (preview L17 lightly) ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "One more — \"tomorrow\" is \"mañana\". The N with the little "
        "wave on top — say it like \"mah-NYAH-nah\".",
    targetPhrase: 'mañana',
    targetIpa: 'mah-NYAH-nah',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "And — \"It is not possible for me tonight, but tomorrow yes.\"",
    englishCue: 'It is not possible for me tonight, but tomorrow yes',
    targetPhrase: 'No es posible para mí esta noche, pero mañana sí',
  ),
  // --- Closing reflection ---
  LessonBeat(
    kind: BeatKind.pause,
    teacherSays:
        "That's where we stop. You now have \"quiero\" plus any -ar verb "
        "in the language. That's a few hundred sentences. Tomorrow we "
        "add going and coming.",
    note: 'Rule 1: forbid review at the end of every lesson',
  ),
];

const List<LessonBeat> _foundationLesson3 = [
  // --- Trapdoor open with yesterday ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Welcome back. Quick one — say \"I want to invite you tomorrow\".",
    note: 'Rule 7: open with reactivation',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Don't think.",
    englishCue: 'I want to invite you tomorrow',
    targetPhrase: 'Quiero invitarte mañana',
  ),
  // --- "voy" ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Today: going and coming. \"I go\" — or \"I'm going\" — is "
        "\"voy\". Tiny word. Big mileage.",
    targetPhrase: 'voy',
    targetIpa: 'BOY (Spanish v sounds halfway to b)',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And here's the trick that does most of the work in spoken "
        "Spanish. \"Voy a\" plus any verb in its base form means \"I'm "
        "going to do that\". Future tense, no work required.",
    note: 'voy a + infinitive — the spoken-Spanish future',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"I'm going to invite you\".",
    englishCue: "I'm going to invite you",
    targetPhrase: 'Voy a invitarte',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Voy a invitarte.",
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Sam — bigger one — \"I'm going to invite you tonight\".",
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Voy a invitarte... esta noche.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "And notice you didn't pause for the \"esta noche\" — it just "
        "fell into place. That's the trapdoor. Once it's in, it stays in.",
    note: 'Rule 7 named for the learner — without saying "remember"',
  ),
  // --- "vengo" + "conmigo" ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now the pair to \"voy\". \"I come\" is \"vengo\". And the "
        "magical word — \"with me\" is \"conmigo\". One word.",
    targetPhrase: 'conmigo',
    targetIpa: 'kon-MEE-go',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Try it — \"Do you want to come with me tonight?\" Use \"quieres\" "
        "for \"do you want\" — same shape as \"quiero\" with an -s on "
        "the end.",
    englishCue: 'Do you want to come with me tonight?',
    targetPhrase: '¿Quieres venir conmigo esta noche?',
    targetIpa: 'kee-EH-res ve-NEER kon-MEE-go ES-ta NO-che',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "¿Quieres venir conmigo esta noche?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Beautiful. And listen — that's not a phrasebook sentence. That "
        "is a sentence you would actually say to a person.",
  ),
  // --- "¿dónde?" + "¿cuándo?" ---
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Two question words you'll use every day. \"¿Dónde?\" — where? "
        "And \"¿Cuándo?\" — when? Both have the little accent that lifts "
        "the syllable.",
    targetPhrase: '¿dónde?  ·  ¿cuándo?',
    targetIpa: 'DON-de · KWAN-do',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"Where are you going tonight?\" Use \"vas\" for \"are "
        "you going\" — \"voy\" with an -s.",
    englishCue: 'Where are you going tonight?',
    targetPhrase: '¿Dónde vas esta noche?',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "¿Dónde... vas... esta noche?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Take all the time you want, Sam. The pause is the work — your "
        "brain is finding the pieces. Don't rush it.",
    note: 'Rule 8: long pauses are the lesson',
  ),
  // --- Big recombination ---
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Big one — \"When are you going to call me? I want to invite you "
        "tonight, but it is not possible for me tomorrow.\" Take a "
        "breath first.",
    englishCue:
        'When are you going to call me? I want to invite you tonight, but it is not possible for me tomorrow.',
    targetPhrase:
        '¿Cuándo vas a llamarme? Quiero invitarte esta noche, pero no es posible para mí mañana.',
    note: 'Rule 6/7: recombination of L1+L2+L3 in one breath',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays:
        "¿Cuándo vas a llamarme? Quiero invitarte esta noche, pero no "
        "es posible para mí mañana.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "That's a paragraph, Alex. That is a real conversational paragraph "
        "of Spanish. We are at the start of day three.",
  ),
  LessonBeat(
    kind: BeatKind.pause,
    teacherSays:
        "Stop there. Don't write anything down. Don't review. Tomorrow "
        "we'll find out where the restaurant is.",
    note: 'Rule 1: explicit forbidding of review at lesson end',
  ),
];


// ============================================================================
//   FOUNDATION LESSON 4 — WHERE THINGS ARE
// ============================================================================
//
//   New pieces (only): está, ¿dónde?, aquí, allí, cerca, lejos, el restaurante,
//   el hotel, la casa, ir.
//   Allowed reuse: every piece from L1–L3.
//   Forbidden: any word not in the union of the above.
//
//   Audited beat-by-beat against the 10 MT rules.

const List<LessonBeat> _foundationLesson4 = [
  // Reactivation (Rule 7)
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Welcome back. Quick one before we add anything new — say \"I'm "
        "going to invite you tomorrow\".",
    note: 'Rule 7: open with a reactivation of yesterday',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Don't think.",
    englishCue: "I'm going to invite you tomorrow",
    targetPhrase: 'Voy a invitarte mañana',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Still in the mouth. Notice you didn't dig — it just came up. "
        "That's the trapdoor.",
  ),
  // Bridge from voy (motion) to está (stationary). One new word (Rule 5).
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Yesterday \"voy\" — moving. Today the opposite shape. \"Está\" "
        "— is, sitting, standing, being somewhere. Said \"es-TAH\". The "
        "lift on the second syllable, like all the others.",
    targetPhrase: 'está',
    targetIpa: 'es-TAH',
  ),
  // First noun — gender introduced gently via the article only (Rule 5)
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now a place to put it. \"The restaurant\" — \"el restaurante\". "
        "Almost the same word. The little \"el\" in front is the "
        "Spanish \"the\". Don't worry about it yet — just let it ride "
        "in front of the noun.",
    targetPhrase: 'el restaurante',
    targetIpa: 'el res-tao-RAN-te',
    note: 'Rule 1: do not name "gender" yet · Rule 5: one new piece',
  ),
  // Question word — one piece (Rule 5)
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the question word — \"¿dónde?\" — where. Same lift on the "
        "first syllable, that little accent tells you where the music "
        "goes. \"DON-de\".",
    targetPhrase: '¿dónde?',
    targetIpa: 'DON-de',
  ),
  // First combined prompt
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Build it — \"Where is the restaurant?\"",
    englishCue: 'Where is the restaurant?',
    targetPhrase: '¿Dónde está el restaurante?',
    targetIpa: 'DON-de es-TAH el res-tao-RAN-te',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "¿Dónde está el restaurante?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Beautiful, Alex. Listen to that — three words, and you've just "
        "asked a question that works in twenty-one countries.",
  ),
  // "aquí" / "allí"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the answers. \"Here\" — \"aquí\". Said \"a-KEE\", lift on "
        "the end. \"There\" — \"allí\", said \"a-YEE\". Two little words, "
        "they go everywhere.",
    targetPhrase: 'aquí · allí',
    targetIpa: 'a-KEE · a-YEE',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Sam — \"It is here\".",
    englishCue: 'It is here',
    targetPhrase: 'Está aquí',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Está... a-KWEE.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Almost — that one's tricky and I should have said it twice. "
        "The Spanish \"qu\" doesn't carry the \"w\" sound the English "
        "one does. Say it like a clean K. \"A-KEE\". Try again.",
    note: 'Rule 2: my fault for the trap · Rule 9: explain via English '
        'mouth · Rule 10: never "wrong"',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Está aquí.",
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays: "There. Easy when you stop trying.",
  ),
  // User's turn
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Your turn. Take your time. \"Where is the restaurant? It is "
        "here.\"",
    englishCue: 'Where is the restaurant? It is here.',
    targetPhrase: '¿Dónde está el restaurante? Está aquí.',
    note: 'Rule 8: explicitly invite the pause',
  ),
  // "cerca" / "lejos"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Two more — \"cerca\" — close, nearby. And \"lejos\" — far. "
        "\"SER-ka\" and \"LE-hos\". Yes, the J sounds like an English H "
        "with a little scratch. Don't fight it.",
    targetPhrase: 'cerca · lejos',
    targetIpa: 'SER-ka · LE-hos',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"The restaurant is nearby\".",
    englishCue: 'The restaurant is nearby',
    targetPhrase: 'El restaurante está cerca',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "El restaurante está cerca.",
  ),
  // Second noun — different gender, but still no rule named (Rule 1, 5)
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Another place — \"the hotel\" — \"el hotel\". The H is silent. "
        "\"o-TEL\". Same little \"el\" out front.",
    targetPhrase: 'el hotel',
    targetIpa: 'el o-TEL',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Sam — \"The hotel is far\".",
    englishCue: 'The hotel is far',
    targetPhrase: 'El hotel está lejos',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "El hotel está lejos.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Take a breath, Sam. Listen — that's not a sentence from a "
        "phrasebook. That's a thing you say to a tired friend at midnight.",
  ),
  // Combine — reuse "pero" from L1
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Stitch it together — \"The hotel is far, but the restaurant "
        "is nearby.\"",
    englishCue: 'The hotel is far, but the restaurant is nearby',
    targetPhrase: 'El hotel está lejos, pero el restaurante está cerca',
    note: 'Rule 7: trapdoor reuse of L1 "pero"',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "El hotel está lejos, pero el restaurante está cerca.",
  ),
  // Third noun — feminine. Still no rule named.
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "One more place — \"the house\" — \"la casa\". This time the "
        "little word in front isn't \"el\" — it's \"la\". The Spanish "
        "have two flavours of \"the\". You'll figure out which is which "
        "by ear without ever opening a book.",
    targetPhrase: 'la casa',
    targetIpa: 'la KA-sa',
    note: 'Rule 1: gender taught by ear, never as a rule',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "\"Where is the house?\"",
    englishCue: 'Where is the house?',
    targetPhrase: '¿Dónde está la casa?',
  ),
  // Trapdoor reuse — bring back "ir" from L3 + "esta noche" from L2
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the verb \"to go\" in its base form — \"ir\". Two letters. "
        "We've used \"voy\" already. \"Voy\" — I'm going. \"Ir\" — to "
        "go.",
    targetPhrase: 'ir',
    note: 'Rule 7: anchor "ir" by re-explaining "voy" the learner already '
        'has',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Now — \"It is here, but I don't want to go tonight.\"",
    englishCue: "It is here, but I don't want to go tonight",
    targetPhrase: 'Está aquí, pero no quiero ir esta noche',
    note: 'Rule 7: reuse pero, no, quiero, esta noche from L1+L2',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays:
        "Está aquí, pero no quiero ir esta noche.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Twelve words, Sam. Twelve. And you stitched four lessons together "
        "without thinking.",
  ),
  // Big finale — recombination
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Last one. Take your time. \"Where is the hotel? It is far. The "
        "restaurant is nearby, but I don't want to go tonight.\"",
    englishCue:
        "Where is the hotel? It is far. The restaurant is nearby, but I don't want to go tonight.",
    targetPhrase:
        '¿Dónde está el hotel? Está lejos. El restaurante está cerca, pero no quiero ir esta noche.',
    note: 'Rule 6: full layered build of L1+L2+L3+L4',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays:
        "¿Dónde está el hotel? Está lejos. El restaurante está cerca, "
        "pero no quiero ir esta noche.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Stop. Listen to what just happened. That's a paragraph. That is "
        "a four-sentence paragraph of Spanish, said by you, on day four.",
  ),
  LessonBeat(
    kind: BeatKind.pause,
    teacherSays:
        "Good place. Don't review. Don't write. Tomorrow we'll start "
        "doing things — really doing them — in the present tense.",
    note: 'Rule 1: forbid review',
  ),
];

// ============================================================================
//   FOUNDATION LESSON 5 — DOING IT NOW (-AR PRESENT)
// ============================================================================
//
//   New pieces (only): hablar conjugation set (hablo / hablas / habla /
//   hablamos / hablan), español, inglés, bien, francés, también.
//   Allowed reuse: every piece from L1–L4.
//
//   Pedagogy: the -ar present tense is introduced through a single verb
//   the learner has known since L2 — \"hablar\". Every form is produced
//   in a real sentence, never a paradigm chart.

const List<LessonBeat> _foundationLesson5 = [
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Welcome back. One word from yesterday — say \"The restaurant is "
        "nearby\".",
    note: 'Rule 7: open with reactivation',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Don't think.",
    englishCue: 'The restaurant is nearby',
    targetPhrase: 'El restaurante está cerca',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Today we start doing things. Not going to do them, not have to "
        "do them — actually doing them. Right now. The present tense.",
  ),
  // Anchor on hablar (already met as infinitive in L2)
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Take a verb you already know. \"Hablar\" — to speak. We met it "
        "in lesson two. Today we wake it up. To say \"I speak\" — drop "
        "the \"-ar\" and put an \"-o\" in its place. \"Hablo.\"",
    targetPhrase: 'hablo',
    targetIpa: 'AB-lo',
    note: 'Rule 5: one transformation introduced',
  ),
  // Add "español" — cognate (Rule 4)
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the language itself. \"Spanish\" — \"español\". Same word, "
        "Spanish music. Lift on the last. \"Es-pa-NYOL\".",
    targetPhrase: 'español',
    targetIpa: 'es-pa-NYOL',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"I speak Spanish\".",
    englishCue: 'I speak Spanish',
    targetPhrase: 'Hablo español',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Hablo español.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "And there it is — the sentence that opens every conversation in "
        "Spanish, said by you on day five.",
  ),
  // Add bien
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Add the honest version. \"Bien\" — well. \"Bee-EN\".",
    targetPhrase: 'bien',
    targetIpa: 'bee-EN',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"I speak Spanish, but not very well.\" Use the L1 pieces.",
    englishCue: 'I speak Spanish, but not very well',
    targetPhrase: 'Hablo español, pero no muy bien',
    note: 'Rule 7: reuse pero, no, muy from L1',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Hablo español, pero... no muy bien.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "The pause is fine, Sam. The pause is the brain finding the "
        "pieces. Don't apologise for it.",
    note: 'Rule 8: defend the long pause',
  ),
  // Second person — "hablas"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now — to say \"you speak\" to a friend, drop the \"-ar\" and "
        "put \"-as\" instead. \"Hablas\". One letter changes the person.",
    targetPhrase: 'hablas',
    targetIpa: 'AB-las',
  ),
  // Cognate to expand
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the language English itself — \"inglés\". \"Een-GLES\". "
        "The lift on the last syllable, that little accent doing its "
        "job again.",
    targetPhrase: 'inglés',
    targetIpa: 'een-GLES',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"You speak English very well\".",
    englishCue: 'You speak English very well',
    targetPhrase: 'Hablas inglés muy bien',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Hablas inglés muy bien.",
  ),
  // Third person — "habla" (also the formal you, usted)
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now the magical one. To say \"he speaks\", \"she speaks\", or "
        "\"you speak\" politely — same shape. \"Habla.\" Just \"-a\". "
        "One word, three meanings. Context tells you which.",
    targetPhrase: 'habla',
    targetIpa: 'AB-la',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"Do you speak English?\" Polite. To a stranger. Use "
        "\"usted\".",
    englishCue: 'Do you speak English?',
    targetPhrase: '¿Habla usted inglés?',
    note: 'Rule 7: reuse usted from L1',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "¿Habla... usted inglés?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "And feel that — Spanish puts the \"you\" right after the verb. "
        "\"Habla usted.\" The English brain wants the \"you\" first. "
        "Spanish is comfortable with it later. Get used to that swing.",
  ),
  // "we" — hablamos
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And \"we speak\" — \"hablamos\". The \"-amos\" tail. One word "
        "again, no \"we\" needed in front. Spanish skips the pronoun "
        "when the verb tells you who.",
    targetPhrase: 'hablamos',
    targetIpa: 'a-BLA-mos',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "\"We speak tomorrow.\" Use mañana from L2.",
    englishCue: 'We speak tomorrow',
    targetPhrase: 'Hablamos mañana',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Hablamos mañana.",
  ),
  // "they" / "you all" — hablan
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the last one — \"they speak\", or \"you all speak\". \"-an\" "
        "tail. \"Hablan.\" Same trick — one word, two meanings.",
    targetPhrase: 'hablan',
    targetIpa: 'AB-lan',
  ),
  // "también" — common, useful, single piece
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "One little gift word. \"Also\" — \"también\". \"Tam-bee-EN\". "
        "Drop it in any sentence to mean \"too\".",
    targetPhrase: 'también',
    targetIpa: 'tam-bee-EN',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Sam — \"They also speak Spanish\".",
    englishCue: 'They also speak Spanish',
    targetPhrase: 'Hablan español también',
  ),
  // Reuse: weave quiero, hablar, esta noche from L2
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Now — \"I want to speak with you tonight, but it isn't possible "
        "for me.\" Use \"con\" — said \"kon\" — for \"with\". And the "
        "old \"con usted\" turns into \"con usted\".",
    englishCue: "I want to speak with you tonight, but it isn't possible for me",
    targetPhrase:
        'Quiero hablar con usted esta noche, pero no es posible para mí',
    targetIpa: 'kee-EH-ro AB-lar kon oos-TED ES-ta NO-che',
    note: 'Rule 7: dense reuse of L1+L2',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays:
        "Quiero hablar con usted esta noche, pero no es posible para mí.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Pause for a second, Alex. That's a fifteen-word Spanish sentence "
        "with a polite address, a connector, a negation, and a personal "
        "flag. That is what a fluent person sounds like.",
  ),
  // Big finale
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Big one. \"I speak Spanish, but not very well. Do you speak "
        "English? We speak tomorrow.\"",
    englishCue:
        'I speak Spanish, but not very well. Do you speak English? We speak tomorrow.',
    targetPhrase:
        'Hablo español, pero no muy bien. ¿Habla usted inglés? Hablamos mañana.',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays:
        "Hablo español, pero no muy bien. ¿Habla usted inglés? Hablamos "
        "mañana.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Sam, that wasn't a sentence — that was a small conversation. "
        "Three sentences, three different people in three tenses of one "
        "verb. On day five. You did that.",
  ),
  LessonBeat(
    kind: BeatKind.pause,
    teacherSays:
        "We're done. Don't review. Tomorrow — having things, and having "
        "to do things.",
    note: 'Rule 1: forbid review',
  ),
];

// ============================================================================
//   FOUNDATION LESSON 6 — HAVING AND HAVING TO
// ============================================================================
//
//   New pieces (only): tener (tengo / tienes / tiene / tenemos / tienen),
//   tener que + infinitive, tiempo, hambre, sed, frío, calor.
//   Allowed reuse: every piece from L1–L5.

const List<LessonBeat> _foundationLesson6 = [
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Welcome back. Yesterday you spoke. Today you have. Quick reactivation "
        "first — say \"Do you speak English?\"",
    note: 'Rule 7: reactivation',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Polite. To a stranger.",
    englishCue: 'Do you speak English?',
    targetPhrase: '¿Habla usted inglés?',
  ),
  // Introduce "tengo"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Today's first word. \"I have\" — \"tengo\". Said \"TEN-go\". "
        "Lift on the front.",
    targetPhrase: 'tengo',
    targetIpa: 'TEN-go',
  ),
  // Time — tiempo (cognate-ish, "tempo")
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the most useful thing to have or not have — \"tiempo\". "
        "Time. Same word as the English \"tempo\". Lift on the front. "
        "\"tee-EM-po\".",
    targetPhrase: 'tiempo',
    targetIpa: 'tee-EM-po',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"I have time\".",
    englishCue: 'I have time',
    targetPhrase: 'Tengo tiempo',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Tengo tiempo.",
  ),
  // Negate — reuse "no" from L1
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — and the one we all say more often. \"I don't have time.\"",
    englishCue: "I don't have time",
    targetPhrase: 'No tengo tiempo',
    note: 'Rule 7: reuse no',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "No tengo tiempo.",
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays: "There. The most-said sentence in any language.",
  ),
  // "tener que" — the unlock
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now the trick. \"Tengo que\" plus any verb in its base form "
        "means \"I have to do that\". Two little words, you build any "
        "obligation in the language.",
    targetPhrase: 'tengo que',
    targetIpa: 'TEN-go ke',
    note: 'Rule 5: introduce as a frozen unit, no rule named yet',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"I have to invite you\".",
    englishCue: 'I have to invite you',
    targetPhrase: 'Tengo que invitarte',
    note: 'Rule 7: reuse invitarte from L2',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Tengo que invitarte.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "And listen — you used a piece from lesson two without thinking "
        "about it. The trapdoor stays open.",
  ),
  // Combine with "esta noche"
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"I have to invite you tonight, but I don't have time.\"",
    englishCue: "I have to invite you tonight, but I don't have time",
    targetPhrase: 'Tengo que invitarte esta noche, pero no tengo tiempo',
    note: 'Rule 7: reuse esta noche, pero, no',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays:
        "Tengo que invitarte esta noche... pero no tengo tiempo.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "And the pause was the work. The brain pulled \"esta noche\" "
        "from four lessons ago. Don't fight that pause.",
    note: 'Rule 8',
  ),
  // "tienes" - second person
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "\"You have\" — to a friend — \"tienes\". \"tee-EN-es\".",
    targetPhrase: 'tienes',
    targetIpa: 'tee-EN-es',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"Do you have time?\"",
    englishCue: 'Do you have time?',
    targetPhrase: '¿Tienes tiempo?',
  ),
  // "tiene" - third person and polite "you"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the polite-or-third-person flavour — \"tiene\". \"tee-EN-eh\". "
        "Same trick as yesterday with \"habla\" — one word, three meanings.",
    targetPhrase: 'tiene',
    targetIpa: 'tee-EN-e',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"Do you have time tomorrow?\" Polite. To a stranger.",
    englishCue: 'Do you have time tomorrow?',
    targetPhrase: '¿Tiene usted tiempo mañana?',
    note: 'Rule 7: reuse usted, mañana',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "¿Tiene usted tiempo mañana?",
  ),
  // "tenemos" - we have
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And \"we have\" — \"tenemos\". \"te-NE-mos\". The \"-emos\" tail.",
    targetPhrase: 'tenemos',
    targetIpa: 'te-NE-mos',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"We have to talk.\"",
    englishCue: 'We have to talk',
    targetPhrase: 'Tenemos que hablar',
    note: 'Rule 7: reuse hablar from L2',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Tenemos que hablar.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Three words, Alex — and that one's a heavy sentence. Use it "
        "carefully.",
  ),
  // "tienen" - they/you-all have
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Last shape — \"they have\", or \"you all have\". \"Tienen\". "
        "\"tee-EN-en\".",
    targetPhrase: 'tienen',
    targetIpa: 'tee-EN-en',
  ),
  // Big finale — recombination across L1-L6
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Big one. \"I have to invite you tonight, but I don't have time, "
        "and the restaurant is far.\"",
    englishCue:
        "I have to invite you tonight, but I don't have time, and the restaurant is far",
    targetPhrase:
        'Tengo que invitarte esta noche, pero no tengo tiempo, y el restaurante está lejos',
    note: 'Rule 6: full L1-L4 layered build · introduces y for "and" '
        'organically as a connector',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Notice I slipped a new tiny word in there — \"y\" for \"and\". "
        "One letter, said \"ee\". Don't worry about it. You used it "
        "correctly already.",
    targetPhrase: 'y',
    targetIpa: 'ee',
    note: 'Rule 1: introduce in passing, never as a rule to memorise',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays:
        "Tengo que invitarte esta noche, pero no tengo tiempo, y el "
        "restaurante está lejos.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Sam — that's a sixteen-word Spanish sentence on day six. With "
        "two connectors and a negation. That is what a fluent person "
        "actually says.",
  ),
  LessonBeat(
    kind: BeatKind.pause,
    teacherSays:
        "Done. Don't write anything. Tomorrow we make it personal — "
        "your house, your friends, your hotel.",
  ),
];

// ============================================================================
//   FOUNDATION LESSON 7 — POSSESSIVES
// ============================================================================
//
//   New pieces (only): mi, tu, su, nuestro/nuestra, mis, tus, sus, nuestros,
//   amigo, amiga, hermano, hermana.
//   Allowed reuse: every piece from L1–L6.

const List<LessonBeat> _foundationLesson7 = [
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Welcome back. One from yesterday — say \"We have to talk\".",
    note: 'Rule 7: reactivation',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Don't think.",
    englishCue: 'We have to talk',
    targetPhrase: 'Tenemos que hablar',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Today we make it yours. \"My\", \"your\", \"his\", \"her\", "
        "\"our\". The flag-words you stick in front of any noun.",
  ),
  // "mi"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "\"My\" — \"mi\". Said exactly like the English \"me\", same as "
        "\"mí\" from lesson one — but no accent and no preposition in "
        "front. Just \"mi\" plus the noun.",
    targetPhrase: 'mi',
    targetIpa: 'mee',
    note: 'Rule 1: contrast with mí from L1 without naming it as a rule',
  ),
  // First noun pair — amigo / amiga (cognate-ish, "amicable")
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And let's give it a noun. \"Friend\" — \"amigo\" if it's a "
        "guy, \"amiga\" if it's a woman. The \"-o\" and \"-a\" you've "
        "started to feel by now. Don't worry about it.",
    targetPhrase: 'amigo · amiga',
    targetIpa: 'a-MEE-go · a-MEE-ga',
    note: 'Rule 1: gender by feel, not rule',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"my friend\" (a guy).",
    englishCue: 'my friend (male)',
    targetPhrase: 'mi amigo',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Mi amigo.",
  ),
  // Combine with L4
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"My friend is here.\"",
    englishCue: 'My friend is here',
    targetPhrase: 'Mi amigo está aquí',
    note: 'Rule 7: reuse está, aquí from L4',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Mi amigo está aquí.",
  ),
  // "tu" (no accent)
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "\"Your\" — talking to a friend — \"tu\". Same shape as the "
        "English you start to say. \"too\". No accent, this one.",
    targetPhrase: 'tu',
    targetIpa: 'too',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "\"Your friend\" (a woman).",
    englishCue: 'your friend (female)',
    targetPhrase: 'tu amiga',
  ),
  // "su" — the powerful one
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now the workhorse. \"Su\" means \"his\", \"her\", or \"your\" "
        "— polite. One little word, three jobs. The conversation tells "
        "you which.",
    targetPhrase: 'su',
    targetIpa: 'soo',
    note: 'Rule 5: one word, but the disambiguation is by context — '
        'never named as a rule',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Alex — \"Where is your house?\" Polite. To a stranger.",
    englishCue: 'Where is your house?',
    targetPhrase: '¿Dónde está su casa?',
    note: 'Rule 7: reuse dónde, está, casa',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "¿Dónde está su casa?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Beautiful, Alex. And listen — that's a complete polite question "
        "you'd say to anyone you've just met.",
  ),
  // Combine — mi + casa from L4
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"My house is nearby.\"",
    englishCue: 'My house is nearby',
    targetPhrase: 'Mi casa está cerca',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Mi casa está cerca.",
  ),
  // "nuestro/nuestra"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now \"our\". This one has two flavours — \"nuestro\" or "
        "\"nuestra\", depending on the noun. \"Nuestro amigo\" — male. "
        "\"Nuestra amiga\" — female. Same dance you've been doing.",
    targetPhrase: 'nuestro · nuestra',
    targetIpa: 'noo-ES-tro · noo-ES-tra',
  ),
  // hermano / hermana
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And one of the most-said pairs in any language. \"Brother\" — "
        "\"hermano\". \"Sister\" — \"hermana\". \"er-MA-no\". The H is "
        "silent, like in \"hotel\" yesterday.",
    targetPhrase: 'hermano · hermana',
    targetIpa: 'er-MA-no · er-MA-na',
    note: "Rule 7: anchor silent H to L4 'hotel'",
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"My sister speaks Spanish very well.\"",
    englishCue: 'My sister speaks Spanish very well',
    targetPhrase: 'Mi hermana habla español muy bien',
    note: 'Rule 7: dense reuse of L1+L5',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Mi hermana habla español muy bien.",
  ),
  // Plural possessives — group together for efficiency
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And when there's more than one — pop an \"-s\" on the end. "
        "\"Mis\", \"tus\", \"sus\". Same word, more of them.",
    targetPhrase: 'mis · tus · sus',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And \"our\" turns into \"nuestros\" or \"nuestras\". \"Nuestros "
        "amigos\". Our friends.",
    targetPhrase: 'nuestros · nuestras',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Sam — \"Our friends speak Spanish.\"",
    englishCue: 'Our friends speak Spanish',
    targetPhrase: 'Nuestros amigos hablan español',
    note: 'Rule 7: reuse hablan from L5',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Nuestros amigos hablan español.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Pause and listen. That sentence has a possessive, a plural noun, "
        "and a verb in the third-person plural — three things textbooks "
        "save for chapter eight. You said it without thinking.",
  ),
  // Big finale
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Big one. Take your time. \"My sister is here, but our friends "
        "are far. Where is your hotel?\"",
    englishCue:
        'My sister is here, but our friends are far. Where is your hotel?',
    targetPhrase:
        'Mi hermana está aquí, pero nuestros amigos están lejos. ¿Dónde está su hotel?',
    note: 'Rule 6: full layered build · introduces "están" — the plural '
        'of "está" — by ear, no rule named',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "I slipped one in. \"Están\" — they are, located. Same as \"está\" "
        "from lesson four with the \"-n\" tail you saw on \"hablan\" "
        "yesterday. Don't worry about it.",
    targetPhrase: 'están',
    targetIpa: 'es-TAN',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays:
        "Mi hermana está aquí, pero nuestros amigos están lejos. ¿Dónde "
        "está su hotel?",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Stop. That's three sentences, two questions answered before "
        "they were asked, and a possessive switch from \"my\" to \"our\" "
        "to \"your\". On day seven. You did that.",
  ),
  LessonBeat(
    kind: BeatKind.pause,
    teacherSays:
        "Done. Don't review. Tomorrow we point at things — \"this\", "
        "\"that\", \"that one over there\".",
  ),
];

// ============================================================================
//   FOUNDATION LESSON 8 — THIS AND THAT
// ============================================================================
//
//   New pieces (only): este/esta, ese/esa, aquel/aquella, estos/estas,
//   esos/esas, bueno/buena, malo/mala.
//   Allowed reuse: every piece from L1–L7.

const List<LessonBeat> _foundationLesson8 = [
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Welcome back. One quick one — \"My sister is here.\"",
    note: 'Rule 7: reactivation',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Don't think.",
    englishCue: 'My sister is here',
    targetPhrase: 'Mi hermana está aquí',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Today you point at things. \"This\" — \"that\" — \"that one "
        "over there\". Spanish has three flavours, where English has two. "
        "Useful, once you feel it.",
  ),
  // "este" / "esta"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "\"This\" — \"este\" for a guy-noun, \"esta\" for a woman-noun. "
        "You've been hearing \"esta\" since lesson two — \"esta noche\". "
        "It's the same word.",
    targetPhrase: 'este · esta',
    targetIpa: 'ES-te · ES-ta',
    note: 'Rule 7: anchor to "esta noche" the learner already owns',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"this restaurant\".",
    englishCue: 'this restaurant',
    targetPhrase: 'este restaurante',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Este restaurante.",
  ),
  // Introduce "bueno" — single piece
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now a useful little word. \"Good\" — \"bueno\". For a guy-noun. "
        "\"BWE-no\". The \"u\" carries a tiny W in front of the E.",
    targetPhrase: 'bueno',
    targetIpa: 'BWE-no',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Sam — \"This restaurant is very good.\"",
    englishCue: 'This restaurant is very good',
    targetPhrase: 'Este restaurante es muy bueno',
    note: 'Rule 7: reuse es, muy from L1',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Este restaurante es muy bueno.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "And listen — that's the most-said sentence at the end of any "
        "good meal in Spanish. You'll need it.",
  ),
  // "ese" / "esa"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "Now — \"that\". Something a little further. \"Ese\" or \"esa\". "
        "Same dance.",
    targetPhrase: 'ese · esa',
    targetIpa: 'ES-e · ES-a',
  ),
  // "malo" — paired with "bueno"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the partner to \"bueno\" — \"malo\". Bad. \"MA-lo\". Or "
        "\"mala\" for the other flavour.",
    targetPhrase: 'malo · mala',
    targetIpa: 'MA-lo · MA-la',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"That hotel is bad.\"",
    englishCue: 'That hotel is bad',
    targetPhrase: 'Ese hotel es malo',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays: "Ese hotel es malo.",
  ),
  // Combine — reuse pero from L1
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"This restaurant is very good, but that hotel is bad.\"",
    englishCue: 'This restaurant is very good, but that hotel is bad',
    targetPhrase: 'Este restaurante es muy bueno, pero ese hotel es malo',
    note: 'Rule 7: stitch with pero',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Este restaurante es muy bueno, pero ese hotel es malo.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Pause for a second. Eleven words. Two demonstratives, two "
        "adjectives, a connector. That's the kind of sentence that gets "
        "you respect at a dinner table.",
  ),
  // "aquel" / "aquella"
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And the third flavour — \"that one over there\". When it's "
        "really far. \"Aquel\" or \"aquella\". \"a-KEL\" or \"a-KE-ya\".",
    targetPhrase: 'aquel · aquella',
    targetIpa: 'a-KEL · a-KE-ya',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays: "Alex — \"That house over there is far.\"",
    englishCue: 'That house over there is far',
    targetPhrase: 'Aquella casa está lejos',
    note: 'Rule 7: casa, está, lejos all from L4',
  ),
  // Plurals — group together
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "And when you point at more than one — pop an \"-s\" on the end. "
        "\"Estos\". \"Esos\". \"Aquellos\". Same word, more of them.",
    targetPhrase: 'estos · esos · aquellos',
    note: 'Rule 5: plural is one transformation, all six covered as a '
        'pattern',
  ),
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Sam — \"Those friends over there speak Spanish very well.\"",
    englishCue: 'Those friends over there speak Spanish very well',
    targetPhrase: 'Aquellos amigos hablan español muy bien',
    note: 'Rule 7: amigos+L7, hablan+L5, español+L5, muy bien+L1+L5',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.sam,
    teacherSays: "Aquellos amigos hablan español muy bien.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Listen to that. \"Aquellos amigos\" — that's a phrase that "
        "carries warmth in Spanish. Native speakers point at the long-"
        "lost ones with that exact word.",
  ),
  // Big finale across L1–L8
  LessonBeat(
    kind: BeatKind.prompt,
    teacherSays:
        "Big one — take your time. \"This restaurant is very good, but "
        "that hotel over there is bad. My sister doesn't want to go "
        "tonight.\"",
    englishCue:
        "This restaurant is very good, but that hotel over there is bad. My sister doesn't want to go tonight.",
    targetPhrase:
        'Este restaurante es muy bueno, pero aquel hotel es malo. Mi hermana no quiere ir esta noche.',
    note: 'Rule 6: deep recombination L1+L2+L4+L7+L8 · introduces "quiere" '
        '(third person of L2 quiero) by ear',
  ),
  LessonBeat(
    kind: BeatKind.teach,
    teacherSays:
        "I slipped \"quiere\" in there — your old friend \"quiero\" with "
        "the third-person flavour. \"She wants\". Same trick as "
        "\"habla\" / \"tiene\". Don't worry about it.",
    targetPhrase: 'quiere',
    targetIpa: 'kee-EH-re',
    note: 'Rule 1/5: introduced in passing, never as paradigm',
  ),
  LessonBeat(
    kind: BeatKind.studentAttempt,
    speaker: Speaker.alex,
    teacherSays:
        "Este restaurante es muy bueno, pero aquel hotel es malo. Mi "
        "hermana no quiere ir esta noche.",
  ),
  LessonBeat(
    kind: BeatKind.correction,
    teacherSays:
        "Stop. Listen to what just happened. Three sentences. Eighteen "
        "words. Eight days. You went from cognates to a real "
        "conversational paragraph.",
  ),
  LessonBeat(
    kind: BeatKind.pause,
    teacherSays:
        "Take a real breath. Eight lessons in. The foundation is set. "
        "Tomorrow we step into the past, gently. Don't review anything. "
        "I've got it.",
    note: "Rule 1: explicit hand-off — 'I've got it' = teacher carries "
        "the memory",
  ),
];
