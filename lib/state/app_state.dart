import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/courses.dart';
import '../models/lesson.dart';

enum LearnerLevel { beginner, intermediate, advanced }

extension LearnerLevelLabel on LearnerLevel {
  String get label => switch (this) {
        LearnerLevel.beginner => 'Beginner',
        LearnerLevel.intermediate => 'Intermediate',
        LearnerLevel.advanced => 'Advanced',
      };

  String get short => switch (this) {
        LearnerLevel.beginner => 'Beginner',
        LearnerLevel.intermediate => 'Intermediate',
        LearnerLevel.advanced => 'Advanced',
      };
}

/// Single source of truth for everything outside the widget tree:
/// onboarding status, selected language, completed lessons, streak,
/// teacher persona, and pro subscription state.
class AppState extends ChangeNotifier {
  AppState();

  static const _kOnboardingDone = 'onboarding_done';
  static const _kSelectedCourse = 'selected_course';
  static const _kLearnerName = 'learner_name';
  static const _kPersona = 'teacher_persona';
  static const _kCompletedLessons = 'completed_lessons';
  static const _kStreak = 'streak_count';
  static const _kLastSessionDate = 'last_session_date';
  static const _kIsPro = 'is_pro';
  static const _kSessionDates = 'session_dates';
  static const _kLevel = 'learner_level';
  static const _kCurrentLesson = 'current_lesson_id';

  bool _ready = false;
  bool get ready => _ready;

  bool _onboardingDone = false;
  bool get onboardingDone => _onboardingDone;

  String _learnerName = '';
  String get learnerName => _learnerName;

  String _selectedCourseCode = 'es';
  String get selectedCourseCode => _selectedCourseCode;
  LanguageCourse get selectedCourse =>
      kCourses.firstWhere((c) => c.code == _selectedCourseCode,
          orElse: () => kCourses.first);

  String _teacherPersona = _kDefaultPersona;
  String get teacherPersona => _teacherPersona;

  Set<String> _completedLessons = <String>{};
  Set<String> get completedLessons => _completedLessons;

  int _streak = 0;
  int get streak => _streak;

  String _lastSessionDate = '';
  String get lastSessionDate => _lastSessionDate;

  bool _isPro = false;
  bool get isPro => _isPro;

  Set<String> _sessionDates = <String>{};
  Set<String> get sessionDates => _sessionDates;

  LearnerLevel _level = LearnerLevel.beginner;
  LearnerLevel get level => _level;

  String? _currentLessonId;
  String? get currentLessonId => _currentLessonId;

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    _onboardingDone = p.getBool(_kOnboardingDone) ?? false;
    _learnerName = p.getString(_kLearnerName) ?? '';
    _selectedCourseCode = p.getString(_kSelectedCourse) ?? 'es';
    _teacherPersona = p.getString(_kPersona) ?? _kDefaultPersona;
    _completedLessons =
        (p.getStringList(_kCompletedLessons) ?? const <String>[]).toSet();
    _streak = p.getInt(_kStreak) ?? 0;
    _lastSessionDate = p.getString(_kLastSessionDate) ?? '';
    _isPro = p.getBool(_kIsPro) ?? false;
    _sessionDates =
        (p.getStringList(_kSessionDates) ?? const <String>[]).toSet();
    final levelIdx = p.getInt(_kLevel) ?? 0;
    _level = LearnerLevel.values[levelIdx.clamp(0, LearnerLevel.values.length - 1)];
    _currentLessonId = p.getString(_kCurrentLesson);
    _ready = true;
    notifyListeners();
  }

  Future<void> setLevel(LearnerLevel level) async {
    _level = level;
    // Switching level resets the current-lesson pointer so the dropdown
    // jumps to the first lesson of the new tier.
    _currentLessonId = null;
    final p = await SharedPreferences.getInstance();
    await p.setInt(_kLevel, level.index);
    await p.remove(_kCurrentLesson);
    notifyListeners();
  }

  Future<void> setCurrentLesson(String lessonId) async {
    _currentLessonId = lessonId;
    final p = await SharedPreferences.getInstance();
    await p.setString(_kCurrentLesson, lessonId);
    notifyListeners();
  }

  Future<void> finishOnboarding({
    required String name,
    required String courseCode,
  }) async {
    final p = await SharedPreferences.getInstance();
    _learnerName = name.trim();
    _selectedCourseCode = courseCode;
    _onboardingDone = true;
    await p.setBool(_kOnboardingDone, true);
    await p.setString(_kLearnerName, _learnerName);
    await p.setString(_kSelectedCourse, _selectedCourseCode);
    notifyListeners();
  }

  Future<void> selectCourse(String code) async {
    _selectedCourseCode = code;
    final p = await SharedPreferences.getInstance();
    await p.setString(_kSelectedCourse, code);
    notifyListeners();
  }

  Future<void> setPersona(String value) async {
    _teacherPersona = value.isEmpty ? _kDefaultPersona : value;
    final p = await SharedPreferences.getInstance();
    await p.setString(_kPersona, _teacherPersona);
    notifyListeners();
  }

  Future<void> resetPersona() async => setPersona(_kDefaultPersona);

  Future<void> markLessonComplete(String lessonId) async {
    _completedLessons.add(lessonId);
    await _registerSessionToday();
    final p = await SharedPreferences.getInstance();
    await p.setStringList(_kCompletedLessons, _completedLessons.toList());
    notifyListeners();
  }

  Future<void> _registerSessionToday() async {
    final today = _todayKey();
    if (_lastSessionDate == today) return;
    final yesterday = _dayKey(DateTime.now().subtract(const Duration(days: 1)));
    if (_lastSessionDate == yesterday) {
      _streak += 1;
    } else {
      _streak = 1;
    }
    _lastSessionDate = today;
    _sessionDates.add(today);
    final p = await SharedPreferences.getInstance();
    await p.setInt(_kStreak, _streak);
    await p.setString(_kLastSessionDate, today);
    await p.setStringList(_kSessionDates, _sessionDates.toList());
  }

  Future<void> setPro(bool value) async {
    _isPro = value;
    final p = await SharedPreferences.getInstance();
    await p.setBool(_kIsPro, value);
    notifyListeners();
  }

  /// Total minutes of lessons completed in the selected course.
  int get minutesCompleted {
    final course = selectedCourse;
    return course.lessons
        .where((l) => _completedLessons.contains(l.id))
        .fold(0, (sum, l) => sum + l.minutes);
  }

  static String _todayKey() => _dayKey(DateTime.now());
  static String _dayKey(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
}

const String _kDefaultPersona =
    'Marco — a warm, witty teacher in their late 30s. Voice low and unhurried, '
    'lots of pauses, never patronizing. Treats you like a sharp adult catching '
    'up to a secret you should already know. Drops the occasional dry joke '
    'and never apologises for slowing down.';
