import '../models/lesson.dart';

/// Advanced Spanish — 12 lessons, ~4 hours. Picks up where Foundation
/// closes. By the end the learner has the connective tissue that turns
/// "I survive" into "I belong" — por/para fully, ser/estar fully, idiom
/// patterns, register awareness.
///
/// Curriculum spine only. Runtime LLM generates beats from objectives.
const List<Lesson> kSpanishAdvanced = [
  Lesson(
    id: 'es-a-01',
    tier: CourseTier.advanced,
    number: 1,
    title: 'Por and para — the whole map',
    subtitle: 'Every use, separated by motive vs destination.',
    minutes: 32,
    objectives: [
      'Para = destination, deadline, recipient, purpose: "para mí", '
          '"para mañana", "para usted", "para verte"',
      'Por = cause, exchange, duration, route, agent: "por dinero", '
          '"por ti", "por dos horas", "por la calle", "escrito por"',
      'Pair drills: "Lo hago por ti" vs "Lo hago para ti"',
      'Fixed expressions: por favor, por supuesto, por ejemplo, para '
          'siempre',
      'Trapdoor reuse of L1 sentences with por/para correctly chosen',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-02',
    tier: CourseTier.advanced,
    number: 2,
    title: 'Ser and estar — fully',
    subtitle: 'Permanence vs state, identity vs feeling, location vs origin.',
    minutes: 30,
    objectives: [
      'Ser: identity, origin, profession, time, possession, material',
      'Estar: location, current state/feeling, ongoing action',
      'The "same word, different meaning" pairs: ser aburrido vs estar '
          'aburrido, ser listo vs estar listo, ser bueno vs estar bueno',
      'Pattern: ser describes what you ARE; estar describes what you '
          'are DOING or FEELING right now',
      'Targets: "Soy de Madrid pero estoy en México." / "Es muy guapo, '
          'pero hoy está cansado."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-03',
    tier: CourseTier.advanced,
    number: 3,
    title: 'Tener — the idiom factory',
    subtitle: '"Tengo hambre", "tengo veinte años", "tengo ganas de".',
    minutes: 26,
    objectives: [
      'tener hambre/sed/sueño/frío/calor/miedo/prisa — physical and '
          'emotional states',
      'tener X años — age expression',
      'tener ganas de + infinitive — to feel like doing',
      'tener razón — to be right',
      'tener que ver con — to have to do with',
      'Targets: "Tengo veinte años y tengo muchas ganas de viajar." / '
          '"No tienes razón, pero no importa."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-04',
    tier: CourseTier.advanced,
    number: 4,
    title: 'Hacer — weather, time, doing',
    subtitle: '"Hace frío", "hace dos años", "hacer caso", "hacer falta".',
    minutes: 26,
    objectives: [
      'hace + weather: hace frío, calor, sol, viento, buen tiempo',
      'hace + time: hace dos años = two years ago / for two years',
      'hacer caso = to pay attention',
      'hacer falta = to be needed / to be lacking',
      'hacerse + noun = to become',
      'Targets: "Hace dos años que no te veo." / "Me hace falta tiempo."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-05',
    tier: CourseTier.advanced,
    number: 5,
    title: 'Stacking pronouns',
    subtitle: '"Me lo dio", "se lo dije" — direct + indirect together.',
    minutes: 28,
    objectives: [
      'Order: indirect before direct (me lo, te lo, nos lo)',
      'le/les + lo/la → se lo / se la (the spelling-blocker rule)',
      'Attaching to infinitive/gerund/imperative as one unit: '
          'dármelo, dándomelo, dámelo',
      'Targets: "Se lo di ayer." / "¿Puedes dármelo?"',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-06',
    tier: CourseTier.advanced,
    number: 6,
    title: 'The Spanish "they" — se constructions',
    subtitle: 'Passive se, impersonal se, "se vende", "se dice".',
    minutes: 28,
    objectives: [
      'Passive se: "Se venden coches" — cars are sold',
      'Impersonal se: "Se dice que…" — they say that…',
      'Common signs and notices: "Se prohíbe", "Se alquila", "Se busca"',
      'Distinguishing accidental se: "Se me cayó" — it fell on me',
      'Targets: "¿Cómo se dice esto en español?" / "Aquí se vive bien."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-07',
    tier: CourseTier.advanced,
    number: 7,
    title: 'He said that I',
    subtitle: 'Reported speech and tense backshifts.',
    minutes: 30,
    objectives: [
      'Direct → indirect: "Voy" → Dijo que iba',
      'Tense shifts: present → imperfect, preterite → pluperfect, '
          'future → conditional',
      'Reported questions: dijo si / dijo cuándo / dijo dónde',
      'Reported commands: me dijo que viniera (past subjunctive)',
      'Targets: "Me dijo que iba a llamarme, pero no me llamó."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-08',
    tier: CourseTier.advanced,
    number: 8,
    title: 'If — the three conditions',
    subtitle: 'Real, hypothetical, impossible — the si families.',
    minutes: 32,
    objectives: [
      'Type 1 (real): si + present, future/imperative — "Si tienes '
          'tiempo, llámame."',
      'Type 2 (hypothetical present): si + past subjunctive, '
          'conditional — "Si tuviera tiempo, te llamaría."',
      'Type 3 (impossible past): si + pluperfect subjunctive, '
          'conditional perfect — "Si hubiera tenido tiempo, te habría '
          'llamado."',
      'Mixed: "Si me hubieras escuchado, ahora estarías aquí."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-09',
    tier: CourseTier.advanced,
    number: 9,
    title: 'Looking for someone who',
    subtitle: 'Subjunctive in adjective clauses.',
    minutes: 26,
    objectives: [
      'Trigger: indefinite or non-existent antecedent → subjunctive',
      'Contrast: "Tengo un amigo que habla inglés" vs "Busco un amigo '
          'que hable inglés"',
      'Negative: "No hay nadie que sepa eso." → subjunctive',
      'Targets: "Busco a alguien que pueda ayudarme." / "No conozco a '
          'nadie que viva allí."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-10',
    tier: CourseTier.advanced,
    number: 10,
    title: 'However, although, nevertheless',
    subtitle: 'The discourse markers natives weave through every paragraph.',
    minutes: 26,
    objectives: [
      'sin embargo = however, no obstante = nevertheless',
      'aunque + indicative (fact) vs aunque + subjunctive (concession)',
      'a pesar de que / a pesar de + infinitive',
      'en cambio = on the other hand',
      'por lo tanto / así que = therefore / so',
      'Targets: "Estoy cansado, sin embargo voy a ir." / "Aunque llueva, '
          'iremos."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-11',
    tier: CourseTier.advanced,
    number: 11,
    title: 'Hedging like a native',
    subtitle: 'Quizás, tal vez, a lo mejor — softening every claim.',
    minutes: 24,
    objectives: [
      'tal vez / quizás + subjunctive (uncertain)',
      'a lo mejor + indicative (more colloquial)',
      'puede que / puede ser que + subjunctive',
      'parece que / me parece que',
      'Targets: "Tal vez tengas razón." / "A lo mejor viene mañana." / '
          '"Me parece que está cansado."',
    ],
    beats: [],
  ),
  Lesson(
    id: 'es-a-12',
    tier: CourseTier.advanced,
    number: 12,
    title: 'Casual, polite, intimate',
    subtitle: 'Tú, vos, usted — register choices that change every sentence.',
    minutes: 26,
    objectives: [
      'tú vs usted — when to switch and how to do it gracefully',
      'vos in the Río de la Plata: vos sos, vos tenés, vos querés',
      'Casual fillers: pues, bueno, vale, vamos, oye, mira, a ver',
      'Politeness softeners: si no te importa, si no le molesta',
      'Targets: register-shifting the same sentence for "stranger on '
          'the street" / "old friend" / "Buenos Aires" — say each version',
    ],
    beats: [],
  ),
];
