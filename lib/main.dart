import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MinikSayeApp());
}

const _uswaLogoAsset = 'assets/images/uswa_cocuk_logo.png';

class SayeColors {
  static const background = Color(0xFFFFFBF0);
  static const sand = Color(0xFFF5F2ED);
  static const clay = Color(0xFFE5D9C8);
  static const text = Color(0xFF35322D);
  static const muted = Color(0xFF827A70);
  static const primary = Color(0xFF6F8FA3);
  static const secondary = Color(0xFF8AA384);
  static const terracotta = Color(0xFFC9795C);
  static const accent = Color(0xFFD6A74A);
  static const success = Color(0xFF7DAA7B);
}

class MinikSayeApp extends StatelessWidget {
  const MinikSayeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Uswa Çocuk',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: SayeColors.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: SayeColors.primary,
          surface: SayeColors.background,
        ),
        fontFamily: GoogleFonts.ubuntu().fontFamily,
        textTheme: _ubuntuTextTheme(),
        primaryTextTheme: _ubuntuTextTheme(),
        inputDecorationTheme: InputDecorationTheme(
          hintStyle: _ubuntuTextTheme().bodyMedium?.copyWith(
            color: SayeColors.muted.withValues(alpha: .55),
            fontWeight: FontWeight.w600,
          ),
        ),
        snackBarTheme: SnackBarThemeData(
          contentTextStyle: _ubuntuTextTheme().bodyMedium?.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      home: const MinikSayeShell(),
    );
  }
}

TextTheme _ubuntuTextTheme() {
  final base = GoogleFonts.ubuntuTextTheme(
    ThemeData.light().textTheme,
  ).apply(bodyColor: SayeColors.text, displayColor: SayeColors.text);
  return base.copyWith(
    displayLarge: base.displayLarge?.copyWith(
      fontSize: 40,
      height: 1.12,
      fontWeight: FontWeight.w800,
    ),
    displayMedium: base.displayMedium?.copyWith(
      fontSize: 34,
      height: 1.16,
      fontWeight: FontWeight.w800,
    ),
    headlineLarge: base.headlineLarge?.copyWith(
      fontSize: 30,
      height: 1.2,
      fontWeight: FontWeight.w800,
    ),
    headlineMedium: base.headlineMedium?.copyWith(
      fontSize: 26,
      height: 1.24,
      fontWeight: FontWeight.w800,
    ),
    titleLarge: base.titleLarge?.copyWith(
      fontSize: 22,
      height: 1.28,
      fontWeight: FontWeight.w800,
    ),
    titleMedium: base.titleMedium?.copyWith(
      fontSize: 18,
      height: 1.35,
      fontWeight: FontWeight.w700,
    ),
    bodyLarge: base.bodyLarge?.copyWith(
      fontSize: 17,
      height: 1.48,
      fontWeight: FontWeight.w500,
    ),
    bodyMedium: base.bodyMedium?.copyWith(
      fontSize: 15,
      height: 1.46,
      fontWeight: FontWeight.w500,
    ),
    bodySmall: base.bodySmall?.copyWith(
      fontSize: 13,
      height: 1.4,
      fontWeight: FontWeight.w500,
    ),
    labelLarge: base.labelLarge?.copyWith(
      fontSize: 14,
      height: 1.24,
      fontWeight: FontWeight.w800,
    ),
    labelMedium: base.labelMedium?.copyWith(
      fontSize: 12,
      height: 1.25,
      fontWeight: FontWeight.w800,
    ),
    labelSmall: base.labelSmall?.copyWith(
      fontSize: 10,
      height: 1.2,
      fontWeight: FontWeight.w800,
    ),
  );
}

enum AppMode { entry, onboarding, child, hafiz, parent }

enum ChildScreen {
  home,
  quranGarden,
  letters,
  quranSounds,
  quranLetterForms,
  quranJoining,
  quranWords,
  quranReading,
  quranSurahs,
  virtues,
  duas,
  badges,
}

enum ParentScreen {
  dashboard,
  children,
  content,
  reports,
  subscription,
  settings,
}

enum ParentStudentKind { child, hafiz }

class ParentStudentRecord {
  const ParentStudentRecord({
    required this.id,
    required this.name,
    required this.kind,
    required this.badgeColor,
    required this.levelLabel,
    required this.progress,
    required this.primaryStatLabel,
    required this.primaryStatValue,
    required this.secondaryStatLabel,
    required this.secondaryStatValue,
    required this.todaySummary,
    required this.focusTitle,
    required this.focusBody,
    required this.recentItems,
    required this.totalPoints,
  });

  final String id;
  final String name;
  final ParentStudentKind kind;
  final Color badgeColor;
  final String levelLabel;
  final double progress;
  final String primaryStatLabel;
  final String primaryStatValue;
  final String secondaryStatLabel;
  final String secondaryStatValue;
  final String todaySummary;
  final String focusTitle;
  final String focusBody;
  final List<String> recentItems;
  final int totalPoints;
}

class ChildProfile {
  const ChildProfile({
    required this.name,
    required this.age,
    required this.level,
    required this.totalPoints,
    required this.dailyGoalMinutes,
    required this.progressMinutes,
    required this.weeklyStreak,
  });

  final String name;
  final int age;
  final String level;
  final int totalPoints;
  final int dailyGoalMinutes;
  final int progressMinutes;
  final int weeklyStreak;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'age': age,
      'level': level,
      'totalPoints': totalPoints,
      'dailyGoalMinutes': dailyGoalMinutes,
      'progressMinutes': progressMinutes,
      'weeklyStreak': weeklyStreak,
    };
  }

  factory ChildProfile.fromJson(Map<String, dynamic> json) {
    return ChildProfile(
      name: (json['name'] ?? '') as String,
      age: (json['age'] ?? 5) as int,
      level: (json['level'] ?? 'Başlangıç') as String,
      totalPoints: (json['totalPoints'] ?? 0) as int,
      dailyGoalMinutes: (json['dailyGoalMinutes'] ?? 10) as int,
      progressMinutes: (json['progressMinutes'] ?? 0) as int,
      weeklyStreak: (json['weeklyStreak'] ?? 0) as int,
    );
  }
}

const initialChildProfile = ChildProfile(
  name: '',
  age: 5,
  level: 'Başlangıç',
  totalPoints: 0,
  dailyGoalMinutes: 10,
  progressMinutes: 0,
  weeklyStreak: 0,
);

class LetterItem {
  const LetterItem({
    required this.char,
    required this.name,
    required this.example,
    required this.rhyme,
    required this.learningGoal,
    required this.valueConnection,
    required this.status,
    required this.writingSteps,
    required this.strokeDirection,
    required this.motorFocus,
    required this.introVoice,
    required this.miniGame,
    required this.sensoryActivity,
    required this.difficultyLevel,
    required this.soundNumber,
    required this.pronunciationNote,
    this.exampleImageAsset,
  });

  final String char;
  final String name;
  final String example;
  final List<String> rhyme;
  final String learningGoal;
  final String valueConnection;
  final String status;
  final List<String> writingSteps;
  final String strokeDirection;
  final String motorFocus;
  final String introVoice;
  final String miniGame;
  final String sensoryActivity;
  final String difficultyLevel;
  final int soundNumber;
  final String pronunciationNote;
  final String? exampleImageAsset;
}

enum QuranGardenModuleStatus { active, comingSoon }

class QuranGardenModuleConfig {
  const QuranGardenModuleConfig({
    required this.screen,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.status,
    this.hint,
  });

  final ChildScreen screen;
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final QuranGardenModuleStatus status;
  final String? hint;
}

enum SoundMarkType { ustun, esre, otre }

class SoundLessonSoundItem {
  const SoundLessonSoundItem({
    required this.id,
    required this.type,
    required this.form,
    required this.label,
    required this.listenTitle,
    required this.listenDescription,
    required this.exampleBody,
    required this.reminderWord,
    required this.correctFeedback,
    required this.retryFeedback,
    this.audioAsset,
  });

  final String id;
  final SoundMarkType type;
  final String form;
  final String label;
  final String listenTitle;
  final String listenDescription;
  final String exampleBody;
  final String reminderWord;
  final String correctFeedback;
  final String retryFeedback;
  final String? audioAsset;
}

class SoundLessonItem {
  const SoundLessonItem({
    required this.id,
    required this.letterIndex,
    required this.letterName,
    required this.arabicGlyphBase,
    required this.title,
    required this.listSubtitle,
    required this.introText,
    required this.introNote,
    required this.completionText,
    required this.soundItems,
  });

  final String id;
  final int letterIndex;
  final String letterName;
  final String arabicGlyphBase;
  final String title;
  final String listSubtitle;
  final String introText;
  final String introNote;
  final String completionText;
  final List<SoundLessonSoundItem> soundItems;
}

class JoiningLessonUnit {
  const JoiningLessonUnit({required this.letterName, required this.markType});

  final String letterName;
  final SoundMarkType markType;
}

class JoiningLessonItem {
  const JoiningLessonItem({
    required this.id,
    required this.title,
    required this.description,
    required this.previewUnits,
    required this.units,
    required this.matchPool,
    required this.quizOptions,
    required this.correctOptionIndex,
    required this.introText,
    required this.firstStepText,
    required this.secondStepText,
    required this.listenPrompt,
    required this.matchPrompt,
    required this.quizPrompt,
    required this.completionText,
  });

  final String id;
  final String title;
  final String description;
  final List<JoiningLessonUnit> previewUnits;
  final List<JoiningLessonUnit> units;
  final List<JoiningLessonUnit> matchPool;
  final List<List<JoiningLessonUnit>> quizOptions;
  final int correctOptionIndex;
  final String introText;
  final String firstStepText;
  final String secondStepText;
  final String listenPrompt;
  final String matchPrompt;
  final String quizPrompt;
  final String completionText;
}

enum JoiningLessonCardState { completed, inProgress, next, open, locked }

class WordLessonItem {
  const WordLessonItem({
    required this.id,
    required this.title,
    required this.description,
    required this.arabicWord,
    required this.meaningLabelTr,
    required this.icon,
    required this.audioUnits,
    required this.quizOptions,
    required this.correctOptionIndex,
    required this.orderParts,
    required this.shuffledOrderParts,
    required this.introText,
    required this.imagePrompt,
    required this.quizPrompt,
    required this.orderPrompt,
    required this.repeatPrompt,
    required this.completionText,
  });

  final String id;
  final String title;
  final String description;
  final String arabicWord;
  final String meaningLabelTr;
  final IconData icon;
  final List<JoiningLessonUnit> audioUnits;
  final List<String> quizOptions;
  final int correctOptionIndex;
  final List<String> orderParts;
  final List<String> shuffledOrderParts;
  final String introText;
  final String imagePrompt;
  final String quizPrompt;
  final String orderPrompt;
  final String repeatPrompt;
  final String completionText;
}

enum WordLessonCardState { completed, inProgress, next, open, locked }

class LetterFormItem {
  const LetterFormItem({
    required this.name,
    required this.baseGlyph,
    required this.isolatedForm,
    required this.initialForm,
    required this.medialForm,
    required this.finalForm,
    required this.joinsToNext,
    required this.note,
  });

  final String name;
  final String baseGlyph;
  final String isolatedForm;
  final String? initialForm;
  final String? medialForm;
  final String finalForm;
  final bool joinsToNext;
  final String note;
}

class LetterFormQuizOption {
  const LetterFormQuizOption({required this.display, this.caption});

  final String display;
  final String? caption;
}

class LetterFormLessonItem {
  const LetterFormLessonItem({
    required this.id,
    required this.title,
    required this.description,
    required this.focusLetterName,
    required this.relatedLetterNames,
    required this.introText,
    required this.quizPrompt,
    required this.quizOptions,
    required this.correctOptionIndex,
    required this.completionText,
  });

  final String id;
  final String title;
  final String description;
  final String focusLetterName;
  final List<String> relatedLetterNames;
  final String introText;
  final String quizPrompt;
  final List<LetterFormQuizOption> quizOptions;
  final int correctOptionIndex;
  final String completionText;
}

enum LetterFormLessonCardState { completed, inProgress, next, open, locked }

LetterItem _quranLetter(
  String char,
  String name,
  String example, {
  required int soundNumber,
  String status = 'Kilitli',
  String value = 'Dikkat',
  String difficulty = 'Kolay',
  String direction = 'Sağdan Sola',
  String motor = 'Harf Formu',
  String? rhymeLine,
  String? rhymeSecondLine,
  required String pronunciationNote,
  List<String>? steps,
  String? exampleImageAsset,
}) {
  return LetterItem(
    char: char,
    name: name,
    example: example,
    rhyme: [
      rhymeLine ?? '$name harfi geldi bize',
      rhymeSecondLine ?? '$example ile gülümsedi yüzümüze',
    ],
    learningGoal: '$name harfini tanıma ve ses farkındalığı',
    valueConnection: value,
    status: status,
    writingSteps:
        steps ??
        [
          '$name harfinin ana gövdesini takip et.',
          'Nokta veya kuyruğunu dikkatlice tamamla.',
        ],
    strokeDirection: direction,
    motorFocus: motor,
    introVoice:
        'Bu $name harfi, Kur\'an alfabesinin güzel harflerinden biridir.',
    miniGame: '$name harfini bul',
    sensoryActivity: '$name harfini kumda veya parmak boyasıyla çiz.',
    difficultyLevel: difficulty,
    soundNumber: soundNumber,
    pronunciationNote: pronunciationNote,
    exampleImageAsset: exampleImageAsset,
  );
}

final letters = <LetterItem>[
  _quranLetter(
    'ا',
    'Elif',
    'Elma',
    soundNumber: 1,
    rhymeLine: 'Elma elde, Elif önde.',
    rhymeSecondLine: 'Elif gelir usulca, başlar sesler tatlıca.',
    pronunciationNote: 'Açık ve sade bir başlangıç sesi.',
    status: 'Devam Ediyor',
    value: 'Doğruluk',
    direction: 'Yukarıdan Aşağı',
    motor: 'Dikey Çizgi',
    steps: ['Yukarıdan aşağı düz bir çizgi çek.'],
    exampleImageAsset: 'assets/images/elif_elma.svg',
  ),
  _quranLetter(
    'ب',
    'Be',
    'Balık',
    soundNumber: 2,
    rhymeLine: 'Balık baktı, Be’yi tattı.',
    rhymeSecondLine: 'Be başında belli olur, dudak açılır kapanır.',
    pronunciationNote: 'Dudaklar kapanıp açılarak söylenir.',
    exampleImageAsset: 'assets/images/be_balik.svg',
    status: 'Yeni',
    value: 'Paylaşma',
    direction: 'Soldan Sağa',
    motor: 'Kavisli Çizim',
    steps: ['Soldan sağa kavisli bir çizgi çiz.', 'Altına bir nokta koy.'],
  ),
  _quranLetter(
    'ت',
    'Te',
    'Top',
    soundNumber: 3,
    rhymeLine: 'Top tıp tıp, Te der çık.',
    rhymeSecondLine: 'Te sesi önden gelir, söyleyince hemen belirir.',
    pronunciationNote: 'İnce ve net bir t sesi.',
    exampleImageAsset: 'assets/images/te_top.svg',
    direction: 'Soldan Sağa',
    motor: 'İki Nokta',
    steps: ['Be gibi gövde çiz.', 'Üstüne iki nokta koy.'],
  ),
  _quranLetter(
    'ث',
    'Se',
    'Sepet',
    soundNumber: 4,
    rhymeLine: 'Sepet sessiz, Se’yi sez biz.',
    rhymeSecondLine: 'İnce söyler minik dil, dikkat eder güzelce bil.',
    pronunciationNote: 'Dil dişlere yaklaşır, ince söylenir.',
    exampleImageAsset: 'assets/images/se_sepet.svg',
    value: 'Sabır',
    difficulty: 'Orta',
    direction: 'Soldan Sağa',
    motor: 'Üçlü Nokta',
    steps: ['Gövdeyi çiz.', 'Üstüne üç nokta koy.'],
  ),
  _quranLetter(
    'ج',
    'Cim',
    'Civciv',
    soundNumber: 5,
    rhymeLine: 'Civciv cik cik, Cim derdik.',
    rhymeSecondLine: 'Cim gelince neşe doğar, küçük sesler tatlı çağlar.',
    pronunciationNote: 'Yumuşak ve neşeli bir sesle söylenir.',
    exampleImageAsset: 'assets/images/cim_civciv.svg',
    motor: 'Kavis ve Nokta',
  ),
  _quranLetter(
    'ح',
    'Ha',
    'Hurma',
    soundNumber: 6,
    rhymeLine: 'Hurma hafif, Ha da latif.',
    rhymeSecondLine: 'Boğazdan gelir yumuşakça, söyleyelim sakince.',
    pronunciationNote: 'Boğazdan yumuşak çıkar.',
    exampleImageAsset: 'assets/images/ha_hurma.svg',
    value: 'Sakinlik',
    motor: 'Boğaz Sesi',
  ),
  _quranLetter(
    'خ',
    'Hı',
    'Hırka',
    soundNumber: 22,
    rhymeLine: 'Hırka hışır, Hı biraz taşır.',
    rhymeSecondLine: 'Biraz derin, biraz uzak, sesi çıkar yavaş yavaş.',
    pronunciationNote: 'Boğazdan, hafif hırıltılı çıkar.',
    exampleImageAsset: 'assets/images/hi_hirka.svg',
    value: 'Cesaret',
    difficulty: 'Orta',
    motor: 'Üst Nokta',
  ),
  _quranLetter(
    'د',
    'Dal',
    'Davul',
    soundNumber: 7,
    rhymeLine: 'Davul dum dum, Dal gelir tum tum.',
    rhymeSecondLine: 'Dal sesi net duyulur, başta gelince tanınır.',
    pronunciationNote: 'Kısa ve net bir ses.',
    exampleImageAsset: 'assets/images/dal_davul.svg',
    motor: 'Kısa Kavis',
    steps: ['Kısa ve açık bir kavis çiz.'],
  ),
  _quranLetter(
    'ذ',
    'Zel',
    'Zeytin',
    soundNumber: 8,
    rhymeLine: 'Zeytin dizildi, Zel de sezildi.',
    rhymeSecondLine: 'Dil yaklaşır dişlerine, ses dokunur izlerine.',
    pronunciationNote: 'Dil dişlere yaklaşarak söylenir.',
    exampleImageAsset: 'assets/images/zel_zeytin.svg',
    difficulty: 'Orta',
    motor: 'Tek Nokta',
    steps: ['Dal gibi kavis çiz.', 'Üstüne bir nokta koy.'],
  ),
  _quranLetter(
    'ر',
    'Ra',
    'Rüzgâr',
    soundNumber: 9,
    rhymeLine: 'Rüzgâr eser, Ra çabuk gezer.',
    rhymeSecondLine: 'Ra gelir akıp gider, dilde hafif dönüp geçer.',
    pronunciationNote: 'Akıcı ve hafif bir r sesi.',
    motor: 'Kuyruk Çizgisi',
    steps: ['Yumuşak aşağı inen çizgiyi takip et.'],
  ),
  _quranLetter(
    'ز',
    'Ze',
    'Zürafa',
    soundNumber: 10,
    rhymeLine: 'Zürafa zarif, Ze de şerif.',
    rhymeSecondLine: 'Ze sesi ince akar, başta gelince hemen çıkar.',
    pronunciationNote: 'İnce ve açık bir z sesi.',
    exampleImageAsset: 'assets/images/ze_zurafa.svg',
    motor: 'Kuyruk ve Nokta',
    steps: ['Ra gibi çiz.', 'Üstüne bir nokta koy.'],
  ),
  _quranLetter(
    'س',
    'Sin',
    'Saat',
    soundNumber: 11,
    rhymeLine: 'Saat sayar, Sin de duyar.',
    rhymeSecondLine: 'Sin sesi ince ince, kulağa gelir güzelce.',
    pronunciationNote: 'İnce bir s sesi.',
    exampleImageAsset: 'assets/images/sin_saat.svg',
    value: 'Nezaket',
    difficulty: 'Orta',
    motor: 'Diş Formu',
  ),
  _quranLetter(
    'ش',
    'Şın',
    'Şemsiye',
    soundNumber: 12,
    rhymeLine: 'Şemsiye aç, Şın’ı da saç.',
    rhymeSecondLine: 'Şın deyince ses yayılır, yağmur gibi hoş duyulur.',
    pronunciationNote: 'Belirgin ve yumuşak bir ş sesi.',
    exampleImageAsset: 'assets/images/shin_semsiye.svg',
    value: 'Şükür',
    difficulty: 'Orta',
    motor: 'Üç Nokta',
  ),
  _quranLetter(
    'ص',
    'Sad',
    'Sabun',
    soundNumber: 23,
    rhymeLine: 'Sabun köpürür, Sad kalın yürür.',
    rhymeSecondLine: 'Biraz dolgun, biraz geniş, sesi gelir daha belirgin.',
    pronunciationNote: 'Kalınca ve dolgun söylenir.',
    exampleImageAsset: 'assets/images/sad_sabun.svg',
    value: 'Azim',
    difficulty: 'Orta',
    motor: 'Geniş Gövde',
  ),
  _quranLetter(
    'ض',
    'Dad',
    'Dama',
    soundNumber: 24,
    rhymeLine: 'Dama dizilir, Dad dolu gelir.',
    rhymeSecondLine: 'Kalınca söylenir bu ses, dikkat ister herkes.',
    pronunciationNote: 'Kalın ve güçlü bir d sesi gibi duyulur.',
    value: 'Kararlılık',
    difficulty: 'Zor',
    motor: 'Geniş Gövde ve Nokta',
  ),
  _quranLetter(
    'ط',
    'Tı',
    'Tırtıl',
    soundNumber: 25,
    rhymeLine: 'Tırtıl tık tık, Tı der çıkar.',
    rhymeSecondLine: 'Tı sesi tok duyulur, söylenince güçlü olur.',
    pronunciationNote: 'Kalın ve tok bir t sesi.',
    exampleImageAsset: 'assets/images/ti_tirtil.svg',
    value: 'Düzen',
    difficulty: 'Orta',
    motor: 'Dikey Sap',
  ),
  _quranLetter(
    'ظ',
    'Zı',
    'Zıpzıp',
    soundNumber: 26,
    rhymeLine: 'Zıpzıp zıplar, Zı güçlü çıkar.',
    rhymeSecondLine: 'Biraz kalın söyleyelim, sesi güzel dinleyelim.',
    pronunciationNote: 'Kalınca söylenir, ince z gibi değildir.',
    value: 'Dikkat',
    difficulty: 'Zor',
    motor: 'Sap ve Nokta',
  ),
  _quranLetter(
    'ع',
    'Ayn',
    'Ayna',
    soundNumber: 13,
    rhymeLine: 'Ayna parlar, Ayn derin akar.',
    rhymeSecondLine: 'İçten gelir yavaş yavaş, öğreniriz arkadaş.',
    pronunciationNote: 'Boğazın içinden gelen derin bir ses.',
    exampleImageAsset: 'assets/images/ayn_ayna.svg',
    value: 'Sevgi',
    difficulty: 'Zor',
    motor: 'Boğaz Sesi',
  ),
  _quranLetter(
    'غ',
    'Gayn',
    'Gayret',
    soundNumber: 27,
    rhymeLine: 'Gayret güzel, Gayn derin ve özel.',
    rhymeSecondLine: 'Boğazın içinden doğar, dikkat eden onu duyar.',
    pronunciationNote: 'Boğazın gerisinden çıkan derin bir ses.',
    value: 'Merak',
    difficulty: 'Zor',
    motor: 'Boğaz Sesi ve Nokta',
  ),
  _quranLetter(
    'ف',
    'Fe',
    'Fener',
    soundNumber: 14,
    rhymeLine: 'Fener parlar, Fe önde başlar.',
    rhymeSecondLine: 'Fe sesi hafif eser, dişle dudak birlikte gezer.',
    pronunciationNote: 'Alt dudak ve üst dişle söylenir.',
    exampleImageAsset: 'assets/images/fe_fener.svg',
    motor: 'Üst Nokta',
  ),
  _quranLetter(
    'ق',
    'Kaf',
    'Kartal',
    soundNumber: 28,
    rhymeLine: 'Kartal uçar, Kaf arkadan çıkar.',
    rhymeSecondLine: 'Biraz geriden duyulur, tok bir sesle tanınır.',
    pronunciationNote: 'Arkadan gelen kalın bir k sesi.',
    exampleImageAsset: 'assets/images/kaf_kartal.svg',
    value: 'Özen',
    difficulty: 'Orta',
    motor: 'İki Nokta',
  ),
  _quranLetter(
    'ك',
    'Kef',
    'Kedi',
    soundNumber: 15,
    rhymeLine: 'Kedi koşar, Kef önden çıkar.',
    rhymeSecondLine: 'Kef sesi ince gelir, başta hemen kendin bilir.',
    pronunciationNote: 'Önden ve yumuşak söylenir.',
    exampleImageAsset: 'assets/images/kef_kedi.svg',
    value: 'Öğrenme',
    difficulty: 'Orta',
    motor: 'Köşe Formu',
  ),
  _quranLetter(
    'ل',
    'Lam',
    'Lale',
    soundNumber: 16,
    rhymeLine: 'Lale açar, Lam da başlar.',
    rhymeSecondLine: 'Lam sesi dilde parlar, söyleyince tatlı akar.',
    pronunciationNote: 'Dil ucuyla net söylenir.',
    value: 'Sorumluluk',
    motor: 'Uzun Sap',
  ),
  _quranLetter(
    'م',
    'Mim',
    'Muz',
    soundNumber: 17,
    rhymeLine: 'Muz mis gibi, Mim dudak gibi.',
    rhymeSecondLine: 'Mim deyince dudak kapanır, sonra ses yumuşak uzanır.',
    pronunciationNote: 'Dudaklar kapanarak söylenir.',
    exampleImageAsset: 'assets/images/mim_muz.svg',
    value: 'Neşe',
    motor: 'Yuvarlak Gövde',
  ),
  _quranLetter(
    'ن',
    'Nun',
    'Nar',
    soundNumber: 18,
    rhymeLine: 'Nar neşeli, Nun dengeli.',
    rhymeSecondLine: 'Nun sesi nazlı nazlı, söylenişi pek tatlı.',
    pronunciationNote: 'Dil ucu ve geniz desteğiyle duyulur.',
    exampleImageAsset: 'assets/images/nun_nar.svg',
    value: 'Sabır',
    motor: 'Tek Nokta',
  ),
  _quranLetter(
    'ه',
    'He',
    'Hediye',
    soundNumber: 19,
    rhymeLine: 'Hediye hoş, He yumuşak boş.',
    rhymeSecondLine: 'He sesi hafif eser, yavaş söylenince güzelleşir.',
    pronunciationNote: 'Yumuşak ve hafif bir h sesi.',
    value: 'Huzur',
    difficulty: 'Orta',
    motor: 'Kapalı Gövde',
  ),
  _quranLetter(
    'و',
    'Vav',
    'Vapur',
    soundNumber: 20,
    rhymeLine: 'Vapur varır, Vav yuvarlanır.',
    rhymeSecondLine: 'Dudak biraz öne gelir, Vav sesi tatlı belirir.',
    pronunciationNote: 'Dudak yuvarlanarak söylenir.',
    value: 'Vefa',
    motor: 'Küçük Kavis',
  ),
  _quranLetter(
    'ي',
    'Ye',
    'Yıldız',
    soundNumber: 21,
    rhymeLine: 'Yıldız yanar, Ye önde parlar.',
    rhymeSecondLine: 'Ye sesi ince akar, çocuk onu çabuk kapar.',
    pronunciationNote: 'İnce ve akıcı bir y sesi.',
    value: 'Umut',
    motor: 'Alt Nokta',
  ),
];

const quranGardenModules = <QuranGardenModuleConfig>[
  QuranGardenModuleConfig(
    screen: ChildScreen.letters,
    title: 'Harf Bahçesi',
    description: 'Harfleri tanı, dinle, tekrar et ve çiz.',
    icon: Icons.menu_book_rounded,
    color: SayeColors.primary,
    status: QuranGardenModuleStatus.active,
    hint: 'İlk adım burada başlıyor.',
  ),
  QuranGardenModuleConfig(
    screen: ChildScreen.quranSounds,
    title: 'Ses Bahçesi',
    description: 'Üstün, esre ve ötre ile harflerin sesini keşfet.',
    icon: Icons.graphic_eq_rounded,
    color: SayeColors.secondary,
    status: QuranGardenModuleStatus.active,
    hint: 'Harflerden sonra sesleri sakin sakin keşfedelim.',
  ),
  QuranGardenModuleConfig(
    screen: ChildScreen.quranLetterForms,
    title: 'Harf Halleri Bahçesi',
    description: 'Harflerin başta, ortada ve sonda nasıl göründüğünü keşfet.',
    icon: Icons.format_shapes_rounded,
    color: SayeColors.accent,
    status: QuranGardenModuleStatus.active,
    hint: 'Harflerin farklı görünümlerini birlikte fark edeceğiz.',
  ),
  QuranGardenModuleConfig(
    screen: ChildScreen.quranJoining,
    title: 'Birleştirme Bahçesi',
    description: 'Öğrendiğin harfleri yan yana getir ve okumaya hazırlan.',
    icon: Icons.hub_rounded,
    color: SayeColors.terracotta,
    status: QuranGardenModuleStatus.active,
    hint: 'İki harfi bir araya getirip okumaya hazırlanacağız.',
  ),
  QuranGardenModuleConfig(
    screen: ChildScreen.quranWords,
    title: 'Kelime Bahçesi',
    description: 'Kısa ve kolay kelimelerle ilk adımı at.',
    icon: Icons.short_text_rounded,
    color: SayeColors.accent,
    status: QuranGardenModuleStatus.comingSoon,
    hint: 'İlk kelimeler için yumuşak bir alan hazırlanıyor.',
  ),
  QuranGardenModuleConfig(
    screen: ChildScreen.quranReading,
    title: 'Okuma Bahçesi',
    description: 'Kısa okuma alıştırmalarıyla ilerle.',
    icon: Icons.chrome_reader_mode_rounded,
    color: SayeColors.primary,
    status: QuranGardenModuleStatus.comingSoon,
    hint: 'Adım adım okumaya hazırlanıyoruz.',
  ),
  QuranGardenModuleConfig(
    screen: ChildScreen.quranSurahs,
    title: 'Sure Bahçesi',
    description: 'Kısa sureleri dinle, tekrar et ve öğren.',
    icon: Icons.auto_stories_rounded,
    color: SayeColors.terracotta,
    status: QuranGardenModuleStatus.comingSoon,
    hint: 'Yakında kısa sure kartları burada olacak.',
  ),
];

const soundGardenUnlockThreshold = 2;
const soundGardenAlwaysOpenCount = 3;
const joiningGardenLetterThreshold = 5;
const joiningGardenSoundThreshold = 3;
const wordGardenLetterThreshold = 8;
const wordGardenSoundThreshold = 5;
const wordGardenLetterFormsThreshold = 5;
const wordGardenJoiningThreshold = 4;
const joiningGardenAlwaysOpenCount = 3;
const wordGardenAlwaysOpenCount = 3;
const bypassLearningLocks = true;

const soundLessonStepCount = 9;
const joiningLessonStepCount = 7;
const wordLessonStepCount = 7;

final soundLessons = <SoundLessonItem>[
  for (final letterIndex in soundLessonLetterIndices)
    _buildSoundLesson(letterIndex, letters[letterIndex]),
];

const soundLessonLetterIndices = <int>[
  0,
  1,
  2,
  3,
  4,
  5,
  6,
  7,
  8,
  9,
  10,
  11,
  12,
  13,
  14,
  15,
  16,
  17,
  18,
  19,
  20,
  21,
  22,
  23,
  24,
  26,
  25,
  27,
];

LetterItem soundLessonLetter(String letterName) {
  return letters.firstWhere((item) => item.name == letterName);
}

SoundLessonItem soundLessonById(String id) {
  return soundLessons.firstWhere((item) => item.id == id);
}

SoundLessonItem? nextSoundLessonAfter(String id) {
  final index = soundLessons.indexWhere((item) => item.id == id);
  if (index == -1 || index >= soundLessons.length - 1) return null;
  return soundLessons[index + 1];
}

String soundMarkGlyph(String char, SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun => '$char\u064E',
    SoundMarkType.esre => '$char\u0650',
    SoundMarkType.otre => '$char\u064F',
  };
}

String soundMarkLabel(SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun => 'Üstün',
    SoundMarkType.esre => 'Esre',
    SoundMarkType.otre => 'Ötre',
  };
}

String soundMarkAdjective(SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun => 'Üstünlü',
    SoundMarkType.esre => 'Esreli',
    SoundMarkType.otre => 'Ötreli',
  };
}

String soundListenDescription(SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun => 'Bu ses daha çok e / a gibi açık duyulur.',
    SoundMarkType.esre => 'Bu ses daha çok i gibi ince duyulur.',
    SoundMarkType.otre => 'Bu ses daha çok u / ü gibi yuvarlak duyulur.',
  };
}

String soundReminderText(LetterItem letter, SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun =>
      '${letter.name} harfinin üstünlü sesi daha çok e / a gibi açık duyulur. Bu sadece bir hatırlatma ipucudur; asıl hedef harfin sesini doğru duymaktır.',
    SoundMarkType.esre =>
      '${letter.name} harfinin esreli sesi daha çok i gibi ince duyulur. Şimdi sesi dinleyip bunu aklımızda tutalım.',
    SoundMarkType.otre =>
      '${letter.name} harfinin ötreli sesi daha çok u / ü gibi yuvarlak duyulur. Bir kez daha dinleyip birlikte tekrar edelim.',
  };
}

String soundReminderWord(LetterItem letter, SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun => 'e / a ipucu',
    SoundMarkType.esre => 'i ipucu',
    SoundMarkType.otre => 'u / ü ipucu',
  };
}

String soundReminderPhonetic(SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun => 'e / a',
    SoundMarkType.esre => 'i',
    SoundMarkType.otre => 'u / ü',
  };
}

String soundReminderCaption(SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun => 'Açık ses örneği',
    SoundMarkType.esre => 'İnce ses örneği',
    SoundMarkType.otre => 'Yuvarlak ses örneği',
  };
}

IconData soundReminderIcon(SoundMarkType type) {
  return switch (type) {
    SoundMarkType.ustun => Icons.wb_sunny_outlined,
    SoundMarkType.esre => Icons.music_note_rounded,
    SoundMarkType.otre => Icons.air_rounded,
  };
}

String soundFeedbackCorrect(SoundMarkType type) {
  return 'Harika, ${soundMarkAdjective(type).toLowerCase()} sesi buldun.';
}

String soundFeedbackRetry() => 'Bir daha dinleyelim.';

SoundLessonItem _buildSoundLesson(int index, LetterItem letter) {
  return SoundLessonItem(
    id: 'sound-${letter.name.toLowerCase()}',
    letterIndex: index,
    letterName: letter.name,
    arabicGlyphBase: letter.char,
    title: '${letter.name} sesi',
    listSubtitle: 'Üstün, esre ve ötreyi adım adım keşfet.',
    introText: 'Şimdi ${letter.name} harfinin farklı seslerini keşfedeceğiz.',
    introNote:
        'Önce bir sesi dinleyeceğiz, sonra örneğini göreceğiz ve küçük bir oyunla pekiştireceğiz.',
    completionText: '${letter.name} harfinin seslerini tamamladın.',
    soundItems: [
      for (final type in SoundMarkType.values)
        SoundLessonSoundItem(
          id: '${letter.name.toLowerCase()}-${type.name}',
          type: type,
          form: soundMarkGlyph(letter.char, type),
          label: soundMarkLabel(type),
          listenTitle: '${soundMarkAdjective(type)} sesi dinle',
          listenDescription: soundListenDescription(type),
          exampleBody: soundReminderText(letter, type),
          reminderWord: soundReminderWord(letter, type),
          correctFeedback: soundFeedbackCorrect(type),
          retryFeedback: soundFeedbackRetry(),
          audioAsset: soundAudioAsset(letter.name, type),
        ),
    ],
  );
}

String soundAudioAsset(String letterName, SoundMarkType type) {
  final number = soundAudioNumber(letterName);
  final prefix = switch (type) {
    SoundMarkType.ustun => 'ustun',
    SoundMarkType.esre => 'esre',
    SoundMarkType.otre => 'otre',
  };
  return 'audio/sounds/${prefix}_$number.mp3';
}

int soundAudioNumber(String letterName) {
  return switch (letterName) {
    'Elif' => 1,
    'Be' => 2,
    'Te' => 3,
    'Se' => 4,
    'Cim' => 5,
    'Ha' => 6,
    'Hı' => 7,
    'Dal' => 8,
    'Zel' => 9,
    'Ra' => 10,
    'Ze' => 11,
    'Sin' => 12,
    'Şın' => 13,
    'Sad' => 14,
    'Dad' => 15,
    'Tı' => 16,
    'Zı' => 17,
    'Ayn' => 18,
    'Gayn' => 19,
    'Fe' => 20,
    'Kaf' => 21,
    'Kef' => 22,
    'Lam' => 23,
    'Mim' => 24,
    'Nun' => 25,
    'Vav' => 26,
    'He' => 27,
    'Ye' => 28,
    _ => 1,
  };
}

JoiningLessonUnit _joinUnit(String letterName, SoundMarkType markType) {
  return JoiningLessonUnit(letterName: letterName, markType: markType);
}

String joiningUnitForm(JoiningLessonUnit unit) {
  return soundMarkGlyph(soundLessonLetter(unit.letterName).char, unit.markType);
}

String joiningCombinedForm(List<JoiningLessonUnit> units) {
  return units.map(joiningUnitForm).join();
}

String joiningPreviewLabel(List<JoiningLessonUnit> units) {
  return units.map((unit) => joiningUnitForm(unit)).join('  +  ');
}

String joiningAudioAsset(JoiningLessonUnit unit) {
  return soundAudioAsset(unit.letterName, unit.markType);
}

JoiningLessonItem joiningLessonById(String id) {
  return joiningLessons.firstWhere((lesson) => lesson.id == id);
}

JoiningLessonItem? nextJoiningLessonAfter(String id) {
  final index = joiningLessons.indexWhere((lesson) => lesson.id == id);
  if (index == -1 || index >= joiningLessons.length - 1) return null;
  return joiningLessons[index + 1];
}

WordLessonItem _wordLesson({
  required String id,
  required String title,
  required String description,
  required String arabicWord,
  required String meaningLabelTr,
  required IconData icon,
  required List<JoiningLessonUnit> audioUnits,
  required List<String> quizOptions,
  required int correctOptionIndex,
  required List<String> orderParts,
  required List<String> shuffledOrderParts,
}) {
  return WordLessonItem(
    id: id,
    title: title,
    description: description,
    arabicWord: arabicWord,
    meaningLabelTr: meaningLabelTr,
    icon: icon,
    audioUnits: audioUnits,
    quizOptions: quizOptions,
    correctOptionIndex: correctOptionIndex,
    orderParts: orderParts,
    shuffledOrderParts: shuffledOrderParts,
    introText: 'Bugün küçük ve kolay bir kelimeyi birlikte keşfedeceğiz.',
    imagePrompt: 'Şimdi görseli görelim ve kelimeyi aklımızda tutalım.',
    quizPrompt: 'Doğru kelime hangisi?',
    orderPrompt: 'Harfleri doğru sıraya yerleştirelim.',
    repeatPrompt: 'Bir kez daha birlikte bakalım.',
    completionText: 'Bu kelimeyi tamamladın.',
  );
}

WordLessonItem wordLessonById(String id) {
  return wordLessons.firstWhere((lesson) => lesson.id == id);
}

WordLessonItem? nextWordLessonAfter(String id) {
  final index = wordLessons.indexWhere((lesson) => lesson.id == id);
  if (index == -1 || index >= wordLessons.length - 1) return null;
  return wordLessons[index + 1];
}

final joiningLessons = <JoiningLessonItem>[
  JoiningLessonItem(
    id: 'joining-1',
    title: 'İlk İkili Sesler',
    description: 'İki harfi bir araya getirip sesi birlikte duyalım.',
    previewUnits: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    units: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    matchPool: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    quizOptions: [
      [
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Te', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
      ],
    ],
    correctOptionIndex: 0,
    introText:
        'Bugün iki sesi yan yana getirip ilk birleştirme adımını keşfedeceğiz.',
    firstStepText: 'Bu ilk harfimiz. Şimdi onun sesini hatırlayalım.',
    secondStepText: 'Yanına aynı sesten bir harf daha gelecek.',
    listenPrompt:
        'Şimdi iki sesi arka arkaya dinleyelim ve sonra birleşmiş haline bakalım.',
    matchPrompt: 'Kutuları doğru sırayla seçip iki sesi bir araya getirelim.',
    quizPrompt: 'Doğru birleşim hangisi?',
    completionText: 'İlk ikili sesi bir araya getirdin.',
  ),
  JoiningLessonItem(
    id: 'joining-2',
    title: 'Aynı Harfleri Yan Yana Getir',
    description: 'Aynı harfi tekrar ederek ses akışını hisset.',
    previewUnits: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    units: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    matchPool: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    quizOptions: [
      [
        _joinUnit('Te', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Te', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
    ],
    correctOptionIndex: 0,
    introText: 'Şimdi aynı harfi yan yana getirip ritmi birlikte hissedeceğiz.',
    firstStepText: 'Bu ilk Te sesi.',
    secondStepText: 'Şimdi yanına bir Te daha gelecek.',
    listenPrompt: 'Önce ayıralım, sonra birleşmiş halini dinleyelim.',
    matchPrompt: 'İki Te sesini doğru sırayla seçelim.',
    quizPrompt: 'Te sesiyle kurulan doğru birleşim hangisi?',
    completionText: 'Aynı harfleri çok güzel yan yana getirdin.',
  ),
  JoiningLessonItem(
    id: 'joining-3',
    title: 'Farklı Harflerle Başla',
    description: 'İki farklı harfi yan yana getirip akışı duyalım.',
    previewUnits: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    units: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    matchPool: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    quizOptions: [
      [
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Te', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
      ],
    ],
    correctOptionIndex: 0,
    introText:
        'Bugün iki farklı harfi yan yana getirip ilk küçük akışı kuracağız.',
    firstStepText: 'İlk harfimiz Be.',
    secondStepText: 'Şimdi yanına Te gelecek.',
    listenPrompt:
        'Be ve Te yan yana gelince nasıl duyuluyor, birlikte dinleyelim.',
    matchPrompt: 'Doğru sırayı bulup iki harfi birleştirelim.',
    quizPrompt: 'Doğru birleşim hangisi?',
    completionText: 'Farklı iki harfi güzelce birleştirdin.',
  ),
  JoiningLessonItem(
    id: 'joining-4',
    title: 'Ters Sırayı Keşfet',
    description: 'Sıra değişince ses akışının nasıl değiştiğini fark et.',
    previewUnits: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    units: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    matchPool: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    quizOptions: [
      [
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Te', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Te', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
    ],
    correctOptionIndex: 1,
    introText:
        'Aynı harfler, farklı sıra. Şimdi akışın nasıl değiştiğini fark edeceğiz.',
    firstStepText: 'İlk harfimiz bu kez Te.',
    secondStepText: 'Yanına Be gelecek ve sıra değişecek.',
    listenPrompt: 'Sıra değişince ses de farklı duyulur. Gel birlikte bakalım.',
    matchPrompt: 'Harfleri doğru sıraya koyalım.',
    quizPrompt: 'Dinlediğin birleşim hangisi?',
    completionText: 'Sıranın sesi nasıl değiştirdiğini fark ettin.',
  ),
  JoiningLessonItem(
    id: 'joining-5',
    title: 'Farklı Harekeyle Başla',
    description: 'İnce ve yuvarlak sesleri yan yana keşfet.',
    previewUnits: [
      _joinUnit('Be', SoundMarkType.esre),
      _joinUnit('Te', SoundMarkType.otre),
    ],
    units: [
      _joinUnit('Be', SoundMarkType.esre),
      _joinUnit('Te', SoundMarkType.otre),
    ],
    matchPool: [
      _joinUnit('Te', SoundMarkType.otre),
      _joinUnit('Be', SoundMarkType.esre),
    ],
    quizOptions: [
      [
        _joinUnit('Be', SoundMarkType.esre),
        _joinUnit('Te', SoundMarkType.otre),
      ],
      [
        _joinUnit('Be', SoundMarkType.otre),
        _joinUnit('Te', SoundMarkType.esre),
      ],
      [
        _joinUnit('Te', SoundMarkType.esre),
        _joinUnit('Be', SoundMarkType.otre),
      ],
    ],
    correctOptionIndex: 0,
    introText:
        'Bu derste farklı harekeler bir araya gelince sesin nasıl değiştiğini keşfedeceğiz.',
    firstStepText: 'İlk harfimiz ince bir sesle geliyor.',
    secondStepText: 'Yanına daha yuvarlak bir ses gelecek.',
    listenPrompt: 'Önce iki sesi ayrı ayrı, sonra yan yana dinleyelim.',
    matchPrompt: 'Kutuları doğru sıraya dizelim.',
    quizPrompt: 'Doğru birleşim hangisi?',
    completionText: 'Farklı harekeleri yan yana çok güzel getirdin.',
  ),
  JoiningLessonItem(
    id: 'joining-6',
    title: 'Üç Harfi Yan Yana Getirelim',
    description: 'Üç küçük sesi sakince arka arkaya yerleştirelim.',
    previewUnits: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    units: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    matchPool: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    quizOptions: [
      [
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Te', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.ustun),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
    ],
    correctOptionIndex: 0,
    introText: 'Hazırsak şimdi üç küçük sesi yan yana yerleştireceğiz.',
    firstStepText: 'İlk harfimiz Be ile başlıyor.',
    secondStepText: 'Yanına iki küçük ses daha gelecek.',
    listenPrompt: 'Üç sesi sakin sakin arka arkaya dinleyelim.',
    matchPrompt: 'Doğru sırayı tamamlayalım.',
    quizPrompt: 'Üçlü doğru birleşim hangisi?',
    completionText: 'Üç harfi bir araya getirdin.',
  ),
  JoiningLessonItem(
    id: 'joining-7',
    title: 'Dinle ve Doğru Birleştir',
    description: 'Duyduğun yapıyı doğru sırayla bulmaya çalış.',
    previewUnits: [
      _joinUnit('Cim', SoundMarkType.otre),
      _joinUnit('Dal', SoundMarkType.ustun),
    ],
    units: [
      _joinUnit('Cim', SoundMarkType.otre),
      _joinUnit('Dal', SoundMarkType.ustun),
    ],
    matchPool: [
      _joinUnit('Dal', SoundMarkType.ustun),
      _joinUnit('Cim', SoundMarkType.otre),
    ],
    quizOptions: [
      [
        _joinUnit('Dal', SoundMarkType.ustun),
        _joinUnit('Cim', SoundMarkType.otre),
      ],
      [
        _joinUnit('Cim', SoundMarkType.otre),
        _joinUnit('Dal', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Cim', SoundMarkType.ustun),
        _joinUnit('Dal', SoundMarkType.otre),
      ],
    ],
    correctOptionIndex: 1,
    introText: 'Bu derste kulağımızı biraz daha dikkatle kullanacağız.',
    firstStepText: 'İlk harfimiz Cim sesi.',
    secondStepText: 'Yanına Dal sesi gelecek.',
    listenPrompt: 'Dinleyelim, sonra doğru sırayı bulalım.',
    matchPrompt: 'Duyduğun sırayı kurmaya çalış.',
    quizPrompt: 'Dinlediğin yapı hangisi?',
    completionText: 'Dinleyip doğru birleşimi buldun.',
  ),
  JoiningLessonItem(
    id: 'joining-8',
    title: 'Karışık Alıştırma',
    description: 'Öğrendiğin küçük yapıları birlikte tekrar edelim.',
    previewUnits: [
      _joinUnit('Dal', SoundMarkType.esre),
      _joinUnit('Be', SoundMarkType.otre),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    units: [
      _joinUnit('Dal', SoundMarkType.esre),
      _joinUnit('Be', SoundMarkType.otre),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    matchPool: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Dal', SoundMarkType.esre),
      _joinUnit('Be', SoundMarkType.otre),
    ],
    quizOptions: [
      [
        _joinUnit('Dal', SoundMarkType.esre),
        _joinUnit('Be', SoundMarkType.otre),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Be', SoundMarkType.otre),
        _joinUnit('Dal', SoundMarkType.esre),
        _joinUnit('Te', SoundMarkType.ustun),
      ],
      [
        _joinUnit('Dal', SoundMarkType.ustun),
        _joinUnit('Be', SoundMarkType.esre),
        _joinUnit('Te', SoundMarkType.otre),
      ],
    ],
    correctOptionIndex: 0,
    introText:
        'Şimdi birkaç küçük yapıyı birlikte sakin bir tekrar turuna çıkarıyoruz.',
    firstStepText: 'İlk sesimiz Dal ile başlıyor.',
    secondStepText: 'Yanına iki küçük ses daha gelecek.',
    listenPrompt: 'Bu karışık yapıyı birlikte dinleyelim.',
    matchPrompt: 'Harfleri doğru sırayla yerleştirelim.',
    quizPrompt: 'Karışık alıştırmadaki doğru yapı hangisi?',
    completionText: 'Karışık tekrar dersini tamamladın.',
  ),
];

final wordLessons = <WordLessonItem>[
  _wordLesson(
    id: 'word-1',
    title: 'İlk Kelimeler',
    description: 'Kapı kelimesiyle ilk küçük okuma adımını atalım.',
    arabicWord: 'بَاب',
    meaningLabelTr: 'Kapı',
    icon: Icons.meeting_room_rounded,
    audioUnits: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Elif', SoundMarkType.ustun),
      _joinUnit('Be', SoundMarkType.ustun),
    ],
    quizOptions: ['بَاب', 'تَاج', 'يَد'],
    correctOptionIndex: 0,
    orderParts: ['ب', 'ا', 'ب'],
    shuffledOrderParts: ['ا', 'ب', 'ب'],
  ),
  _wordLesson(
    id: 'word-2',
    title: 'Gör ve Dinle',
    description: 'Ev kelimesini dinleyip sakin sakin görelim.',
    arabicWord: 'بَيْت',
    meaningLabelTr: 'Ev',
    icon: Icons.home_rounded,
    audioUnits: [
      _joinUnit('Be', SoundMarkType.ustun),
      _joinUnit('Ye', SoundMarkType.esre),
      _joinUnit('Te', SoundMarkType.ustun),
    ],
    quizOptions: ['بَيْت', 'نَار', 'قَمَر'],
    correctOptionIndex: 0,
    orderParts: ['ب', 'ي', 'ت'],
    shuffledOrderParts: ['ت', 'ب', 'ي'],
  ),
  _wordLesson(
    id: 'word-3',
    title: 'Aynı Kelimeyi Bul',
    description: 'El kelimesini görüp doğru kartı seçelim.',
    arabicWord: 'يَد',
    meaningLabelTr: 'El',
    icon: Icons.back_hand_rounded,
    audioUnits: [
      _joinUnit('Ye', SoundMarkType.ustun),
      _joinUnit('Dal', SoundMarkType.ustun),
    ],
    quizOptions: ['تَاج', 'يَد', 'وَرْد'],
    correctOptionIndex: 1,
    orderParts: ['ي', 'د'],
    shuffledOrderParts: ['د', 'ي'],
  ),
  _wordLesson(
    id: 'word-4',
    title: 'Görselden Doğru Kelimeyi Seç',
    description: 'Taç görseliyle doğru kelimeyi eşleştirelim.',
    arabicWord: 'تَاج',
    meaningLabelTr: 'Taç',
    icon: Icons.workspace_premium_rounded,
    audioUnits: [
      _joinUnit('Te', SoundMarkType.ustun),
      _joinUnit('Elif', SoundMarkType.ustun),
      _joinUnit('Cim', SoundMarkType.ustun),
    ],
    quizOptions: ['تَاج', 'سَمَك', 'بَاب'],
    correctOptionIndex: 0,
    orderParts: ['ت', 'ا', 'ج'],
    shuffledOrderParts: ['ج', 'ت', 'ا'],
  ),
  _wordLesson(
    id: 'word-5',
    title: 'Harfleri Sıraya Koy',
    description: 'Gül kelimesinin harflerini doğru sıraya dizelim.',
    arabicWord: 'وَرْد',
    meaningLabelTr: 'Gül',
    icon: Icons.local_florist_rounded,
    audioUnits: [
      _joinUnit('Vav', SoundMarkType.otre),
      _joinUnit('Ra', SoundMarkType.ustun),
      _joinUnit('Dal', SoundMarkType.ustun),
    ],
    quizOptions: ['وَرْد', 'نَار', 'قَمَر'],
    correctOptionIndex: 0,
    orderParts: ['و', 'ر', 'د'],
    shuffledOrderParts: ['ر', 'د', 'و'],
  ),
  _wordLesson(
    id: 'word-6',
    title: 'Dinle ve Kelimeyi Bul',
    description: 'Ateş kelimesini dinleyip doğru kartı bulalım.',
    arabicWord: 'نَار',
    meaningLabelTr: 'Ateş',
    icon: Icons.local_fire_department_rounded,
    audioUnits: [
      _joinUnit('Nun', SoundMarkType.ustun),
      _joinUnit('Elif', SoundMarkType.ustun),
      _joinUnit('Ra', SoundMarkType.ustun),
    ],
    quizOptions: ['قَمَر', 'نَار', 'بَيْت'],
    correctOptionIndex: 1,
    orderParts: ['ن', 'ا', 'ر'],
    shuffledOrderParts: ['ر', 'ن', 'ا'],
  ),
  _wordLesson(
    id: 'word-7',
    title: 'Küçük Karışık Okuma',
    description: 'Balık kelimesiyle biraz daha dikkatli bakalım.',
    arabicWord: 'سَمَك',
    meaningLabelTr: 'Balık',
    icon: Icons.set_meal_rounded,
    audioUnits: [
      _joinUnit('Sin', SoundMarkType.ustun),
      _joinUnit('Mim', SoundMarkType.ustun),
      _joinUnit('Kef', SoundMarkType.ustun),
    ],
    quizOptions: ['سَمَك', 'تَاج', 'يَد'],
    correctOptionIndex: 0,
    orderParts: ['س', 'م', 'ك'],
    shuffledOrderParts: ['م', 'ك', 'س'],
  ),
  _wordLesson(
    id: 'word-8',
    title: 'Kelime Rozeti',
    description: 'Ay kelimesiyle ilk kelime tekrarımızı tamamlayalım.',
    arabicWord: 'قَمَر',
    meaningLabelTr: 'Ay',
    icon: Icons.dark_mode_rounded,
    audioUnits: [
      _joinUnit('Kaf', SoundMarkType.ustun),
      _joinUnit('Mim', SoundMarkType.ustun),
      _joinUnit('Ra', SoundMarkType.ustun),
    ],
    quizOptions: ['بَاب', 'قَمَر', 'وَرْد'],
    correctOptionIndex: 1,
    orderParts: ['ق', 'م', 'ر'],
    shuffledOrderParts: ['ر', 'ق', 'م'],
  ),
];

const letterFormsGardenLetterThreshold = 5;
const letterFormsGardenSoundThreshold = 3;
const letterFormsGardenAlwaysOpenCount = 3;
const joiningGardenLetterFormThreshold = 3;
const letterFormLessonStepCount = 7;

LetterFormItem _letterForm(
  String name,
  String baseGlyph, {
  required String isolatedForm,
  required String? initialForm,
  required String? medialForm,
  required String finalForm,
  required bool joinsToNext,
  required String note,
}) {
  return LetterFormItem(
    name: name,
    baseGlyph: baseGlyph,
    isolatedForm: isolatedForm,
    initialForm: initialForm,
    medialForm: medialForm,
    finalForm: finalForm,
    joinsToNext: joinsToNext,
    note: note,
  );
}

final letterForms = <LetterFormItem>[
  _letterForm(
    'Elif',
    'ا',
    isolatedForm: 'ا',
    initialForm: null,
    medialForm: null,
    finalForm: 'ﺎ',
    joinsToNext: false,
    note: 'Bu harf sonrakine bağlanmayı sevmez.',
  ),
  _letterForm(
    'Be',
    'ب',
    isolatedForm: 'ب',
    initialForm: 'ﺑ',
    medialForm: 'ﺒ',
    finalForm: 'ﺐ',
    joinsToNext: true,
    note: 'Bu harf çoğu zaman yanındaki harfe bağlanır.',
  ),
  _letterForm(
    'Te',
    'ت',
    isolatedForm: 'ت',
    initialForm: 'ﺗ',
    medialForm: 'ﺘ',
    finalForm: 'ﺖ',
    joinsToNext: true,
    note: 'Bu harf bağlanınca gövdesini korur, noktaları kalır.',
  ),
  _letterForm(
    'Se',
    'ث',
    isolatedForm: 'ث',
    initialForm: 'ﺛ',
    medialForm: 'ﺜ',
    finalForm: 'ﺚ',
    joinsToNext: true,
    note: 'Bu harf bağlanınca da üç noktasıyla tanınır.',
  ),
  _letterForm(
    'Cim',
    'ج',
    isolatedForm: 'ج',
    initialForm: 'ﺟ',
    medialForm: 'ﺠ',
    finalForm: 'ﺞ',
    joinsToNext: true,
    note: 'Yuvarlak gövdesiyle bağlanınca biçimi değişebilir.',
  ),
  _letterForm(
    'Ha',
    'ح',
    isolatedForm: 'ح',
    initialForm: 'ﺣ',
    medialForm: 'ﺤ',
    finalForm: 'ﺢ',
    joinsToNext: true,
    note: 'Bu harf sessizce uzanır ve bağlanabilir.',
  ),
  _letterForm(
    'Hı',
    'خ',
    isolatedForm: 'خ',
    initialForm: 'ﺧ',
    medialForm: 'ﺨ',
    finalForm: 'ﺦ',
    joinsToNext: true,
    note: 'Üst noktasıyla bağlansa da kolay tanınır.',
  ),
  _letterForm(
    'Dal',
    'د',
    isolatedForm: 'د',
    initialForm: null,
    medialForm: null,
    finalForm: 'ﺪ',
    joinsToNext: false,
    note: 'Bu harf sonrakine bağlanmaz.',
  ),
  _letterForm(
    'Zel',
    'ذ',
    isolatedForm: 'ذ',
    initialForm: null,
    medialForm: null,
    finalForm: 'ﺬ',
    joinsToNext: false,
    note: 'Bu harf tek başına durmayı sever.',
  ),
  _letterForm(
    'Ra',
    'ر',
    isolatedForm: 'ر',
    initialForm: null,
    medialForm: null,
    finalForm: 'ﺮ',
    joinsToNext: false,
    note: 'Bu harf sonrakine el uzatmaz.',
  ),
  _letterForm(
    'Ze',
    'ز',
    isolatedForm: 'ز',
    initialForm: null,
    medialForm: null,
    finalForm: 'ﺰ',
    joinsToNext: false,
    note: 'Bu harf de kendinden sonrakine bağlanmaz.',
  ),
  _letterForm(
    'Sin',
    'س',
    isolatedForm: 'س',
    initialForm: 'ﺳ',
    medialForm: 'ﺴ',
    finalForm: 'ﺲ',
    joinsToNext: true,
    note: 'Uzayan dişli yapısıyla akışı gösterir.',
  ),
  _letterForm(
    'Şın',
    'ش',
    isolatedForm: 'ش',
    initialForm: 'ﺷ',
    medialForm: 'ﺸ',
    finalForm: 'ﺶ',
    joinsToNext: true,
    note: 'Sin gibi uzar, üstündeki noktalarla ayrılır.',
  ),
  _letterForm(
    'Sad',
    'ص',
    isolatedForm: 'ص',
    initialForm: 'ﺻ',
    medialForm: 'ﺼ',
    finalForm: 'ﺺ',
    joinsToNext: true,
    note: 'Kalın gövdeli harfler bağlanınca akışlı görünür.',
  ),
  _letterForm(
    'Dad',
    'ض',
    isolatedForm: 'ض',
    initialForm: 'ﺿ',
    medialForm: 'ﻀ',
    finalForm: 'ﺾ',
    joinsToNext: true,
    note: 'Yan bağlandığında gövdesi uzar, noktası kalır.',
  ),
  _letterForm(
    'Tı',
    'ط',
    isolatedForm: 'ط',
    initialForm: 'ﻃ',
    medialForm: 'ﻄ',
    finalForm: 'ﻂ',
    joinsToNext: true,
    note: 'Kalın yapılı harfler bağlanınca daha akışkan görünür.',
  ),
  _letterForm(
    'Zı',
    'ظ',
    isolatedForm: 'ظ',
    initialForm: 'ﻇ',
    medialForm: 'ﻈ',
    finalForm: 'ﻆ',
    joinsToNext: true,
    note: 'Tı’ya benzer ama noktasıyla ayrılır.',
  ),
  _letterForm(
    'Ayn',
    'ع',
    isolatedForm: 'ع',
    initialForm: 'ﻋ',
    medialForm: 'ﻌ',
    finalForm: 'ﻊ',
    joinsToNext: true,
    note: 'Bu harf farklı yerlerde belirgin biçimde değişir.',
  ),
  _letterForm(
    'Gayn',
    'غ',
    isolatedForm: 'غ',
    initialForm: 'ﻏ',
    medialForm: 'ﻐ',
    finalForm: 'ﻎ',
    joinsToNext: true,
    note: 'Ayn’a benzer, üst noktasıyla ayrılır.',
  ),
  _letterForm(
    'Fe',
    'ف',
    isolatedForm: 'ف',
    initialForm: 'ﻓ',
    medialForm: 'ﻔ',
    finalForm: 'ﻒ',
    joinsToNext: true,
    note: 'Üst noktalı bu harf bağlanınca rahatça akabilir.',
  ),
  _letterForm(
    'Kaf',
    'ق',
    isolatedForm: 'ق',
    initialForm: 'ﻗ',
    medialForm: 'ﻘ',
    finalForm: 'ﻖ',
    joinsToNext: true,
    note: 'İki noktalı yapısı bağlanırken de fark edilir.',
  ),
  _letterForm(
    'Kef',
    'ك',
    isolatedForm: 'ك',
    initialForm: 'ﻛ',
    medialForm: 'ﻜ',
    finalForm: 'ﻚ',
    joinsToNext: true,
    note: 'Başta ve ortada daha uzayan bir görünüş alır.',
  ),
  _letterForm(
    'Lam',
    'ل',
    isolatedForm: 'ل',
    initialForm: 'ﻟ',
    medialForm: 'ﻠ',
    finalForm: 'ﻞ',
    joinsToNext: true,
    note: 'Uzun sapı bağlanınca akış oluşturur.',
  ),
  _letterForm(
    'Mim',
    'م',
    isolatedForm: 'م',
    initialForm: 'ﻣ',
    medialForm: 'ﻤ',
    finalForm: 'ﻢ',
    joinsToNext: true,
    note: 'Yuvarlak gövdesi sonda farklı görünür.',
  ),
  _letterForm(
    'Nun',
    'ن',
    isolatedForm: 'ن',
    initialForm: 'ﻧ',
    medialForm: 'ﻨ',
    finalForm: 'ﻦ',
    joinsToNext: true,
    note: 'Noktalı yapı bağlanırken de kolay seçilir.',
  ),
  _letterForm(
    'Vav',
    'و',
    isolatedForm: 'و',
    initialForm: null,
    medialForm: null,
    finalForm: 'ﻮ',
    joinsToNext: false,
    note: 'Bu harf sonrakine bağlanmaz.',
  ),
  _letterForm(
    'He',
    'ه',
    isolatedForm: 'ه',
    initialForm: 'ﻫ',
    medialForm: 'ﻬ',
    finalForm: 'ﻪ',
    joinsToNext: true,
    note: 'Bu harfin sonda görünüşü daha kapalı olabilir.',
  ),
  _letterForm(
    'Ye',
    'ي',
    isolatedForm: 'ي',
    initialForm: 'ﻳ',
    medialForm: 'ﻴ',
    finalForm: 'ﻲ',
    joinsToNext: true,
    note: 'Alt noktalarıyla sonda ve ortada farklı görünür.',
  ),
];

LetterFormItem letterFormByName(String name) {
  return letterForms.firstWhere((item) => item.name == name);
}

LetterFormQuizOption _formQuiz(String display, [String? caption]) {
  return LetterFormQuizOption(display: display, caption: caption);
}

String letterFormDescription(LetterFormItem item) {
  return item.joinsToNext
      ? '${item.name} harfi kelimenin yerine göre biraz değişebilir.'
      : '${item.name} harfi bazen kendi halinde durmayı sever.';
}

String letterFormIntroText(LetterFormItem item) {
  return item.joinsToNext
      ? 'Bu harf bazen farklı yerlerde biraz değişir.'
      : 'Bu harf bazen tek başına durmayı sever ve sonrakine bağlanmaz.';
}

String letterFormDisplayInitial(LetterFormItem item) {
  if (item.initialForm == null) return item.isolatedForm;
  return '${item.initialForm}\u0640';
}

String letterFormDisplayMedial(LetterFormItem item) {
  if (item.medialForm == null) return '\u0640${item.finalForm}';
  return '\u0640${item.medialForm}\u0640';
}

String letterFormDisplayFinal(LetterFormItem item) {
  return '\u0640${item.finalForm}';
}

String letterFormQuizPrompt(LetterFormItem item) {
  return item.joinsToNext
      ? 'Hangisi ${item.name} harfinin ortada hali?'
      : 'Hangisi ${item.name} harfinin sonda hali?';
}

List<LetterFormQuizOption> letterFormQuizOptions(LetterFormItem item) {
  return [
    _formQuiz(item.isolatedForm, 'Tek'),
    _formQuiz(letterFormDisplayInitial(item), 'Başta'),
    _formQuiz(letterFormDisplayMedial(item), 'Ortada'),
    _formQuiz(letterFormDisplayFinal(item), 'Sonda'),
  ];
}

int letterFormCorrectOptionIndex(LetterFormItem item) {
  return item.joinsToNext ? 2 : 3;
}

final letterFormLessons = <LetterFormLessonItem>[
  for (final item in letterForms)
    LetterFormLessonItem(
      id: 'form-${item.name.toLowerCase()}',
      title: item.name,
      description: letterFormDescription(item),
      focusLetterName: item.name,
      relatedLetterNames: const [],
      introText: letterFormIntroText(item),
      quizPrompt: letterFormQuizPrompt(item),
      quizOptions: letterFormQuizOptions(item),
      correctOptionIndex: letterFormCorrectOptionIndex(item),
      completionText: '${item.name} harfinin hallerini öğrendin.',
    ),
];

LetterFormLessonItem letterFormLessonById(String id) {
  return letterFormLessons.firstWhere((lesson) => lesson.id == id);
}

LetterFormLessonItem? nextLetterFormLessonAfter(String id) {
  final index = letterFormLessons.indexWhere((lesson) => lesson.id == id);
  if (index == -1 || index >= letterFormLessons.length - 1) return null;
  return letterFormLessons[index + 1];
}

class ValueItem {
  const ValueItem({
    required this.name,
    required this.definition,
    required this.description,
    required this.progress,
    required this.scenes,
    required this.status,
    required this.isPremium,
  });

  final String name;
  final String definition;
  final String description;
  final int progress;
  final int scenes;
  final String status;
  final bool isPremium;
}

class ValueLessonContent {
  const ValueLessonContent({
    required this.name,
    required this.definition,
    required this.description,
    required this.story,
    required this.tasks,
    required this.question,
    required this.options,
    required this.correctAnswer,
    required this.badgeText,
    required this.familyActivity,
    this.progress = 0,
    this.status = 'Yeni',
  });

  final String name;
  final String definition;
  final String description;
  final String story;
  final List<String> tasks;
  final String question;
  final List<String> options;
  final String correctAnswer;
  final String badgeText;
  final String familyActivity;
  final int progress;
  final String status;

  ValueItem get item => ValueItem(
    name: name,
    definition: definition,
    description: description,
    progress: progress,
    scenes: 5,
    status: status,
    isPremium: false,
  );
}

const valueLessons = <ValueLessonContent>[
  ValueLessonContent(
    name: 'Saygı',
    definition:
        'Saygı, karşımızdakini değerli bilmek ve ona güzel davranmaktır.',
    description: 'Güzel dinlemeyi ve nazik davranmayı öğreniyoruz.',
    story:
        'Yusuf sınıfta heyecanla söz almak istiyordu. Tam konuşacakken arkadaşının cümlesini bitirmediğini fark etti. Biraz bekledi, dikkatle dinledi ve sonra nazikçe elini kaldırdı. Öğretmeni onun bu davranışını fark etti. Yusuf o gün, dinlemenin de güzel bir saygı olduğunu öğrendi.',
    tasks: [
      'Biri konuşurken sözünü kesmeden dinle.',
      'Evde bir büyüğünü dikkatle dinle.',
      '“Lütfen” ve “teşekkür ederim” sözlerini bugün kullan.',
    ],
    question: 'Biri konuşurken hangisi saygılı bir davranıştır?',
    options: [
      'Sözünü bitirmesini beklemek',
      'Hemen araya girmek',
      'Başka tarafa bakmak',
    ],
    correctAnswer: 'Sözünü bitirmesini beklemek',
    badgeText:
        'Saygı rozetini kazandın. Güzel dinleyerek kalpleri mutlu ettin.',
    familyActivity: 'Ailece sırayla konuşulan kısa bir sohbet halkası kurun.',
    progress: 40,
    status: 'Devam Ediyor',
  ),
  ValueLessonContent(
    name: 'Nezaket',
    definition: 'Nezaket, güzel söz söylemek ve yumuşak davranmaktır.',
    description: 'Güzel sözlerin kalpleri nasıl sevindirdiğini keşfediyoruz.',
    story:
        'Elif, raftaki boya kalemlerini almak istiyordu. Önce aceleyle uzandı ama sonra durdu. Arkadaşına dönüp “Lütfen bana uzatır mısın?” dedi. Arkadaşı gülümsedi ve kalemleri verdi. Elif o gün, güzel sözlerin kapıları kolayca açtığını fark etti.',
    tasks: [
      'Bir isteğini “lütfen” diyerek söyle.',
      'Yardım görünce “teşekkür ederim” de.',
      'Birine yumuşak ve nazik sesle konuş.',
    ],
    question: 'Hangisi nezaketli bir sözdür?',
    options: ['Çekil kenara', 'Hemen ver', 'Lütfen bana yardım eder misin?'],
    correctAnswer: 'Lütfen bana yardım eder misin?',
    badgeText: 'Nezaket rozetin hazır. Güzel sözlerin gönülleri sevindirdi.',
    familyActivity: 'Ailece birbirinize birer nazik cümle söyleyin.',
  ),
  ValueLessonContent(
    name: 'Dürüstlük',
    definition: 'Dürüstlük, doğruyu söylemek ve doğru davranmaktır.',
    description: 'Doğruyu söylemenin kalbi nasıl rahatlattığını öğreniyoruz.',
    story:
        'Mert oyun oynarken masanın üzerindeki kalemi yanlışlıkla yere düşürüp kırdı. Bir an sessizce yerine koymayı düşündü. Sonra içinin rahat etmediğini fark etti ve gidip annesine olanı anlattı. Annesi ona kızmak yerine doğruyu söylediği için teşekkür etti. Mert, dürüst olunca kalbin hafiflediğini hissetti.',
    tasks: [
      'Bir hata yaptığında saklamadan söyle.',
      'Bugün bir konuda doğruyu açıkça anlat.',
      'Verdiğin sözü tutmaya çalış.',
    ],
    question: 'Dürüst biri ne yapar?',
    options: ['Hatasını gizler', 'Doğruyu söyler', 'Başkasını suçlar'],
    correctAnswer: 'Doğruyu söyler',
    badgeText: 'Dürüstlük rozetini aldın. Doğruluk kalbi ferahlatır.',
    familyActivity: 'Ailece “Bugün doğru davrandığım bir an” paylaşımı yapın.',
  ),
  ValueLessonContent(
    name: 'Yardımlaşma',
    definition:
        'Yardımlaşma, ihtiyacı olana destek olmak ve iyiliği paylaşmaktır.',
    description: 'Küçük yardımların büyük sevinç getirdiğini görüyoruz.',
    story:
        'Ayşe, annesinin mutfaktan salona bir şeyler taşırken zorlandığını gördü. Hemen yanına gidip küçük elleriyle poşetlerden birini aldı. Annesi gülümseyerek teşekkür etti. Ayşe yaptığı şeyin çok büyük bir iş olmadığını düşündü ama annesinin yüzündeki mutluluğu görünce küçük yardımların da çok kıymetli olduğunu anladı.',
    tasks: [
      'Evde küçük bir işe yardım et.',
      'Bir arkadaşına bir işte destek ol.',
      'Yardım isteyen birine “Ben yardımcı olabilirim” de.',
    ],
    question: 'Hangisi yardımlaşmadır?',
    options: [
      'İşi paylaşmak',
      'Her şeyi başkasına bırakmak',
      'Görmezden gelmek',
    ],
    correctAnswer: 'İşi paylaşmak',
    badgeText: 'Yardımlaşma rozetin senin. Küçük yardım büyük sevinç getirdi.',
    familyActivity: 'Ailece küçük bir düzenleme işi yapın.',
  ),
  ValueLessonContent(
    name: 'Sabır',
    definition: 'Sabır, beklerken ve zorlanırken sakin kalabilmektir.',
    description: 'Beklerken sakin kalmayı ve pes etmemeyi deniyoruz.',
    story:
        'Zeynep oyunda sıranın bir an önce kendisine gelmesini istiyordu. Beklemek ona zor gelmeye başlamıştı. Derin bir nefes aldı, ellerini dizlerinin üzerine koydu ve sessizce sırasını bekledi. Sırası geldiğinde oyunu daha dikkatli oynadı ve daha çok keyif aldı. O gün sabrın insanı sakinleştirdiğini öğrendi.',
    tasks: [
      'Sıranı beklerken sakin dur.',
      'Zor gelen bir işi hemen bırakma.',
      'Bir kez derin nefes alıp sakinleşmeyi dene.',
    ],
    question: 'Sabırlı biri ne yapar?',
    options: ['Hemen bağırır', 'Sırasını bekler', 'Oyunu bozar'],
    correctAnswer: 'Sırasını bekler',
    badgeText: 'Sabır rozetin parladı. Beklerken kalbin güçlendi.',
    familyActivity: 'Ailece kısa bir sessiz nefes çalışması yapın.',
  ),
  ValueLessonContent(
    name: 'Sorumluluk',
    definition: 'Sorumluluk, bize düşen işi özenle yerine getirmektir.',
    description: 'Kendi küçük görevlerimizi tamamlamayı öğreniyoruz.',
    story:
        'Emir oyun oynadıktan sonra odasındaki oyuncakları ortada bıraktı. Tam kapıdan çıkacakken dönüp dağınıklığı gördü. Bir süre düşündü ve geri gelip oyuncaklarını tek tek yerine koydu. Oda toparlanınca içi de rahatladı. Emir, kendi işini yapmanın büyümekle ilgili güzel bir adım olduğunu hissetti.',
    tasks: [
      'Oyun bitince oyuncaklarını topla.',
      'Kendi bardağını yerine götür.',
      'Sana verilen küçük görevi tamamla.',
    ],
    question: 'Sorumluluk sahibi çocuk ne yapar?',
    options: [
      'İşini yarım bırakır',
      'Kendi işini tamamlar',
      'Her şeyi başkasına bırakır',
    ],
    correctAnswer: 'Kendi işini tamamlar',
    badgeText: 'Sorumluluk rozetini kazandın. Düzenli olmak seni güçlendirir.',
    familyActivity: 'Evde herkes kendine küçük bir günlük görev seçsin.',
  ),
  ValueLessonContent(
    name: 'Şükür',
    definition: 'Şükür, verilen nimetleri fark edip kıymet bilmektir.',
    description: 'Sahip olduğumuz güzellikleri fark ediyoruz.',
    story:
        'Hasan sofraya oturduğunda önündeki ekmeğe, suya ve sıcak çorbaya baktı. Bunların hepsinin ne kadar büyük bir nimet olduğunu düşündü. Yemeğe başlamadan önce içinden teşekkür etti. O gün yemeğini daha özenli yedi, hiçbir şeyi israf etmemeye dikkat etti. Şükretmenin kalbe huzur verdiğini fark etti.',
    tasks: [
      'Bugün sevindiğin bir nimeti söyle.',
      'Sofrada israf etmemeye dikkat et.',
      'Sana iyilik yapan birine teşekkür et.',
    ],
    question: 'Şükreden biri ne yapar?',
    options: [
      'Elindekini küçümser',
      'Nimeti fark eder ve teşekkür eder',
      'Her şeyi beğenmez',
    ],
    correctAnswer: 'Nimeti fark eder ve teşekkür eder',
    badgeText: 'Şükür rozetin tamam. Kıymet bilen kalp huzur bulur.',
    familyActivity: 'Ailece bugün şükrettiğiniz üç şeyi paylaşın.',
  ),
  ValueLessonContent(
    name: 'Merhamet',
    definition: 'Merhamet, başkasının halini anlayıp yumuşak davranmaktır.',
    description: 'Yumuşak kalbin iyiliği nasıl çoğalttığını öğreniyoruz.',
    story:
        'Duru bahçede susamış görünen küçük bir kuş fark etti. Hemen bir kaba temiz su koydu ve sessizce kenara çekildi. Kuş su içerken Duru onu dikkatle izledi. İçinde sıcak bir sevinç oluştu. Merhametli davranınca insanın kalbinin de güzelleştiğini hissetti.',
    tasks: [
      'Küçük canlılara zarar vermemeye dikkat et.',
      'Üzgün birine yumuşak bir söz söyle.',
      'Bir arkadaşının duygusunu anlamaya çalış.',
    ],
    question: 'Hangisi merhametli bir davranıştır?',
    options: [
      'Ağlayan biriyle alay etmek',
      'Yardıma ihtiyacı olana nazik davranmak',
      'Sertçe konuşmak',
    ],
    correctAnswer: 'Yardıma ihtiyacı olana nazik davranmak',
    badgeText: 'Merhamet rozetin senin. Yumuşak kalp iyilik yayar.',
    familyActivity: 'Ailece bir bitkiye ya da bahçedeki canlılara bakım yapın.',
  ),
  ValueLessonContent(
    name: 'Paylaşma',
    definition: 'Paylaşma, elimizdeki güzelliği başkasıyla bölüşmektir.',
    description: 'Paylaştıkça sevincin büyüdüğünü görüyoruz.',
    story:
        'Ece’nin çok sevdiği renkli kalemleri vardı. Resim saatinde arkadaşının kalemi olmadığını görünce önce biraz düşündü. Sonra kalemlerini yanına koyup birlikte kullanabileceklerini söyledi. İkisi de güzel resimler yaptı ve daha çok eğlendi. Ece o gün, paylaşınca sevincin azalmadığını, çoğaldığını gördü.',
    tasks: [
      'Bir oyuncağını uygun şekilde paylaş.',
      'Bir kalemi ya da kitabı ihtiyacı olanla bölüş.',
      'İkramı yalnız yemeyip paylaş.',
    ],
    question: 'Hangisi paylaşmaktır?',
    options: [
      'Her şeyi yalnız kullanmak',
      'Elindekini güzelce bölüşmek',
      'Başkasının hakkını almak',
    ],
    correctAnswer: 'Elindekini güzelce bölüşmek',
    badgeText: 'Paylaşma rozetin hazır. Paylaştıkça sevincin büyüdü.',
    familyActivity:
        'Ailece küçük bir meyve tabağı hazırlayıp birlikte paylaşın.',
  ),
  ValueLessonContent(
    name: 'Temizlik',
    definition: 'Temizlik, bedenimizi ve çevremizi özenle korumaktır.',
    description: 'Temiz beden ve temiz çevre alışkanlığı kazanıyoruz.',
    story:
        'Ali oyun oynayıp dışarıdan geldiğinde ellerinin kirlendiğini fark etti. Yemekten önce lavaboya gidip ellerini güzelce yıkadı. Sonra masaya temiz ellerle oturdu. Kendini daha rahat ve huzurlu hissetti. Temizliğin hem beden hem de çevre için güzel bir alışkanlık olduğunu öğrendi.',
    tasks: [
      'Yemekten önce ellerini yıka.',
      'Çöpü yerine at.',
      'Kullandığın alanı temiz bırak.',
    ],
    question: 'Hangisi temiz bir davranıştır?',
    options: [
      'Çöpü yere bırakmak',
      'Ellerini gerektiğinde yıkamak',
      'Dağınıklığı görmezden gelmek',
    ],
    correctAnswer: 'Ellerini gerektiğinde yıkamak',
    badgeText: 'Temizlik rozetini aldın. Temiz çevre huzur verir.',
    familyActivity:
        'Ailece masa üstünü ya da oyuncak alanını birlikte toparlayın.',
  ),
  ValueLessonContent(
    name: 'Selamlaşma',
    definition: 'Selamlaşma, güzel bir başlangıç ve iyi niyet göstergesidir.',
    description: 'Güzel bir selamın kalpleri ısıttığını öğreniyoruz.',
    story:
        'Fatma sabah odasından çıkıp dedesini görünce yüzüne gülümseme geldi. Güzelce selam verdi. Dedesi de sevgiyle karşılık verdi. Evin içine sıcak bir huzur yayıldı. Fatma, güzel bir selamın kalpleri birbirine yaklaştırdığını anladı.',
    tasks: [
      'Sabah bir büyüğüne selam ver.',
      'Eve girerken güler yüzle selamlaş.',
      'Bir arkadaşını görünce nazikçe selamla.',
    ],
    question: 'Biriyle karşılaşınca hangisi güzel olur?',
    options: ['Selam vermek', 'Hiç bakmadan geçmek', 'Kaşlarını çatmak'],
    correctAnswer: 'Selam vermek',
    badgeText: 'Selamlaşma rozetin tamam. Güzel başlangıçlar kalbi ısıtır.',
    familyActivity:
        'Ailece selamlaşma cümleleriyle küçük bir karşılama oyunu oynayın.',
  ),
  ValueLessonContent(
    name: 'Emanete Özen',
    definition: 'Emanete özen, bize ait olmayan şeyi dikkatle korumaktır.',
    description: 'Güvenilir olmanın kıymetini öğreniyoruz.',
    story:
        'Kerem arkadaşından çok sevdiği bir kitabı ödünç aldı. Kitabı temiz tutmaya, sayfalarını kıvırmamaya ve yere koymamaya dikkat etti. Okuması bitince zamanında geri götürdü. Arkadaşı kitabını görünce mutlu oldu ve Kerem’e teşekkür etti. Kerem, güvenilir olmanın çok kıymetli bir davranış olduğunu öğrendi.',
    tasks: [
      'Ödünç aldığın eşyayı dikkatle kullan.',
      'İşin bitince sahibine geri ver.',
      'Sana bırakılan bir şeyi kaybetmemeye özen göster.',
    ],
    question: 'Emanete özenli biri ne yapar?',
    options: [
      'Eşyayı unutur',
      'Dikkatle korur ve geri verir',
      'Kendi malı gibi alıkoyar',
    ],
    correctAnswer: 'Dikkatle korur ve geri verir',
    badgeText:
        'Emanet rozetini kazandın. Güven veren davranış çok kıymetlidir.',
    familyActivity:
        'Ailece küçük bir “emanet oyunu” oynayın; herkes bir eşyayı dikkatle koruyup yerine teslim etsin.',
  ),
];

final values = valueLessons.map((lesson) => lesson.item).toList();

ValueLessonContent valueLessonForName(String name) {
  return valueLessons.firstWhere(
    (lesson) => lesson.name == name,
    orElse: () => valueLessons.first,
  );
}

class BadgeItem {
  const BadgeItem({
    required this.name,
    required this.description,
    required this.category,
    required this.unlocked,
    required this.progress,
    required this.total,
    required this.note,
    required this.tip,
    required this.color,
  });

  final String name;
  final String description;
  final String category;
  final bool unlocked;
  final int progress;
  final int total;
  final String note;
  final String tip;
  final Color color;
}

const badges = [
  BadgeItem(
    name: 'Harf Avcısı',
    description: 'İlk 5 harfi başarıyla tamamladın.',
    category: 'Harfler',
    unlocked: true,
    progress: 5,
    total: 5,
    note: 'Erken başarı hissi, özgüveni destekler.',
    tip: 'Harfleri nesnelere benzeterek oyununuza dahil edin.',
    color: SayeColors.primary,
  ),
  BadgeItem(
    name: 'Nazik Kalp',
    description: 'Saygı değerini öğrenerek kalpleri ısıttın.',
    category: 'Değerler',
    unlocked: true,
    progress: 1,
    total: 1,
    note: 'Nezaket ve sosyal uyum bilinci oluşturur.',
    tip: 'Toplum içindeki küçük nezaket anlarını birlikte kutlayın.',
    color: SayeColors.terracotta,
  ),
  BadgeItem(
    name: 'Paylaşım Yıldızı',
    description: 'En sevdiğin şeyleri bölüşerek mutluluğu artırdın.',
    category: 'Değerler',
    unlocked: false,
    progress: 0,
    total: 1,
    note: 'Empati ve cömertlik duygularını pekiştirir.',
    tip: 'Paylaşmanın bir kural değil, bir sevinç olduğunu hissettirin.',
    color: SayeColors.secondary,
  ),
  BadgeItem(
    name: 'Ramazan Yıldızı',
    description: 'Ramazan ayı boyunca hazırlıklara yardım ettin.',
    category: 'Paketler',
    unlocked: false,
    progress: 0,
    total: 1,
    note: 'Kültürel aidiyet ve birliktelik ruhunu güçlendirir.',
    tip: 'İftar sofrası hazırlamayı bir oyun haline getirin.',
    color: SayeColors.accent,
  ),
  BadgeItem(
    name: 'Erdemli Yolcu',
    description: '4 hafta boyunca erdem yolunda ilerledin.',
    category: 'Gelişim',
    unlocked: false,
    progress: 2,
    total: 4,
    note: 'Uzun vadeli disiplin ve istikrar bilinci oluşturur.',
    tip: 'Süreçteki küçük adımların toplam başarısını vurgulayın.',
    color: SayeColors.primary,
  ),
  BadgeItem(
    name: 'Kalp Bahçesi',
    description: 'Her gün bir iyilik yaparak bahçeni yeşerttin.',
    category: 'Gelişim',
    unlocked: false,
    progress: 3,
    total: 7,
    note: 'Günlük iyilik yapma alışkanlığını içselleştirir.',
    tip: 'Küçük iyiliklerin etkilerini hikâyeleştirerek anlatın.',
    color: SayeColors.secondary,
  ),
];

class DuaCategory {
  const DuaCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class DuaItem {
  const DuaItem({
    required this.id,
    required this.categoryId,
    required this.title,
    required this.shortDescription,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.whenToRead,
    required this.repeatCount,
    required this.source,
    required this.sourceDetail,
    this.relatedIds = const [],
  });

  final String id;
  final String categoryId;
  final String title;
  final String shortDescription;
  final String arabic;
  final String transliteration;
  final String meaning;
  final String whenToRead;
  final String repeatCount;
  final String source;
  final String sourceDetail;
  final List<String> relatedIds;
}

const duaCategories = <DuaCategory>[
  DuaCategory(
    id: 'kisa-dualar',
    title: 'Kısa Dualar',
    subtitle: 'Kısa ve kolay başlayan çocuk duaları',
    icon: Icons.star_rounded,
    color: SayeColors.primary,
  ),
  DuaCategory(
    id: 'yemek',
    title: 'Yemek',
    subtitle: 'Yemek öncesi ve yemek sırasında okunan dualar',
    icon: Icons.restaurant_rounded,
    color: SayeColors.accent,
  ),
  DuaCategory(
    id: 'gunluk',
    title: 'Günlük',
    subtitle: 'Sabah, akşam ve günlük hayatta okunan dualar',
    icon: Icons.wb_sunny_rounded,
    color: SayeColors.secondary,
  ),
  DuaCategory(
    id: 'korunma',
    title: 'Korunma',
    subtitle: 'Çocuğu korumaya yardımcı kısa dualar',
    icon: Icons.shield_rounded,
    color: SayeColors.terracotta,
  ),
];

const duas = <DuaItem>[
  DuaItem(
    id: 'cocuk-hamd',
    categoryId: 'kisa-dualar',
    title: 'Hamd Cümlesi',
    shortDescription: 'Şükür bilinci için kısa ve kolay.',
    arabic: 'الْحَمْدُ لِلَّهِ',
    transliteration: 'Elhamdülillah.',
    meaning: 'Hamd Allah’a aittir.',
    whenToRead: 'Nimet sonrası ve günlük şükür için.',
    repeatCount: 'Serbest',
    source: 'Genel Zikir',
    sourceDetail: 'Günlük hayatta yaygın kullanılan Kur’anî ifade.',
    relatedIds: ['cocuk-besmele', 'cocuk-uyaninca'],
  ),
  DuaItem(
    id: 'cocuk-besmele',
    categoryId: 'yemek',
    title: 'Yemeğe Başlarken',
    shortDescription: 'Allah’ın adıyla.',
    arabic: 'بِسْمِ اللهِ',
    transliteration: 'Bismillah',
    meaning: 'Allah’ın adıyla.',
    whenToRead: 'Yemeğe başlamadan hemen önce.',
    repeatCount: '1 kez',
    source: "Riyâzü's-Sâlihîn 727",
    sourceDetail:
        'Peygamberimiz, çocuğa yemekten önce Allah’ın adını anmasını öğretti.',
  ),
  DuaItem(
    id: 'cocuk-yemekte-besmeleyi-unutunca',
    categoryId: 'yemek',
    title: 'Yemekte Besmeleyi Unutunca',
    shortDescription: 'Başında da sonunda da Allah’ın adıyla.',
    arabic: 'بِسْمِ اللَّهِ فِي أَوَّلِهِ وَآخِرِهِ',
    transliteration: 'Bismillahi fi evvelihi ve ahirihi',
    meaning: 'Başında da sonunda da Allah’ın adıyla.',
    whenToRead: 'Yemeğe başladıktan sonra besmeleyi unuttuğunu fark edince.',
    repeatCount: '1 kez',
    source: 'İbn Mâce 3264',
    sourceDetail: 'Yemekte besmeleyi unutan kimseye öğretilen dua.',
  ),
  DuaItem(
    id: 'cocuk-uyumadan-once',
    categoryId: 'gunluk',
    title: 'Uyumadan Önce',
    shortDescription: 'Allah’ım, Senin adınla ölür ve dirilirim.',
    arabic: 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا',
    transliteration: 'Bismike Allahumme emutu ve ahya',
    meaning: 'Allah’ım, Senin adınla ölür ve dirilirim.',
    whenToRead: 'Yatağa girerken veya uyumadan hemen önce.',
    repeatCount: '1 kez',
    source: 'Buhârî 6324',
    sourceDetail: 'Peygamberimizin uyumadan önce söylediği dua.',
  ),
  DuaItem(
    id: 'cocuk-uyaninca',
    categoryId: 'gunluk',
    title: 'Uyanınca',
    shortDescription: 'Bizi öldürdükten sonra dirilten Allah’a hamd olsun.',
    arabic:
        'الْحَمْدُ لِلَّهِ الَّذِي أَحْيَانَا بَعْدَ مَا أَمَاتَنَا وَإِلَيْهِ النُّشُورُ',
    transliteration:
        "Elhamdu lillahillezi ahyana ba'de ma ematena ve ileyhin nushur",
    meaning:
        'Bizi öldürdükten sonra dirilten Allah’a hamd olsun. Dönüş de O’nadır.',
    whenToRead: 'Uykudan uyanınca.',
    repeatCount: '1 kez',
    source: 'Buhârî 6324 / İbn Mâce 3880',
    sourceDetail: 'Peygamberimizin uyanınca söylediği dua.',
  ),
  DuaItem(
    id: 'cocuk-evden-cikarken',
    categoryId: 'gunluk',
    title: 'Evden Çıkarken',
    shortDescription:
        'Allah’ın adıyla. Allah’a tevekkül ettim. Güç ve kuvvet ancak Allah iledir.',
    arabic:
        'بِسْمِ اللهِ، تَوَكَّلْتُ عَلَى اللهِ، وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللهِ',
    transliteration:
        'Bismillah, tevekkeltu alallah, ve la havle ve la kuvvete illa billah',
    meaning:
        'Allah’ın adıyla. Allah’a tevekkül ettim. Güç ve kuvvet ancak Allah iledir.',
    whenToRead: 'Evden çıkarken.',
    repeatCount: '1 kez',
    source: "Riyâzü's-Sâlihîn 83 / ilgili hadis rivayetleri",
    sourceDetail:
        'Evden çıkarken okunan kısa dua; kişi için hidayet, korunma ve yeterlilik müjdesi zikredilir.',
  ),
  DuaItem(
    id: 'cocuk-korunma',
    categoryId: 'korunma',
    title: 'Anne-Babanın Çocuğa Korunma Duası',
    shortDescription:
        'Seni Allah’ın eksiksiz kelimeleriyle koruması için Allah’a emanet ediyorum.',
    arabic:
        'أُعِيذُكَ بِكَلِمَاتِ اللهِ التَّامَّةِ، مِنْ كُلِّ شَيْطَانٍ وَهَامَّةٍ، وَمِنْ كُلِّ عَيْنٍ لَامَّةٍ',
    transliteration:
        "U'izuke bi kelimatillahit tammati min kulli şeytanin ve hammetin ve min kulli aynin lammeh",
    meaning:
        'Seni Allah’ın eksiksiz kelimeleriyle her şeytandan, her zararlı şeyden ve her kötü gözden koruması için Allah’a emanet ediyorum.',
    whenToRead: 'Uyumadan önce, hastalıkta, korkuda veya korunma niyetiyle.',
    repeatCount: '1 kez',
    source: "Hısnu'l-Müslim 146",
    sourceDetail: 'Hasan ve Hüseyin için okunmuş korunma duası.',
  ),
  DuaItem(
    id: 'cocuk-sabah-bilgi-ve-bereket-duasi',
    categoryId: 'gunluk',
    title: 'Sabah Bilgi ve Bereket Duası',
    shortDescription:
        'Allah’ım, Senden faydalı ilim, temiz rızık ve kabul edilen amel istiyorum.',
    arabic:
        'اللَّهُمَّ إِنِّي أَسْأَلُكَ عِلْمًا نَافِعًا، وَرِزْقًا طَيِّبًا، وَعَمَلًا مُتَقَبَّلًا',
    transliteration:
        "Allahumme inni es'eluke ilmen nafi'an, ve rizkan tayyiben, ve amelen mutekabbelen",
    meaning:
        'Allah’ım, Senden faydalı ilim, temiz rızık ve kabul edilen amel istiyorum.',
    whenToRead: 'Sabah namazından sonra veya sabah saatlerinde.',
    repeatCount: '1 kez',
    source: "Hısnu'l-Müslim 95 / İbn Mâce 925",
    sourceDetail: 'Sabah vakti okunan dua.',
  ),
  DuaItem(
    id: 'cocuk-sabah-aksam-korunma-duasi',
    categoryId: 'korunma',
    title: 'Sabah-Akşam Korunma Duası',
    shortDescription:
        'Yerde ve gökte O’nun adıyla birlikte hiçbir şey zarar veremez.',
    arabic:
        'بِسْمِ اللهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ',
    transliteration:
        "Bismillahil-lezi la yadurru ma'asmihi şey'un fil ardı ve la fis semai ve huves semi'ul alim",
    meaning:
        'Yerde ve gökte O’nun adıyla birlikte hiçbir şey zarar veremez. O, her şeyi işiten ve bilendir.',
    whenToRead: 'Sabah ve akşam, tercihen üç defa.',
    repeatCount: '3 defa',
    source: "Hısnu'l-Müslim 86",
    sourceDetail: 'Sabah-akşam üç defa okunması tavsiye edilen korunma zikri.',
  ),
  DuaItem(
    id: 'cocuk-genel-korunma-duasi',
    categoryId: 'korunma',
    title: 'Genel Korunma Duası',
    shortDescription:
        'Allah’ın eksiksiz kelimelerine, yarattığı şeylerin şerrinden sığınırım.',
    arabic: 'أَعُوذُ بِكَلِمَاتِ اللهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ',
    transliteration: "E'uzu bi kelimatillahit tammati min şerri ma halak",
    meaning:
        'Allah’ın eksiksiz kelimelerine, yarattığı şeylerin şerrinden sığınırım.',
    whenToRead: 'Korku anında, gece yatarken veya korunma niyetiyle.',
    repeatCount: '1 kez',
    source: "Hısnu'l-Müslim ilgili korunma rivayetleri",
    sourceDetail: 'Genel korunma için çok yaygın okunan nebevi dua.',
  ),
];

const featuredDuaId = 'cocuk-besmele';

enum EzberCategoryId {
  ilkEzberler,
  kisaSureler,
  namazDualari,
  kuvvetliEzberler,
}

enum EzberKind { dua, sure, ayet }

class EzberCategory {
  const EzberCategory({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final EzberCategoryId id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
}

class EzberItem {
  const EzberItem({
    required this.id,
    required this.order,
    required this.category,
    required this.kind,
    required this.title,
    required this.listSubtitle,
    required this.childMeaning,
    required this.lineCountApprox,
    required this.difficulty,
    required this.childNote,
    required this.parentHelp,
    required this.estimatedMinutes,
    required this.arabic,
    required this.transliteration,
    required this.meaning,
    required this.sourceLabel,
    required this.sourceAttribution,
  });

  final String id;
  final int order;
  final EzberCategoryId category;
  final EzberKind kind;
  final String title;
  final String listSubtitle;
  final String childMeaning;
  final int lineCountApprox;
  final int difficulty;
  final String childNote;
  final String parentHelp;
  final int estimatedMinutes;
  final String arabic;
  final String transliteration;
  final String meaning;
  final String sourceLabel;
  final String sourceAttribution;
}

const ezberCategories = <EzberCategory>[
  EzberCategory(
    id: EzberCategoryId.ilkEzberler,
    title: 'İlk Ezberler',
    subtitle: 'Kısa ve kolay başlangıç metinleri',
    icon: Icons.auto_awesome_rounded,
    color: SayeColors.primary,
  ),
  EzberCategory(
    id: EzberCategoryId.kisaSureler,
    title: 'Kısa Sureler',
    subtitle: 'Düzenli tekrar ile öğrenilebilecek temel sureler',
    icon: Icons.menu_book_rounded,
    color: SayeColors.secondary,
  ),
  EzberCategory(
    id: EzberCategoryId.namazDualari,
    title: 'Namaz Ezberleri',
    subtitle: 'Namazla ilişkili temel dualar',
    icon: Icons.volunteer_activism_rounded,
    color: SayeColors.accent,
  ),
  EzberCategory(
    id: EzberCategoryId.kuvvetliEzberler,
    title: 'Güçlü Ezberler',
    subtitle: 'Biraz daha uzun ve güçlü tekrar isteyen içerikler',
    icon: Icons.workspace_premium_rounded,
    color: SayeColors.terracotta,
  ),
];

const ezbers = <EzberItem>[
  EzberItem(
    id: 'euzu',
    order: 1,
    category: EzberCategoryId.ilkEzberler,
    kind: EzberKind.dua,
    title: 'Eûzü',
    listSubtitle: 'Allah’a sığınma duası',
    childMeaning: 'Okumaya başlamadan önce Allah’a sığınırız.',
    lineCountApprox: 1,
    difficulty: 1,
    childNote: 'Önce yavaş okuyalım, sonra birlikte tekrar edelim.',
    parentHelp:
        'Çocuğa kısa ve yavaş tekrar yaptırın. Önce ezber değil, doğru duyma hedeflenmeli.',
    estimatedMinutes: 2,
    arabic: 'أَعُوذُ بِاللَّهِ مِنَ الشَّيْطَانِ الرَّجِيمِ',
    transliteration: 'Eûzü billâhi mine’ş-şeytâni’r-racîm.',
    meaning: 'Kovulmuş şeytanın şerrinden Allah’a sığınırım.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Kurumsal hutbe metni / Eûzü-Besmele tanımı',
  ),
  EzberItem(
    id: 'besmele',
    order: 2,
    category: EzberCategoryId.ilkEzberler,
    kind: EzberKind.dua,
    title: 'Besmele',
    listSubtitle: 'Allah’ın adıyla başlarız',
    childMeaning: 'Güzel bir işe Allah’ın adıyla başlarız.',
    lineCountApprox: 1,
    difficulty: 1,
    childNote: 'Bir işe başlarken bunu söylemeyi öğrenelim.',
    parentHelp:
        'Yemekten önce, derse başlarken ve günlük işlerde tekrar ettirin.',
    estimatedMinutes: 2,
    arabic: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
    transliteration: 'Bismillâhirrahmânirrahîm',
    meaning: 'Rahmân ve rahîm olan Allah’ın adıyla.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Fâtiha 1. ayet meal ve mushaf sayfası',
  ),
  EzberItem(
    id: 'subhaneke',
    order: 3,
    category: EzberCategoryId.ilkEzberler,
    kind: EzberKind.dua,
    title: 'Subhaneke',
    listSubtitle: 'Allah’ı güzel sözlerle anarız',
    childMeaning: 'Allah’ı över ve O’nu güzel sözlerle anarız.',
    lineCountApprox: 4,
    difficulty: 2,
    childNote: 'Parça parça dinleyelim, sonra birlikte söyleyelim.',
    parentHelp:
        'Tek seferde tam ezber beklemeyin. Kısa bölümlere ayırarak tekrar yaptırın.',
    estimatedMinutes: 5,
    arabic:
        'سُبْحَانَكَ اللَّهُمَّ وَبِحَمْدِكَ\nوَتَبَارَكَ اسْمُكَ وَتَعَالَىٰ جَدُّكَ\nوَلَا إِلَٰهَ غَيْرُكَ',
    transliteration:
        'Subhânekellâhumme ve bihamdik ve tebârakesmuk ve teâlâ cedduk ve lâ ilâhe gayruk.',
    meaning:
        'Allah’ım! Sen eksik sıfatlardan pak ve uzaksın. Seni daima böyle tenzih eder ve överim. Senin adın mübarektir. Varlığın her şeyden üstündür. Senden başka ilah yoktur.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Namaz Duaları PDF',
  ),
  EzberItem(
    id: 'fatiha',
    order: 4,
    category: EzberCategoryId.kisaSureler,
    kind: EzberKind.sure,
    title: 'Fatiha Suresi',
    listSubtitle: 'Allah’a hamd eder, O’ndan yardım isteriz',
    childMeaning: 'Allah’a hamd eder ve O’ndan yardım isteriz.',
    lineCountApprox: 7,
    difficulty: 3,
    childNote: 'Bu sureyi yavaş yavaş ve satır satır öğrenelim.',
    parentHelp:
        'Her gün kısa bölüm tekrarlarıyla ilerlemek, tek oturuşta ezberletmekten daha uygundur.',
    estimatedMinutes: 8,
    arabic:
        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\nالْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ\nالرَّحْمَٰنِ الرَّحِيمِ\nمَالِكِ يَوْمِ الدِّينِ\nإِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ\nاهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ\nصِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
    transliteration:
        'Elhamdülillâhi Rabbi’l-âlemîn. Er-Rahmâni’r-Rahîm. Mâliki yevmi’d-dîn. İyyâke na’büdü ve iyyâke neste’în. İhdine’s-sırâta’l-müstagîm. Sırâta’l-lezîne en’amte aleyhim. Ğayri’l-mağdûbi aleyhim ve le’d-dâllîn.',
    meaning:
        'Rahmân ve rahîm olan Allah’ın adıyla.\nHamd, âlemlerin Rabbi, Rahmân, Rahîm, hesap ve ceza gününün maliki Allah’a mahsustur.\n(Allahım!) Yalnız sana ibadet ederiz ve yalnız senden yardım dileriz.\nBizi doğru yola, kendilerine nimet verdiklerinin yoluna ilet; gazaba uğrayanlarınkine ve sapıklarınkine değil.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Namaz Sureleri PDF + mushaf meal',
  ),
  EzberItem(
    id: 'ihlas',
    order: 5,
    category: EzberCategoryId.kisaSureler,
    kind: EzberKind.sure,
    title: 'İhlas Suresi',
    listSubtitle: 'Allah birdir',
    childMeaning: 'Allah birdir ve her şeyin sahibidir.',
    lineCountApprox: 4,
    difficulty: 2,
    childNote: 'Kısa bir sure, birlikte kolayca öğrenebiliriz.',
    parentHelp: 'Önce dinletin, sonra cümle cümle tekrar ettirin.',
    estimatedMinutes: 4,
    arabic:
        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\nقُلْ هُوَ اللَّهُ أَحَدٌ\nاللَّهُ الصَّمَدُ\nلَمْ يَلِدْ وَلَمْ يُولَدْ\nوَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ',
    transliteration:
        'Gul hüvallâhu ehad. Allâhü’s-samed. Lem yelid ve lem yûled. Ve lem yekül lehû küfüven ehad.',
    meaning:
        'De ki: "O, Allah’tır, bir tektir." Allah Samed’dir. Ondan çocuk olmamıştır. Kendisi de doğmamıştır. Hiçbir şey O’na denk ve benzer değildir.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Mushaf meal + Namaz Sureleri PDF',
  ),
  EzberItem(
    id: 'felak',
    order: 6,
    category: EzberCategoryId.kisaSureler,
    kind: EzberKind.sure,
    title: 'Felak Suresi',
    listSubtitle: 'Kötülüklerden Allah’a sığınırız',
    childMeaning: 'Bizi kötülüklerden Allah’ın korumasını isteriz.',
    lineCountApprox: 5,
    difficulty: 3,
    childNote: 'Önce dinle, sonra satır satır tekrar et.',
    parentHelp: 'Uyumadan önce birlikte tekrar etmek kalıcılığı artırabilir.',
    estimatedMinutes: 5,
    arabic:
        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\nقُلْ أَعُوذُ بِرَبِّ الْفَلَقِ\nمِن شَرِّ مَا خَلَقَ\nوَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ\nوَمِن شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ\nوَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ',
    transliteration:
        'Gul e’ûzü bi-Rabbi’l-felag. Min şerri mâ halak. Ve min şerri ğâsıgın izâ vegab. Ve min şerri’n-neffâsâti fi’l-ukad. Ve min şerri hâsidin izâ hased.',
    meaning:
        'Yarattığı şeylerin kötülüğünden, karanlığı çöktüğü zaman gecenin kötülüğünden, düğümlere üfleyenlerin kötülüğünden, haset ettiği zaman hasetçinin kötülüğünden, sabah aydınlığının Rabbine sığınırım.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Mushaf meal + Namaz Sureleri PDF',
  ),
  EzberItem(
    id: 'nas',
    order: 7,
    category: EzberCategoryId.kisaSureler,
    kind: EzberKind.sure,
    title: 'Nas Suresi',
    listSubtitle: 'Kalbimizi Allah’ın korumasını isteriz',
    childMeaning: 'Kalbimizi ve içimizi Allah’ın korumasını isteriz.',
    lineCountApprox: 6,
    difficulty: 3,
    childNote: 'Birlikte dinleyelim, sonra tekrar edelim.',
    parentHelp:
        'Felak ve Nas’ı birlikte tekrar etmek çocuğun bağ kurmasını kolaylaştırır.',
    estimatedMinutes: 5,
    arabic:
        'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ\nقُلْ أَعُوذُ بِرَبِّ النَّاسِ\nمَلِكِ النَّاسِ\nإِلَٰهِ النَّاسِ\nمِن شَرِّ الْوَسْوَاسِ الْخَنَّاسِ\nالَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ\nمِنَ الْجِنَّةِ وَالنَّاسِ',
    transliteration:
        'Gul e’ûzü bi-Rabbi’n-nâs. Meliki’n-nâs. İlâhi’n-nâs. Min şerri’l-vesvâsi’l-hannâs. Ellezî yüvesvisü fî sudûri’n-nâs. Mine’l-cinneti ve’n-nâs.',
    meaning:
        'Cinlerden olsun insanlardan olsun, insanların kalplerine vesvese sokan sinsi şeytanın şerrinden insanların Rabbine, insanların mâlik ve hâkimine, insanların mâbuduna sığınırım.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Mushaf meal + Namaz Sureleri PDF',
  ),
  EzberItem(
    id: 'ettehiyyatu',
    order: 8,
    category: EzberCategoryId.namazDualari,
    kind: EzberKind.dua,
    title: 'Ettehiyyatü',
    listSubtitle: 'Namazda okunan temel dua',
    childMeaning: 'Namazın oturuşunda okunan güzel bir duadır.',
    lineCountApprox: 4,
    difficulty: 4,
    childNote: 'Bu duayı küçük parçalara ayırarak öğrenelim.',
    parentHelp: 'Önce ilk cümleyi yerleştirin, sonra diğer bölümlere geçin.',
    estimatedMinutes: 7,
    arabic:
        'التَّحِيَّاتُ لِلَّهِ وَالصَّلَوَاتُ وَالطَّيِّبَاتُ\nالسَّلَامُ عَلَيْكَ أَيُّهَا النَّبِيُّ وَرَحْمَةُ اللَّهِ وَبَرَكَاتُهُ\nالسَّلَامُ عَلَيْنَا وَعَلَىٰ عِبَادِ اللَّهِ الصَّالِحِينَ\nأَشْهَدُ أَنْ لَا إِلَٰهَ إِلَّا اللَّهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ',
    transliteration:
        'Ettehiyyâtülillâhi vesselevâtü vettayyibât. Esselâmü aleyke eyyühen-Nebiyyü ve rahmetullâhi ve berakâtüh. Esselâmü aleynâ ve alâ ibâdillâhi’s-sâlihîn. Eşhedü en lâ ilâhe illallâh ve eşhedü enne Muhammeden abdühû ve Rasûlüh.',
    meaning:
        'Dil ile, beden ve mal ile yapılan bütün ibadetler Allah’adır. Ey Peygamber! Allah’ın selamı, rahmet ve bereketleri senin üzerine olsun. Selam bizim üzerimize ve Allah’ın bütün iyi kulları üzerine olsun. Şahitlik ederim ki, Allah’tan başka ilah yoktur. Yine şahitlik ederim ki, Muhammed, O’nun kulu ve Peygamberidir.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Namaz Duaları PDF',
  ),
  EzberItem(
    id: 'allahumme_salli',
    order: 9,
    category: EzberCategoryId.namazDualari,
    kind: EzberKind.dua,
    title: 'Allahümme Salli',
    listSubtitle: 'Peygamberimize salât duası',
    childMeaning: 'Peygamberimize güzel dua ederiz.',
    lineCountApprox: 3,
    difficulty: 4,
    childNote: 'Yavaş dinleyelim, sonra bölerek tekrar edelim.',
    parentHelp:
        'Ettehiyyatü oturduktan sonra bu duaya geçmek daha rahat öğrenme sağlar.',
    estimatedMinutes: 6,
    arabic:
        'اللَّهُمَّ صَلِّ عَلَىٰ مُحَمَّدٍ\nوَعَلَىٰ آلِ مُحَمَّدٍ\nكَمَا صَلَّيْتَ عَلَىٰ إِبْرَاهِيمَ وَعَلَىٰ آلِ إِبْرَاهِيمَ\nإِنَّكَ حَمِيدٌ مَجِيدٌ',
    transliteration:
        'Allâhümme salli alâ Muhammedin ve alâ âli Muhammed. Kemâ salleyte alâ İbrâhîme ve alâ âli İbrâhîm. İnneke hamîdün mecîd.',
    meaning:
        'Allah’ım! Muhammed’e ve Muhammed’in ümmetine rahmet eyle; şerefini yücelt. İbrahim’e ve İbrahim’in ümmetine rahmet ettiğin gibi. Şüphesiz övülmeye layık yalnız sensin, şan ve şeref sahibi de sensin.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Namaz Duaları PDF',
  ),
  EzberItem(
    id: 'allahumme_barik',
    order: 10,
    category: EzberCategoryId.namazDualari,
    kind: EzberKind.dua,
    title: 'Allahümme Bârik',
    listSubtitle: 'Bereket duası',
    childMeaning: 'Peygamberimize bereket duası ederiz.',
    lineCountApprox: 3,
    difficulty: 4,
    childNote: 'Bir önceki duayla birlikte tekrar etmek daha kolay olur.',
    parentHelp:
        'Salli ve Bârik dualarını peş peşe kısa tekrar bloklarıyla çalıştırın.',
    estimatedMinutes: 6,
    arabic:
        'اللَّهُمَّ بَارِكْ عَلَىٰ مُحَمَّدٍ\nوَعَلَىٰ آلِ مُحَمَّدٍ\nكَمَا بَارَكْتَ عَلَىٰ إِبْرَاهِيمَ وَعَلَىٰ آلِ إِبْرَاهِيمَ\nإِنَّكَ حَمِيدٌ مَجِيدٌ',
    transliteration:
        'Allâhümme bârik alâ Muhammedin ve alâ âli Muhammed. Kemâ bârekte alâ İbrâhîme ve alâ âli İbrâhîm. İnneke hamîdün mecîd.',
    meaning:
        'Allah’ım! Muhammed’e ve Muhammed’in ümmetine hayır ve bereket ver. İbrahim’e ve İbrahim’in ümmetine verdiğin gibi. Şüphesiz övülmeye layık yalnız sensin, şan ve şeref sahibi de sensin.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Namaz Duaları PDF',
  ),
  EzberItem(
    id: 'rabbena_atina',
    order: 11,
    category: EzberCategoryId.namazDualari,
    kind: EzberKind.dua,
    title: 'Rabbenâ Duaları',
    listSubtitle: 'Âtinâ ve Ğfirlî birlikte',
    childMeaning: 'İyilik, bağışlanma ve rahmet isteriz.',
    lineCountApprox: 4,
    difficulty: 3,
    childNote: 'İki kısa Rabbena duasını peş peşe sakin şekilde tekrar edelim.',
    parentHelp:
        'Bu iki kısa duayı tek kartta ve tek ses kaydıyla birlikte tekrar ettirin.',
    estimatedMinutes: 5,
    arabic:
        'رَبَّنَا آتِنَا فِي الدُّنْيَا حَسَنَةً\nوَفِي الْآخِرَةِ حَسَنَةً وَقِنَا عَذَابَ النَّارِ\n\nرَبَّنَا اغْفِرْ لِي وَلِوَالِدَيَّ\nوَلِلْمُؤْمِنِينَ يَوْمَ يَقُومُ الْحِسَابُ',
    transliteration:
        'Rabbenâ âtinâ fi’d-dünyâ haseneten ve fi’l-âhirati haseneten ve kınâ azâbe’n-nâr.\n\nRabbenâğfirlî ve li-vâlideyye ve li’l-mü’minîne yevme yekûmü’l-hisâb.',
    meaning:
        'Allah’ım! Bize dünyada iyilik ve güzellik, ahirette de iyilik, güzellik ver. Bizi ateş azabından koru.\n\nEy bizim Rabbimiz! Beni, anamı ve babamı ve bütün mü’minleri hesap gününde bağışla.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Namaz Duaları PDF',
  ),
  EzberItem(
    id: 'ayetel_kursi',
    order: 12,
    category: EzberCategoryId.kuvvetliEzberler,
    kind: EzberKind.ayet,
    title: 'Ayetel Kürsi',
    listSubtitle: 'Güçlü ve kıymetli bir ayet ezberi',
    childMeaning: 'Allah’ın büyüklüğünü anlatan çok kıymetli bir ayettir.',
    lineCountApprox: 8,
    difficulty: 5,
    childNote: 'Bu ayeti küçük parçalara ayırarak öğrenelim.',
    parentHelp:
        'Ayetel Kürsi için uzun oturum yerine günlere bölünmüş tekrar planı kullanın.',
    estimatedMinutes: 10,
    arabic:
        'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ ۚ\nالْحَيُّ الْقَيُّومُ ۚ\nلَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ\nلَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ\nمَن ذَا الَّذِي يَشْفَعُ عِندَهُ إِلَّا بِإِذْنِهِ ۚ\nيَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ\nوَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ\nوَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ\nوَلَا يَئُودُهُ حِفْظُهُمَا ۚ\nوَهُوَ الْعَلِيُّ الْعَظِيمُ',
    transliteration:
        'Allâhü lâ ilâhe illâ hû. El-hayyü’l-kayyûm. Lâ te’huzühû sinetün ve lâ nevm. Lehû mâ fi’s-semâvâti ve mâ fi’l-ard. Men zellezî yeşfeu indehû illâ bi-iznih. Ya’lemü mâ beyne eydîhim ve mâ halfehüm. Ve lâ yühîtûne bi-şey’in min ilmihî illâ bimâ şâ’. Vesia kürsiyyühü’s-semâvâti ve’l-ard. Ve lâ yeûdühû hıfzuhümâ ve hüve’l-aliyyü’l-azîm.',
    meaning:
        'Allah kendisinden başka hiçbir ilah olmayandır. Diridir, kayyumdur. Onu ne bir uyuklama tutabilir, ne de bir uyku. Göklerdeki her şey, yerdeki her şey onundur. İzni olmaksızın onun katında şefaatte bulunacak kimdir? O, kulların önlerindekileri ve arkalarındakileri bilir. Onlar onun ilminden, kendisinin dilediği kadarından başka bir şey kavrayamazlar. Onun kürsüsü bütün gökleri ve yeri kaplayıp kuşatmıştır. Gökleri ve yeri koruyup gözetmek ona güç gelmez. O, yücedir, büyüktür.',
    sourceLabel: 'Diyanet İşleri Başkanlığı',
    sourceAttribution: 'Bakara 255 mushaf meal sayfası',
  ),
];

class EzberAudioPlan {
  const EzberAudioPlan({
    required this.reciterLabel,
    required this.primaryUrls,
    this.listenSubtitle,
    this.secondaryUrls = const [],
    this.fallbackUrls = const [],
    this.available = false,
    this.unavailableLabel = 'Ses kaydı hazırlanıyor.',
  });

  final String reciterLabel;
  final List<String> primaryUrls;
  final String? listenSubtitle;
  final List<String> secondaryUrls;
  final List<String> fallbackUrls;
  final bool available;
  final String unavailableLabel;
}

const _aymanSowaidFolder = 'Ayman_Sowaid_64kbps';
const _husaryFolder = 'Husary_64kbps';
const _maherMuaiqlyFolder = 'Maher_AlMuaiqly_64kbps';
const _quranReciterPriorityLabel =
    'Eymen Rüşdî Süveyd • Hüsarî • Maher Al Muaiqly';

const _assetBesmeleUrl = 'asset:audio/ezber/besmele.mp3';
const _assetEuzuUrl = 'asset:audio/ezber/euzu.mp3';
const _assetSubhanekeDuasiUrl = 'asset:audio/ezber/subhaneke_duasi.mp3';
const _assetFatihaUrl = 'asset:audio/ezber/fatiha.mp3';
const _assetIhlasUrl = 'asset:audio/ezber/ihlas_suresi.mp3';
const _assetFelakUrl = 'asset:audio/ezber/felak_suresi.mp3';
const _assetNasUrl = 'asset:audio/ezber/nas_suresi.mp3';
const _assetRabbenaDualariUrl = 'asset:audio/ezber/rabbena_dualari.mp3';
const _assetEttehiyyatuUrl = 'asset:audio/ezber/ettehiyyatu.mp3';
const _assetSalliDuasiUrl = 'asset:audio/ezber/salli_duasi.mp3';
const _assetBarikDuasiUrl = 'asset:audio/ezber/barik_duasi.mp3';

String _ayahMp3Code(int surah, int ayah) {
  return '${surah.toString().padLeft(3, '0')}${ayah.toString().padLeft(3, '0')}';
}

List<String> _everyAyahSingleUrl(String folder, int surah, int ayah) {
  return [
    'https://everyayah.com/data/$folder/${_ayahMp3Code(surah, ayah)}.mp3',
  ];
}

EzberAudioPlan ezberAudioPlanFor(EzberItem ezber) {
  switch (ezber.id) {
    case 'euzu':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetEuzuUrl],
        available: true,
      );
    case 'besmele':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetBesmeleUrl],
        available: true,
      );
    case 'subhaneke':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetSubhanekeDuasiUrl],
        available: true,
      );
    case 'fatiha':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetFatihaUrl],
        available: true,
      );
    case 'ihlas':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetIhlasUrl],
        available: true,
      );
    case 'felak':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetFelakUrl],
        available: true,
      );
    case 'nas':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetNasUrl],
        available: true,
      );
    case 'ettehiyyatu':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetEttehiyyatuUrl],
        available: true,
      );
    case 'allahumme_salli':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetSalliDuasiUrl],
        available: true,
      );
    case 'allahumme_barik':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetBarikDuasiUrl],
        available: true,
      );
    case 'rabbena_atina':
      return const EzberAudioPlan(
        reciterLabel: 'Uswa Ses Kaydı',
        primaryUrls: [_assetRabbenaDualariUrl],
        available: true,
      );
    case 'ayetel_kursi':
      return EzberAudioPlan(
        reciterLabel: 'Eymen Rüşdî Süveyd',
        listenSubtitle: _quranReciterPriorityLabel,
        primaryUrls: _everyAyahSingleUrl(_aymanSowaidFolder, 2, 255),
        secondaryUrls: _everyAyahSingleUrl(_husaryFolder, 2, 255),
        fallbackUrls: _everyAyahSingleUrl(_maherMuaiqlyFolder, 2, 255),
        available: true,
      );
    default:
      return const EzberAudioPlan(
        reciterLabel: 'Doğrulanmış ses kaydı',
        primaryUrls: [],
        available: false,
        unavailableLabel:
            'Bu ezber için doğrulanmış ücretsiz ses kaydı henüz eklenmedi.',
      );
  }
}

class MinikSayeShell extends StatefulWidget {
  const MinikSayeShell({super.key});

  @override
  State<MinikSayeShell> createState() => _MinikSayeShellState();
}

class _MinikSayeShellState extends State<MinikSayeShell> {
  static const _storageKey = 'uswa_cocuk_app_state_v1';
  bool _isHydrating = true;
  AppMode mode = AppMode.entry;
  ChildScreen childScreen = ChildScreen.home;
  ParentScreen parentScreen = ParentScreen.dashboard;
  ChildProfile profile = initialChildProfile;
  bool hasOnboardedChild = false;
  final Set<int> completedChildLetters = <int>{};
  final Set<String> completedSoundLessonIds = <String>{};
  final Map<String, int> soundLessonProgressById = <String, int>{};
  final Set<String> completedLetterFormLessonIds = <String>{};
  final Map<String, int> letterFormLessonProgressById = <String, int>{};
  final Set<String> completedJoiningLessonIds = <String>{};
  final Map<String, int> joiningLessonProgressById = <String, int>{};
  final Set<String> completedWordLessonIds = <String>{};
  final Map<String, int> wordLessonProgressById = <String, int>{};
  final Set<String> completedValueNames = <String>{};
  final Set<String> completedDuaIds = <String>{};
  final Set<String> completedEzberIds = <String>{};
  final List<String> childRecentActivities = <String>[];
  List<HafizLearner> hafizLearners = buildInitialHafizLearners();
  int activeHafizLearnerIndex = 0;
  String? selectedParentStudentId;
  String parentPin = '';

  @override
  void initState() {
    super.initState();
    unawaited(_loadPersistedState());
  }

  Future<void> _persistAppState() async {
    final prefs = await SharedPreferences.getInstance();
    final payload = <String, dynamic>{
      'hasOnboardedChild': hasOnboardedChild,
      'profile': profile.toJson(),
      'completedChildLetters': completedChildLetters.toList(),
      'completedSoundLessonIds': completedSoundLessonIds.toList(),
      'soundLessonProgressById': soundLessonProgressById,
      'completedLetterFormLessonIds': completedLetterFormLessonIds.toList(),
      'letterFormLessonProgressById': letterFormLessonProgressById,
      'completedJoiningLessonIds': completedJoiningLessonIds.toList(),
      'joiningLessonProgressById': joiningLessonProgressById,
      'completedWordLessonIds': completedWordLessonIds.toList(),
      'wordLessonProgressById': wordLessonProgressById,
      'completedValueNames': completedValueNames.toList(),
      'completedDuaIds': completedDuaIds.toList(),
      'completedEzberIds': completedEzberIds.toList(),
      'childRecentActivities': List<String>.from(childRecentActivities),
      'hafizLearners': [for (final learner in hafizLearners) learner.toJson()],
      'activeHafizLearnerIndex': activeHafizLearnerIndex,
      'parentPin': parentPin,
    };
    await prefs.setString(_storageKey, jsonEncode(payload));
  }

  Future<void> _loadPersistedState() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      if (!mounted) return;
      setState(() => _isHydrating = false);
      return;
    }

    try {
      final json = jsonDecode(raw) as Map<String, dynamic>;
      final restoredLearners =
          (json['hafizLearners'] as List<dynamic>? ?? const [])
              .whereType<Map<String, dynamic>>()
              .map(HafizLearner.fromJson)
              .toList();
      final restoredChildLetters =
          (json['completedChildLetters'] as List<dynamic>? ?? const [])
              .map((item) => item as int)
              .toSet();
      final restoredValueNames =
          (json['completedValueNames'] as List<dynamic>? ?? const [])
              .map((item) => item as String)
              .toSet();
      final restoredSoundLessonIds =
          (json['completedSoundLessonIds'] as List<dynamic>? ?? const [])
              .map((item) => item as String)
              .toSet();
      final restoredSoundLessonProgress =
          (json['soundLessonProgressById'] as Map<String, dynamic>? ?? const {})
              .map((key, value) => MapEntry(key, (value as num).toInt()));
      final restoredLetterFormLessonIds =
          (json['completedLetterFormLessonIds'] as List<dynamic>? ?? const [])
              .map((item) => item as String)
              .toSet();
      final restoredLetterFormLessonProgress =
          (json['letterFormLessonProgressById'] as Map<String, dynamic>? ??
                  const {})
              .map((key, value) => MapEntry(key, (value as num).toInt()));
      final restoredJoiningLessonIds =
          (json['completedJoiningLessonIds'] as List<dynamic>? ?? const [])
              .map((item) => item as String)
              .toSet();
      final restoredJoiningLessonProgress =
          (json['joiningLessonProgressById'] as Map<String, dynamic>? ??
                  const {})
              .map((key, value) => MapEntry(key, (value as num).toInt()));
      final restoredWordLessonIds =
          (json['completedWordLessonIds'] as List<dynamic>? ?? const [])
              .map((item) => item as String)
              .toSet();
      final restoredWordLessonProgress =
          (json['wordLessonProgressById'] as Map<String, dynamic>? ?? const {})
              .map((key, value) => MapEntry(key, (value as num).toInt()));
      final restoredDuaIds =
          (json['completedDuaIds'] as List<dynamic>? ?? const [])
              .map((item) => item as String)
              .toSet();
      final restoredEzberIds =
          (json['completedEzberIds'] as List<dynamic>? ?? const [])
              .map((item) => item as String)
              .toSet();
      final restoredRecentActivities =
          (json['childRecentActivities'] as List<dynamic>? ?? const [])
              .map((item) => item as String)
              .toList();
      final restoredActiveIndex =
          ((json['activeHafizLearnerIndex'] ?? 0) as int).clamp(
            0,
            restoredLearners.isEmpty ? 0 : restoredLearners.length - 1,
          );

      if (!mounted) return;
      setState(() {
        hasOnboardedChild = (json['hasOnboardedChild'] ?? false) as bool;
        profile = json['profile'] is Map<String, dynamic>
            ? ChildProfile.fromJson(json['profile'] as Map<String, dynamic>)
            : initialChildProfile;
        completedChildLetters
          ..clear()
          ..addAll(restoredChildLetters);
        completedValueNames
          ..clear()
          ..addAll(restoredValueNames);
        completedSoundLessonIds
          ..clear()
          ..addAll(restoredSoundLessonIds);
        soundLessonProgressById
          ..clear()
          ..addAll(restoredSoundLessonProgress);
        completedLetterFormLessonIds
          ..clear()
          ..addAll(restoredLetterFormLessonIds);
        letterFormLessonProgressById
          ..clear()
          ..addAll(restoredLetterFormLessonProgress);
        completedJoiningLessonIds
          ..clear()
          ..addAll(restoredJoiningLessonIds);
        joiningLessonProgressById
          ..clear()
          ..addAll(restoredJoiningLessonProgress);
        completedWordLessonIds
          ..clear()
          ..addAll(restoredWordLessonIds);
        wordLessonProgressById
          ..clear()
          ..addAll(restoredWordLessonProgress);
        completedDuaIds
          ..clear()
          ..addAll(restoredDuaIds);
        completedEzberIds
          ..clear()
          ..addAll(restoredEzberIds);
        childRecentActivities
          ..clear()
          ..addAll(restoredRecentActivities);
        hafizLearners = restoredLearners;
        activeHafizLearnerIndex = restoredActiveIndex;
        parentPin = (json['parentPin'] ?? '') as String;
        _isHydrating = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => _isHydrating = false);
    }
  }

  void openEntryMode(String modeId) {
    if (_isHydrating) return;
    switch (modeId) {
      case 'child':
        setState(
          () => mode = hasOnboardedChild ? AppMode.child : AppMode.onboarding,
        );
        break;
      case 'hafiz':
        setState(() => mode = AppMode.hafiz);
        break;
      case 'parent':
        unawaited(openPinDialog());
        break;
    }
  }

  void completeOnboarding(String name, int age) {
    setState(() {
      profile = ChildProfile(
        name: name,
        age: age,
        level: 'Başlangıç',
        totalPoints: 0,
        dailyGoalMinutes: 10,
        progressMinutes: 0,
        weeklyStreak: 0,
      );
      hasOnboardedChild = true;
      mode = AppMode.child;
      childScreen = ChildScreen.home;
    });
    unawaited(_persistAppState());
  }

  void _updateChildProfile({
    int? totalPoints,
    int? progressMinutes,
    int? weeklyStreak,
    String? level,
  }) {
    profile = ChildProfile(
      name: profile.name,
      age: profile.age,
      level: level ?? profile.level,
      totalPoints: totalPoints ?? profile.totalPoints,
      dailyGoalMinutes: profile.dailyGoalMinutes,
      progressMinutes: progressMinutes ?? profile.progressMinutes,
      weeklyStreak: weeklyStreak ?? profile.weeklyStreak,
    );
  }

  void _recordChildActivity(String label, {int points = 0, int minutes = 0}) {
    setState(() {
      childRecentActivities.remove(label);
      childRecentActivities.insert(0, label);
      if (childRecentActivities.length > 6) {
        childRecentActivities.removeRange(6, childRecentActivities.length);
      }
      _updateChildProfile(
        totalPoints: profile.totalPoints + points,
        progressMinutes: (profile.progressMinutes + minutes).clamp(
          0,
          profile.dailyGoalMinutes,
        ),
        weeklyStreak: profile.weeklyStreak == 0 ? 1 : profile.weeklyStreak,
      );
    });
    unawaited(_persistAppState());
  }

  void recordCompletedLetter(int index) {
    if (completedChildLetters.contains(index)) return;
    setState(() => completedChildLetters.add(index));
    _recordChildActivity('Harf: ${letters[index].name}', points: 5, minutes: 2);
  }

  void recordCompletedSoundLesson(String lessonId) {
    final lesson = soundLessonById(lessonId);
    if (completedSoundLessonIds.contains(lessonId)) return;
    setState(() {
      completedSoundLessonIds.add(lessonId);
      soundLessonProgressById[lessonId] = soundLessonStepCount;
    });
    _recordChildActivity('Ses Bahçesi: ${lesson.title}', points: 6, minutes: 2);
  }

  void recordCompletedLetterFormLesson(String lessonId) {
    final lesson = letterFormLessonById(lessonId);
    if (completedLetterFormLessonIds.contains(lessonId)) return;
    setState(() {
      completedLetterFormLessonIds.add(lessonId);
      letterFormLessonProgressById[lessonId] = letterFormLessonStepCount;
    });
    _recordChildActivity(
      'Harf Halleri: ${lesson.title}',
      points: 7,
      minutes: 3,
    );
  }

  void recordCompletedJoiningLesson(String lessonId) {
    final lesson = joiningLessonById(lessonId);
    if (completedJoiningLessonIds.contains(lessonId)) return;
    setState(() {
      completedJoiningLessonIds.add(lessonId);
      joiningLessonProgressById[lessonId] = joiningLessonStepCount;
    });
    _recordChildActivity('Birleştirme: ${lesson.title}', points: 8, minutes: 3);
  }

  void recordCompletedWordLesson(String lessonId) {
    final lesson = wordLessonById(lessonId);
    if (completedWordLessonIds.contains(lessonId)) return;
    setState(() {
      completedWordLessonIds.add(lessonId);
      wordLessonProgressById[lessonId] = wordLessonStepCount;
    });
    _recordChildActivity(
      'Kelime: ${lesson.meaningLabelTr}',
      points: 9,
      minutes: 3,
    );
  }

  void updateSoundLessonProgress(String lessonId, int step) {
    final nextStep = step.clamp(1, soundLessonStepCount);
    final currentStep = soundLessonProgressById[lessonId] ?? 0;
    if (nextStep <= currentStep) return;
    setState(() => soundLessonProgressById[lessonId] = nextStep);
    unawaited(_persistAppState());
  }

  void updateJoiningLessonProgress(String lessonId, int step) {
    final nextStep = step.clamp(1, joiningLessonStepCount);
    final currentStep = joiningLessonProgressById[lessonId] ?? 0;
    if (nextStep <= currentStep) return;
    setState(() => joiningLessonProgressById[lessonId] = nextStep);
    unawaited(_persistAppState());
  }

  void updateWordLessonProgress(String lessonId, int step) {
    final nextStep = step.clamp(1, wordLessonStepCount);
    final currentStep = wordLessonProgressById[lessonId] ?? 0;
    if (nextStep <= currentStep) return;
    setState(() => wordLessonProgressById[lessonId] = nextStep);
    unawaited(_persistAppState());
  }

  void updateLetterFormLessonProgress(String lessonId, int step) {
    final nextStep = step.clamp(1, letterFormLessonStepCount);
    final currentStep = letterFormLessonProgressById[lessonId] ?? 0;
    if (nextStep <= currentStep) return;
    setState(() => letterFormLessonProgressById[lessonId] = nextStep);
    unawaited(_persistAppState());
  }

  void openSoundLesson(BuildContext context, SoundLessonItem lesson) {
    showSoundLessonFlow(
      context,
      lesson,
      onComplete: recordCompletedSoundLesson,
      onProgress: updateSoundLessonProgress,
      nextLesson: nextSoundLessonAfter(lesson.id),
      onOpenLesson: (nextLesson) => openSoundLesson(context, nextLesson),
    );
  }

  void openLetterFormLesson(BuildContext context, LetterFormLessonItem lesson) {
    showLetterFormLessonFlow(
      context,
      lesson,
      onComplete: recordCompletedLetterFormLesson,
      onProgress: updateLetterFormLessonProgress,
      nextLesson: nextLetterFormLessonAfter(lesson.id),
      onOpenLesson: (nextLesson) => openLetterFormLesson(context, nextLesson),
    );
  }

  void openJoiningLesson(BuildContext context, JoiningLessonItem lesson) {
    showJoiningLessonFlow(
      context,
      lesson,
      onComplete: recordCompletedJoiningLesson,
      onProgress: updateJoiningLessonProgress,
      nextLesson: nextJoiningLessonAfter(lesson.id),
      onOpenLesson: (nextLesson) => openJoiningLesson(context, nextLesson),
    );
  }

  void openWordLesson(BuildContext context, WordLessonItem lesson) {
    showWordLessonFlow(
      context,
      lesson,
      onComplete: recordCompletedWordLesson,
      onProgress: updateWordLessonProgress,
      nextLesson: nextWordLessonAfter(lesson.id),
      onOpenLesson: (nextLesson) => openWordLesson(context, nextLesson),
    );
  }

  void recordCompletedValue(String valueName) {
    if (completedValueNames.contains(valueName)) return;
    setState(() => completedValueNames.add(valueName));
    _recordChildActivity('Deger: $valueName', points: 10, minutes: 3);
  }

  void recordCompletedDua(String duaId) {
    if (completedDuaIds.contains(duaId)) return;
    final dua = duaById(duaId);
    setState(() => completedDuaIds.add(duaId));
    _recordChildActivity('Dua: ${dua.title}', points: 6, minutes: 2);
  }

  void recordCompletedEzber(String ezberId) {
    if (completedEzberIds.contains(ezberId)) return;
    final ezber = ezbers.firstWhere(
      (item) => item.id == ezberId,
      orElse: () => ezbers.first,
    );
    setState(() => completedEzberIds.add(ezberId));
    _recordChildActivity('Ezber: ${ezber.title}', points: 8, minutes: 3);
  }

  Future<String?> _showPinEntryDialog({
    required String title,
    required String subtitle,
    required String confirmLabel,
  }) async {
    var pin = '';
    return showDialog<String>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            void press(String digit) {
              if (pin.length >= 4) return;
              setDialogState(() => pin += digit);
            }

            return Dialog(
              backgroundColor: SayeColors.background,
              insetPadding: const EdgeInsets.all(24),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(32),
              ),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 380),
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                title,
                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.close_rounded),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          subtitle,
                          style: const TextStyle(
                            color: SayeColors.muted,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: List.generate(
                            4,
                            (index) => Container(
                              width: 54,
                              height: 62,
                              margin: const EdgeInsets.symmetric(horizontal: 5),
                              decoration: BoxDecoration(
                                color: pin.length > index
                                    ? SayeColors.accent.withValues(alpha: .08)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: pin.length > index
                                      ? SayeColors.accent
                                      : SayeColors.clay,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  pin.length > index ? '•' : '',
                                  style: const TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        GridView.count(
                          crossAxisCount: 3,
                          shrinkWrap: true,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                          childAspectRatio: 1.35,
                          physics: const NeverScrollableScrollPhysics(),
                          children: [
                            for (final n in [
                              '1',
                              '2',
                              '3',
                              '4',
                              '5',
                              '6',
                              '7',
                              '8',
                              '9',
                            ])
                              _PinKey(label: n, onTap: () => press(n)),
                            const SizedBox.shrink(),
                            _PinKey(label: '0', onTap: () => press('0')),
                            _PinKey(
                              label: 'Sil',
                              color: SayeColors.clay.withValues(alpha: .35),
                              onTap: () {
                                if (pin.isEmpty) return;
                                setDialogState(
                                  () => pin = pin.substring(0, pin.length - 1),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        SayeButton(
                          label: confirmLabel,
                          icon: Icons.lock_open_rounded,
                          fullWidth: true,
                          color: SayeColors.primary,
                          onTap: pin.length == 4
                              ? () => Navigator.of(context).pop(pin)
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<String?> _createParentPinFlow() async {
    while (mounted) {
      final first = await _showPinEntryDialog(
        title: 'Veli PIN Oluştur',
        subtitle: 'Yeni ebeveyn girişi için 4 haneli bir PIN belirleyin.',
        confirmLabel: 'Devam Et',
      );
      if (first == null) return null;
      final second = await _showPinEntryDialog(
        title: 'PIN Tekrar',
        subtitle: 'Aynı 4 haneli PIN kodunu tekrar girin.',
        confirmLabel: 'Kaydet',
      );
      if (second == null) return null;
      if (first == second) return first;
      if (!mounted) return null;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('PIN eşleşmedi. Lütfen tekrar deneyin.')),
      );
    }
    return null;
  }

  Future<bool> _verifyParentPinFlow() async {
    while (mounted) {
      final entered = await _showPinEntryDialog(
        title: 'Güvenlik Girişi',
        subtitle: 'Lütfen 4 haneli ebeveyn PIN şifresini giriniz.',
        confirmLabel: 'Doğrula',
      );
      if (entered == null) return false;
      if (entered == parentPin) return true;
      if (!mounted) return false;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Hatalı PIN!')));
    }
    return false;
  }

  Future<void> openPinDialog() async {
    if (_isHydrating) return;
    var verified = false;
    if (parentPin.isEmpty) {
      final createdPin = await _createParentPinFlow();
      if (createdPin == null || !mounted) return;
      setState(() => parentPin = createdPin);
      await _persistAppState();
      verified = true;
    } else {
      verified = await _verifyParentPinFlow();
    }

    if (!mounted || verified != true) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      openParentStudentPicker();
    });
  }

  Future<void> changeParentPin() async {
    if (_isHydrating) return;
    if (parentPin.isNotEmpty) {
      final verified = await _verifyParentPinFlow();
      if (!verified || !mounted) return;
    }
    final createdPin = await _createParentPinFlow();
    if (createdPin == null || !mounted) return;
    setState(() => parentPin = createdPin);
    await _persistAppState();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Veli PIN başarıyla güncellendi.')),
    );
  }

  void selectChildScreen(ChildScreen screen) {
    setState(() => childScreen = screen);
  }

  void selectParentScreen(ParentScreen screen) {
    setState(() => parentScreen = screen);
  }

  void openParentStudentPicker() {
    setState(() {
      mode = AppMode.parent;
      parentScreen = ParentScreen.dashboard;
      selectedParentStudentId = null;
    });
  }

  void selectParentStudent(String id) {
    setState(() {
      mode = AppMode.parent;
      parentScreen = ParentScreen.dashboard;
      selectedParentStudentId = id;
    });
  }

  void switchToChildMode() {
    setState(() => mode = AppMode.child);
  }

  void switchToHafizMode() {
    final selectedId = selectedParentStudentId;
    var nextIndex = activeHafizLearnerIndex;
    if (selectedId != null && selectedId.startsWith('hafiz-')) {
      nextIndex =
          int.tryParse(selectedId.substring('hafiz-'.length)) ?? nextIndex;
    }
    final safeIndex = hafizLearners.isEmpty
        ? 0
        : nextIndex.clamp(0, hafizLearners.length - 1);
    setState(() {
      activeHafizLearnerIndex = safeIndex;
      mode = AppMode.hafiz;
    });
    unawaited(_persistAppState());
  }

  void updateHafizLearners(List<HafizLearner> learners) {
    setState(() => hafizLearners = List<HafizLearner>.from(learners));
    unawaited(_persistAppState());
  }

  void updateActiveHafizLearner(int index) {
    setState(() => activeHafizLearnerIndex = index);
    unawaited(_persistAppState());
  }

  List<ParentStudentRecord> get parentStudents {
    final childCompletionTotal =
        letters.length +
        soundLessons.length +
        letterFormLessons.length +
        joiningLessons.length +
        valueLessons.length +
        duas.length +
        ezbers.length;
    final childCompletionDone =
        completedChildLetters.length +
        completedSoundLessonIds.length +
        completedLetterFormLessonIds.length +
        completedJoiningLessonIds.length +
        completedValueNames.length +
        completedDuaIds.length +
        completedEzberIds.length;
    final childProgress = childCompletionTotal == 0
        ? 0.0
        : childCompletionDone / childCompletionTotal;
    final childCurrentFocus = switch (childScreen) {
      ChildScreen.home => 'Ana sayfada günlük görevlerini keşfediyor.',
      ChildScreen.quranGarden =>
        'Kur’an Bahçesi içinde yeni öğrenme adımlarını keşfediyor.',
      ChildScreen.letters =>
        'Harf Bahçesi içinde Kur’an harflerini tanıma çalışması yapıyor.',
      ChildScreen.quranSounds =>
        'Ses Bahçesi içinde harekeli sesleri adım adım keşfediyor.',
      ChildScreen.quranLetterForms =>
        'Harf Halleri Bahçesi içinde harflerin başta, ortada ve sonda görünüşünü keşfediyor.',
      ChildScreen.quranJoining =>
        'Birleştirme Bahçesi içinde harfleri yan yana getirip ilk okumaya hazırlanıyor.',
      ChildScreen.quranWords =>
        'Kelime Bahçesi içinde ilk kelime çalışmaları için hazırlık yapılıyor.',
      ChildScreen.quranReading =>
        'Okuma Bahçesi içinde kısa okuma alıştırmalarını bekliyor.',
      ChildScreen.quranSurahs =>
        'Sure Bahçesi içinde kısa sure çalışmalarına hazırlanıyor.',
      ChildScreen.virtues =>
        'Değerler bölümünde hikâye ve görevlerle güzel davranışları öğreniyor.',
      ChildScreen.duas =>
        'Dualarım bölümünde günlük duaları ve ezberleri tekrar ediyor.',
      ChildScreen.badges => 'Rozetlerini inceliyor ve yeni hedefler seçiyor.',
    };

    final records = <ParentStudentRecord>[
      if (hasOnboardedChild)
        ParentStudentRecord(
          id: 'child-main',
          name: profile.name,
          kind: ParentStudentKind.child,
          badgeColor: SayeColors.accent,
          levelLabel: profile.level,
          progress: childProgress.clamp(0, 1),
          primaryStatLabel: 'Tamamlanan Icerik',
          primaryStatValue: '$childCompletionDone/$childCompletionTotal',
          secondaryStatLabel: 'Tamamlanan Harf',
          secondaryStatValue:
              '${completedChildLetters.length}/${letters.length}',
          todaySummary: profile.progressMinutes == 0
              ? 'Bugün henüz çalışma başlamadı.'
              : 'Bugün ${profile.progressMinutes} dakika çalıştı, ${profile.weeklyStreak} günlük serisini sürdürüyor.',
          focusTitle: 'Şu an ne yapıyor?',
          focusBody: childCurrentFocus,
          recentItems: childRecentActivities.isEmpty
              ? const ['Henüz tamamlanan etkinlik yok']
              : List<String>.from(childRecentActivities),
          totalPoints: profile.totalPoints,
        ),
    ];

    for (var i = 0; i < hafizLearners.length; i++) {
      final learner = hafizLearners[i];
      final memorizedAyahs = _memorizedAyahCountForParent(learner);
      final progress = hafizTotalAyahCount == 0
          ? 0.0
          : memorizedAyahs / hafizTotalAyahCount;
      records.add(
        ParentStudentRecord(
          id: 'hafiz-$i',
          name: learner.name,
          kind: ParentStudentKind.hafiz,
          badgeColor: learner.badgeColor,
          levelLabel: '${learner.dailyGoal} ayet hedef',
          progress: progress.clamp(0, 1),
          primaryStatLabel: 'Ezberlenen Sure',
          primaryStatValue: '${learner.memorizedSurahs.length}/114',
          secondaryStatLabel: 'Ezberlenen Ayet',
          secondaryStatValue: '$memorizedAyahs/$hafizTotalAyahCount',
          todaySummary:
              'Bugün ${learner.todayDone} ayet işaretledi ve ${learner.streak} günlük seri oluşturdu.',
          focusTitle: learner.currentAyahBySurah.isEmpty
              ? 'Son çalıştığı sureler'
              : 'Kaldığı yer',
          focusBody: learner.currentAyahBySurah.isEmpty
              ? learner.recentSurahs.isEmpty
                    ? 'Henüz sure çalışması başlatılmadı.'
                    : learner.recentSurahs
                          .map((id) => hafizSurahNameById(id))
                          .join(', ')
              : () {
                  final entry = learner.currentAyahBySurah.entries.first;
                  return '${hafizSurahNameById(entry.key)} • ${entry.value}. ayetten devam ediyor.';
                }(),
          recentItems: learner.recentSurahs
              .map((id) => hafizSurahNameById(id))
              .toList(),
          totalPoints: learner.memorizedSurahs.length * 25 + memorizedAyahs * 2,
        ),
      );
    }

    return records;
  }

  ParentStudentRecord? get selectedParentStudent {
    final students = parentStudents;
    if (students.isEmpty) return null;
    if (selectedParentStudentId == null) return null;
    for (final student in students) {
      if (student.id == selectedParentStudentId) return student;
    }
    return students.first;
  }

  int _memorizedAyahCountForParent(HafizLearner learner) {
    var total = 0;
    for (final surah in hafizSurahs) {
      if (learner.memorizedSurahs.contains(surah.id)) {
        total += surah.ayahCount;
      } else {
        total += learner.memorizedAyahs[surah.id]?.length ?? 0;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    if (_isHydrating) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final students = parentStudents;
    final currentParentStudent = _resolveSelectedParentStudent(students);

    if (mode == AppMode.entry) {
      return EntryChoiceScreen(onSelect: openEntryMode);
    }

    if (mode == AppMode.onboarding) {
      return OnboardingScreen(
        onComplete: completeOnboarding,
        onBack: () => setState(() => mode = AppMode.entry),
      );
    }

    if (mode == AppMode.hafiz) {
      return UswaHafizShell(
        learners: hafizLearners,
        initialActiveLearnerIndex: activeHafizLearnerIndex,
        onBack: () => setState(() => mode = AppMode.entry),
        onParentAccess: openPinDialog,
        onLearnersChanged: updateHafizLearners,
        onActiveLearnerChanged: updateActiveHafizLearner,
      );
    }

    if (mode == AppMode.parent && currentParentStudent == null) {
      return ParentStudentSelectionScreen(
        students: students,
        onSelect: selectParentStudent,
        onBack: () => setState(() => mode = AppMode.entry),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isTablet = constraints.maxWidth >= 768;
        return Scaffold(
          body: Row(
            children: [
              if (isTablet) _SideBar(shell: this),
              Expanded(
                child: Column(
                  children: [
                    if (!isTablet) _MobileHeader(shell: this),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          isTablet ? 32 : 20,
                          28,
                          isTablet ? 32 : 20,
                          110,
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 980),
                            child: mode == AppMode.child
                                ? _buildChildScreen()
                                : ParentDashboardScreen(
                                    selectedStudent: currentParentStudent!,
                                    students: students,
                                    activeScreen: parentScreen,
                                    onNavigate: (screen) =>
                                        setState(() => parentScreen = screen),
                                    onSelectStudent: selectParentStudent,
                                    parentPinMasked: parentPin.isEmpty
                                        ? 'Kurulmadı'
                                        : '••••',
                                    onChangeParentPin: changeParentPin,
                                    onOpenStudentPicker:
                                        openParentStudentPicker,
                                  ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          bottomNavigationBar: !isTablet
              ? mode == AppMode.child
                    ? _BottomNav(
                        selected: childScreen,
                        onSelect: (screen) =>
                            setState(() => childScreen = screen),
                      )
                    : mode == AppMode.parent
                    ? _ParentBottomNav(
                        selected: parentScreen,
                        onSelect: (screen) =>
                            setState(() => parentScreen = screen),
                      )
                    : null
              : null,
        );
      },
    );
  }

  ParentStudentRecord? _resolveSelectedParentStudent(
    List<ParentStudentRecord> students,
  ) {
    if (students.isEmpty) return null;
    final selectedId = selectedParentStudentId;
    if (selectedId == null || selectedId.isEmpty) return null;
    for (final student in students) {
      if (student.id == selectedId) return student;
    }
    return students.first;
  }

  Widget _buildChildScreen() {
    switch (childScreen) {
      case ChildScreen.home:
        return ChildHomeScreen(
          profile: profile,
          completedLetterCount: completedChildLetters.length,
          completedSoundLessonCount: completedSoundLessonIds.length,
          completedLetterFormLessonCount: completedLetterFormLessonIds.length,
          completedJoiningLessonCount: completedJoiningLessonIds.length,
          completedValueCount: completedValueNames.length,
          completedPrayerCount:
              completedDuaIds.length + completedEzberIds.length,
          onNavigate: (screen) => setState(() => childScreen = screen),
          onParentAccess: openPinDialog,
        );
      case ChildScreen.quranGarden:
        return QuranGardenPage(
          completedLetterCount: completedChildLetters.length,
          totalLetterCount: letters.length,
          completedSoundLessonCount: completedSoundLessonIds.length,
          totalSoundLessonCount: soundLessons.length,
          completedLetterFormLessonCount: completedLetterFormLessonIds.length,
          totalLetterFormLessonCount: letterFormLessons.length,
          completedJoiningLessonCount: completedJoiningLessonIds.length,
          totalJoiningLessonCount: joiningLessons.length,
          completedWordLessonCount: 0,
          totalWordLessonCount: 0,
          onOpenModule: (screen) => setState(() => childScreen = screen),
        );
      case ChildScreen.letters:
        return LettersScreen(
          completedIndices: completedChildLetters,
          onLetterCompleted: recordCompletedLetter,
        );
      case ChildScreen.quranSounds:
        return QuranSoundGardenPage(
          completedLetterCount: completedChildLetters.length,
          completedLessonIds: completedSoundLessonIds,
          lessonProgressById: soundLessonProgressById,
          onOpenLesson: (lesson) => openSoundLesson(context, lesson),
        );
      case ChildScreen.quranLetterForms:
        return LetterFormsGardenPage(
          completedLetterCount: completedChildLetters.length,
          completedSoundLessonCount: completedSoundLessonIds.length,
          completedLessonIds: completedLetterFormLessonIds,
          lessonProgressById: letterFormLessonProgressById,
          onOpenLesson: (lesson) => openLetterFormLesson(context, lesson),
        );
      case ChildScreen.quranJoining:
        return JoiningGardenPage(
          completedLetterCount: completedChildLetters.length,
          completedSoundLessonCount: completedSoundLessonIds.length,
          completedLetterFormLessonCount: completedLetterFormLessonIds.length,
          completedLessonIds: completedJoiningLessonIds,
          lessonProgressById: joiningLessonProgressById,
          onOpenLesson: (lesson) => openJoiningLesson(context, lesson),
        );
      case ChildScreen.quranWords:
        return const QuranGardenPlaceholderPage(
          title: 'Kelime Bahçesi',
          description:
              'Kısa ve kolay kelimelerle ilk okuma adımını atacağımız alan hazırlanıyor.',
          icon: Icons.short_text_rounded,
          color: SayeColors.accent,
          badge: 'Yakında',
          helperText:
              'Şimdilik harf, ses ve birleştirme adımlarımızı güçlendiriyoruz.',
        );
      case ChildScreen.quranReading:
        return const QuranGardenPlaceholderPage(
          title: 'Okuma Bahçesi',
          description:
              'Kısa okuma alıştırmalarıyla ritim kazanacağımız bölüm hazırlanıyor.',
          icon: Icons.chrome_reader_mode_rounded,
          color: SayeColors.primary,
          badge: 'Yakında',
          helperText: 'Hazır olduğunda küçük okuma adımları burada açılacak.',
        );
      case ChildScreen.quranSurahs:
        return const QuranGardenPlaceholderPage(
          title: 'Sure Bahçesi',
          description:
              'Kısa sureleri dinleyip tekrar edeceğimiz yumuşak bir öğrenme alanı hazırlanıyor.',
          icon: Icons.auto_stories_rounded,
          color: SayeColors.terracotta,
          badge: 'Yakında',
          helperText: 'Şimdilik Harf Bahçesi ile temelimizi güçlendiriyoruz.',
        );
      case ChildScreen.virtues:
        return ValuesScreen(
          completedValueNames: completedValueNames,
          onValueCompleted: recordCompletedValue,
        );
      case ChildScreen.duas:
        return DualarScreen(
          completedDuaIds: completedDuaIds,
          completedEzberIds: completedEzberIds,
          onDuaCompleted: recordCompletedDua,
          onEzberCompleted: recordCompletedEzber,
        );
      case ChildScreen.badges:
        return const BadgesScreen();
    }
  }
}

class EntryChoiceScreen extends StatelessWidget {
  const EntryChoiceScreen({super.key, required this.onSelect});

  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final items = [
      (
        'child',
        'Uswa Çocuk',
        'Kur’an Bahçesi, değerler, dualar ve rozetlerle mevcut çocuk akışına devam et.',
        Icons.auto_awesome_rounded,
        SayeColors.primary,
        'Aktif',
      ),
      (
        'hafiz',
        'Uswa Hafız',
        'Sure takibi, günlük hedefler ve üç ayrı öğrenciyle hafızlık yolculuğunu başlat.',
        Icons.menu_book_rounded,
        SayeColors.secondary,
        'Aktif',
      ),
      (
        'parent',
        'Ebeveyn',
        'Doğrudan veli paneline geç ve içerikleri yönet.',
        Icons.family_restroom_rounded,
        SayeColors.terracotta,
        'Panel',
      ),
    ];

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 980),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    const LogoMark(size: 76),
                    const SizedBox(height: 22),
                    const Text(
                      'Uswa\'ya Hoş Geldin',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Devam etmek için giriş alanını seç.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: SayeColors.muted,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 28),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final columns = constraints.maxWidth >= 860
                            ? 3
                            : constraints.maxWidth >= 560
                            ? 2
                            : 1;
                        final itemWidth =
                            (constraints.maxWidth - ((columns - 1) * 16)) /
                            columns;
                        return Wrap(
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            for (final item in items)
                              SizedBox(
                                width: itemWidth,
                                child: _EntryModeCard(
                                  title: item.$2,
                                  description: item.$3,
                                  icon: item.$4,
                                  color: item.$5,
                                  badge: item.$6,
                                  onTap: () => onSelect(item.$1),
                                ),
                              ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EntryModeCard extends StatelessWidget {
  const _EntryModeCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.badge,
    required this.onTap,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: onTap,
      child: SayeCard(
        color: color.withValues(alpha: .08),
        borderColor: color.withValues(alpha: .18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleBadge(icon: icon, color: color, size: 64, white: true),
                const Spacer(),
                MiniBadge(badge, color: color),
              ],
            ),
            const SizedBox(height: 18),
            Text(
              title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w700,
                height: 1.42,
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Text(
                  'Giriş Yap',
                  style: TextStyle(color: color, fontWeight: FontWeight.w900),
                ),
                const SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, color: color),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({
    super.key,
    required this.onComplete,
    required this.onBack,
  });

  final void Function(String name, int age) onComplete;
  final VoidCallback onBack;

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final controller = TextEditingController();
  int currentStep = 0;
  int age = 5;

  final steps = const [
    _IntroStep(
      title: 'Kur’an Bahçesi',
      description:
          'Zarif bir yolculukla harfleri, sesleri ve ilk okuma adımlarını keşfediyoruz.',
      icon: Icons.auto_stories_rounded,
      color: SayeColors.primary,
    ),
    _IntroStep(
      title: 'Erdemli Çocuklar',
      description:
          'Güzel ahlak ve temel değerlerle dünyamızı güzelleştiriyoruz.',
      icon: Icons.favorite_rounded,
      color: SayeColors.terracotta,
    ),
    _IntroStep(
      title: 'Güvenli Liman',
      description: 'Tamamen reklamsız, sakin ve pedagojik bir öğrenme alanı.',
      icon: Icons.shield_rounded,
      color: SayeColors.secondary,
    ),
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void next() {
    if (currentStep < steps.length + 1) {
      setState(() => currentStep++);
      return;
    }
    widget.onComplete(
      controller.text.trim().isEmpty ? 'Çocuk' : controller.text.trim(),
      age,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isProfileStep = currentStep == steps.length;
    final isDoneStep = currentStep == steps.length + 1;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 470),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: IconButton.filledTonal(
                      onPressed: widget.onBack,
                      icon: const Icon(Icons.arrow_back_rounded),
                    ),
                  ),
                  Expanded(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 280),
                      child: isProfileStep
                          ? _ProfileStep(
                              key: const ValueKey('profile'),
                              controller: controller,
                              age: age,
                              onAge: (value) => setState(() => age = value),
                            )
                          : isDoneStep
                          ? const _ReadyStep(key: ValueKey('ready'))
                          : _IntroStepView(
                              key: ValueKey(currentStep),
                              step: steps[currentStep],
                              index: currentStep,
                              total: steps.length,
                            ),
                    ),
                  ),
                  SayeButton(
                    label: isDoneStep ? 'Yolculuğa Başla' : 'Devam Et',
                    icon: Icons.arrow_forward_rounded,
                    fullWidth: true,
                    large: true,
                    color: isDoneStep
                        ? SayeColors.secondary
                        : SayeColors.primary,
                    onTap: next,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _IntroStep {
  const _IntroStep({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
}

class _IntroStepView extends StatelessWidget {
  const _IntroStepView({
    super.key,
    required this.step,
    required this.index,
    required this.total,
  });

  final _IntroStep step;
  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Transform.rotate(
              angle: .05,
              child: Container(
                width: 142,
                height: 142,
                decoration: BoxDecoration(
                  color: step.color,
                  borderRadius: BorderRadius.circular(44),
                  boxShadow: softShadow(step.color.withValues(alpha: .24)),
                ),
                child: Icon(step.icon, size: 66, color: Colors.white),
              ),
            ),
            Positioned(
              right: -14,
              top: -14,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: SayeColors.clay),
                  boxShadow: softShadow(),
                ),
                child: const Icon(
                  Icons.auto_awesome_rounded,
                  color: SayeColors.accent,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 42),
        Text(
          step.title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 38,
            fontWeight: FontWeight.w900,
            letterSpacing: 0,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          step.description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: SayeColors.muted,
            fontSize: 18,
            height: 1.45,
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 34),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            total,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 260),
              height: 7,
              width: i == index ? 42 : 13,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: i == index ? SayeColors.accent : SayeColors.clay,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _ProfileStep extends StatelessWidget {
  const _ProfileStep({
    super.key,
    required this.controller,
    required this.age,
    required this.onAge,
  });

  final TextEditingController controller;
  final int age;
  final ValueChanged<int> onAge;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Kim Gelmiş? ✨',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 10),
        const Text(
          'Çocuğumuzun adını kaydedelim.',
          style: TextStyle(
            color: SayeColors.muted,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 30),
        SayeCard(
          padding: const EdgeInsets.all(28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Overline('Çocuğun Adı'),
              const SizedBox(height: 10),
              TextField(
                controller: controller,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
                decoration: InputDecoration(
                  hintText: 'Hadi buraya yaz... 🌿',
                  hintStyle: TextStyle(
                    color: SayeColors.muted.withValues(alpha: .55),
                  ),
                  filled: true,
                  fillColor: SayeColors.sand,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: SayeColors.clay),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(color: SayeColors.clay),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(
                      color: SayeColors.accent,
                      width: 2,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Overline('Yaşın Kaç?'),
              const SizedBox(height: 10),
              Row(
                children: [3, 4, 5, 6, 7]
                    .map(
                      (item) => Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(20),
                            onTap: () => onAge(item),
                            child: Container(
                              height: 54,
                              decoration: BoxDecoration(
                                color: age == item
                                    ? SayeColors.accent
                                    : SayeColors.sand,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: age == item
                                      ? SayeColors.accent
                                      : SayeColors.clay,
                                  width: 2,
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  '$item',
                                  style: TextStyle(
                                    color: age == item
                                        ? Colors.white
                                        : SayeColors.muted,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ReadyStep extends StatelessWidget {
  const _ReadyStep({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleBadge(
          icon: Icons.check_rounded,
          color: SayeColors.accent,
          size: 140,
        ),
        SizedBox(height: 30),
        Text(
          'Maşallah!',
          style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900),
        ),
        SizedBox(height: 12),
        Text(
          'Her şey hazır. Haydi keşfe başlayalım!',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: SayeColors.muted,
            fontSize: 22,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }
}

class _SideBar extends StatelessWidget {
  const _SideBar({required this.shell});

  final _MinikSayeShellState shell;

  @override
  Widget build(BuildContext context) {
    final isChild = shell.mode == AppMode.child;
    final parentStudent = shell.selectedParentStudent;
    final sidebarName = isChild
        ? (shell.profile.name.isEmpty ? 'Çocuk' : shell.profile.name)
        : parentStudent?.name ??
              (shell.profile.name.isEmpty ? 'Ebeveyn' : shell.profile.name);
    final sidebarLevel = isChild
        ? shell.profile.level.toUpperCase()
        : parentStudent?.levelLabel.toUpperCase() ?? 'EBEVEYN';
    final sidebarColor = isChild
        ? SayeColors.accent
        : parentStudent?.badgeColor ?? SayeColors.primary;
    return Container(
      width: 288,
      color: SayeColors.sand,
      padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const LogoMark(size: 50),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Uswa Çocuk',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    Container(
                      width: 42,
                      height: 2,
                      margin: const EdgeInsets.only(top: 4),
                      color: SayeColors.accent.withValues(alpha: .35),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 50),
          Expanded(
            child: ListView(
              children: isChild
                  ? [
                      _NavTile(
                        label: 'Ana Sayfa',
                        icon: Icons.home_rounded,
                        selected: shell.childScreen == ChildScreen.home,
                        onTap: () => shell.selectChildScreen(ChildScreen.home),
                      ),
                      _NavTile(
                        label: 'Kur’an Bahçesi',
                        icon: Icons.auto_stories_rounded,
                        selected: isQuranGardenScreen(shell.childScreen),
                        onTap: () =>
                            shell.selectChildScreen(ChildScreen.quranGarden),
                      ),
                      _NavTile(
                        label: 'Değerler',
                        icon: Icons.favorite_rounded,
                        selected: shell.childScreen == ChildScreen.virtues,
                        onTap: () =>
                            shell.selectChildScreen(ChildScreen.virtues),
                      ),
                      _NavTile(
                        label: 'Dualarım',
                        icon: Icons.volunteer_activism_rounded,
                        selected: shell.childScreen == ChildScreen.duas,
                        onTap: () => shell.selectChildScreen(ChildScreen.duas),
                      ),
                      _NavTile(
                        label: 'Rozetler',
                        icon: Icons.workspace_premium_rounded,
                        selected: shell.childScreen == ChildScreen.badges,
                        onTap: () =>
                            shell.selectChildScreen(ChildScreen.badges),
                      ),
                    ]
                  : [
                      _ParentNavTile(
                        shell: shell,
                        label: 'Panel',
                        icon: Icons.dashboard_rounded,
                        screen: ParentScreen.dashboard,
                      ),
                      _ParentNavTile(
                        shell: shell,
                        label: 'Çocuklar',
                        icon: Icons.groups_rounded,
                        screen: ParentScreen.children,
                      ),
                      _ParentNavTile(
                        shell: shell,
                        label: 'İçerik',
                        icon: Icons.article_rounded,
                        screen: ParentScreen.content,
                      ),
                      _ParentNavTile(
                        shell: shell,
                        label: 'Raporlar',
                        icon: Icons.workspace_premium_rounded,
                        screen: ParentScreen.reports,
                      ),
                      _ParentNavTile(
                        shell: shell,
                        label: 'Abonelik',
                        icon: Icons.credit_card_rounded,
                        screen: ParentScreen.subscription,
                      ),
                      _ParentNavTile(
                        shell: shell,
                        label: 'Ayarlar',
                        icon: Icons.settings_rounded,
                        screen: ParentScreen.settings,
                      ),
                    ],
            ),
          ),
          if (isChild)
            SayeButton(
              label: 'Veli Paneli',
              icon: Icons.lock_rounded,
              fullWidth: true,
              color: SayeColors.clay,
              textColor: SayeColors.text,
              onTap: shell.openPinDialog,
            )
          else
            Column(
              children: [
                if (shell.hafizLearners.isNotEmpty) ...[
                  SayeButton(
                    label: 'Hafız Moduna Geç',
                    icon: Icons.auto_stories_rounded,
                    fullWidth: true,
                    color: SayeColors.primary.withValues(alpha: .1),
                    textColor: SayeColors.text,
                    borderColor: SayeColors.primary.withValues(alpha: .22),
                    onTap: shell.switchToHafizMode,
                  ),
                  const SizedBox(height: 10),
                ],
                if (shell.hasOnboardedChild)
                  SayeButton(
                    label: 'Çocuk Modu',
                    icon: Icons.logout_rounded,
                    fullWidth: true,
                    color: SayeColors.sand,
                    textColor: SayeColors.text,
                    borderColor: SayeColors.clay,
                    onTap: shell.switchToChildMode,
                  ),
              ],
            ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .48),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: SayeColors.clay.withValues(alpha: .65)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: sidebarColor,
                  child: Text(
                    sidebarName.isNotEmpty ? sidebarName[0].toUpperCase() : '?',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        sidebarName,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      Text(
                        sidebarLevel,
                        style: const TextStyle(
                          fontSize: 10,
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ParentNavTile extends StatelessWidget {
  const _ParentNavTile({
    required this.shell,
    required this.label,
    required this.icon,
    required this.screen,
  });

  final _MinikSayeShellState shell;
  final String label;
  final IconData icon;
  final ParentScreen screen;

  @override
  Widget build(BuildContext context) {
    return _NavTile(
      label: label,
      icon: icon,
      selected: shell.parentScreen == screen,
      onTap: () => shell.selectParentScreen(screen),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
          decoration: BoxDecoration(
            color: selected ? SayeColors.secondary : Colors.transparent,
            borderRadius: BorderRadius.circular(20),
            boxShadow: selected
                ? softShadow(SayeColors.secondary.withValues(alpha: .22))
                : null,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: selected ? Colors.white : SayeColors.muted,
                size: 23,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: selected ? Colors.white : SayeColors.muted,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MobileHeader extends StatelessWidget {
  const _MobileHeader({required this.shell});

  final _MinikSayeShellState shell;

  @override
  Widget build(BuildContext context) {
    final parentStudent = shell.selectedParentStudent;
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
        decoration: BoxDecoration(
          color: SayeColors.background.withValues(alpha: .92),
          border: const Border(bottom: BorderSide(color: SayeColors.clay)),
        ),
        child: Row(
          children: [
            const LogoMark(size: 40),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                shell.mode == AppMode.child
                    ? childScreenLabel(shell.childScreen)
                    : parentStudent == null
                    ? 'Öğrenci Seçimi'
                    : '${parentStudent.name} • ${parentScreenLabel(shell.parentScreen)}',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            IconButton.filledTonal(
              onPressed: shell.mode == AppMode.child
                  ? shell.openPinDialog
                  : shell.openParentStudentPicker,
              icon: Icon(
                shell.mode == AppMode.child
                    ? Icons.lock_rounded
                    : Icons.groups_rounded,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({required this.selected, required this.onSelect});

  final ChildScreen selected;
  final ValueChanged<ChildScreen> onSelect;

  @override
  Widget build(BuildContext context) {
    final items = [
      (ChildScreen.home, Icons.home_rounded, 'Ana Sayfa'),
      (ChildScreen.quranGarden, Icons.auto_stories_rounded, 'Kur’an'),
      (ChildScreen.virtues, Icons.favorite_rounded, 'Değerler'),
      (ChildScreen.duas, Icons.volunteer_activism_rounded, 'Dualarım'),
      (ChildScreen.badges, Icons.workspace_premium_rounded, 'Rozetler'),
    ];

    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 16),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: SayeColors.clay),
          boxShadow: softShadow(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final item in items)
              InkWell(
                onTap: () => onSelect(item.$1),
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  width: 58,
                  height: 48,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item.$2,
                        color:
                            (item.$1 == ChildScreen.quranGarden
                                ? isQuranGardenScreen(selected)
                                : selected == item.$1)
                            ? SayeColors.accent
                            : SayeColors.muted.withValues(alpha: .55),
                      ),
                      Text(
                        (item.$1 == ChildScreen.quranGarden
                                ? isQuranGardenScreen(selected)
                                : selected == item.$1)
                            ? item.$3
                            : '',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          color: SayeColors.accent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _ParentBottomNav extends StatelessWidget {
  const _ParentBottomNav({required this.selected, required this.onSelect});

  final ParentScreen selected;
  final ValueChanged<ParentScreen> onSelect;

  @override
  Widget build(BuildContext context) {
    final items = [
      (ParentScreen.dashboard, Icons.dashboard_rounded, 'Panel'),
      (ParentScreen.children, Icons.groups_rounded, 'Öğrenci'),
      (ParentScreen.content, Icons.article_rounded, 'İçerik'),
      (ParentScreen.reports, Icons.insights_rounded, 'Rapor'),
      (ParentScreen.settings, Icons.settings_rounded, 'Ayar'),
    ];

    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 16),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: SayeColors.clay),
          boxShadow: softShadow(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final item in items)
              InkWell(
                onTap: () => onSelect(item.$1),
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  width: 58,
                  height: 48,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item.$2,
                        color: selected == item.$1
                            ? SayeColors.primary
                            : SayeColors.muted.withValues(alpha: .55),
                      ),
                      Text(
                        selected == item.$1 ? item.$3 : '',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          color: SayeColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class ChildHomeScreen extends StatelessWidget {
  const ChildHomeScreen({
    super.key,
    required this.profile,
    required this.completedLetterCount,
    required this.completedSoundLessonCount,
    required this.completedLetterFormLessonCount,
    required this.completedJoiningLessonCount,
    required this.completedValueCount,
    required this.completedPrayerCount,
    required this.onNavigate,
    required this.onParentAccess,
  });

  final ChildProfile profile;
  final int completedLetterCount;
  final int completedSoundLessonCount;
  final int completedLetterFormLessonCount;
  final int completedJoiningLessonCount;
  final int completedValueCount;
  final int completedPrayerCount;
  final ValueChanged<ChildScreen> onNavigate;
  final VoidCallback onParentAccess;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeroPanel(profile: profile),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final tablet = constraints.maxWidth >= 720;
            final cards = [
              ModuleCard(
                title: 'Kur’an Bahçesi',
                subtitle:
                    '$completedLetterCount/${letters.length} harf • $completedSoundLessonCount/${soundLessons.length} ses • $completedLetterFormLessonCount/${letterFormLessons.length} haller',
                icon: Icons.auto_stories_rounded,
                color: SayeColors.primary,
                progress: letters.isEmpty
                    ? 0
                    : (completedLetterCount / letters.length) * 100,
                onTap: () => onNavigate(ChildScreen.quranGarden),
              ),
              ModuleCard(
                title: 'Erdemli Yol',
                subtitle:
                    '$completedValueCount/${valueLessons.length} deger tamamlandi',
                icon: Icons.favorite_rounded,
                color: SayeColors.secondary,
                progress: valueLessons.isEmpty
                    ? 0
                    : (completedValueCount / valueLessons.length) * 100,
                onTap: () => onNavigate(ChildScreen.virtues),
              ),
              ModuleCard(
                title: 'Dualarım',
                subtitle:
                    '$completedPrayerCount/${duas.length + ezbers.length} dua ve ezber tamamlandi',
                icon: Icons.volunteer_activism_rounded,
                color: SayeColors.terracotta,
                progress: (duas.length + ezbers.length) == 0
                    ? 0
                    : (completedPrayerCount / (duas.length + ezbers.length)) *
                          100,
                onTap: () => onNavigate(ChildScreen.duas),
              ),
            ];

            return GridView.count(
              crossAxisCount: tablet ? 3 : 1,
              crossAxisSpacing: 18,
              mainAxisSpacing: 18,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: tablet ? 1.02 : 2.2,
              children: cards,
            );
          },
        ),
        const SizedBox(height: 30),
        const SectionTitle('Günün Keşif Görevi'),
        const SizedBox(height: 14),
        SayeCard(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final stacked = constraints.maxWidth < 560;
              final content = const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          'Yazma Yolculuğu',
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w900,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: 8),
                      MiniBadge('+10 Puan', color: SayeColors.secondary),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text(
                    '"Elif" harfini zarifçe çiz ve Işık Puanı kazan!',
                    style: TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              );

              if (stacked) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleBadge(
                      icon: Icons.play_arrow_rounded,
                      color: SayeColors.accent,
                      size: 78,
                    ),
                    const SizedBox(height: 18),
                    content,
                    const SizedBox(height: 14),
                    SayeButton(
                      label: 'Hadi Başla',
                      color: SayeColors.terracotta,
                      fullWidth: true,
                      onTap: null,
                    ),
                  ],
                );
              }

              return Row(
                children: [
                  const CircleBadge(
                    icon: Icons.play_arrow_rounded,
                    color: SayeColors.accent,
                    size: 78,
                  ),
                  const SizedBox(width: 18),
                  Expanded(child: content),
                  const SizedBox(width: 12),
                  SayeButton(
                    label: 'Hadi Başla',
                    color: SayeColors.terracotta,
                    onTap: null,
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 20),
        InkWell(
          onTap: onParentAccess,
          borderRadius: BorderRadius.circular(32),
          child: SayeCard(
            color: SayeColors.sand.withValues(alpha: .45),
            borderColor: SayeColors.clay,
            child: Row(
              children: [
                const CircleBadge(
                  icon: Icons.lock_rounded,
                  color: SayeColors.accent,
                  size: 58,
                  white: true,
                ),
                const SizedBox(width: 18),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Büyükler İçin Panel',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Ayarlar, raporlar ve premium avantajlar.',
                        style: TextStyle(
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  color: SayeColors.clay,
                  size: 32,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class HeroPanel extends StatelessWidget {
  const HeroPanel({super.key, required this.profile});

  final ChildProfile profile;

  @override
  Widget build(BuildContext context) {
    final displayName = profile.name.isEmpty ? 'Çocuk' : profile.name;
    final progressValue = profile.dailyGoalMinutes == 0
        ? 0.0
        : profile.progressMinutes / profile.dailyGoalMinutes;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [SayeColors.background, SayeColors.sand],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(70),
          bottom: Radius.circular(30),
        ),
        boxShadow: softShadow(),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final row = constraints.maxWidth >= 720;
          final content = [
            Expanded(
              flex: row ? 2 : 0,
              child: Column(
                crossAxisAlignment: row
                    ? CrossAxisAlignment.start
                    : CrossAxisAlignment.center,
                children: [
                  Wrap(
                    alignment: row ? WrapAlignment.start : WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      MiniBadge(
                        '${profile.level} Seviyesi',
                        color: SayeColors.terracotta,
                        solid: true,
                      ),
                      MiniBadge(
                        '${profile.totalPoints} Işık Puan',
                        color: SayeColors.accent,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Merhaba, $displayName!',
                    textAlign: row ? TextAlign.start : TextAlign.center,
                    style: const TextStyle(
                      fontSize: 38,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Erdem yolculuğuna devam edelim mi?',
                    style: TextStyle(
                      color: SayeColors.muted,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            SayeCard(
              width: row ? 320 : double.infinity,
              color: Colors.white.withValues(alpha: .62),
              padding: const EdgeInsets.all(18),
              child: SayeProgressBar(
                label:
                    'Günün Keşfi: ${profile.progressMinutes}/${profile.dailyGoalMinutes} dk',
                value: progressValue.clamp(0, 1),
                color: SayeColors.secondary,
              ),
            ),
          ];
          return row
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [content[0], const SizedBox(width: 24), content[1]],
                )
              : Column(
                  children: [
                    content[0],
                    const SizedBox(height: 20),
                    content[1],
                  ],
                );
        },
      ),
    );
  }
}

class ModuleCard extends StatelessWidget {
  const ModuleCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.progress,
    this.badge,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final double? progress;
  final String? badge;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: SayeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CircleBadge(icon: icon, color: color, size: 56, square: true),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            if (progress != null)
              SayeProgressBar(value: progress! / 100, color: color)
            else if (badge != null)
              MiniBadge(badge!, color: SayeColors.accent),
          ],
        ),
      ),
    );
  }
}

class QuranGardenPage extends StatelessWidget {
  const QuranGardenPage({
    super.key,
    required this.completedLetterCount,
    required this.totalLetterCount,
    required this.completedSoundLessonCount,
    required this.totalSoundLessonCount,
    required this.completedLetterFormLessonCount,
    required this.totalLetterFormLessonCount,
    required this.completedJoiningLessonCount,
    required this.totalJoiningLessonCount,
    required this.completedWordLessonCount,
    required this.totalWordLessonCount,
    required this.onOpenModule,
  });

  final int completedLetterCount;
  final int totalLetterCount;
  final int completedSoundLessonCount;
  final int totalSoundLessonCount;
  final int completedLetterFormLessonCount;
  final int totalLetterFormLessonCount;
  final int completedJoiningLessonCount;
  final int totalJoiningLessonCount;
  final int completedWordLessonCount;
  final int totalWordLessonCount;
  final ValueChanged<ChildScreen> onOpenModule;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const QuranGardenHeader(),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 880
                ? 3
                : constraints.maxWidth >= 560
                ? 2
                : 1;
            return GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 18,
              mainAxisSpacing: 18,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: columns == 1 ? 1.65 : 1.1,
              children: [
                for (final module in quranGardenModules)
                  QuranGardenModuleCard(
                    module: module,
                    completedLetterCount: completedLetterCount,
                    totalLetterCount: totalLetterCount,
                    completedSoundLessonCount: completedSoundLessonCount,
                    totalSoundLessonCount: totalSoundLessonCount,
                    completedLetterFormLessonCount:
                        completedLetterFormLessonCount,
                    totalLetterFormLessonCount: totalLetterFormLessonCount,
                    completedJoiningLessonCount: completedJoiningLessonCount,
                    totalJoiningLessonCount: totalJoiningLessonCount,
                    completedWordLessonCount: completedWordLessonCount,
                    totalWordLessonCount: totalWordLessonCount,
                    onTap: () => onOpenModule(module.screen),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class QuranGardenHeader extends StatelessWidget {
  const QuranGardenHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      color: SayeColors.sand.withValues(alpha: .46),
      borderColor: SayeColors.clay,
      child: Row(
        children: [
          const CircleBadge(
            icon: Icons.auto_stories_rounded,
            color: SayeColors.primary,
            size: 78,
            square: true,
            white: true,
          ),
          const SizedBox(width: 18),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                PageTitle('Kur’an Bahçesi'),
                SizedBox(height: 8),
                Text(
                  'Harfleri tanı, sesleri keşfet, birleştir ve okumaya hazırlan.',
                  style: TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w600,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class QuranGardenModuleCard extends StatelessWidget {
  const QuranGardenModuleCard({
    super.key,
    required this.module,
    required this.completedLetterCount,
    required this.totalLetterCount,
    required this.completedSoundLessonCount,
    required this.totalSoundLessonCount,
    required this.completedLetterFormLessonCount,
    required this.totalLetterFormLessonCount,
    required this.completedJoiningLessonCount,
    required this.totalJoiningLessonCount,
    required this.completedWordLessonCount,
    required this.totalWordLessonCount,
    required this.onTap,
  });

  final QuranGardenModuleConfig module;
  final int completedLetterCount;
  final int totalLetterCount;
  final int completedSoundLessonCount;
  final int totalSoundLessonCount;
  final int completedLetterFormLessonCount;
  final int totalLetterFormLessonCount;
  final int completedJoiningLessonCount;
  final int totalJoiningLessonCount;
  final int completedWordLessonCount;
  final int totalWordLessonCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final soundGardenUnlocked =
        bypassLearningLocks ||
        completedLetterCount >= soundGardenUnlockThreshold;
    final letterFormsGardenUnlocked =
        bypassLearningLocks ||
        (completedLetterCount >= letterFormsGardenLetterThreshold &&
            completedSoundLessonCount >= letterFormsGardenSoundThreshold);
    final joiningGardenUnlocked =
        bypassLearningLocks ||
        (completedLetterCount >= joiningGardenLetterThreshold &&
            completedSoundLessonCount >= joiningGardenSoundThreshold &&
            completedLetterFormLessonCount >= joiningGardenLetterFormThreshold);
    final isLettersModule = module.screen == ChildScreen.letters;
    final isSoundsModule = module.screen == ChildScreen.quranSounds;
    final isLetterFormsModule = module.screen == ChildScreen.quranLetterForms;
    final isJoiningModule = module.screen == ChildScreen.quranJoining;
    final isActive =
        isLettersModule ||
        (isSoundsModule
            ? soundGardenUnlocked
            : isLetterFormsModule
            ? letterFormsGardenUnlocked
            : isJoiningModule
            ? joiningGardenUnlocked
            : module.status == QuranGardenModuleStatus.active);
    final progressValue = isLettersModule
        ? (totalLetterCount == 0
              ? 0.0
              : completedLetterCount / totalLetterCount)
        : isSoundsModule
        ? (totalSoundLessonCount == 0
              ? 0.0
              : completedSoundLessonCount / totalSoundLessonCount)
        : isLetterFormsModule
        ? (totalLetterFormLessonCount == 0
              ? 0.0
              : completedLetterFormLessonCount / totalLetterFormLessonCount)
        : isJoiningModule
        ? (totalJoiningLessonCount == 0
              ? 0.0
              : completedJoiningLessonCount / totalJoiningLessonCount)
        : 0.0;
    final progressLabel = isLettersModule
        ? '$completedLetterCount/$totalLetterCount tamamlandı'
        : isSoundsModule
        ? '$completedSoundLessonCount/$totalSoundLessonCount ders tamamlandı'
        : isLetterFormsModule
        ? '$completedLetterFormLessonCount/$totalLetterFormLessonCount ders tamamlandı'
        : isJoiningModule
        ? '$completedJoiningLessonCount/$totalJoiningLessonCount ders tamamlandı'
        : null;
    final hint = isSoundsModule && !soundGardenUnlocked
        ? 'Önce Harf Bahçesi’nde 2 harfi tamamlayalım.'
        : isLetterFormsModule && !letterFormsGardenUnlocked
        ? 'Önce birkaç harf ve sesi birlikte öğrenelim.'
        : isJoiningModule && !joiningGardenUnlocked
        ? 'Önce harflerin hallerini birlikte keşfedelim.'
        : module.hint;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: SayeCard(
        color: isActive ? Colors.white : SayeColors.sand.withValues(alpha: .5),
        borderColor: module.color.withValues(alpha: isActive ? .18 : .14),
        child: Opacity(
          opacity: isActive ? 1 : .92,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleBadge(
                    icon: module.icon,
                    color: module.color,
                    size: 58,
                    square: true,
                    white: true,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Wrap(
                      alignment: WrapAlignment.end,
                      runSpacing: 8,
                      spacing: 8,
                      children: [
                        MiniBadge(
                          isActive ? 'Açık' : 'Yakında',
                          color: isActive
                              ? module.color
                              : SayeColors.muted.withValues(alpha: .9),
                          solid: isActive,
                        ),
                        if (hint != null && !isActive)
                          MiniBadge(hint, color: SayeColors.accent),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Text(
                module.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                module.description,
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w600,
                  height: 1.42,
                ),
              ),
              const Spacer(),
              if ((isLettersModule ||
                      isSoundsModule ||
                      isLetterFormsModule ||
                      isJoiningModule) &&
                  isActive) ...[
                SayeProgressBar(
                  label: progressLabel!,
                  value: progressValue.clamp(0, 1),
                  color: module.color,
                ),
                const SizedBox(height: 12),
              ] else ...[
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: .68),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: SayeColors.clay.withValues(alpha: .8),
                    ),
                  ),
                  child: Text(
                    hint ?? 'Yakında burada olacak.',
                    style: const TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Text(
                    isActive ? 'Bahçeye Gir' : 'İncele',
                    style: TextStyle(
                      color: module.color,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(Icons.arrow_forward_rounded, color: module.color),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class QuranGardenPlaceholderPage extends StatelessWidget {
  const QuranGardenPlaceholderPage({
    super.key,
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.badge,
    required this.helperText,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String badge;
  final String helperText;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(child: PageTitle(title)),
            MiniBadge(badge, color: color),
          ],
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .45),
          borderColor: color.withValues(alpha: .18),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 620;
              final iconCard = CircleBadge(
                icon: icon,
                color: color,
                size: 102,
                square: true,
                white: true,
              );
              final details = Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    description,
                    style: const TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w600,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: .78),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: SayeColors.clay),
                    ),
                    child: Text(
                      helperText,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        color: SayeColors.text,
                        height: 1.42,
                      ),
                    ),
                  ),
                ],
              );
              if (compact) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [iconCard, const SizedBox(height: 18), details],
                );
              }
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  iconCard,
                  const SizedBox(width: 24),
                  Expanded(child: details),
                ],
              );
            },
          ),
        ),
      ],
    );
  }
}

enum SoundLessonCardState { completed, inProgress, next, open, locked }

class QuranSoundGardenPage extends StatelessWidget {
  const QuranSoundGardenPage({
    super.key,
    required this.completedLetterCount,
    required this.completedLessonIds,
    required this.lessonProgressById,
    required this.onOpenLesson,
  });

  final int completedLetterCount;
  final Set<String> completedLessonIds;
  final Map<String, int> lessonProgressById;
  final ValueChanged<SoundLessonItem> onOpenLesson;

  bool get _isUnlocked =>
      bypassLearningLocks || completedLetterCount >= soundGardenUnlockThreshold;

  SoundLessonCardState _cardStateFor(int index, SoundLessonItem lesson) {
    if (completedLessonIds.contains(lesson.id)) {
      return SoundLessonCardState.completed;
    }
    final progress = lessonProgressById[lesson.id] ?? 0;
    if (progress > 0) return SoundLessonCardState.inProgress;
    if (bypassLearningLocks) {
      return index == completedLessonIds.length
          ? SoundLessonCardState.next
          : SoundLessonCardState.open;
    }
    if (!_isUnlocked) {
      return index == 0
          ? SoundLessonCardState.next
          : SoundLessonCardState.locked;
    }
    if (index < soundGardenAlwaysOpenCount) {
      return index == completedLessonIds.length
          ? SoundLessonCardState.next
          : SoundLessonCardState.open;
    }
    final previewLimit = (completedLessonIds.length + 2).clamp(
      soundGardenAlwaysOpenCount,
      soundLessons.length,
    );
    if (index == completedLessonIds.length) return SoundLessonCardState.next;
    if (index < previewLimit) return SoundLessonCardState.open;
    return SoundLessonCardState.locked;
  }

  @override
  Widget build(BuildContext context) {
    final progress = soundLessons.isEmpty
        ? 0.0
        : completedLessonIds.length / soundLessons.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(child: PageTitle('Ses Bahçesi')),
            MiniBadge('Açık', color: SayeColors.secondary),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Üstün, esre ve ötre ile harflerin sesini keşfet.',
          style: TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .45),
          borderColor: SayeColors.clay,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SayeProgressBar(
                label:
                    '${completedLessonIds.length}/${soundLessons.length} harf sesi tamamlandı',
                value: progress.clamp(0, 1),
                color: SayeColors.secondary,
              ),
              const SizedBox(height: 12),
              Text(
                _isUnlocked
                    ? 'Her derste tek bir harfe odaklanıyoruz. İlk dersler açık; diğerleri adım adım açılacak.'
                    : 'Elif sesiyle sakin bir deneme yapabiliriz. Daha fazlası için Harf Bahçesi’nde birkaç harfi tamamlayalım.',
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w700,
                  height: 1.42,
                ),
              ),
              if (!_isUnlocked && !bypassLearningLocks) ...[
                const SizedBox(height: 12),
                MiniBadge(
                  '$completedLetterCount/$soundGardenUnlockThreshold harf tamamlandı',
                  color: SayeColors.accent,
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 980
                ? 3
                : constraints.maxWidth >= 640
                ? 2
                : 1;
            return GridView.builder(
              itemCount: soundLessons.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                mainAxisExtent: columns == 1 ? 246 : 272,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final lesson = soundLessons[index];
                return SoundLessonCard(
                  lesson: lesson,
                  state: _cardStateFor(index, lesson),
                  moduleUnlocked: _isUnlocked,
                  stepProgress: lessonProgressById[lesson.id] ?? 0,
                  onTap: () => onOpenLesson(lesson),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class SoundLessonCard extends StatelessWidget {
  const SoundLessonCard({
    super.key,
    required this.lesson,
    required this.state,
    required this.moduleUnlocked,
    required this.stepProgress,
    required this.onTap,
  });

  final SoundLessonItem lesson;
  final SoundLessonCardState state;
  final bool moduleUnlocked;
  final int stepProgress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = switch (state) {
      SoundLessonCardState.completed ||
      SoundLessonCardState.inProgress ||
      SoundLessonCardState.next ||
      SoundLessonCardState.open => true,
      SoundLessonCardState.locked => false,
    };
    final badge = switch (state) {
      SoundLessonCardState.completed => 'Tamamlandı',
      SoundLessonCardState.inProgress => 'Devam Et',
      SoundLessonCardState.next => 'Sıradaki',
      SoundLessonCardState.open => 'Açık',
      SoundLessonCardState.locked =>
        moduleUnlocked ? 'Biraz Sonra' : 'Önce Harf Bahçesi',
    };
    final badgeColor = switch (state) {
      SoundLessonCardState.completed => SayeColors.secondary,
      SoundLessonCardState.inProgress => SayeColors.primary,
      SoundLessonCardState.next => SayeColors.accent,
      SoundLessonCardState.open => SayeColors.primary,
      SoundLessonCardState.locked => SayeColors.muted,
    };
    final progressValue = completedLessonProgress(stepProgress, state);
    final progressLabel = switch (state) {
      SoundLessonCardState.completed =>
        '$soundLessonStepCount/$soundLessonStepCount adım',
      SoundLessonCardState.inProgress =>
        '$stepProgress/$soundLessonStepCount adım',
      SoundLessonCardState.next ||
      SoundLessonCardState.open => '0/$soundLessonStepCount adım',
      SoundLessonCardState.locked =>
        moduleUnlocked
            ? 'Önce sıradaki harfi keşfedelim.'
            : 'Önce birkaç harfi tamamlayalım.',
    };

    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(28),
      child: SayeCard(
        color: enabled ? Colors.white : SayeColors.sand.withValues(alpha: .52),
        borderColor: enabled
            ? SayeColors.secondary.withValues(alpha: .18)
            : SayeColors.clay,
        child: Opacity(
          opacity: enabled ? 1 : .9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleBadge(
                    icon: Icons.graphic_eq_rounded,
                    color: SayeColors.secondary,
                    size: 56,
                    square: true,
                    white: true,
                  ),
                  const Spacer(),
                  MiniBadge(
                    badge,
                    color: badgeColor,
                    solid: state == SoundLessonCardState.next,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                lesson.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                lesson.listSubtitle,
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: SayeColors.sand.withValues(alpha: .38),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: SayeColors.clay),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 54,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: SayeColors.secondary.withValues(alpha: .16),
                        ),
                      ),
                      child: Center(
                        child: _ArabicGlyphBox(
                          text: lesson.arabicGlyphBase,
                          fontSize: 36,
                          color: SayeColors.secondary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        progressLabel,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (enabled) ...[
                SayeProgressBar(
                  label: progressLabel,
                  value: progressValue,
                  color: SayeColors.secondary,
                ),
                const SizedBox(height: 12),
              ] else ...[
                Text(
                  progressLabel,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Text(
                    enabled
                        ? state == SoundLessonCardState.inProgress
                              ? 'Devam Et'
                              : 'Derse Başla'
                        : 'Kilitli',
                    style: TextStyle(
                      color: enabled ? SayeColors.secondary : SayeColors.muted,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    enabled ? Icons.arrow_forward_rounded : Icons.lock_rounded,
                    color: enabled ? SayeColors.secondary : SayeColors.muted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

double completedLessonProgress(int stepProgress, SoundLessonCardState state) {
  if (state == SoundLessonCardState.completed) return 1;
  if (stepProgress <= 0) return 0;
  return (stepProgress / soundLessonStepCount).clamp(0, 1).toDouble();
}

void showSoundLessonFlow(
  BuildContext context,
  SoundLessonItem lesson, {
  required ValueChanged<String> onComplete,
  required void Function(String lessonId, int step) onProgress,
  SoundLessonItem? nextLesson,
  ValueChanged<SoundLessonItem>? onOpenLesson,
}) {
  showDialog<void>(
    context: context,
    builder: (context) => _SoundLessonFlowDialog(
      lesson: lesson,
      onComplete: onComplete,
      onProgress: onProgress,
      nextLesson: nextLesson,
      onOpenLesson: onOpenLesson,
    ),
  );
}

class _SoundLessonFlowDialog extends StatefulWidget {
  const _SoundLessonFlowDialog({
    required this.lesson,
    required this.onComplete,
    required this.onProgress,
    this.nextLesson,
    this.onOpenLesson,
  });

  final SoundLessonItem lesson;
  final ValueChanged<String> onComplete;
  final void Function(String lessonId, int step) onProgress;
  final SoundLessonItem? nextLesson;
  final ValueChanged<SoundLessonItem>? onOpenLesson;

  @override
  State<_SoundLessonFlowDialog> createState() => _SoundLessonFlowDialogState();
}

class _SoundLessonFlowDialogState extends State<_SoundLessonFlowDialog> {
  int activeStep = 0;
  late final AudioPlayer _audioPlayer;
  bool _audioBusy = false;
  bool _audioUsesFallback = false;
  String? _activeAudioId;
  bool _completedReported = false;
  final Map<SoundMarkType, SoundMarkType?> _selectedAnswers =
      <SoundMarkType, SoundMarkType?>{};
  final Map<SoundMarkType, bool?> _quizResults = <SoundMarkType, bool?>{};

  SoundLessonItem get lesson => widget.lesson;
  LetterItem get letter => letters[lesson.letterIndex];
  List<SoundLessonSoundItem> get soundItems => lesson.soundItems;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _audioPlayer.setReleaseMode(ReleaseMode.stop);
    _audioPlayer.onPlayerComplete.listen((_) {
      if (!mounted) return;
      setState(() {
        _audioBusy = false;
        _audioUsesFallback = false;
        _activeAudioId = null;
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _reportProgress();
    });
  }

  @override
  void dispose() {
    unawaited(_audioPlayer.stop());
    _audioPlayer.dispose();
    super.dispose();
  }

  SoundMarkType? get _stepType => switch (activeStep) {
    1 || 2 => SoundMarkType.ustun,
    3 || 4 => SoundMarkType.esre,
    5 || 6 => SoundMarkType.otre,
    _ => null,
  };

  SoundLessonSoundItem? get _currentSoundItem {
    final type = _stepType;
    if (type == null) return null;
    return soundItems.firstWhere((item) => item.type == type);
  }

  void _reportProgress() {
    widget.onProgress(lesson.id, activeStep + 1);
  }

  void _markCompletedOnce() {
    if (_completedReported) return;
    _completedReported = true;
    widget.onComplete(lesson.id);
    widget.onProgress(lesson.id, soundLessonStepCount);
  }

  Future<void> _playAsset(
    String assetPath,
    String audioId, {
    bool usesFallback = false,
  }) async {
    try {
      setState(() {
        _audioBusy = true;
        _audioUsesFallback = usesFallback;
        _activeAudioId = audioId;
      });
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(assetPath));
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _audioBusy = false;
        _audioUsesFallback = false;
        _activeAudioId = null;
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ses şu an çalınamadı.')));
    }
  }

  Future<void> _playLetterAudio() async {
    await _playAsset(
      'audio/letters/btn_${letter.soundNumber}.mp3',
      '${lesson.id}-letter',
    );
  }

  Future<void> _playSoundItem(SoundLessonSoundItem item) async {
    if (item.audioAsset != null) {
      await _playAsset(item.audioAsset!, item.id);
      return;
    }
    await _playAsset(
      'audio/letters/btn_${letter.soundNumber}.mp3',
      item.id,
      usesFallback: true,
    );
  }

  void _answerQuiz(SoundMarkType optionType) {
    final currentItem = _currentSoundItem;
    if (currentItem == null) return;
    final correct = currentItem.type == optionType;
    setState(() {
      _selectedAnswers[currentItem.type] = optionType;
      _quizResults[currentItem.type] = correct;
    });
  }

  void next() {
    if (activeStep >= soundLessonStepCount - 1) return;
    if (activeStep == soundLessonStepCount - 2) {
      _markCompletedOnce();
    }
    setState(() => activeStep++);
    _reportProgress();
  }

  void back() {
    if (activeStep == 0) return;
    setState(() => activeStep--);
    _reportProgress();
  }

  void _openNextLesson() {
    final nextLesson = widget.nextLesson;
    final onOpenLesson = widget.onOpenLesson;
    Navigator.of(context).pop();
    if (nextLesson == null || onOpenLesson == null) return;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => onOpenLesson(nextLesson),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showFooter = activeStep < soundLessonStepCount - 1;
    return Dialog.fullscreen(
      backgroundColor: SayeColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: SayeProgressBar(
                      label:
                          '${activeStep + 1}. Adım: ${_soundStepTitle(activeStep, lesson)}',
                      value: (activeStep + 1) / soundLessonStepCount,
                      color: SayeColors.secondary,
                    ),
                  ),
                  const SizedBox(width: 18),
                  MiniBadge(
                    '${activeStep + 1}/$soundLessonStepCount',
                    color: SayeColors.accent,
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 860),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _stepContent(),
                      ),
                    ),
                  ),
                ),
              ),
              if (showFooter)
                FlowFooter(
                  backEnabled: activeStep > 0,
                  onBack: back,
                  nextLabel: activeStep == soundLessonStepCount - 2
                      ? 'Tamamlama Ekranına Geç'
                      : 'Sıradaki Adım',
                  nextIcon: activeStep == soundLessonStepCount - 2
                      ? Icons.check_rounded
                      : Icons.arrow_forward_rounded,
                  color: SayeColors.secondary,
                  onNext: next,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    if (activeStep == 0) return _introStep();
    if (activeStep == 7) return _comparisonStep();
    if (activeStep == 8) return _completionStep();
    if (activeStep == 1 || activeStep == 3 || activeStep == 5) {
      return _listenStep(_currentSoundItem!);
    }
    return _quizStep(_currentSoundItem!);
  }

  Widget _introStep() {
    return SoundLessonStepView(
      key: const ValueKey('sound-intro-step'),
      title: 'Bu harf: ${lesson.letterName}',
      description: lesson.introText,
      child: Column(
        children: [
          const SizedBox(height: 8),
          SayeCard(
            color: Colors.white,
            borderColor: SayeColors.clay,
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: _ArabicGlyphBox(
                    text: lesson.arabicGlyphBase,
                    fontSize: 148,
                    color: SayeColors.secondary,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  lesson.introNote,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                    height: 1.42,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SayeButton(
            label: _audioBusy && _activeAudioId == '${lesson.id}-letter'
                ? 'Çalıyor'
                : 'Harfi Dinle',
            icon: _audioBusy && _activeAudioId == '${lesson.id}-letter'
                ? Icons.volume_up_rounded
                : Icons.play_arrow_rounded,
            color: SayeColors.secondary,
            large: true,
            onTap: _playLetterAudio,
          ),
        ],
      ),
    );
  }

  Widget _listenStep(SoundLessonSoundItem item) {
    final active = _audioBusy && _activeAudioId == item.id;
    return SoundLessonStepView(
      key: ValueKey('sound-listen-${item.type.name}'),
      title: item.listenTitle,
      description: item.listenDescription,
      child: Column(
        children: [
          SayeCard(
            color: Colors.white,
            borderColor: SayeColors.clay,
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 24,
                  ),
                  decoration: BoxDecoration(
                    color: SayeColors.sand.withValues(alpha: .42),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: SayeColors.clay),
                  ),
                  child: _ArabicGlyphBox(
                    text: item.form,
                    fontSize: 110,
                    color: SayeColors.secondary,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Şimdi bu sesi dinleyelim.',
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Dinledikten sonra birlikte tekrar edelim.',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 16),
                SayeButton(
                  label: active ? 'Çalıyor' : 'Dinle',
                  icon: active
                      ? Icons.volume_up_rounded
                      : Icons.play_arrow_rounded,
                  color: SayeColors.secondary,
                  large: true,
                  onTap: () => _playSoundItem(item),
                ),
                if (_audioUsesFallback && active) ...[
                  const SizedBox(height: 10),
                  const MiniBadge(
                    'Bu adımda önce harfin ana sesini hatırlıyoruz.',
                    color: SayeColors.accent,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quizStep(SoundLessonSoundItem item) {
    final selected = _selectedAnswers[item.type];
    final result = _quizResults[item.type];
    final active = _audioBusy && _activeAudioId == item.id;
    return SoundLessonStepView(
      key: ValueKey('sound-quiz-${item.type.name}'),
      title: '${soundMarkAdjective(item.type)} mini oyun',
      description: 'Dinlediğin ses hangisi?',
      child: Column(
        children: [
          SayeCard(
            color: SayeColors.sand.withValues(alpha: .38),
            borderColor: SayeColors.clay,
            child: Column(
              children: [
                SayeButton(
                  label: active ? 'Çalıyor' : 'Bir Daha Dinleyelim',
                  icon: active
                      ? Icons.volume_up_rounded
                      : Icons.play_arrow_rounded,
                  color: SayeColors.secondary,
                  onTap: () => _playSoundItem(item),
                ),
                if (item.audioAsset == null) ...[
                  const SizedBox(height: 10),
                  const Text(
                    'Bu adımda harfin ana sesiyle hazırlanıyoruz, sonra doğru kartı seçiyoruz.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w700,
                      height: 1.42,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final option in soundItems)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: SoundOptionCard(
                item: option,
                selected: selected == option.type,
                correct: result == true && option.type == item.type,
                wrong: result == false && selected == option.type,
                onTap: () => _answerQuiz(option.type),
              ),
            ),
          if (result != null) ...[
            const SizedBox(height: 6),
            Text(
              result ? item.correctFeedback : item.retryFeedback,
              style: TextStyle(
                color: result ? SayeColors.secondary : SayeColors.terracotta,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _comparisonStep() {
    return SoundLessonStepView(
      key: const ValueKey('sound-compare-step'),
      title: 'Üç sesi birlikte görelim',
      description: 'Üstün, esre ve ötreyi şimdi yan yana sakince inceleyelim.',
      child: SoundComparisonCard(
        items: soundItems,
        activeAudioId: _activeAudioId,
        audioBusy: _audioBusy,
        onPlay: _playSoundItem,
      ),
    );
  }

  Widget _completionStep() {
    return SoundLessonStepView(
      key: const ValueKey('sound-complete-step'),
      title: 'Harika',
      description: lesson.completionText,
      child: Column(
        children: [
          SayeCard(
            color: SayeColors.secondary.withValues(alpha: .08),
            borderColor: SayeColors.secondary.withValues(alpha: .18),
            child: Row(
              children: [
                const CircleBadge(
                  icon: Icons.workspace_premium_rounded,
                  color: SayeColors.secondary,
                  size: 56,
                  white: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lesson.completionText,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Ses Bahçesi’nde yeni bir adım tamamladın.',
                        style: TextStyle(
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              if (widget.nextLesson != null)
                SayeButton(
                  label: 'Sonraki Harfe Geç',
                  icon: Icons.arrow_forward_rounded,
                  color: SayeColors.secondary,
                  large: true,
                  onTap: _openNextLesson,
                ),
              SayeButton(
                label: 'Ses Bahçesi’ne Dön',
                icon: Icons.grid_view_rounded,
                color: Colors.white,
                textColor: SayeColors.text,
                borderColor: SayeColors.clay,
                large: true,
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _soundStepTitle(int step, SoundLessonItem lesson) {
  return switch (step) {
    0 => 'Harfi Hatırla',
    1 => 'Üstünlü Sesi Dinle',
    2 => 'Üstünlü Mini Oyun',
    3 => 'Esreli Sesi Dinle',
    4 => 'Esreli Mini Oyun',
    5 => 'Ötreli Sesi Dinle',
    6 => 'Ötreli Mini Oyun',
    7 => 'Üç Sesi Birlikte Gör',
    8 => '${lesson.letterName} Tamamlandı',
    _ => '',
  };
}

class SoundLessonStepView extends StatelessWidget {
  const SoundLessonStepView({
    super.key,
    required this.title,
    required this.description,
    required this.child,
  });

  final String title;
  final String description;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        PageTitle(title, center: true),
        const SizedBox(height: 10),
        Text(
          description,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w700,
            height: 1.42,
          ),
        ),
        const SizedBox(height: 22),
        child,
      ],
    );
  }
}

class SoundOptionCard extends StatelessWidget {
  const SoundOptionCard({
    super.key,
    required this.item,
    required this.selected,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });

  final SoundLessonSoundItem item;
  final bool selected;
  final bool correct;
  final bool wrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = correct
        ? SayeColors.secondary
        : wrong
        ? SayeColors.terracotta
        : selected
        ? SayeColors.accent
        : SayeColors.clay;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: SayeCard(
        color: correct
            ? SayeColors.secondary.withValues(alpha: .08)
            : wrong
            ? SayeColors.terracotta.withValues(alpha: .08)
            : Colors.white,
        borderColor: borderColor,
        child: Row(
          children: [
            Container(
              width: 84,
              height: 72,
              decoration: BoxDecoration(
                color: SayeColors.sand.withValues(alpha: .42),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: SayeColors.clay),
              ),
              child: Center(
                child: _ArabicGlyphBox(text: item.form, fontSize: 44),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                item.label,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            if (correct)
              const Icon(
                Icons.check_circle_rounded,
                color: SayeColors.secondary,
              )
            else if (wrong)
              const Icon(Icons.refresh_rounded, color: SayeColors.terracotta),
          ],
        ),
      ),
    );
  }
}

class SoundComparisonCard extends StatelessWidget {
  const SoundComparisonCard({
    super.key,
    required this.items,
    required this.activeAudioId,
    required this.audioBusy,
    required this.onPlay,
  });

  final List<SoundLessonSoundItem> items;
  final String? activeAudioId;
  final bool audioBusy;
  final ValueChanged<SoundLessonSoundItem> onPlay;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      color: Colors.white,
      borderColor: SayeColors.clay,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Wrap(
          spacing: 14,
          runSpacing: 14,
          alignment: WrapAlignment.center,
          children: [
            for (final item in items)
              Container(
                width: 220,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: SayeColors.sand.withValues(alpha: .4),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: SayeColors.clay),
                ),
                child: Column(
                  children: [
                    MiniBadge(
                      item.label,
                      color: SayeColors.secondary,
                      solid: true,
                    ),
                    const SizedBox(height: 12),
                    _ArabicGlyphBox(
                      text: item.form,
                      fontSize: 72,
                      color: SayeColors.secondary,
                    ),
                    const SizedBox(height: 12),
                    SayeButton(
                      label: audioBusy && activeAudioId == item.id
                          ? 'Çalıyor'
                          : 'Dinle',
                      icon: audioBusy && activeAudioId == item.id
                          ? Icons.volume_up_rounded
                          : Icons.play_arrow_rounded,
                      color: Colors.white,
                      textColor: SayeColors.text,
                      borderColor: SayeColors.clay,
                      onTap: () => onPlay(item),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class WordGardenPage extends StatelessWidget {
  const WordGardenPage({
    super.key,
    required this.completedLetterCount,
    required this.completedSoundLessonCount,
    required this.completedLetterFormLessonCount,
    required this.completedJoiningLessonCount,
    required this.completedLessonIds,
    required this.lessonProgressById,
    required this.onOpenLesson,
  });

  final int completedLetterCount;
  final int completedSoundLessonCount;
  final int completedLetterFormLessonCount;
  final int completedJoiningLessonCount;
  final Set<String> completedLessonIds;
  final Map<String, int> lessonProgressById;
  final ValueChanged<WordLessonItem> onOpenLesson;

  bool get _isUnlocked =>
      bypassLearningLocks ||
      (completedLetterCount >= wordGardenLetterThreshold &&
          completedSoundLessonCount >= wordGardenSoundThreshold &&
          completedLetterFormLessonCount >= wordGardenLetterFormsThreshold &&
          completedJoiningLessonCount >= wordGardenJoiningThreshold);

  WordLessonCardState _cardStateFor(int index, WordLessonItem lesson) {
    if (completedLessonIds.contains(lesson.id)) {
      return WordLessonCardState.completed;
    }
    final progress = lessonProgressById[lesson.id] ?? 0;
    if (progress > 0) return WordLessonCardState.inProgress;
    if (bypassLearningLocks) {
      return index == completedLessonIds.length
          ? WordLessonCardState.next
          : WordLessonCardState.open;
    }
    if (!_isUnlocked) {
      return index < 2 ? WordLessonCardState.open : WordLessonCardState.locked;
    }
    if (index < wordGardenAlwaysOpenCount) {
      return index == completedLessonIds.length
          ? WordLessonCardState.next
          : WordLessonCardState.open;
    }
    final previewLimit = (completedLessonIds.length + 2).clamp(
      wordGardenAlwaysOpenCount,
      wordLessons.length,
    );
    if (index == completedLessonIds.length) return WordLessonCardState.next;
    if (index < previewLimit) return WordLessonCardState.open;
    return WordLessonCardState.locked;
  }

  @override
  Widget build(BuildContext context) {
    final progress = wordLessons.isEmpty
        ? 0.0
        : completedLessonIds.length / wordLessons.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(child: PageTitle('Kelime Bahçesi')),
            MiniBadge(
              _isUnlocked ? 'Açık' : 'Hazırlık',
              color: SayeColors.accent,
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Kısa ve kolay kelimelerle ilk okuma adımını at.',
          style: TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .45),
          borderColor: SayeColors.clay,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SayeProgressBar(
                label:
                    '${completedLessonIds.length}/${wordLessons.length} kelime dersi tamamlandı',
                value: progress.clamp(0, 1),
                color: SayeColors.accent,
              ),
              const SizedBox(height: 12),
              Text(
                _isUnlocked
                    ? 'Bu bahçede küçük kelimeleri görecek, dinleyecek ve doğru sırayı birlikte bulacağız.'
                    : 'Hazır olduğunda ilk kelimeler seni bekliyor. Önce birkaç küçük birleştirme alıştırması yapalım.',
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w700,
                  height: 1.42,
                ),
              ),
              if (!_isUnlocked && !bypassLearningLocks) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    MiniBadge(
                      '$completedLetterCount/$wordGardenLetterThreshold harf tamamlandı',
                      color: SayeColors.primary,
                    ),
                    MiniBadge(
                      '$completedSoundLessonCount/$wordGardenSoundThreshold ses dersi tamamlandı',
                      color: SayeColors.secondary,
                    ),
                    MiniBadge(
                      '$completedLetterFormLessonCount/$wordGardenLetterFormsThreshold harf hali dersi tamamlandı',
                      color: SayeColors.accent,
                    ),
                    MiniBadge(
                      '$completedJoiningLessonCount/$wordGardenJoiningThreshold birleştirme dersi tamamlandı',
                      color: SayeColors.terracotta,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 980
                ? 3
                : constraints.maxWidth >= 640
                ? 2
                : 1;
            return GridView.builder(
              itemCount: wordLessons.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                mainAxisExtent: columns == 1 ? 252 : 276,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final lesson = wordLessons[index];
                return WordLessonCard(
                  lesson: lesson,
                  state: _cardStateFor(index, lesson),
                  stepProgress: lessonProgressById[lesson.id] ?? 0,
                  onTap: () => onOpenLesson(lesson),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class WordLessonCard extends StatelessWidget {
  const WordLessonCard({
    super.key,
    required this.lesson,
    required this.state,
    required this.stepProgress,
    required this.onTap,
  });

  final WordLessonItem lesson;
  final WordLessonCardState state;
  final int stepProgress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = switch (state) {
      WordLessonCardState.completed ||
      WordLessonCardState.inProgress ||
      WordLessonCardState.next ||
      WordLessonCardState.open => true,
      WordLessonCardState.locked => false,
    };
    final badge = switch (state) {
      WordLessonCardState.completed => 'Tamamlandı',
      WordLessonCardState.inProgress => 'Devam Et',
      WordLessonCardState.next => 'Sıradaki',
      WordLessonCardState.open => 'Açık',
      WordLessonCardState.locked => 'Biraz Sonra',
    };
    final badgeColor = switch (state) {
      WordLessonCardState.completed => SayeColors.accent,
      WordLessonCardState.inProgress => SayeColors.primary,
      WordLessonCardState.next => SayeColors.accent,
      WordLessonCardState.open => SayeColors.primary,
      WordLessonCardState.locked => SayeColors.muted,
    };
    final progressValue = completedWordLessonProgress(stepProgress, state);
    final progressLabel = switch (state) {
      WordLessonCardState.completed =>
        '$wordLessonStepCount/$wordLessonStepCount adım',
      WordLessonCardState.inProgress =>
        '$stepProgress/$wordLessonStepCount adım',
      WordLessonCardState.next ||
      WordLessonCardState.open => '0/$wordLessonStepCount adım',
      WordLessonCardState.locked => 'Bu ders biraz sonra açılacak.',
    };

    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(28),
      child: SayeCard(
        color: enabled ? Colors.white : SayeColors.sand.withValues(alpha: .52),
        borderColor: enabled
            ? SayeColors.accent.withValues(alpha: .18)
            : SayeColors.clay,
        child: Opacity(
          opacity: enabled ? 1 : .9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleBadge(
                    icon: lesson.icon,
                    color: SayeColors.accent,
                    size: 56,
                    square: true,
                    white: true,
                  ),
                  const Spacer(),
                  MiniBadge(
                    badge,
                    color: badgeColor,
                    solid: state == WordLessonCardState.next,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                lesson.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                lesson.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SayeColors.sand.withValues(alpha: .38),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: SayeColors.clay),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.meaningLabelTr,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        color: SayeColors.muted,
                        fontWeight: FontWeight.w900,
                        letterSpacing: .6,
                      ),
                    ),
                    const SizedBox(height: 8),
                    _ArabicGlyphBox(
                      text: lesson.arabicWord,
                      fontSize: 42,
                      color: SayeColors.accent,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (enabled) ...[
                SayeProgressBar(
                  label: progressLabel,
                  value: progressValue,
                  color: SayeColors.accent,
                ),
                const SizedBox(height: 12),
              ] else ...[
                Text(
                  progressLabel,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Text(
                    enabled
                        ? state == WordLessonCardState.inProgress
                              ? 'Devam Et'
                              : 'Derse Başla'
                        : 'Biraz Sonra',
                    style: TextStyle(
                      color: enabled ? SayeColors.accent : SayeColors.muted,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    enabled ? Icons.arrow_forward_rounded : Icons.lock_rounded,
                    color: enabled ? SayeColors.accent : SayeColors.muted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

double completedWordLessonProgress(
  int stepProgress,
  WordLessonCardState state,
) {
  if (state == WordLessonCardState.completed) return 1;
  if (stepProgress <= 0) return 0;
  return (stepProgress / wordLessonStepCount).clamp(0, 1).toDouble();
}

void showWordLessonFlow(
  BuildContext context,
  WordLessonItem lesson, {
  required ValueChanged<String> onComplete,
  required void Function(String lessonId, int step) onProgress,
  WordLessonItem? nextLesson,
  ValueChanged<WordLessonItem>? onOpenLesson,
}) {
  showDialog<void>(
    context: context,
    builder: (context) => _WordLessonFlowDialog(
      lesson: lesson,
      onComplete: onComplete,
      onProgress: onProgress,
      nextLesson: nextLesson,
      onOpenLesson: onOpenLesson,
    ),
  );
}

class _WordLessonFlowDialog extends StatefulWidget {
  const _WordLessonFlowDialog({
    required this.lesson,
    required this.onComplete,
    required this.onProgress,
    this.nextLesson,
    this.onOpenLesson,
  });

  final WordLessonItem lesson;
  final ValueChanged<String> onComplete;
  final void Function(String lessonId, int step) onProgress;
  final WordLessonItem? nextLesson;
  final ValueChanged<WordLessonItem>? onOpenLesson;

  @override
  State<_WordLessonFlowDialog> createState() => _WordLessonFlowDialogState();
}

class _WordLessonFlowDialogState extends State<_WordLessonFlowDialog> {
  int activeStep = 0;
  late final AudioPlayer _audioPlayer;
  bool _audioBusy = false;
  bool _completedReported = false;
  String? _activeAudioId;
  int _playSession = 0;
  int? _selectedQuizIndex;
  bool? _quizSuccess;
  final List<int> _selectedOrderIndices = <int>[];
  bool? _orderSuccess;

  WordLessonItem get lesson => widget.lesson;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _audioPlayer.setReleaseMode(ReleaseMode.stop);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _reportProgress();
    });
  }

  @override
  void dispose() {
    _playSession++;
    unawaited(_audioPlayer.stop());
    _audioPlayer.dispose();
    super.dispose();
  }

  void _reportProgress() {
    widget.onProgress(lesson.id, activeStep + 1);
  }

  void _markCompletedOnce() {
    if (_completedReported) return;
    _completedReported = true;
    widget.onComplete(lesson.id);
    widget.onProgress(lesson.id, wordLessonStepCount);
  }

  Future<void> _playWord(String audioId) async {
    final session = ++_playSession;
    try {
      setState(() {
        _audioBusy = true;
        _activeAudioId = audioId;
      });
      await _audioPlayer.stop();
      for (final unit in lesson.audioUnits) {
        if (!mounted || session != _playSession) return;
        final completer = Completer<void>();
        late final StreamSubscription<void> sub;
        sub = _audioPlayer.onPlayerComplete.listen((_) {
          if (!completer.isCompleted) completer.complete();
        });
        await _audioPlayer.play(AssetSource(joiningAudioAsset(unit)));
        await completer.future.timeout(
          const Duration(seconds: 5),
          onTimeout: () {},
        );
        await sub.cancel();
        await Future<void>.delayed(const Duration(milliseconds: 180));
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ses şu an çalınamadı.')));
    } finally {
      if (mounted && session == _playSession) {
        setState(() {
          _audioBusy = false;
          _activeAudioId = null;
        });
      }
    }
  }

  void _answerQuiz(int index) {
    setState(() {
      _selectedQuizIndex = index;
      _quizSuccess = index == lesson.correctOptionIndex;
    });
  }

  void _toggleOrderChoice(int index) {
    if (_selectedOrderIndices.contains(index)) return;
    setState(() {
      _selectedOrderIndices.add(index);
      if (_selectedOrderIndices.length == lesson.orderParts.length) {
        final built = [
          for (final selectedIndex in _selectedOrderIndices)
            lesson.shuffledOrderParts[selectedIndex],
        ];
        _orderSuccess = _sameStringOrder(built, lesson.orderParts);
      }
    });
  }

  void _resetOrder() {
    setState(() {
      _selectedOrderIndices.clear();
      _orderSuccess = null;
    });
  }

  void next() {
    if (activeStep >= wordLessonStepCount - 1) return;
    if (activeStep == wordLessonStepCount - 2) {
      _markCompletedOnce();
    }
    setState(() => activeStep++);
    _reportProgress();
  }

  void back() {
    if (activeStep == 0) return;
    setState(() => activeStep--);
    _reportProgress();
  }

  void _openNextLesson() {
    final nextLesson = widget.nextLesson;
    final onOpenLesson = widget.onOpenLesson;
    Navigator.of(context).pop();
    if (nextLesson == null || onOpenLesson == null) return;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => onOpenLesson(nextLesson),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showFooter = activeStep < wordLessonStepCount - 1;
    return Dialog.fullscreen(
      backgroundColor: SayeColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: SayeProgressBar(
                      label:
                          '${activeStep + 1}. Adım: ${_wordStepTitle(activeStep, lesson)}',
                      value: (activeStep + 1) / wordLessonStepCount,
                      color: SayeColors.accent,
                    ),
                  ),
                  const SizedBox(width: 18),
                  MiniBadge(
                    '${activeStep + 1}/$wordLessonStepCount',
                    color: SayeColors.accent,
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 860),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _stepContent(),
                      ),
                    ),
                  ),
                ),
              ),
              if (showFooter)
                FlowFooter(
                  backEnabled: activeStep > 0,
                  onBack: back,
                  nextLabel: activeStep == wordLessonStepCount - 2
                      ? 'Tamamlama Ekranına Geç'
                      : 'Sıradaki Adım',
                  nextIcon: activeStep == wordLessonStepCount - 2
                      ? Icons.check_rounded
                      : Icons.arrow_forward_rounded,
                  color: SayeColors.accent,
                  onNext: next,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    return switch (activeStep) {
      0 => _introStep(),
      1 => _seeWordStep(),
      2 => _listenStep(),
      3 => _imageStep(),
      4 => _quizStep(),
      5 => _orderStep(),
      6 => _completionStep(),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _introStep() {
    return SoundLessonStepView(
      key: const ValueKey('word-intro-step'),
      title: 'Bugün Ne Okuyacağız?',
      description: lesson.introText,
      child: SayeCard(
        color: Colors.white,
        borderColor: SayeColors.clay,
        child: Column(
          children: [
            MiniBadge(
              lesson.meaningLabelTr,
              color: SayeColors.accent,
              solid: true,
            ),
            const SizedBox(height: 16),
            _ArabicGlyphBox(
              text: lesson.arabicWord,
              fontSize: 102,
              color: SayeColors.accent,
            ),
            const SizedBox(height: 12),
            Text(
              lesson.description,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w700,
                height: 1.42,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _seeWordStep() {
    return SoundLessonStepView(
      key: const ValueKey('word-see-step'),
      title: 'Kelimeyi Gör',
      description: 'Bu küçük kelimeye birlikte bakalım.',
      child: SayeCard(
        color: Colors.white,
        borderColor: SayeColors.clay,
        child: Column(
          children: [
            MiniBadge(lesson.meaningLabelTr, color: SayeColors.primary),
            const SizedBox(height: 18),
            _ArabicGlyphBox(
              text: lesson.arabicWord,
              fontSize: 112,
              color: SayeColors.text,
            ),
          ],
        ),
      ),
    );
  }

  Widget _listenStep() {
    final active = _audioBusy && _activeAudioId == '${lesson.id}-listen';
    return SoundLessonStepView(
      key: const ValueKey('word-listen-step'),
      title: 'Dinle',
      description: 'Şimdi bu kelimeyi dinleyelim.',
      child: Column(
        children: [
          SayeCard(
            color: Colors.white,
            borderColor: SayeColors.clay,
            child: _ArabicGlyphBox(
              text: lesson.arabicWord,
              fontSize: 112,
              color: SayeColors.accent,
            ),
          ),
          const SizedBox(height: 18),
          SayeButton(
            label: active ? 'Çalıyor' : 'Dinle',
            icon: active ? Icons.volume_up_rounded : Icons.play_arrow_rounded,
            color: SayeColors.accent,
            large: true,
            onTap: () => _playWord('${lesson.id}-listen'),
          ),
        ],
      ),
    );
  }

  Widget _imageStep() {
    return SoundLessonStepView(
      key: const ValueKey('word-image-step'),
      title: 'Görseli Keşfet',
      description: lesson.imagePrompt,
      child: _WordImageCard(lesson: lesson),
    );
  }

  Widget _quizStep() {
    return SoundLessonStepView(
      key: const ValueKey('word-quiz-step'),
      title: 'Mini Oyun',
      description: lesson.quizPrompt,
      child: Column(
        children: [
          for (final entry in lesson.quizOptions.asMap().entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: WordOptionCard(
                option: entry.value,
                selected: _selectedQuizIndex == entry.key,
                correct:
                    _quizSuccess == true &&
                    entry.key == lesson.correctOptionIndex,
                wrong: _quizSuccess == false && _selectedQuizIndex == entry.key,
                onTap: () => _answerQuiz(entry.key),
              ),
            ),
          if (_quizSuccess != null) ...[
            const SizedBox(height: 8),
            Text(
              _quizSuccess!
                  ? 'Harika, doğru kelimeyi buldun.'
                  : 'Bir daha dinleyelim.',
              style: TextStyle(
                color: _quizSuccess!
                    ? SayeColors.accent
                    : SayeColors.terracotta,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _orderStep() {
    final selectedParts = [
      for (final index in _selectedOrderIndices)
        lesson.shuffledOrderParts[index],
    ];
    return SoundLessonStepView(
      key: const ValueKey('word-order-step'),
      title: 'Harfleri Sıraya Koy',
      description: lesson.orderPrompt,
      child: Column(
        children: [
          SayeCard(
            color: Colors.white,
            borderColor: SayeColors.clay,
            child: Column(
              children: [
                _WordOrderStrip(
                  parts: selectedParts,
                  expectedCount: lesson.orderParts.length,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final entry
                        in lesson.shuffledOrderParts.asMap().entries)
                      _WordOrderChip(
                        label: entry.value,
                        selected: _selectedOrderIndices.contains(entry.key),
                        onTap: () => _toggleOrderChoice(entry.key),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    SayeButton(
                      label: 'Sıfırla',
                      icon: Icons.refresh_rounded,
                      color: Colors.white,
                      textColor: SayeColors.text,
                      borderColor: SayeColors.clay,
                      onTap: _resetOrder,
                    ),
                    if (_orderSuccess != null)
                      MiniBadge(
                        _orderSuccess!
                            ? 'Doğru sırayı buldun.'
                            : 'Şimdi birlikte bakalım.',
                        color: _orderSuccess!
                            ? SayeColors.accent
                            : SayeColors.terracotta,
                        solid: _orderSuccess!,
                      ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SayeButton(
            label: 'Bir Kez Daha Dinle',
            icon: Icons.replay_rounded,
            color: SayeColors.accent.withValues(alpha: .12),
            textColor: SayeColors.accent,
            borderColor: SayeColors.accent.withValues(alpha: .18),
            onTap: () => _playWord('${lesson.id}-repeat'),
          ),
        ],
      ),
    );
  }

  Widget _completionStep() {
    return SoundLessonStepView(
      key: const ValueKey('word-complete-step'),
      title: 'Harika',
      description: lesson.completionText,
      child: Column(
        children: [
          SayeCard(
            color: SayeColors.accent.withValues(alpha: .08),
            borderColor: SayeColors.accent.withValues(alpha: .18),
            child: Row(
              children: [
                const CircleBadge(
                  icon: Icons.workspace_premium_rounded,
                  color: SayeColors.accent,
                  size: 56,
                  white: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lesson.completionText,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        lesson.repeatPrompt,
                        style: const TextStyle(
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              if (widget.nextLesson != null)
                SayeButton(
                  label: 'Sonraki Kelime',
                  icon: Icons.arrow_forward_rounded,
                  color: SayeColors.accent,
                  large: true,
                  onTap: _openNextLesson,
                ),
              SayeButton(
                label: 'Bahçeye Dön',
                icon: Icons.grid_view_rounded,
                color: Colors.white,
                textColor: SayeColors.text,
                borderColor: SayeColors.clay,
                large: true,
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

bool _sameStringOrder(List<String> left, List<String> right) {
  if (left.length != right.length) return false;
  for (var i = 0; i < left.length; i++) {
    if (left[i] != right[i]) return false;
  }
  return true;
}

String _wordStepTitle(int step, WordLessonItem lesson) {
  return switch (step) {
    0 => 'Bugün Ne Okuyacağız?',
    1 => 'Kelimeyi Gör',
    2 => 'Dinle',
    3 => 'Görseli Keşfet',
    4 => 'Mini Oyun',
    5 => 'Harfleri Sıraya Koy',
    6 => '${lesson.meaningLabelTr} Tamamlandı',
    _ => '',
  };
}

class _WordImageCard extends StatelessWidget {
  const _WordImageCard({required this.lesson});

  final WordLessonItem lesson;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      color: Colors.white,
      borderColor: SayeColors.clay,
      child: Row(
        children: [
          CircleBadge(
            icon: lesson.icon,
            color: SayeColors.accent,
            size: 74,
            square: true,
            white: true,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MiniBadge(lesson.meaningLabelTr, color: SayeColors.accent),
                const SizedBox(height: 10),
                _ArabicGlyphBox(
                  text: lesson.arabicWord,
                  fontSize: 68,
                  color: SayeColors.text,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class WordOptionCard extends StatelessWidget {
  const WordOptionCard({
    super.key,
    required this.option,
    required this.selected,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });

  final String option;
  final bool selected;
  final bool correct;
  final bool wrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = correct
        ? SayeColors.accent
        : wrong
        ? SayeColors.terracotta
        : selected
        ? SayeColors.primary
        : SayeColors.clay;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: SayeCard(
        color: correct
            ? SayeColors.accent.withValues(alpha: .08)
            : wrong
            ? SayeColors.terracotta.withValues(alpha: .08)
            : Colors.white,
        borderColor: borderColor,
        child: Row(
          children: [
            Expanded(
              child: _ArabicGlyphBox(
                text: option,
                fontSize: 54,
                color: SayeColors.accent,
              ),
            ),
            if (correct)
              const Icon(Icons.check_circle_rounded, color: SayeColors.accent)
            else if (wrong)
              const Icon(Icons.refresh_rounded, color: SayeColors.terracotta),
          ],
        ),
      ),
    );
  }
}

class _WordOrderChip extends StatelessWidget {
  const _WordOrderChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: selected ? null : onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: 68,
        height: 68,
        decoration: BoxDecoration(
          color: selected
              ? SayeColors.clay.withValues(alpha: .7)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? SayeColors.clay
                : SayeColors.accent.withValues(alpha: .22),
          ),
        ),
        child: Center(
          child: _ArabicGlyphBox(
            text: label,
            fontSize: 40,
            color: selected ? SayeColors.muted : SayeColors.accent,
          ),
        ),
      ),
    );
  }
}

class _WordOrderStrip extends StatelessWidget {
  const _WordOrderStrip({required this.parts, required this.expectedCount});

  final List<String> parts;
  final int expectedCount;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      alignment: WrapAlignment.center,
      children: [
        for (var i = 0; i < expectedCount; i++)
          Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              color: i < parts.length ? Colors.white : SayeColors.sand,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: SayeColors.clay),
            ),
            child: i < parts.length
                ? Center(
                    child: _ArabicGlyphBox(
                      text: parts[i],
                      fontSize: 42,
                      color: SayeColors.accent,
                    ),
                  )
                : const Icon(Icons.more_horiz_rounded, color: SayeColors.muted),
          ),
      ],
    );
  }
}

class LetterFormsGardenPage extends StatelessWidget {
  const LetterFormsGardenPage({
    super.key,
    required this.completedLetterCount,
    required this.completedSoundLessonCount,
    required this.completedLessonIds,
    required this.lessonProgressById,
    required this.onOpenLesson,
  });

  final int completedLetterCount;
  final int completedSoundLessonCount;
  final Set<String> completedLessonIds;
  final Map<String, int> lessonProgressById;
  final ValueChanged<LetterFormLessonItem> onOpenLesson;

  bool get _isUnlocked =>
      completedLetterCount >= letterFormsGardenLetterThreshold &&
      completedSoundLessonCount >= letterFormsGardenSoundThreshold;

  LetterFormLessonCardState _cardStateFor(
    int index,
    LetterFormLessonItem lesson,
  ) {
    if (completedLessonIds.contains(lesson.id)) {
      return LetterFormLessonCardState.completed;
    }
    final progress = lessonProgressById[lesson.id] ?? 0;
    if (progress > 0) return LetterFormLessonCardState.inProgress;
    if (index < letterFormsGardenAlwaysOpenCount) {
      return index == completedLessonIds.length
          ? LetterFormLessonCardState.next
          : LetterFormLessonCardState.open;
    }
    if (!_isUnlocked) return LetterFormLessonCardState.locked;
    final previewLimit = (completedLessonIds.length + 2).clamp(
      letterFormsGardenAlwaysOpenCount,
      letterFormLessons.length,
    );
    if (index == completedLessonIds.length) {
      return LetterFormLessonCardState.next;
    }
    if (index < previewLimit) return LetterFormLessonCardState.open;
    return LetterFormLessonCardState.locked;
  }

  @override
  Widget build(BuildContext context) {
    final progress = letterFormLessons.isEmpty
        ? 0.0
        : completedLessonIds.length / letterFormLessons.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(child: PageTitle('Harf Halleri Bahçesi')),
            MiniBadge(
              _isUnlocked ? 'Açık' : 'Hazırlık',
              color: SayeColors.accent,
            ),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Harflerin başta, ortada ve sonda nasıl göründüğünü keşfet.',
          style: TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .45),
          borderColor: SayeColors.clay,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SayeProgressBar(
                label:
                    '${completedLessonIds.length}/${letterFormLessons.length} ders tamamlandı',
                value: progress.clamp(0, 1),
                color: SayeColors.accent,
              ),
              const SizedBox(height: 12),
              Text(
                _isUnlocked
                    ? 'Bu bahçede harflerin tek başına, başta, ortada ve sonda nasıl göründüğünü sakin sakin keşfedeceğiz.'
                    : 'Önce birkaç harf ve sesi birlikte öğrenelim. Sonra harflerin farklı görünümlerine geçeceğiz.',
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w700,
                  height: 1.42,
                ),
              ),
              if (!_isUnlocked) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    MiniBadge(
                      '$completedLetterCount/$letterFormsGardenLetterThreshold harf tamamlandı',
                      color: SayeColors.primary,
                    ),
                    MiniBadge(
                      '$completedSoundLessonCount/$letterFormsGardenSoundThreshold ses dersi tamamlandı',
                      color: SayeColors.secondary,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 980
                ? 3
                : constraints.maxWidth >= 640
                ? 2
                : 1;
            return GridView.builder(
              itemCount: letterFormLessons.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                mainAxisExtent: columns == 1 ? 314 : 346,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final lesson = letterFormLessons[index];
                return LetterFormLessonCard(
                  lesson: lesson,
                  state: _cardStateFor(index, lesson),
                  moduleUnlocked: _isUnlocked,
                  stepProgress: lessonProgressById[lesson.id] ?? 0,
                  onTap: () => onOpenLesson(lesson),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class LetterFormLessonCard extends StatelessWidget {
  const LetterFormLessonCard({
    super.key,
    required this.lesson,
    required this.state,
    required this.moduleUnlocked,
    required this.stepProgress,
    required this.onTap,
  });

  final LetterFormLessonItem lesson;
  final LetterFormLessonCardState state;
  final bool moduleUnlocked;
  final int stepProgress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = switch (state) {
      LetterFormLessonCardState.completed ||
      LetterFormLessonCardState.inProgress ||
      LetterFormLessonCardState.next ||
      LetterFormLessonCardState.open => true,
      LetterFormLessonCardState.locked => false,
    };
    final badge = switch (state) {
      LetterFormLessonCardState.completed => 'Tamamlandı',
      LetterFormLessonCardState.inProgress => 'Devam Et',
      LetterFormLessonCardState.next => 'Sıradaki',
      LetterFormLessonCardState.open => 'Açık',
      LetterFormLessonCardState.locked => 'Biraz Sonra',
    };
    final badgeColor = switch (state) {
      LetterFormLessonCardState.completed => SayeColors.accent,
      LetterFormLessonCardState.inProgress => SayeColors.primary,
      LetterFormLessonCardState.next => SayeColors.accent,
      LetterFormLessonCardState.open => SayeColors.primary,
      LetterFormLessonCardState.locked => SayeColors.muted,
    };
    final progressValue = completedLetterFormLessonProgress(
      stepProgress,
      state,
    );
    final progressLabel = switch (state) {
      LetterFormLessonCardState.completed =>
        '$letterFormLessonStepCount/$letterFormLessonStepCount adım',
      LetterFormLessonCardState.inProgress =>
        '$stepProgress/$letterFormLessonStepCount adım',
      LetterFormLessonCardState.next ||
      LetterFormLessonCardState.open => '0/$letterFormLessonStepCount adım',
      LetterFormLessonCardState.locked => 'Önce birkaç harfi keşfedelim.',
    };
    final focusLetter = letterFormByName(lesson.focusLetterName);
    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(28),
      child: SayeCard(
        color: enabled ? Colors.white : SayeColors.sand.withValues(alpha: .52),
        borderColor: enabled
            ? SayeColors.accent.withValues(alpha: .18)
            : SayeColors.clay,
        child: Opacity(
          opacity: enabled ? 1 : .9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleBadge(
                    icon: Icons.format_shapes_rounded,
                    color: SayeColors.accent,
                    size: 56,
                    square: true,
                    white: true,
                  ),
                  const Spacer(),
                  MiniBadge(
                    badge,
                    color: badgeColor,
                    solid: state == LetterFormLessonCardState.next,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                lesson.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                lesson.description,
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SayeColors.sand.withValues(alpha: .38),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: SayeColors.clay),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: _LetterFormPreviewPill(
                        label: 'Tek',
                        glyph: focusLetter.isolatedForm,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _LetterFormPreviewPill(
                        label: 'Başta',
                        glyph: letterFormDisplayInitial(focusLetter),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _LetterFormPreviewPill(
                        label: 'Ortada',
                        glyph: letterFormDisplayMedial(focusLetter),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _LetterFormPreviewPill(
                        label: 'Sonda',
                        glyph: letterFormDisplayFinal(focusLetter),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (enabled) ...[
                SayeProgressBar(
                  label: progressLabel,
                  value: progressValue,
                  color: SayeColors.accent,
                ),
                const SizedBox(height: 12),
              ] else ...[
                Text(
                  progressLabel,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Text(
                    enabled
                        ? state == LetterFormLessonCardState.inProgress
                              ? 'Devam Et'
                              : 'Keşfet'
                        : 'Biraz Sonra',
                    style: TextStyle(
                      color: enabled ? SayeColors.accent : SayeColors.muted,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    enabled ? Icons.arrow_forward_rounded : Icons.lock_rounded,
                    color: enabled ? SayeColors.accent : SayeColors.muted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

double completedLetterFormLessonProgress(
  int stepProgress,
  LetterFormLessonCardState state,
) {
  if (state == LetterFormLessonCardState.completed) return 1;
  if (stepProgress <= 0) return 0;
  return (stepProgress / letterFormLessonStepCount).clamp(0, 1).toDouble();
}

void showLetterFormLessonFlow(
  BuildContext context,
  LetterFormLessonItem lesson, {
  required ValueChanged<String> onComplete,
  required void Function(String lessonId, int step) onProgress,
  LetterFormLessonItem? nextLesson,
  ValueChanged<LetterFormLessonItem>? onOpenLesson,
}) {
  showDialog<void>(
    context: context,
    builder: (context) => _LetterFormLessonFlowDialog(
      lesson: lesson,
      onComplete: onComplete,
      onProgress: onProgress,
      nextLesson: nextLesson,
      onOpenLesson: onOpenLesson,
    ),
  );
}

class _LetterFormLessonFlowDialog extends StatefulWidget {
  const _LetterFormLessonFlowDialog({
    required this.lesson,
    required this.onComplete,
    required this.onProgress,
    this.nextLesson,
    this.onOpenLesson,
  });

  final LetterFormLessonItem lesson;
  final ValueChanged<String> onComplete;
  final void Function(String lessonId, int step) onProgress;
  final LetterFormLessonItem? nextLesson;
  final ValueChanged<LetterFormLessonItem>? onOpenLesson;

  @override
  State<_LetterFormLessonFlowDialog> createState() =>
      _LetterFormLessonFlowDialogState();
}

class _LetterFormLessonFlowDialogState
    extends State<_LetterFormLessonFlowDialog> {
  int activeStep = 0;
  bool _completedReported = false;
  int? _selectedQuizIndex;
  bool? _quizSuccess;

  LetterFormLessonItem get lesson => widget.lesson;
  LetterFormItem get focusLetter => letterFormByName(lesson.focusLetterName);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _reportProgress();
    });
  }

  void _reportProgress() {
    widget.onProgress(lesson.id, activeStep + 1);
  }

  void _markCompletedOnce() {
    if (_completedReported) return;
    _completedReported = true;
    widget.onComplete(lesson.id);
    widget.onProgress(lesson.id, letterFormLessonStepCount);
  }

  void next() {
    if (activeStep >= letterFormLessonStepCount - 1) return;
    if (activeStep == letterFormLessonStepCount - 2) {
      _markCompletedOnce();
    }
    setState(() => activeStep++);
    _reportProgress();
  }

  void back() {
    if (activeStep == 0) return;
    setState(() => activeStep--);
    _reportProgress();
  }

  void _answerQuiz(int index) {
    setState(() {
      _selectedQuizIndex = index;
      _quizSuccess = index == lesson.correctOptionIndex;
    });
  }

  void _openNextLesson() {
    final nextLesson = widget.nextLesson;
    final onOpenLesson = widget.onOpenLesson;
    Navigator.of(context).pop();
    if (nextLesson == null || onOpenLesson == null) return;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => onOpenLesson(nextLesson),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showFooter = activeStep < letterFormLessonStepCount - 1;
    return Dialog.fullscreen(
      backgroundColor: SayeColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: SayeProgressBar(
                      label:
                          '${activeStep + 1}. Adım: ${_letterFormStepTitle(activeStep)}',
                      value: (activeStep + 1) / letterFormLessonStepCount,
                      color: SayeColors.accent,
                    ),
                  ),
                  const SizedBox(width: 18),
                  MiniBadge(
                    '${activeStep + 1}/$letterFormLessonStepCount',
                    color: SayeColors.accent,
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 860),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _stepContent(),
                      ),
                    ),
                  ),
                ),
              ),
              if (showFooter)
                FlowFooter(
                  backEnabled: activeStep > 0,
                  onBack: back,
                  nextLabel: activeStep == letterFormLessonStepCount - 2
                      ? 'Tamamlama Ekranına Geç'
                      : 'Sıradaki Adım',
                  nextIcon: activeStep == letterFormLessonStepCount - 2
                      ? Icons.check_rounded
                      : Icons.arrow_forward_rounded,
                  color: SayeColors.accent,
                  onNext: next,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    return switch (activeStep) {
      0 => _introStep(),
      1 => _formStep(
        title: 'Tek Başına',
        description: 'Bu harf tek başınayken böyle görünür.',
        form: focusLetter.isolatedForm,
      ),
      2 => _formStep(
        title: 'Başta',
        description: focusLetter.joinsToNext
            ? 'Kelimenin başında böyle görünür.'
            : 'Bu harf başta da kendi halinde durur.',
        form: letterFormDisplayInitial(focusLetter),
      ),
      3 => _formStep(
        title: 'Ortada',
        description: focusLetter.joinsToNext
            ? 'Ortada iki yana bağlanabilir.'
            : 'Ortada olsa bile sonrakine bağlanmaz.',
        form: letterFormDisplayMedial(focusLetter),
      ),
      4 => _formStep(
        title: 'Sonda',
        description: 'Kelimenin sonunda böyle görünür.',
        form: letterFormDisplayFinal(focusLetter),
      ),
      5 => _quizStep(),
      6 => _completionStep(),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _introStep() {
    return SoundLessonStepView(
      key: const ValueKey('letter-form-intro-step'),
      title: 'Bu Harf: ${focusLetter.name}',
      description: lesson.introText,
      child: SayeCard(
        color: Colors.white,
        borderColor: SayeColors.clay,
        child: Column(
          children: [
            _LetterFormBigCard(
              label: focusLetter.name,
              glyph: focusLetter.baseGlyph,
              color: SayeColors.accent,
            ),
            const SizedBox(height: 16),
            Text(
              focusLetter.note,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w700,
                height: 1.42,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _formStep({
    required String title,
    required String description,
    required String form,
  }) {
    return SoundLessonStepView(
      key: ValueKey('letter-form-$title'),
      title: title,
      description: description,
      child: SayeCard(
        color: Colors.white,
        borderColor: SayeColors.clay,
        child: _LetterFormBigCard(
          label: title,
          glyph: form,
          color: SayeColors.accent,
        ),
      ),
    );
  }

  Widget _quizStep() {
    return SoundLessonStepView(
      key: const ValueKey('letter-form-quiz-step'),
      title: 'Mini Oyun',
      description: lesson.quizPrompt,
      child: Column(
        children: [
          for (final entry in lesson.quizOptions.asMap().entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: LetterFormOptionCard(
                option: entry.value,
                selected: _selectedQuizIndex == entry.key,
                correct:
                    _quizSuccess == true &&
                    entry.key == lesson.correctOptionIndex,
                wrong: _quizSuccess == false && _selectedQuizIndex == entry.key,
                onTap: () => _answerQuiz(entry.key),
              ),
            ),
          if (_quizSuccess != null) ...[
            const SizedBox(height: 8),
            Text(
              _quizSuccess!
                  ? 'Harika, doğru hali buldun.'
                  : 'Bir daha bakalım.',
              style: TextStyle(
                color: _quizSuccess!
                    ? SayeColors.accent
                    : SayeColors.terracotta,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _completionStep() {
    return SoundLessonStepView(
      key: const ValueKey('letter-form-complete-step'),
      title: 'Harika',
      description: lesson.completionText,
      child: Column(
        children: [
          SayeCard(
            color: SayeColors.accent.withValues(alpha: .08),
            borderColor: SayeColors.accent.withValues(alpha: .18),
            child: Row(
              children: [
                const CircleBadge(
                  icon: Icons.workspace_premium_rounded,
                  color: SayeColors.accent,
                  size: 56,
                  white: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lesson.completionText,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Harfin farklı yerlerde nasıl göründüğünü keşfettin.',
                        style: TextStyle(
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              if (widget.nextLesson != null)
                SayeButton(
                  label: 'Sonraki Ders',
                  icon: Icons.arrow_forward_rounded,
                  color: SayeColors.accent,
                  large: true,
                  onTap: _openNextLesson,
                ),
              SayeButton(
                label: 'Bahçeye Dön',
                icon: Icons.grid_view_rounded,
                color: Colors.white,
                textColor: SayeColors.text,
                borderColor: SayeColors.clay,
                large: true,
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _letterFormStepTitle(int step) {
  return switch (step) {
    0 => 'Tanışalım',
    1 => 'Tek Başına Hali',
    2 => 'Başta Hali',
    3 => 'Ortada Hali',
    4 => 'Sonda Hali',
    5 => 'Mini Oyun',
    6 => 'Mini Başarı',
    _ => '',
  };
}

class _LetterFormBigCard extends StatelessWidget {
  const _LetterFormBigCard({
    required this.label,
    required this.glyph,
    required this.color,
  });

  final String label;
  final String glyph;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: SayeColors.sand.withValues(alpha: .36),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: SayeColors.clay),
      ),
      child: Column(
        children: [
          MiniBadge(label, color: color, solid: true),
          const SizedBox(height: 16),
          _ArabicGlyphBox(text: glyph, fontSize: 118, color: color),
        ],
      ),
    );
  }
}

class _LetterFormPreviewPill extends StatelessWidget {
  const _LetterFormPreviewPill({required this.label, required this.glyph});

  final String label;
  final String glyph;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SayeColors.clay),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9,
              color: SayeColors.muted,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Expanded(
            child: Center(
              child: _ArabicGlyphBox(
                text: glyph,
                fontSize: 22,
                color: SayeColors.accent,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class LetterFormOptionCard extends StatelessWidget {
  const LetterFormOptionCard({
    super.key,
    required this.option,
    required this.selected,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });

  final LetterFormQuizOption option;
  final bool selected;
  final bool correct;
  final bool wrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = correct
        ? SayeColors.accent
        : wrong
        ? SayeColors.terracotta
        : selected
        ? SayeColors.primary
        : SayeColors.clay;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: SayeCard(
        color: correct
            ? SayeColors.accent.withValues(alpha: .08)
            : wrong
            ? SayeColors.terracotta.withValues(alpha: .08)
            : Colors.white,
        borderColor: borderColor,
        child: Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  _ArabicGlyphBox(
                    text: option.display,
                    fontSize: 56,
                    color: SayeColors.accent,
                  ),
                  if (option.caption != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      option.caption!,
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (correct)
              const Icon(Icons.check_circle_rounded, color: SayeColors.accent)
            else if (wrong)
              const Icon(Icons.refresh_rounded, color: SayeColors.terracotta),
          ],
        ),
      ),
    );
  }
}

class JoiningGardenPage extends StatelessWidget {
  const JoiningGardenPage({
    super.key,
    required this.completedLetterCount,
    required this.completedSoundLessonCount,
    required this.completedLetterFormLessonCount,
    required this.completedLessonIds,
    required this.lessonProgressById,
    required this.onOpenLesson,
  });

  final int completedLetterCount;
  final int completedSoundLessonCount;
  final int completedLetterFormLessonCount;
  final Set<String> completedLessonIds;
  final Map<String, int> lessonProgressById;
  final ValueChanged<JoiningLessonItem> onOpenLesson;

  bool get _isUnlocked =>
      bypassLearningLocks ||
      (completedLetterCount >= joiningGardenLetterThreshold &&
          completedSoundLessonCount >= joiningGardenSoundThreshold &&
          completedLetterFormLessonCount >= joiningGardenLetterFormThreshold);

  JoiningLessonCardState _cardStateFor(int index, JoiningLessonItem lesson) {
    if (completedLessonIds.contains(lesson.id)) {
      return JoiningLessonCardState.completed;
    }
    final progress = lessonProgressById[lesson.id] ?? 0;
    if (progress > 0) return JoiningLessonCardState.inProgress;
    if (bypassLearningLocks) {
      return index == completedLessonIds.length
          ? JoiningLessonCardState.next
          : JoiningLessonCardState.open;
    }
    if (!_isUnlocked) {
      return index == 0
          ? JoiningLessonCardState.next
          : JoiningLessonCardState.locked;
    }
    if (index < joiningGardenAlwaysOpenCount) {
      return index == completedLessonIds.length
          ? JoiningLessonCardState.next
          : JoiningLessonCardState.open;
    }
    final previewLimit = (completedLessonIds.length + 2).clamp(
      joiningGardenAlwaysOpenCount,
      joiningLessons.length,
    );
    if (index == completedLessonIds.length) return JoiningLessonCardState.next;
    if (index < previewLimit) return JoiningLessonCardState.open;
    return JoiningLessonCardState.locked;
  }

  @override
  Widget build(BuildContext context) {
    final progress = joiningLessons.isEmpty
        ? 0.0
        : completedLessonIds.length / joiningLessons.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(child: PageTitle('Birleştirme Bahçesi')),
            MiniBadge('Açık', color: SayeColors.terracotta),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          'Öğrendiğin harfleri yan yana getir ve okumaya hazırlan.',
          style: TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .45),
          borderColor: SayeColors.clay,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SayeProgressBar(
                label:
                    '${completedLessonIds.length}/${joiningLessons.length} ders tamamlandı',
                value: progress.clamp(0, 1),
                color: SayeColors.terracotta,
              ),
              const SizedBox(height: 12),
              Text(
                _isUnlocked
                    ? 'Her derste iki ya da üç küçük sesi yan yana getiriyoruz. Önce dinleyecek, sonra doğru sırayı bulacağız.'
                    : 'Önce birkaç harf ve sesi birlikte öğrenelim. Hazır olunca ilk birleştirme dersleri açılacak.',
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w700,
                  height: 1.42,
                ),
              ),
              if (!_isUnlocked && !bypassLearningLocks) ...[
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    MiniBadge(
                      '$completedLetterCount/$joiningGardenLetterThreshold harf tamamlandı',
                      color: SayeColors.accent,
                    ),
                    MiniBadge(
                      '$completedSoundLessonCount/$joiningGardenSoundThreshold ses dersi tamamlandı',
                      color: SayeColors.secondary,
                    ),
                    MiniBadge(
                      '$completedLetterFormLessonCount/$joiningGardenLetterFormThreshold harf hali dersi tamamlandı',
                      color: SayeColors.accent,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 980
                ? 3
                : constraints.maxWidth >= 640
                ? 2
                : 1;
            return GridView.builder(
              itemCount: joiningLessons.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                mainAxisExtent: columns == 1 ? 248 : 272,
              ),
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                final lesson = joiningLessons[index];
                return JoiningLessonCard(
                  lesson: lesson,
                  state: _cardStateFor(index, lesson),
                  moduleUnlocked: _isUnlocked,
                  stepProgress: lessonProgressById[lesson.id] ?? 0,
                  onTap: () => onOpenLesson(lesson),
                );
              },
            );
          },
        ),
      ],
    );
  }
}

class JoiningLessonCard extends StatelessWidget {
  const JoiningLessonCard({
    super.key,
    required this.lesson,
    required this.state,
    required this.moduleUnlocked,
    required this.stepProgress,
    required this.onTap,
  });

  final JoiningLessonItem lesson;
  final JoiningLessonCardState state;
  final bool moduleUnlocked;
  final int stepProgress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = switch (state) {
      JoiningLessonCardState.completed ||
      JoiningLessonCardState.inProgress ||
      JoiningLessonCardState.next ||
      JoiningLessonCardState.open => true,
      JoiningLessonCardState.locked => false,
    };
    final badge = switch (state) {
      JoiningLessonCardState.completed => 'Tamamlandı',
      JoiningLessonCardState.inProgress => 'Devam Et',
      JoiningLessonCardState.next => 'Sıradaki',
      JoiningLessonCardState.open => 'Açık',
      JoiningLessonCardState.locked =>
        moduleUnlocked ? 'Biraz Sonra' : 'Önce Temel Dersler',
    };
    final badgeColor = switch (state) {
      JoiningLessonCardState.completed => SayeColors.terracotta,
      JoiningLessonCardState.inProgress => SayeColors.primary,
      JoiningLessonCardState.next => SayeColors.accent,
      JoiningLessonCardState.open => SayeColors.primary,
      JoiningLessonCardState.locked => SayeColors.muted,
    };
    final progressValue = completedJoiningLessonProgress(stepProgress, state);
    final progressLabel = switch (state) {
      JoiningLessonCardState.completed =>
        '$joiningLessonStepCount/$joiningLessonStepCount adım',
      JoiningLessonCardState.inProgress =>
        '$stepProgress/$joiningLessonStepCount adım',
      JoiningLessonCardState.next ||
      JoiningLessonCardState.open => '0/$joiningLessonStepCount adım',
      JoiningLessonCardState.locked =>
        moduleUnlocked
            ? 'Önce sıradaki dersi tamamlayalım.'
            : 'Önce birkaç harf ve sesi keşfedelim.',
    };

    return InkWell(
      onTap: enabled ? onTap : null,
      borderRadius: BorderRadius.circular(28),
      child: SayeCard(
        color: enabled ? Colors.white : SayeColors.sand.withValues(alpha: .52),
        borderColor: enabled
            ? SayeColors.terracotta.withValues(alpha: .18)
            : SayeColors.clay,
        child: Opacity(
          opacity: enabled ? 1 : .9,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleBadge(
                    icon: Icons.hub_rounded,
                    color: SayeColors.terracotta,
                    size: 56,
                    square: true,
                    white: true,
                  ),
                  const Spacer(),
                  MiniBadge(
                    badge,
                    color: badgeColor,
                    solid: state == JoiningLessonCardState.next,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                lesson.title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                lesson.description,
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SayeColors.sand.withValues(alpha: .38),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: SayeColors.clay),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Küçük önizleme',
                      style: TextStyle(
                        fontSize: 10,
                        color: SayeColors.muted,
                        fontWeight: FontWeight.w900,
                        letterSpacing: .6,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      joiningPreviewLabel(lesson.previewUnits),
                      style: GoogleFonts.amiri(
                        fontSize: 28,
                        height: 1.5,
                        fontWeight: FontWeight.w700,
                        color: SayeColors.terracotta,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              if (enabled) ...[
                SayeProgressBar(
                  label: progressLabel,
                  value: progressValue,
                  color: SayeColors.terracotta,
                ),
                const SizedBox(height: 12),
              ] else ...[
                Text(
                  progressLabel,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Row(
                children: [
                  Text(
                    enabled
                        ? state == JoiningLessonCardState.inProgress
                              ? 'Devam Et'
                              : 'Derse Başla'
                        : 'Hazırlık',
                    style: TextStyle(
                      color: enabled ? SayeColors.terracotta : SayeColors.muted,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    enabled ? Icons.arrow_forward_rounded : Icons.lock_rounded,
                    color: enabled ? SayeColors.terracotta : SayeColors.muted,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

double completedJoiningLessonProgress(
  int stepProgress,
  JoiningLessonCardState state,
) {
  if (state == JoiningLessonCardState.completed) return 1;
  if (stepProgress <= 0) return 0;
  return (stepProgress / joiningLessonStepCount).clamp(0, 1).toDouble();
}

void showJoiningLessonFlow(
  BuildContext context,
  JoiningLessonItem lesson, {
  required ValueChanged<String> onComplete,
  required void Function(String lessonId, int step) onProgress,
  JoiningLessonItem? nextLesson,
  ValueChanged<JoiningLessonItem>? onOpenLesson,
}) {
  showDialog<void>(
    context: context,
    builder: (context) => _JoiningLessonFlowDialog(
      lesson: lesson,
      onComplete: onComplete,
      onProgress: onProgress,
      nextLesson: nextLesson,
      onOpenLesson: onOpenLesson,
    ),
  );
}

class _JoiningLessonFlowDialog extends StatefulWidget {
  const _JoiningLessonFlowDialog({
    required this.lesson,
    required this.onComplete,
    required this.onProgress,
    this.nextLesson,
    this.onOpenLesson,
  });

  final JoiningLessonItem lesson;
  final ValueChanged<String> onComplete;
  final void Function(String lessonId, int step) onProgress;
  final JoiningLessonItem? nextLesson;
  final ValueChanged<JoiningLessonItem>? onOpenLesson;

  @override
  State<_JoiningLessonFlowDialog> createState() =>
      _JoiningLessonFlowDialogState();
}

class _JoiningLessonFlowDialogState extends State<_JoiningLessonFlowDialog> {
  int activeStep = 0;
  late final AudioPlayer _audioPlayer;
  bool _audioBusy = false;
  String? _activeAudioId;
  int _playSession = 0;
  bool _completedReported = false;
  final List<int> _selectedMatchIndices = <int>[];
  bool? _matchSuccess;
  int? _selectedQuizIndex;
  bool? _quizSuccess;

  JoiningLessonItem get lesson => widget.lesson;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _audioPlayer.setReleaseMode(ReleaseMode.stop);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _reportProgress();
    });
  }

  @override
  void dispose() {
    _playSession++;
    unawaited(_audioPlayer.stop());
    _audioPlayer.dispose();
    super.dispose();
  }

  void _reportProgress() {
    widget.onProgress(lesson.id, activeStep + 1);
  }

  void _markCompletedOnce() {
    if (_completedReported) return;
    _completedReported = true;
    widget.onComplete(lesson.id);
    widget.onProgress(lesson.id, joiningLessonStepCount);
  }

  Future<void> _playSequence(
    List<JoiningLessonUnit> units,
    String audioId,
  ) async {
    final session = ++_playSession;
    try {
      setState(() {
        _audioBusy = true;
        _activeAudioId = audioId;
      });
      await _audioPlayer.stop();
      for (final unit in units) {
        if (!mounted || session != _playSession) return;
        final completer = Completer<void>();
        late final StreamSubscription<void> sub;
        sub = _audioPlayer.onPlayerComplete.listen((_) {
          if (!completer.isCompleted) completer.complete();
        });
        await _audioPlayer.play(AssetSource(joiningAudioAsset(unit)));
        await completer.future.timeout(
          const Duration(seconds: 5),
          onTimeout: () {},
        );
        await sub.cancel();
        await Future<void>.delayed(const Duration(milliseconds: 180));
      }
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ses şu an çalınamadı.')));
    } finally {
      if (mounted && session == _playSession) {
        setState(() {
          _audioBusy = false;
          _activeAudioId = null;
        });
      }
    }
  }

  void _toggleMatchChoice(int index) {
    if (_selectedMatchIndices.contains(index)) return;
    setState(() {
      _selectedMatchIndices.add(index);
      if (_selectedMatchIndices.length == lesson.units.length) {
        _matchSuccess = true;
        for (var i = 0; i < lesson.units.length; i++) {
          final selected = lesson.matchPool[_selectedMatchIndices[i]];
          final target = lesson.units[i];
          if (selected.letterName != target.letterName ||
              selected.markType != target.markType) {
            _matchSuccess = false;
            break;
          }
        }
      }
    });
  }

  void _resetMatch() {
    setState(() {
      _selectedMatchIndices.clear();
      _matchSuccess = null;
    });
  }

  void _answerQuiz(int index) {
    setState(() {
      _selectedQuizIndex = index;
      _quizSuccess = index == lesson.correctOptionIndex;
    });
  }

  void next() {
    if (activeStep >= joiningLessonStepCount - 1) return;
    if (activeStep == joiningLessonStepCount - 2) {
      _markCompletedOnce();
    }
    setState(() => activeStep++);
    _reportProgress();
  }

  void back() {
    if (activeStep == 0) return;
    setState(() => activeStep--);
    _reportProgress();
  }

  void _openNextLesson() {
    final nextLesson = widget.nextLesson;
    final onOpenLesson = widget.onOpenLesson;
    Navigator.of(context).pop();
    if (nextLesson == null || onOpenLesson == null) return;
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => onOpenLesson(nextLesson),
    );
  }

  @override
  Widget build(BuildContext context) {
    final showFooter = activeStep < joiningLessonStepCount - 1;
    return Dialog.fullscreen(
      backgroundColor: SayeColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: SayeProgressBar(
                      label:
                          '${activeStep + 1}. Adım: ${_joiningStepTitle(activeStep, lesson)}',
                      value: (activeStep + 1) / joiningLessonStepCount,
                      color: SayeColors.terracotta,
                    ),
                  ),
                  const SizedBox(width: 18),
                  MiniBadge(
                    '${activeStep + 1}/$joiningLessonStepCount',
                    color: SayeColors.accent,
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 880),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _stepContent(),
                      ),
                    ),
                  ),
                ),
              ),
              if (showFooter)
                FlowFooter(
                  backEnabled: activeStep > 0,
                  onBack: back,
                  nextLabel: activeStep == joiningLessonStepCount - 2
                      ? 'Tamamlama Ekranına Geç'
                      : 'Sıradaki Adım',
                  nextIcon: activeStep == joiningLessonStepCount - 2
                      ? Icons.check_rounded
                      : Icons.arrow_forward_rounded,
                  color: SayeColors.terracotta,
                  onNext: next,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    return switch (activeStep) {
      0 => _introStep(),
      1 => _singleGlyphStep(
        title: 'İlk Harfi Gör',
        description: lesson.firstStepText,
        units: [lesson.units.first],
      ),
      2 => _singleGlyphStep(
        title: 'İkinci Harfi Gör',
        description: lesson.secondStepText,
        units: lesson.units.skip(1).toList(),
      ),
      3 => _listenStep(),
      4 => _matchStep(),
      5 => _quizStep(),
      6 => _completionStep(),
      _ => const SizedBox.shrink(),
    };
  }

  Widget _introStep() {
    return SoundLessonStepView(
      key: const ValueKey('joining-intro-step'),
      title: 'Bugün Ne Yapacağız?',
      description: lesson.introText,
      child: SayeCard(
        color: Colors.white,
        borderColor: SayeColors.clay,
        child: Column(
          children: [
            _JoiningFormStage(
              units: lesson.previewUnits,
              color: SayeColors.terracotta,
              showConnector: true,
            ),
            const SizedBox(height: 16),
            const Text(
              'Şimdi bu küçük yapıyı birlikte dinleyip sıraya koyacağız.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w700,
                height: 1.42,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _singleGlyphStep({
    required String title,
    required String description,
    required List<JoiningLessonUnit> units,
  }) {
    final audioId = '$title-${lesson.id}';
    final active = _audioBusy && _activeAudioId == audioId;
    return SoundLessonStepView(
      key: ValueKey('joining-glyph-$title'),
      title: title,
      description: description,
      child: Column(
        children: [
          SayeCard(
            color: Colors.white,
            borderColor: SayeColors.clay,
            child: _JoiningFormStage(
              units: units,
              color: SayeColors.terracotta,
              showConnector: units.length > 1,
            ),
          ),
          const SizedBox(height: 18),
          SayeButton(
            label: active ? 'Çalıyor' : 'Dinle',
            icon: active ? Icons.volume_up_rounded : Icons.play_arrow_rounded,
            color: SayeColors.terracotta,
            large: true,
            onTap: () => _playSequence(units, audioId),
          ),
        ],
      ),
    );
  }

  Widget _listenStep() {
    final active = _audioBusy && _activeAudioId == '${lesson.id}-listen';
    return SoundLessonStepView(
      key: const ValueKey('joining-listen-step'),
      title: 'Birlikte Dinle',
      description: lesson.listenPrompt,
      child: SayeCard(
        color: Colors.white,
        borderColor: SayeColors.clay,
        child: Column(
          children: [
            _JoiningFormStage(
              units: lesson.units,
              color: SayeColors.terracotta,
              showConnector: true,
            ),
            const SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
              decoration: BoxDecoration(
                color: SayeColors.sand.withValues(alpha: .35),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: SayeColors.clay),
              ),
              child: Column(
                children: [
                  const Text(
                    'Birleşmiş hali',
                    style: TextStyle(
                      fontSize: 10,
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w900,
                      letterSpacing: .7,
                    ),
                  ),
                  const SizedBox(height: 10),
                  _ArabicGlyphBox(
                    text: joiningCombinedForm(lesson.units),
                    fontSize: 84,
                    color: SayeColors.terracotta,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            SayeButton(
              label: active ? 'Çalıyor' : 'Birlikte Dinle',
              icon: active ? Icons.volume_up_rounded : Icons.play_arrow_rounded,
              color: SayeColors.terracotta,
              large: true,
              onTap: () => _playSequence(lesson.units, '${lesson.id}-listen'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _matchStep() {
    final selectedUnits = [
      for (final index in _selectedMatchIndices) lesson.matchPool[index],
    ];
    return SoundLessonStepView(
      key: const ValueKey('joining-match-step'),
      title: 'Doğru Eşleştirme',
      description: lesson.matchPrompt,
      child: Column(
        children: [
          SayeCard(
            color: Colors.white,
            borderColor: SayeColors.clay,
            child: Column(
              children: [
                _JoiningSelectionStrip(
                  units: selectedUnits,
                  expectedCount: lesson.units.length,
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    for (final entry in lesson.matchPool.asMap().entries)
                      _JoinChoiceChip(
                        label: joiningUnitForm(entry.value),
                        selected: _selectedMatchIndices.contains(entry.key),
                        onTap: () => _toggleMatchChoice(entry.key),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.center,
                  children: [
                    SayeButton(
                      label: 'Sıfırla',
                      icon: Icons.refresh_rounded,
                      color: Colors.white,
                      textColor: SayeColors.text,
                      borderColor: SayeColors.clay,
                      onTap: _resetMatch,
                    ),
                    if (_matchSuccess != null)
                      MiniBadge(
                        _matchSuccess!
                            ? 'Harika, doğru sırayı buldun.'
                            : 'Bir daha bakalım.',
                        color: _matchSuccess!
                            ? SayeColors.terracotta
                            : SayeColors.accent,
                        solid: _matchSuccess!,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _quizStep() {
    return SoundLessonStepView(
      key: const ValueKey('joining-quiz-step'),
      title: 'Mini Oyun',
      description: lesson.quizPrompt,
      child: Column(
        children: [
          for (final entry in lesson.quizOptions.asMap().entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: JoiningOptionCard(
                units: entry.value,
                selected: _selectedQuizIndex == entry.key,
                correct:
                    _quizSuccess == true &&
                    entry.key == lesson.correctOptionIndex,
                wrong: _quizSuccess == false && _selectedQuizIndex == entry.key,
                onTap: () => _answerQuiz(entry.key),
              ),
            ),
          if (_quizSuccess != null) ...[
            const SizedBox(height: 8),
            Text(
              _quizSuccess!
                  ? 'Harika, doğru birleşimi buldun.'
                  : 'Bir daha bakalım.',
              style: TextStyle(
                color: _quizSuccess!
                    ? SayeColors.terracotta
                    : SayeColors.accent,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _completionStep() {
    return SoundLessonStepView(
      key: const ValueKey('joining-complete-step'),
      title: 'Harika',
      description: lesson.completionText,
      child: Column(
        children: [
          SayeCard(
            color: SayeColors.terracotta.withValues(alpha: .08),
            borderColor: SayeColors.terracotta.withValues(alpha: .18),
            child: Row(
              children: [
                const CircleBadge(
                  icon: Icons.auto_awesome_rounded,
                  color: SayeColors.terracotta,
                  size: 56,
                  white: true,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lesson.completionText,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'İki ya da üç küçük sesi yan yana getirdin.',
                        style: TextStyle(
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            alignment: WrapAlignment.center,
            children: [
              if (widget.nextLesson != null)
                SayeButton(
                  label: 'Sonraki Ders',
                  icon: Icons.arrow_forward_rounded,
                  color: SayeColors.terracotta,
                  large: true,
                  onTap: _openNextLesson,
                ),
              SayeButton(
                label: 'Bahçeye Dön',
                icon: Icons.grid_view_rounded,
                color: Colors.white,
                textColor: SayeColors.text,
                borderColor: SayeColors.clay,
                large: true,
                onTap: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String _joiningStepTitle(int step, JoiningLessonItem lesson) {
  return switch (step) {
    0 => 'Bugün Ne Yapacağız?',
    1 => 'İlk Harfi Gör',
    2 => 'İkinci Harfi Gör',
    3 => 'Birlikte Dinle',
    4 => 'Doğru Eşleştirme',
    5 => 'Mini Oyun',
    6 => '${lesson.title} Tamamlandı',
    _ => '',
  };
}

class _JoiningFormStage extends StatelessWidget {
  const _JoiningFormStage({
    required this.units,
    required this.color,
    this.showConnector = false,
  });

  final List<JoiningLessonUnit> units;
  final Color color;
  final bool showConnector;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (var i = 0; i < units.length; i++) ...[
          _JoinFormTile(text: joiningUnitForm(units[i]), color: color),
          if (showConnector && i < units.length - 1)
            Icon(Icons.add_rounded, color: SayeColors.clay, size: 24),
        ],
      ],
    );
  }
}

class _JoinFormTile extends StatelessWidget {
  const _JoinFormTile({required this.text, required this.color});

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 110,
      decoration: BoxDecoration(
        color: SayeColors.sand.withValues(alpha: .36),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: SayeColors.clay),
      ),
      child: Center(
        child: _ArabicGlyphBox(text: text, fontSize: 64, color: color),
      ),
    );
  }
}

class _JoiningSelectionStrip extends StatelessWidget {
  const _JoiningSelectionStrip({
    required this.units,
    required this.expectedCount,
  });

  final List<JoiningLessonUnit> units;
  final int expectedCount;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: SayeColors.sand.withValues(alpha: .35),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: SayeColors.clay),
      ),
      child: Wrap(
        spacing: 10,
        runSpacing: 10,
        alignment: WrapAlignment.center,
        children: [
          for (final unit in units)
            _JoinChoiceChip(
              label: joiningUnitForm(unit),
              selected: true,
              onTap: () {},
            ),
          for (var i = units.length; i < expectedCount; i++)
            const _JoinChoiceChip(label: '...', selected: false),
        ],
      ),
    );
  }
}

class _JoinChoiceChip extends StatelessWidget {
  const _JoinChoiceChip({
    required this.label,
    required this.selected,
    this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        decoration: BoxDecoration(
          color: selected
              ? SayeColors.terracotta.withValues(alpha: .14)
              : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected
                ? SayeColors.terracotta
                : SayeColors.clay.withValues(alpha: .9),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.amiri(
            fontSize: 28,
            fontWeight: FontWeight.w700,
            color: selected ? SayeColors.terracotta : SayeColors.text,
          ),
        ),
      ),
    );
  }
}

class JoiningOptionCard extends StatelessWidget {
  const JoiningOptionCard({
    super.key,
    required this.units,
    required this.selected,
    required this.correct,
    required this.wrong,
    required this.onTap,
  });

  final List<JoiningLessonUnit> units;
  final bool selected;
  final bool correct;
  final bool wrong;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = correct
        ? SayeColors.terracotta
        : wrong
        ? SayeColors.accent
        : selected
        ? SayeColors.primary
        : SayeColors.clay;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: SayeCard(
        color: correct
            ? SayeColors.terracotta.withValues(alpha: .08)
            : wrong
            ? SayeColors.accent.withValues(alpha: .08)
            : Colors.white,
        borderColor: borderColor,
        child: Row(
          children: [
            Expanded(
              child: Text(
                joiningCombinedForm(units),
                textAlign: TextAlign.center,
                style: GoogleFonts.amiri(
                  fontSize: 46,
                  height: 1.5,
                  fontWeight: FontWeight.w700,
                  color: SayeColors.terracotta,
                ),
              ),
            ),
            if (correct)
              const Icon(
                Icons.check_circle_rounded,
                color: SayeColors.terracotta,
              )
            else if (wrong)
              const Icon(Icons.refresh_rounded, color: SayeColors.accent),
          ],
        ),
      ),
    );
  }
}

class _ArabicGlyphBox extends StatelessWidget {
  const _ArabicGlyphBox({
    required this.text,
    required this.fontSize,
    this.color = SayeColors.text,
  });

  final String text;
  final double fontSize;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      clipBehavior: Clip.none,
      child: SizedBox(
        height: fontSize * 1.55,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: fontSize * .08,
              vertical: fontSize * .14,
            ),
            child: Text(
              text,
              textDirection: TextDirection.rtl,
              textAlign: TextAlign.center,
              strutStyle: StrutStyle(
                forceStrutHeight: true,
                height: 1.35,
                fontSize: fontSize,
              ),
              style: GoogleFonts.amiri(
                fontSize: fontSize,
                height: 1.35,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LettersScreen extends StatefulWidget {
  const LettersScreen({
    super.key,
    required this.completedIndices,
    required this.onLetterCompleted,
  });

  final Set<int> completedIndices;
  final ValueChanged<int> onLetterCompleted;

  @override
  State<LettersScreen> createState() => _LettersScreenState();
}

class _LettersScreenState extends State<LettersScreen> {
  int _selectedIndex = 0;

  LetterItem get _selectedLetter => letters[_selectedIndex];

  void _completeLetterFlow() {
    widget.onLetterCompleted(_selectedIndex);
    setState(() {
      if (_selectedIndex < letters.length - 1) {
        _selectedIndex += 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            Expanded(child: PageTitle('Harf Bahçesi')),
            MiniBadge('Yeni', color: SayeColors.accent),
          ],
        ),
        const SizedBox(height: 18),
        SearchBox(label: 'Bir harf arayalım...'),
        const SizedBox(height: 22),
        LetterDetail(
          letter: _selectedLetter,
          completed: widget.completedIndices.contains(_selectedIndex),
          onComplete: _completeLetterFlow,
        ),
        const SizedBox(height: 26),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 900
                ? 6
                : constraints.maxWidth >= 620
                ? 4
                : 2;
            return GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final entry in letters.asMap().entries)
                  InkWell(
                    onTap: () => setState(() => _selectedIndex = entry.key),
                    borderRadius: BorderRadius.circular(26),
                    child: LetterTile(
                      letter: entry.value,
                      selected: _selectedIndex == entry.key,
                      completed: widget.completedIndices.contains(entry.key),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class LetterTile extends StatelessWidget {
  const LetterTile({
    super.key,
    required this.letter,
    required this.selected,
    this.completed = false,
  });

  final LetterItem letter;
  final bool selected;
  final bool completed;

  @override
  Widget build(BuildContext context) {
    final locked =
        !bypassLearningLocks && !completed && letter.status == 'Kilitli';
    return SayeCard(
      color: locked ? SayeColors.sand : Colors.white,
      borderColor: selected ? SayeColors.accent : Colors.white,
      padding: const EdgeInsets.all(12),
      child: Opacity(
        opacity: locked ? .58 : 1,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              letter.char,
              style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 8),
            Text(
              letter.name.toUpperCase(),
              style: const TextStyle(
                fontSize: 10,
                color: SayeColors.muted,
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              completed ? 'Tamamlandı' : letter.difficultyLevel,
              style: const TextStyle(
                fontSize: 9,
                color: SayeColors.secondary,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LetterDetail extends StatelessWidget {
  const LetterDetail({
    super.key,
    required this.letter,
    this.completed = false,
    required this.onComplete,
  });

  final LetterItem letter;
  final bool completed;
  final VoidCallback onComplete;

  @override
  Widget build(BuildContext context) {
    final statusLabel = completed ? 'Tamamlandı' : letter.status;
    return SayeCard(
      borderColor: SayeColors.clay,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final row = constraints.maxWidth >= 720;
          final glyph = Container(
            width: 132,
            height: 132,
            decoration: BoxDecoration(
              color: SayeColors.sand,
              borderRadius: BorderRadius.circular(32),
              border: Border.all(
                color: SayeColors.accent.withValues(alpha: .15),
              ),
            ),
            child: Center(
              child: Text(
                letter.char,
                style: const TextStyle(
                  fontSize: 88,
                  color: SayeColors.accent,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          );
          final details = Expanded(
            flex: row ? 1 : 0,
            child: Column(
              crossAxisAlignment: row
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 10,
                  runSpacing: 8,
                  children: [
                    Text(
                      '${letter.name} Harfi',
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    MiniBadge(
                      statusLabel,
                      color: statusLabel == 'Kilitli'
                          ? SayeColors.muted
                          : SayeColors.accent,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    InfoPill(
                      icon: Icons.auto_awesome_rounded,
                      label: 'Örnek: ${letter.example}',
                      color: SayeColors.accent,
                    ),
                    InfoPill(
                      icon: Icons.favorite_rounded,
                      label: letter.valueConnection,
                      color: SayeColors.secondary,
                    ),
                    InfoPill(
                      icon: Icons.info_rounded,
                      label: letter.difficultyLevel,
                      color: SayeColors.primary,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                SayeProgressBar(
                  value: completed || letter.status == 'Tamamlandı' ? 1 : .45,
                  color: SayeColors.secondary,
                ),
                const SizedBox(height: 18),
                Text(
                  '"${letter.introVoice}"',
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontSize: 16,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    SayeButton(
                      label: 'Keşfe Başla',
                      icon: Icons.play_arrow_rounded,
                      color: SayeColors.secondary,
                      onTap: () => showLetterFlow(
                        context,
                        letter,
                        onComplete: onComplete,
                      ),
                    ),
                    SayeButton(
                      label: letter.strokeDirection,
                      icon: Icons.touch_app_rounded,
                      color: SayeColors.sand,
                      textColor: SayeColors.text,
                      borderColor: SayeColors.clay,
                      onTap: null,
                    ),
                  ],
                ),
              ],
            ),
          );
          return row
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [glyph, const SizedBox(width: 26), details],
                )
              : Column(children: [glyph, const SizedBox(height: 18), details]);
        },
      ),
    );
  }
}

void showLetterFlow(
  BuildContext context,
  LetterItem letter, {
  required VoidCallback onComplete,
}) {
  showDialog<void>(
    context: context,
    builder: (context) =>
        _LetterFlowDialog(letter: letter, onComplete: onComplete),
  );
}

class _LetterFlowDialog extends StatefulWidget {
  const _LetterFlowDialog({required this.letter, required this.onComplete});

  final LetterItem letter;
  final VoidCallback onComplete;

  @override
  State<_LetterFlowDialog> createState() => _LetterFlowDialogState();
}

class _LetterFlowDialogState extends State<_LetterFlowDialog> {
  int activeStep = 1;
  int audioPlayed = 0;
  late final AudioPlayer _audioPlayer;
  bool _isLetterSoundLoading = false;
  bool _isPlayingLetterSound = false;
  List<List<Offset>> drawingStrokes = [];

  LetterItem get letter => widget.letter;

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    _audioPlayer.onPlayerComplete.listen((_) {
      if (mounted) {
        setState(() => _isPlayingLetterSound = false);
      }
    });
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  void next() {
    if (activeStep == 5) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => activeStep++);
  }

  void back() {
    if (activeStep == 1) return;
    setState(() => activeStep--);
  }

  void clearDrawing() {
    setState(() => drawingStrokes = []);
  }

  Future<void> _playLetterSound() async {
    final assetPath = 'audio/letters/btn_${letter.soundNumber}.mp3';
    setState(() {
      _isLetterSoundLoading = true;
      _isPlayingLetterSound = true;
    });

    try {
      await _audioPlayer.stop();
      await _audioPlayer.play(AssetSource(assetPath));
      if (mounted) {
        setState(() => audioPlayed++);
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _isPlayingLetterSound = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Harf sesi şu an çalınamadı.')),
      );
    } finally {
      if (mounted) {
        setState(() => _isLetterSoundLoading = false);
      }
    }
  }

  void _finishLetterFlow() {
    widget.onComplete();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: SayeColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: SayeProgressBar(
                      label:
                          '$activeStep. Adım: ${_letterStepTitle(activeStep)}',
                      value: activeStep / 5,
                      color: SayeColors.secondary,
                    ),
                  ),
                  const SizedBox(width: 18),
                  MiniBadge('$activeStep/5', color: SayeColors.accent),
                ],
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    physics: activeStep == 5
                        ? const NeverScrollableScrollPhysics()
                        : const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _stepContent(),
                      ),
                    ),
                  ),
                ),
              ),
              FlowFooter(
                backEnabled: activeStep > 1,
                onBack: back,
                nextLabel: activeStep == 5
                    ? 'Tebrikler, Bitir!'
                    : 'Sıradaki Adım',
                nextIcon: activeStep == 5
                    ? Icons.check_rounded
                    : Icons.arrow_forward_rounded,
                color: SayeColors.primary,
                onNext: activeStep == 5 ? _finishLetterFlow : next,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    return switch (activeStep) {
      1 => _recognizeStep(),
      2 => _soundStep(),
      3 => _exampleStep(),
      4 => _rhymeStep(),
      5 => _writingStep(),
      _ => _recognizeStep(),
    };
  }

  Widget _recognizeStep() {
    return Column(
      key: const ValueKey('recognize'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          letter.char,
          style: const TextStyle(
            fontSize: 190,
            color: SayeColors.primary,
            fontWeight: FontWeight.w900,
            height: .95,
          ),
        ),
        Text(
          'Bu Harf: ${letter.name}',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 36, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .45),
          child: Text(
            '"${letter.introVoice}"',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SayeColors.muted,
              fontSize: 18,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 12,
          runSpacing: 12,
          children: [
            InfoPill(
              icon: Icons.school_rounded,
              label: letter.learningGoal,
              color: SayeColors.secondary,
            ),
            InfoPill(
              icon: Icons.touch_app_rounded,
              label: letter.motorFocus,
              color: SayeColors.accent,
            ),
          ],
        ),
      ],
    );
  }

  Widget _soundStep() {
    return Column(
      key: const ValueKey('sound'),
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            const CircleBadge(
              icon: Icons.volume_up_rounded,
              color: SayeColors.secondary,
              size: 170,
              white: true,
            ),
            if (audioPlayed > 0)
              Positioned(
                right: -2,
                top: -2,
                child: CircleAvatar(
                  backgroundColor: SayeColors.secondary,
                  child: Text(
                    '$audioPlayed',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 30),
        const Text(
          'Sesi Dinle ve Tekrar Et',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 31, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 14),
        InfoPill(
          icon: Icons.hearing_rounded,
          label: letter.learningGoal,
          color: SayeColors.secondary,
        ),
        const SizedBox(height: 28),
        SayeButton(
          label: _isLetterSoundLoading
              ? 'Yükleniyor'
              : _isPlayingLetterSound
              ? 'Çalıyor'
              : 'Dinle',
          icon: _isLetterSoundLoading
              ? Icons.hourglass_top_rounded
              : _isPlayingLetterSound
              ? Icons.volume_up_rounded
              : Icons.play_arrow_rounded,
          color: SayeColors.secondary,
          large: true,
          onTap: _isLetterSoundLoading ? null : _playLetterSound,
        ),
      ],
    );
  }

  Widget _exampleStep() {
    final visualCard = Container(
      width: 240,
      height: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(44),
        border: Border.all(color: SayeColors.clay, width: 4),
        boxShadow: softShadow(),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (letter.exampleImageAsset != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 58),
              child: SvgPicture.asset(
                letter.exampleImageAsset!,
                fit: BoxFit.contain,
              ),
            )
          else
            Icon(
              _exampleIcon(letter.example),
              size: 104,
              color: SayeColors.terracotta,
            ),
          Positioned(
            bottom: 18,
            child: MiniBadge(
              letter.example,
              color: SayeColors.accent,
              solid: true,
            ),
          ),
        ],
      ),
    );

    final explanationCard = SayeCard(
      color: SayeColors.sand.withValues(alpha: .32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Overline('Tekerleme'),
          const SizedBox(height: 8),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .7),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: SayeColors.clay.withValues(alpha: .6)),
            ),
            child: Column(
              children: [
                for (final entry in letter.rhyme.asMap().entries)
                  Padding(
                    padding: EdgeInsets.only(
                      bottom: entry.key == letter.rhyme.length - 1 ? 0 : 8,
                    ),
                    child: Text(
                      entry.value,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 17,
                        height: 1.4,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          const Overline('Not'),
          const SizedBox(height: 8),
          Text(
            letter.pronunciationNote,
            style: const TextStyle(
              color: SayeColors.muted,
              fontSize: 15,
              fontWeight: FontWeight.w700,
              height: 1.35,
            ),
          ),
        ],
      ),
    );

    return LayoutBuilder(
      key: const ValueKey('example'),
      builder: (context, constraints) {
        final isWide = constraints.maxWidth >= 640;
        final leftContent = Column(
          mainAxisSize: MainAxisSize.min,
          children: [visualCard, const SizedBox(height: 18), explanationCard],
        );
        final vowelContent = VowelExamplesCard(letter: letter);

        if (!isWide) {
          return Column(
            children: [leftContent, const SizedBox(height: 18), vowelContent],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(width: 300, child: leftContent),
            const SizedBox(width: 24),
            Expanded(child: vowelContent),
          ],
        );
      },
    );
  }

  Widget _rhymeStep() {
    return Column(
      key: const ValueKey('rhyme'),
      children: [
        const CircleBadge(
          icon: Icons.favorite_rounded,
          color: SayeColors.terracotta,
          size: 72,
          white: true,
        ),
        const SizedBox(height: 24),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .42),
          padding: const EdgeInsets.all(34),
          child: Column(
            children: [
              for (final line in letter.rhyme)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 5),
                  child: Text(
                    '"$line"',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        InfoPill(
          icon: Icons.spa_rounded,
          label: 'Duyusal Öneri: ${letter.sensoryActivity}',
          color: SayeColors.terracotta,
        ),
      ],
    );
  }

  Widget _writingStep() {
    return Column(
      key: const ValueKey('writing'),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Harfi Çizelim',
                    style: TextStyle(fontSize: 27, fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 4),
                  Overline(letter.strokeDirection),
                ],
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: clearDrawing,
              child: const InfoPill(
                icon: Icons.refresh_rounded,
                label: 'Yenile',
                color: SayeColors.accent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        LetterDrawingBoard(
          letter: letter,
          strokes: drawingStrokes,
          onChanged: (strokes) => setState(() => drawingStrokes = strokes),
        ),
        const SizedBox(height: 14),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .38),
          borderColor: SayeColors.clay,
          child: Column(
            children: [
              const Overline('Yazma Adımları'),
              const SizedBox(height: 8),
              for (final entry in letter.writingSteps.asMap().entries)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    '${entry.key + 1}. ${entry.value}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class LetterDrawingBoard extends StatelessWidget {
  const LetterDrawingBoard({
    super.key,
    required this.letter,
    required this.strokes,
    required this.onChanged,
  });

  final LetterItem letter;
  final List<List<Offset>> strokes;
  final ValueChanged<List<List<Offset>>> onChanged;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onPanStart: (details) {
        final next = strokes
            .map((stroke) => List<Offset>.from(stroke))
            .toList();
        next.add([details.localPosition]);
        onChanged(next);
      },
      onPanUpdate: (details) {
        final next = strokes
            .map((stroke) => List<Offset>.from(stroke))
            .toList();
        if (next.isEmpty) {
          next.add([details.localPosition]);
        } else {
          next.last.add(details.localPosition);
        }
        onChanged(next);
      },
      child: Container(
        height: 360,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(40),
          border: Border.all(color: SayeColors.clay, width: 2),
          boxShadow: softShadow(),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(38),
          child: CustomPaint(
            painter: LetterDrawingPainter(
              letter: letter.char,
              strokes: strokes,
            ),
            child: Center(
              child: IgnorePointer(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(
                      alpha: strokes.isEmpty ? .86 : .58,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: SayeColors.clay.withValues(alpha: .7),
                    ),
                  ),
                  child: Text(
                    strokes.isEmpty
                        ? 'Parmağınla takip et'
                        : '${strokes.length} çizgi',
                    style: const TextStyle(
                      color: SayeColors.accent,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class LetterDrawingPainter extends CustomPainter {
  const LetterDrawingPainter({required this.letter, required this.strokes});

  final String letter;
  final List<List<Offset>> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: letter,
        style: TextStyle(
          color: SayeColors.sand.withValues(alpha: .72),
          fontSize: size.height * .64,
          fontWeight: FontWeight.w900,
          height: 1,
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
    )..layout(maxWidth: size.width);
    textPainter.paint(
      canvas,
      Offset(
        (size.width - textPainter.width) / 2,
        (size.height - textPainter.height) / 2,
      ),
    );

    final guidePaint = Paint()
      ..color = SayeColors.clay.withValues(alpha: .22)
      ..strokeWidth = 1
      ..style = PaintingStyle.stroke;
    for (var x = 48.0; x < size.width; x += 48) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), guidePaint);
    }
    for (var y = 48.0; y < size.height; y += 48) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), guidePaint);
    }

    final paint = Paint()
      ..color = SayeColors.primary
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;

    for (final stroke in strokes) {
      if (stroke.length < 2) {
        if (stroke.isNotEmpty) {
          canvas.drawCircle(stroke.first, 6, paint..style = PaintingStyle.fill);
          paint.style = PaintingStyle.stroke;
        }
        continue;
      }
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (final point in stroke.skip(1)) {
        path.lineTo(point.dx, point.dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant LetterDrawingPainter oldDelegate) {
    return oldDelegate.letter != letter || oldDelegate.strokes != strokes;
  }
}

String _letterStepTitle(int step) {
  return switch (step) {
    1 => 'Harfi Tanı',
    2 => 'Sesi Dinle',
    3 => 'Örneği Keşfet',
    4 => 'Tekerleme Zamanı',
    5 => 'Yazmaya Başla',
    _ => '',
  };
}

IconData _exampleIcon(String example) {
  return switch (example) {
    'Elma' => Icons.apple_rounded,
    'Balık' => Icons.water_rounded,
    'Top' => Icons.sports_baseball_rounded,
    'Sepet' => Icons.shopping_basket_rounded,
    'Civciv' => Icons.egg_alt_rounded,
    'Hurma' => Icons.eco_rounded,
    'Hırka' => Icons.checkroom_rounded,
    'Davul' => Icons.music_note_rounded,
    'Zeytin' => Icons.spa_rounded,
    'Rüzgâr' => Icons.air_rounded,
    'Zürafa' => Icons.pets_rounded,
    'Saat' => Icons.schedule_rounded,
    'Semsiye' => Icons.umbrella_rounded,
    'Sabun' => Icons.soap_rounded,
    'Dama' => Icons.grid_4x4_rounded,
    'Tırtıl' => Icons.bug_report_rounded,
    'Zıpzıp' => Icons.toys_rounded,
    'Ayna' => Icons.crop_portrait_rounded,
    'Gayret' => Icons.fitness_center_rounded,
    'Fener' => Icons.flashlight_on_rounded,
    'Kartal' => Icons.flight_rounded,
    'Kedi' => Icons.pets_rounded,
    'Lale' => Icons.local_florist_rounded,
    'Muz' => Icons.restaurant_rounded,
    'Nar' => Icons.grain_rounded,
    'Hediye' => Icons.card_giftcard_rounded,
    'Vapur' => Icons.directions_boat_rounded,
    'Yıldız' => Icons.star_rounded,
    _ => Icons.auto_awesome_rounded,
  };
}

class VowelExamplesCard extends StatelessWidget {
  const VowelExamplesCard({super.key, required this.letter});

  final LetterItem letter;

  @override
  Widget build(BuildContext context) {
    final examples = [
      _VowelExample(mark: '\u064E', name: 'Üstün', sound: 'e / a'),
      _VowelExample(mark: '\u0650', name: 'Esre', sound: 'i'),
      _VowelExample(mark: '\u064F', name: 'Ötre', sound: 'u / ü'),
    ];

    return SayeCard(
      color: Colors.white,
      borderColor: SayeColors.clay,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Overline('Harekeli Okuma'),
          const SizedBox(height: 8),
          Text(
            '${letter.name} harfinin 3 ses örneği',
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'Üstün, esre ve ötre ile harfin sesi değişir.',
            style: TextStyle(
              color: SayeColors.muted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          for (final example in examples)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: SayeColors.sand.withValues(alpha: .42),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: SayeColors.clay.withValues(alpha: .65),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 78,
                      height: 68,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: SayeColors.accent.withValues(alpha: .22),
                        ),
                      ),
                      child: Center(
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: FittedBox(
                            fit: BoxFit.contain,
                            child: Text(
                              '${letter.char}${example.mark}',
                              maxLines: 1,
                              style: const TextStyle(
                                fontSize: 46,
                                fontWeight: FontWeight.w900,
                                color: SayeColors.text,
                                height: 1,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            example.name,
                            style: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${letter.name} + ${example.name.toLowerCase()} = ${example.sound} sesi',
                            style: const TextStyle(
                              color: SayeColors.muted,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _VowelExample {
  const _VowelExample({
    required this.mark,
    required this.name,
    required this.sound,
  });

  final String mark;
  final String name;
  final String sound;
}

class ValuesScreen extends StatelessWidget {
  const ValuesScreen({
    super.key,
    required this.completedValueNames,
    required this.onValueCompleted,
  });

  final Set<String> completedValueNames;
  final ValueChanged<String> onValueCompleted;

  @override
  Widget build(BuildContext context) {
    final featuredLesson = valueLessons.first;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PageTitle('Erdemli Yolculuk'),
                  SizedBox(height: 5),
                  Text(
                    'Güzel ahlak dünyayı güzelleştirir.',
                    style: TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            MiniBadge('12 Değer', color: SayeColors.accent),
          ],
        ),
        const SizedBox(height: 22),
        SayeCard(
          color: SayeColors.sand,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final row = constraints.maxWidth >= 720;
              final icon = const CircleBadge(
                icon: Icons.favorite_rounded,
                color: SayeColors.terracotta,
                size: 104,
                white: true,
              );
              final text = Expanded(
                flex: 1,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        MiniBadge(
                          'Özel',
                          color: SayeColors.terracotta,
                          solid: true,
                        ),
                        MiniBadge('Haftanın Odağı', color: SayeColors.accent),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      featuredLesson.name,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      featuredLesson.description,
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              );
              final play = SayeButton(
                label: '',
                icon: Icons.play_arrow_rounded,
                color: SayeColors.terracotta,
                large: true,
                onTap: () => showValueFlow(
                  context,
                  featuredLesson.item,
                  onComplete: onValueCompleted,
                ),
              );
              return row
                  ? Row(
                      children: [
                        icon,
                        const SizedBox(width: 28),
                        text,
                        const SizedBox(width: 16),
                        play,
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        icon,
                        const SizedBox(height: 20),
                        text,
                        const SizedBox(height: 20),
                        play,
                      ],
                    );
            },
          ),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 720 ? 2 : 1;
            return GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 18,
              mainAxisSpacing: 18,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: columns == 2 ? 2.25 : 2.05,
              children: [
                for (final value in values)
                  ValueCard(
                    value: value,
                    completed: completedValueNames.contains(value.name),
                    onComplete: onValueCompleted,
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class ValueCard extends StatelessWidget {
  const ValueCard({
    super.key,
    required this.value,
    required this.completed,
    required this.onComplete,
  });

  final ValueItem value;
  final bool completed;
  final ValueChanged<String> onComplete;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: value.isPremium
          ? () => showPremiumDialog(context)
          : () => showValueFlow(context, value, onComplete: onComplete),
      borderRadius: BorderRadius.circular(28),
      child: SayeCard(
        padding: EdgeInsets.zero,
        child: Opacity(
          opacity: value.isPremium ? .75 : 1,
          child: Column(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(22),
                  child: Row(
                    children: [
                      CircleBadge(
                        icon: value.isPremium
                            ? Icons.lock_rounded
                            : Icons.auto_stories_rounded,
                        color: completed || value.status == 'Devam Ediyor'
                            ? SayeColors.terracotta
                            : SayeColors.accent,
                        size: 62,
                        white: true,
                      ),
                      const SizedBox(width: 18),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    value.name,
                                    style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w900,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                MiniBadge(
                                  value.isPremium
                                      ? 'Kilitli'
                                      : completed
                                      ? 'Tamam'
                                      : '${value.scenes} Aşama',
                                  color: value.isPremium
                                      ? SayeColors.muted
                                      : completed
                                      ? SayeColors.secondary
                                      : SayeColors.accent,
                                ),
                              ],
                            ),
                            const SizedBox(height: 7),
                            Text(
                              value.isPremium
                                  ? 'Bu değeri çok yakında keşfedeceğiz!'
                                  : value.description,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: SayeColors.muted,
                                fontWeight: FontWeight.w600,
                                height: 1.35,
                              ),
                            ),
                            if (!value.isPremium) ...[
                              const SizedBox(height: 14),
                              SayeProgressBar(
                                label: 'İlerleme',
                                value: completed ? 1 : value.progress / 100,
                                color: value.name == 'Paylaşma'
                                    ? SayeColors.terracotta
                                    : SayeColors.secondary,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 13,
                ),
                decoration: BoxDecoration(
                  color: SayeColors.sand.withValues(alpha: .45),
                  border: const Border(top: BorderSide(color: SayeColors.clay)),
                ),
                child: Row(
                  children: [
                    Icon(
                      value.isPremium
                          ? Icons.lock_rounded
                          : Icons.play_arrow_rounded,
                      color: value.isPremium
                          ? SayeColors.muted
                          : SayeColors.terracotta,
                      size: 16,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      value.isPremium ? 'YAKINDA' : 'KEŞFET',
                      style: TextStyle(
                        color: value.isPremium
                            ? SayeColors.muted
                            : SayeColors.terracotta,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      completed ? 'Tamamlandı' : value.status,
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: SayeColors.clay,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void showValueFlow(
  BuildContext context,
  ValueItem value, {
  required ValueChanged<String> onComplete,
}) {
  showDialog<void>(
    context: context,
    builder: (context) =>
        _ValueFlowDialog(value: value, onComplete: onComplete),
  );
}

class _ValueFlowDialog extends StatefulWidget {
  const _ValueFlowDialog({required this.value, required this.onComplete});

  final ValueItem value;
  final ValueChanged<String> onComplete;

  @override
  State<_ValueFlowDialog> createState() => _ValueFlowDialogState();
}

class _ValueFlowDialogState extends State<_ValueFlowDialog> {
  int activeStep = 1;
  int selectedOption = -1;

  ValueItem get value => widget.value;
  ValueLessonContent get lesson => valueLessonForName(value.name);

  void next() {
    if (activeStep == 5) {
      widget.onComplete(value.name);
      Navigator.of(context).pop();
      return;
    }
    setState(() => activeStep++);
  }

  void back() {
    if (activeStep == 1) return;
    setState(() => activeStep--);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: SayeColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: SayeProgressBar(
                      label:
                          '$activeStep. Adım: ${_valueStepTitle(activeStep)}',
                      value: activeStep / 5,
                      color: SayeColors.terracotta,
                    ),
                  ),
                  const SizedBox(width: 18),
                  const MiniBadge('+10 Puan', color: SayeColors.terracotta),
                ],
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 680),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _stepContent(),
                      ),
                    ),
                  ),
                ),
              ),
              FlowFooter(
                backEnabled: activeStep > 1,
                onBack: back,
                nextLabel: activeStep == 5 ? 'Yolculuğu Tamamla!' : 'Devam Et',
                nextIcon: activeStep == 5
                    ? Icons.check_rounded
                    : Icons.arrow_forward_rounded,
                color: SayeColors.terracotta,
                onNext: next,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    return switch (activeStep) {
      1 => _definitionStep(),
      2 => _storyStep(),
      3 => _tasksStep(),
      4 => _gameStep(),
      5 => _reflectionStep(),
      _ => _definitionStep(),
    };
  }

  Widget _definitionStep() {
    return Column(
      key: const ValueKey('value-definition'),
      children: [
        const CircleBadge(
          icon: Icons.favorite_rounded,
          color: SayeColors.terracotta,
          size: 150,
          white: true,
        ),
        const SizedBox(height: 28),
        Text(
          value.name,
          style: const TextStyle(fontSize: 42, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .45),
          child: Text(
            '"${value.definition}"',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SayeColors.muted,
              fontSize: 20,
              fontStyle: FontStyle.italic,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }

  Widget _storyStep() {
    return Column(
      key: const ValueKey('value-story'),
      children: [
        const PageTitle('Mini Hikâye', center: true),
        const SizedBox(height: 18),
        SayeCard(
          color: Colors.white,
          borderColor: SayeColors.clay,
          padding: const EdgeInsets.all(34),
          child: Column(
            children: [
              const CircleBadge(
                icon: Icons.auto_stories_rounded,
                color: SayeColors.terracotta,
                size: 70,
                white: true,
              ),
              const SizedBox(height: 18),
              Text(
                lesson.story,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  height: 1.55,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _tasksStep() {
    return Column(
      key: const ValueKey('value-tasks'),
      children: [
        const PageTitle('Erdemli Görevler', center: true),
        const SizedBox(height: 18),
        for (final task in lesson.tasks.asMap().entries)
          SayeCard(
            margin: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                const CircleBadge(
                  icon: Icons.check_rounded,
                  color: SayeColors.secondary,
                  size: 44,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    task.value,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _gameStep() {
    final options = lesson.options;
    return Column(
      key: const ValueKey('value-game'),
      children: [
        Text(
          'Soru: ${lesson.question}',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 22),
        for (final option in options.asMap().entries)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(28),
              onTap: () => setState(() => selectedOption = option.key),
              child: SayeCard(
                color: selectedOption == option.key
                    ? SayeColors.terracotta.withValues(alpha: .12)
                    : Colors.white,
                borderColor: selectedOption == option.key
                    ? SayeColors.terracotta
                    : SayeColors.clay,
                child: Row(
                  children: [
                    Icon(
                      selectedOption == option.key
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: SayeColors.terracotta,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        option.value,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        if (selectedOption >= 0) ...[
          const SizedBox(height: 8),
          MiniBadge(
            options[selectedOption] == lesson.correctAnswer
                ? 'Doğru cevap'
                : 'Tekrar düşün',
            color: options[selectedOption] == lesson.correctAnswer
                ? SayeColors.secondary
                : SayeColors.terracotta,
          ),
        ],
      ],
    );
  }

  Widget _reflectionStep() {
    return Column(
      key: const ValueKey('value-reflection'),
      children: [
        const CircleBadge(
          icon: Icons.workspace_premium_rounded,
          color: SayeColors.primary,
          size: 120,
          white: true,
        ),
        const SizedBox(height: 24),
        const Text(
          'Başarı Rozeti Yakın!',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 12),
        Text(
          lesson.badgeText,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: SayeColors.muted,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 20),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .42),
          child: Column(
            children: [
              const Overline('Aile Etkinliği'),
              const SizedBox(height: 8),
              Text(
                lesson.familyActivity,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

String _valueStepTitle(int step) {
  return switch (step) {
    1 => 'Değeri Tanı',
    2 => 'Hikâyeyi Dinle',
    3 => 'Görevleri Seç',
    4 => 'Mini Oyun',
    5 => 'Rozet ve Aile Etkinliği',
    _ => '',
  };
}

void showPremiumDialog(BuildContext context) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: SayeColors.background,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: const Text(
        'Aile Paketi',
        style: TextStyle(fontWeight: FontWeight.w900),
      ),
      content: const Text(
        'Bu değeri ve diğer tüm özel içerikleri keşfetmek için aile panelinden üyeliğinizi yükseltebilirsiniz.',
        style: TextStyle(color: SayeColors.muted, fontWeight: FontWeight.w600),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Anladım'),
        ),
      ],
    ),
  );
}

class DualarScreen extends StatefulWidget {
  const DualarScreen({
    super.key,
    required this.completedDuaIds,
    required this.completedEzberIds,
    required this.onDuaCompleted,
    required this.onEzberCompleted,
  });

  final Set<String> completedDuaIds;
  final Set<String> completedEzberIds;
  final ValueChanged<String> onDuaCompleted;
  final ValueChanged<String> onEzberCompleted;

  @override
  State<DualarScreen> createState() => _DualarScreenState();
}

class _DualarScreenState extends State<DualarScreen> {
  String selectedSection = 'dualar';
  String selectedCategoryId = 'Tümü';
  String selectedEzberCategoryId = 'Tümü';

  List<DuaItem> get filteredDuas {
    if (selectedCategoryId == 'Tümü') return duas;
    return duas
        .where((dua) => dua.categoryId == selectedCategoryId)
        .toList(growable: false);
  }

  List<EzberItem> get filteredEzbers {
    if (selectedEzberCategoryId == 'Tümü') return ezbers;
    final category = ezberCategories.firstWhere(
      (entry) => entry.title == selectedEzberCategoryId,
      orElse: () => ezberCategories.first,
    );
    return ezbers
        .where((ezber) => ezber.category == category.id)
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Expanded(child: PageTitle('Dualarım')),
            MiniBadge(
              selectedSection == 'dualar'
                  ? '${duas.length} Dua'
                  : '${ezbers.length} Ezber',
              color: SayeColors.accent,
            ),
          ],
        ),
        const SizedBox(height: 6),
        const Text(
          'Günlük duaları ve ezberleri sevgiyle, küçük adımlarla öğrenelim.',
          style: TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 18),
        _DualarSectionSwitch(
          selected: selectedSection,
          onChanged: (value) => setState(() => selectedSection = value),
        ),
        const SizedBox(height: 18),
        if (selectedSection == 'dualar')
          _buildDuaContent()
        else
          _buildEzberContent(),
      ],
    );
  }

  Widget _buildDuaContent() {
    final featured = duaById(featuredDuaId);
    final featuredCategory = categoryForDua(featured);
    final categories = [
      'Tümü',
      for (final category in duaCategories) category.id,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FeaturedDuaCard(
          dua: featured,
          category: featuredCategory,
          completed: widget.completedDuaIds.contains(featured.id),
          onComplete: widget.onDuaCompleted,
        ),
        const SizedBox(height: 18),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final categoryId in categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(categoryLabel(categoryId)),
                    selected: selectedCategoryId == categoryId,
                    selectedColor: categoryColor(categoryId),
                    labelStyle: TextStyle(
                      color: selectedCategoryId == categoryId
                          ? Colors.white
                          : SayeColors.muted,
                      fontWeight: FontWeight.w900,
                    ),
                    side: const BorderSide(color: SayeColors.clay),
                    onSelected: (_) {
                      setState(() => selectedCategoryId = categoryId);
                    },
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 920
                ? 3
                : constraints.maxWidth >= 620
                ? 2
                : 1;
            return GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: columns == 1 ? 2.45 : 1.45,
              children: [
                for (final dua in filteredDuas)
                  DuaCard(
                    dua: dua,
                    category: categoryForDua(dua),
                    completed: widget.completedDuaIds.contains(dua.id),
                    onComplete: widget.onDuaCompleted,
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.secondary.withValues(alpha: .08),
          borderColor: Colors.transparent,
          child: const Row(
            children: [
              CircleBadge(
                icon: Icons.groups_rounded,
                color: SayeColors.secondary,
                size: 54,
                white: true,
              ),
              SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Her duayı kısa parçalarla okuyun; önce anlamını konuşun, sonra birlikte tekrar edin.',
                  style: TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w800,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEzberContent() {
    final categories = [
      'Tümü',
      for (final category in ezberCategories) category.title,
    ];
    final featured = ezbers.firstWhere(
      (item) => item.id == 'subhaneke',
      orElse: () => ezbers.first,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _FeaturedEzberCard(
          ezber: featured,
          category: categoryForEzber(featured),
          completed: widget.completedEzberIds.contains(featured.id),
          onComplete: widget.onEzberCompleted,
        ),
        const SizedBox(height: 18),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final category in categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedEzberCategoryId == category,
                    selectedColor: ezberFilterColor(category),
                    labelStyle: TextStyle(
                      color: selectedEzberCategoryId == category
                          ? Colors.white
                          : SayeColors.muted,
                      fontWeight: FontWeight.w900,
                    ),
                    side: const BorderSide(color: SayeColors.clay),
                    onSelected: (_) {
                      setState(() => selectedEzberCategoryId = category);
                    },
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 920
                ? 3
                : constraints.maxWidth >= 620
                ? 2
                : 1;
            return GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: columns == 1 ? 2.35 : 1.35,
              children: [
                for (final ezber in filteredEzbers)
                  EzberCard(
                    ezber: ezber,
                    category: categoryForEzber(ezber),
                    completed: widget.completedEzberIds.contains(ezber.id),
                    onComplete: widget.onEzberCompleted,
                  ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.primary.withValues(alpha: .08),
          borderColor: Colors.transparent,
          child: const Row(
            children: [
              CircleBadge(
                icon: Icons.repeat_rounded,
                color: SayeColors.primary,
                size: 54,
                white: true,
              ),
              SizedBox(width: 14),
              Expanded(
                child: Text(
                  'Ezberleri acele etmeden, kısa parçalarla ve düzenli tekrarlarla ilerletin.',
                  style: TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w800,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _DualarSectionSwitch extends StatelessWidget {
  const _DualarSectionSwitch({required this.selected, required this.onChanged});

  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final items = [
      ('dualar', Icons.volunteer_activism_rounded, 'Dualarım'),
      ('ezber', Icons.auto_stories_rounded, 'Ezberlerim'),
    ];
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: SayeColors.clay),
        boxShadow: softShadow(),
      ),
      child: Row(
        children: [
          for (final item in items)
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () => onChanged(item.$1),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 180),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 13,
                  ),
                  decoration: BoxDecoration(
                    color: selected == item.$1
                        ? SayeColors.primary
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item.$2,
                        color: selected == item.$1
                            ? Colors.white
                            : SayeColors.muted,
                        size: 19,
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          item.$3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: selected == item.$1
                                ? Colors.white
                                : SayeColors.muted,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _FeaturedDuaCard extends StatelessWidget {
  const _FeaturedDuaCard({
    required this.dua,
    required this.category,
    required this.completed,
    required this.onComplete,
  });

  final DuaItem dua;
  final DuaCategory category;
  final bool completed;
  final ValueChanged<String> onComplete;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: () => showDuaFlow(context, dua, onComplete: onComplete),
      child: SayeCard(
        color: SayeColors.sand,
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 720;
            final icon = CircleBadge(
              icon: category.icon,
              color: category.color,
              size: wide ? 104 : 78,
              white: true,
            );
            final content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    MiniBadge(
                      completed ? 'Tamamlandı' : 'Bugünün Duası',
                      color: category.color,
                      solid: true,
                    ),
                    MiniBadge(category.title, color: SayeColors.accent),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  dua.title,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  dua.shortDescription,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                _SoftInfoRow(
                  icon: Icons.schedule_rounded,
                  text: dua.whenToRead,
                  color: category.color,
                ),
              ],
            );
            if (!wide) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [icon, const SizedBox(height: 18), content],
              );
            }
            return Row(
              children: [
                icon,
                const SizedBox(width: 28),
                Expanded(child: content),
                const SizedBox(width: 16),
                SayeButton(
                  label: 'Aç',
                  icon: Icons.arrow_forward_rounded,
                  color: category.color,
                  onTap: () =>
                      showDuaFlow(context, dua, onComplete: onComplete),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class DuaCard extends StatelessWidget {
  const DuaCard({
    super.key,
    required this.dua,
    required this.category,
    required this.completed,
    required this.onComplete,
  });

  final DuaItem dua;
  final DuaCategory category;
  final bool completed;
  final ValueChanged<String> onComplete;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: () => showDuaFlow(context, dua, onComplete: onComplete),
      child: SayeCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: category.color.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(category.icon, color: category.color, size: 24),
                ),
                const Spacer(),
                MiniBadge(
                  completed ? 'Tamam' : dua.repeatCount,
                  color: category.color,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              dua.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 7),
            Text(
              dua.shortDescription,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
            const Spacer(),
            Wrap(
              spacing: 10,
              runSpacing: 6,
              children: [
                InfoTiny(icon: Icons.category_rounded, label: category.title),
                InfoTiny(icon: Icons.schedule_rounded, label: dua.whenToRead),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _FeaturedEzberCard extends StatelessWidget {
  const _FeaturedEzberCard({
    required this.ezber,
    required this.category,
    required this.completed,
    required this.onComplete,
  });

  final EzberItem ezber;
  final EzberCategory category;
  final bool completed;
  final ValueChanged<String> onComplete;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: () => showEzberFlow(context, ezber, onComplete: onComplete),
      child: SayeCard(
        color: category.color.withValues(alpha: .1),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 720;
            final icon = CircleBadge(
              icon: category.icon,
              color: category.color,
              size: wide ? 104 : 78,
              white: true,
            );
            final content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    MiniBadge(
                      completed ? 'Tamamlandı' : 'Kaldığın Yer',
                      color: category.color,
                      solid: true,
                    ),
                    MiniBadge(
                      ezberKindLabel(ezber.kind),
                      color: SayeColors.accent,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  ezber.title,
                  style: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  ezber.listSubtitle,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                _SoftInfoRow(
                  icon: Icons.timer_rounded,
                  text:
                      '${ezber.estimatedMinutes} dk, ${ezber.lineCountApprox} satır',
                  color: category.color,
                ),
              ],
            );
            if (!wide) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [icon, const SizedBox(height: 18), content],
              );
            }
            return Row(
              children: [
                icon,
                const SizedBox(width: 28),
                Expanded(child: content),
                const SizedBox(width: 16),
                SayeButton(
                  label: 'Aç',
                  icon: Icons.arrow_forward_rounded,
                  color: category.color,
                  onTap: () =>
                      showEzberFlow(context, ezber, onComplete: onComplete),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class EzberCard extends StatelessWidget {
  const EzberCard({
    super.key,
    required this.ezber,
    required this.category,
    required this.completed,
    required this.onComplete,
  });

  final EzberItem ezber;
  final EzberCategory category;
  final bool completed;
  final ValueChanged<String> onComplete;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: () => showEzberFlow(context, ezber, onComplete: onComplete),
      child: SayeCard(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: category.color.withValues(alpha: .12),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Icon(category.icon, color: category.color, size: 24),
                ),
                const Spacer(),
                MiniBadge(
                  completed ? 'Tamam' : ezberKindLabel(ezber.kind),
                  color: category.color,
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              ezber.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 7),
            Text(
              ezber.listSubtitle,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w600,
                height: 1.35,
              ),
            ),
            const Spacer(),
            SayeProgressBar(
              value: completed ? 1 : (ezber.difficulty / 5).clamp(0, 1),
              color: category.color,
              label: 'ZORLUK ${ezber.difficulty}/5',
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 6,
              children: [
                InfoTiny(
                  icon: Icons.timer_rounded,
                  label: '${ezber.estimatedMinutes} dk',
                ),
                InfoTiny(
                  icon: Icons.format_list_numbered_rounded,
                  label: '${ezber.lineCountApprox} satır',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

void showDuaFlow(
  BuildContext context,
  DuaItem dua, {
  required ValueChanged<String> onComplete,
}) {
  showDialog<void>(
    context: context,
    builder: (context) => _DuaFlowDialog(dua: dua, onComplete: onComplete),
  );
}

class _DuaFlowDialog extends StatefulWidget {
  const _DuaFlowDialog({required this.dua, required this.onComplete});

  final DuaItem dua;
  final ValueChanged<String> onComplete;

  @override
  State<_DuaFlowDialog> createState() => _DuaFlowDialogState();
}

class _DuaFlowDialogState extends State<_DuaFlowDialog> {
  int activeStep = 1;

  DuaItem get dua => widget.dua;
  DuaCategory get category => categoryForDua(dua);

  void next() {
    if (activeStep == 4) {
      widget.onComplete(dua.id);
      Navigator.of(context).pop();
      return;
    }
    setState(() => activeStep++);
  }

  void back() {
    if (activeStep == 1) return;
    setState(() => activeStep--);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: SayeColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: SayeProgressBar(
                      label: '$activeStep. Adım: ${_duaStepTitle(activeStep)}',
                      value: activeStep / 4,
                      color: category.color,
                    ),
                  ),
                  const SizedBox(width: 18),
                  MiniBadge(dua.repeatCount, color: category.color),
                ],
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _stepContent(),
                      ),
                    ),
                  ),
                ),
              ),
              FlowFooter(
                backEnabled: activeStep > 1,
                onBack: back,
                nextLabel: activeStep == 4 ? 'Duayı Tamamla' : 'Devam Et',
                nextIcon: activeStep == 4
                    ? Icons.check_rounded
                    : Icons.arrow_forward_rounded,
                color: category.color,
                onNext: next,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    return switch (activeStep) {
      1 => _coverStep(),
      2 => _arabicStep(),
      3 => _meaningStep(),
      4 => _practiceStep(),
      _ => _coverStep(),
    };
  }

  Widget _coverStep() {
    return Column(
      key: const ValueKey('dua-cover'),
      children: [
        CircleBadge(
          icon: category.icon,
          color: category.color,
          size: 146,
          white: true,
        ),
        const SizedBox(height: 24),
        Text(
          dua.title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 14),
        Text(
          dua.shortDescription,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: SayeColors.muted,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            InfoPill(
              icon: Icons.category_rounded,
              label: category.title,
              color: category.color,
            ),
            InfoPill(
              icon: Icons.repeat_rounded,
              label: dua.repeatCount,
              color: SayeColors.accent,
            ),
          ],
        ),
      ],
    );
  }

  Widget _arabicStep() {
    return Column(
      key: const ValueKey('dua-arabic'),
      children: [
        const PageTitle('Arapça Metin', center: true),
        const SizedBox(height: 18),
        SayeCard(
          color: SayeColors.sand.withValues(alpha: .74),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Text(
              dua.arabic,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 34,
                height: 1.9,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        _SoftInfoRow(
          icon: Icons.touch_app_rounded,
          text: 'Parça parça okuyup kısa tekrarlarla pekiştir.',
          color: category.color,
        ),
      ],
    );
  }

  Widget _meaningStep() {
    return Column(
      key: const ValueKey('dua-meaning'),
      children: [
        const PageTitle('Okunuşu ve Anlamı', center: true),
        const SizedBox(height: 18),
        _DuaDetailBlock(
          label: 'Okunuşu',
          color: category.color,
          child: Text(
            dua.transliteration,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: category.color,
              fontSize: 21,
              fontWeight: FontWeight.w900,
              height: 1.45,
            ),
          ),
        ),
        const SizedBox(height: 14),
        _DuaDetailBlock(
          label: 'Anlamı',
          color: SayeColors.secondary,
          child: Text(
            dua.meaning,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }

  Widget _practiceStep() {
    final related = duas
        .where((item) => dua.relatedIds.contains(item.id))
        .toList(growable: false);

    return Column(
      key: const ValueKey('dua-practice'),
      children: [
        const PageTitle('Ne Zaman Okunur?', center: true),
        const SizedBox(height: 18),
        _DuaInfoCard(
          icon: Icons.schedule_rounded,
          title: 'Zamanı',
          body: dua.whenToRead,
          color: category.color,
        ),
        const SizedBox(height: 12),
        _DuaInfoCard(
          icon: Icons.menu_book_rounded,
          title: 'Kaynağı',
          body: '${dua.source}\n${dua.sourceDetail}',
          color: SayeColors.primary,
        ),
        if (related.isNotEmpty) ...[
          const SizedBox(height: 14),
          SayeCard(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'İlgili Dualar',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    for (final item in related)
                      InkWell(
                        borderRadius: BorderRadius.circular(99),
                        onTap: () {
                          Navigator.of(context).pop();
                          showDuaFlow(
                            context,
                            item,
                            onComplete: widget.onComplete,
                          );
                        },
                        child: MiniBadge(
                          item.title,
                          color: categoryForDua(item).color,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

void showEzberFlow(
  BuildContext context,
  EzberItem ezber, {
  required ValueChanged<String> onComplete,
}) {
  showDialog<void>(
    context: context,
    builder: (context) =>
        _EzberFlowDialog(ezber: ezber, onComplete: onComplete),
  );
}

class _EzberFlowDialog extends StatefulWidget {
  const _EzberFlowDialog({required this.ezber, required this.onComplete});

  final EzberItem ezber;
  final ValueChanged<String> onComplete;

  @override
  State<_EzberFlowDialog> createState() => _EzberFlowDialogState();
}

class _EzberFlowDialogState extends State<_EzberFlowDialog> {
  int activeStep = 1;
  late final AudioPlayer _audioPlayer;
  bool _audioBusy = false;
  bool _audioPaused = false;
  bool _audioHasSequence = false;
  int _audioRepeatCount = 3;
  int _audioCurrentRound = 0;
  int _audioSessionId = 0;
  Completer<void>? _audioPlaybackCompleter;
  StreamSubscription<void>? _audioPlaybackSubscription;
  StreamSubscription<Duration>? _audioPositionSubscription;
  StreamSubscription<Duration>? _audioDurationSubscription;

  EzberItem get ezber => widget.ezber;
  EzberCategory get category => categoryForEzber(ezber);
  EzberAudioPlan get audioPlan => ezberAudioPlanFor(ezber);

  @override
  void initState() {
    super.initState();
    _audioPlayer = AudioPlayer();
    unawaited(_audioPlayer.setReleaseMode(ReleaseMode.stop));
  }

  @override
  void dispose() {
    _audioPlaybackSubscription?.cancel();
    _audioPositionSubscription?.cancel();
    _audioDurationSubscription?.cancel();
    _audioPlayer.dispose();
    super.dispose();
  }

  void next() {
    if (activeStep == 5) {
      widget.onComplete(ezber.id);
      Navigator.of(context).pop();
      return;
    }
    setState(() => activeStep++);
  }

  void back() {
    if (activeStep == 1) return;
    setState(() => activeStep--);
  }

  void _finishAudioSequence() {
    if (!mounted) return;
    setState(() {
      _audioBusy = false;
      _audioPaused = false;
      _audioHasSequence = false;
      _audioCurrentRound = 0;
    });
  }

  Future<void> _stopAudioSequence() async {
    _audioSessionId += 1;
    await _audioPlaybackSubscription?.cancel();
    await _audioPositionSubscription?.cancel();
    await _audioDurationSubscription?.cancel();
    _audioPlaybackSubscription = null;
    _audioPositionSubscription = null;
    _audioDurationSubscription = null;
    if (_audioPlaybackCompleter != null &&
        !_audioPlaybackCompleter!.isCompleted) {
      _audioPlaybackCompleter!.complete();
    }
    _audioPlaybackCompleter = null;
    await _audioPlayer.stop();
    _finishAudioSequence();
  }

  Future<void> _playAudioRef(String ref) async {
    if (ref.startsWith('asset:')) {
      final rawPath = ref.substring(6);
      final assetCandidates = <String>{
        rawPath,
        if (!rawPath.startsWith('assets/')) 'assets/$rawPath',
      };
      Object? lastError;
      for (final assetPath in assetCandidates) {
        try {
          await _audioPlayer.play(AssetSource(assetPath));
          return;
        } catch (error) {
          lastError = error;
        }
      }
      throw lastError ?? StateError('Asset oynatilamadi: $rawPath');
    }
    await _audioPlayer.play(UrlSource(ref));
  }

  Future<bool> _playCurrentAudioSegment(int segmentIndex) async {
    final candidates = <String>[
      audioPlan.primaryUrls[segmentIndex],
      if (segmentIndex < audioPlan.secondaryUrls.length)
        audioPlan.secondaryUrls[segmentIndex],
      if (segmentIndex < audioPlan.fallbackUrls.length)
        audioPlan.fallbackUrls[segmentIndex],
    ];

    for (final ref in candidates) {
      try {
        await _audioPlayer.stop();

        final completer = Completer<void>();
        Duration? trackDuration;
        var lastPosition = Duration.zero;

        void completePlayback() {
          if (!completer.isCompleted) {
            completer.complete();
          }
        }

        _audioPlaybackCompleter = completer;
        _audioPlaybackSubscription = _audioPlayer.onPlayerComplete.listen(
          (_) => completePlayback(),
        );
        _audioDurationSubscription = _audioPlayer.onDurationChanged.listen((
          duration,
        ) {
          trackDuration = duration;
        });
        _audioPositionSubscription = _audioPlayer.onPositionChanged.listen((
          position,
        ) {
          lastPosition = position;
          final duration = trackDuration;
          if (duration == null || duration.inMilliseconds <= 0) return;
          if (position >= duration - const Duration(milliseconds: 180)) {
            completePlayback();
          }
        });

        await _playAudioRef(ref);
        await completer.future.timeout(
          const Duration(minutes: 2),
          onTimeout: () => completePlayback(),
        );
        await _audioPlaybackSubscription?.cancel();
        await _audioPositionSubscription?.cancel();
        await _audioDurationSubscription?.cancel();
        _audioPlaybackSubscription = null;
        _audioPositionSubscription = null;
        _audioDurationSubscription = null;
        _audioPlaybackCompleter = null;
        final duration = trackDuration;
        if (duration != null &&
            duration.inMilliseconds > 0 &&
            lastPosition < duration - const Duration(milliseconds: 180)) {
          final remaining = duration - lastPosition;
          var buffer = remaining + const Duration(milliseconds: 220);
          if (buffer < const Duration(milliseconds: 180)) {
            buffer = const Duration(milliseconds: 180);
          } else if (buffer > const Duration(seconds: 8)) {
            buffer = const Duration(seconds: 8);
          }
          await Future<void>.delayed(buffer);
        }
        if (!mounted) return false;
        setState(() {
          _audioBusy = true;
          _audioPaused = false;
        });
        return true;
      } catch (_) {
        await _audioPlaybackSubscription?.cancel();
        await _audioPositionSubscription?.cancel();
        await _audioDurationSubscription?.cancel();
        _audioPlaybackSubscription = null;
        _audioPositionSubscription = null;
        _audioDurationSubscription = null;
        _audioPlaybackCompleter = null;
        continue;
      }
    }

    if (!mounted) return false;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(audioPlan.unavailableLabel)));
    await _stopAudioSequence();
    return false;
  }

  Future<void> _playAudioSequence() async {
    if (!audioPlan.available) return;
    if (_audioHasSequence && _audioPaused) {
      await _audioPlayer.resume();
      if (!mounted) return;
      setState(() {
        _audioBusy = true;
        _audioPaused = false;
      });
      return;
    }
    if (_audioBusy) return;

    await _stopAudioSequence();
    if (!mounted) return;
    final sessionId = ++_audioSessionId;
    setState(() {
      _audioHasSequence = true;
      _audioBusy = true;
      _audioPaused = false;
      _audioCurrentRound = 1;
    });
    for (var round = 1; round <= _audioRepeatCount; round++) {
      if (!mounted || sessionId != _audioSessionId) return;
      if (_audioCurrentRound != round) {
        setState(() => _audioCurrentRound = round);
      }
      for (var i = 0; i < audioPlan.primaryUrls.length; i++) {
        if (!mounted || sessionId != _audioSessionId) return;
        final played = await _playCurrentAudioSegment(i);
        if (!played || !mounted || sessionId != _audioSessionId) return;
      }
    }
    if (!mounted || sessionId != _audioSessionId) return;
    _finishAudioSequence();
  }

  Future<void> _pauseAudioSequence() async {
    if (!_audioBusy) return;
    await _audioPlayer.pause();
    if (!mounted) return;
    setState(() {
      _audioBusy = false;
      _audioPaused = true;
    });
  }

  Future<void> _replayAudioSequence() async {
    if (!audioPlan.available) return;
    await _stopAudioSequence();
    if (!mounted) return;
    await _playAudioSequence();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog.fullscreen(
      backgroundColor: SayeColors.background,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton.filledTonal(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                  ),
                  const SizedBox(width: 18),
                  Expanded(
                    child: SayeProgressBar(
                      label:
                          '$activeStep. Adım: ${_ezberStepTitle(activeStep)}',
                      value: activeStep / 5,
                      color: category.color,
                    ),
                  ),
                  const SizedBox(width: 18),
                  MiniBadge(
                    '${ezber.estimatedMinutes} dk',
                    color: category.color,
                  ),
                ],
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(vertical: 22),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 820),
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 220),
                        child: _stepContent(),
                      ),
                    ),
                  ),
                ),
              ),
              FlowFooter(
                backEnabled: activeStep > 1,
                onBack: back,
                nextLabel: activeStep == 5 ? 'Ezberi Tamamla' : 'Devam Et',
                nextIcon: activeStep == 5
                    ? Icons.check_rounded
                    : Icons.arrow_forward_rounded,
                color: category.color,
                onNext: next,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepContent() {
    return switch (activeStep) {
      1 => _coverStep(),
      2 => _arabicStep(),
      3 => _transliterationStep(),
      4 => _meaningStep(),
      5 => _practiceStep(),
      _ => _coverStep(),
    };
  }

  Widget _coverStep() {
    return Column(
      key: const ValueKey('ezber-cover'),
      children: [
        CircleBadge(
          icon: category.icon,
          color: category.color,
          size: 146,
          white: true,
        ),
        const SizedBox(height: 24),
        Text(
          ezber.title,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 38, fontWeight: FontWeight.w900),
        ),
        const SizedBox(height: 14),
        Text(
          ezber.childMeaning,
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: SayeColors.muted,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 18),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 10,
          children: [
            InfoPill(
              icon: Icons.category_rounded,
              label: category.title,
              color: category.color,
            ),
            InfoPill(
              icon: Icons.timer_rounded,
              label: '${ezber.estimatedMinutes} dk',
              color: SayeColors.accent,
            ),
            InfoPill(
              icon: Icons.format_list_numbered_rounded,
              label: '${ezber.lineCountApprox} satır',
              color: SayeColors.secondary,
            ),
          ],
        ),
      ],
    );
  }

  Widget _arabicStep() {
    return Column(
      key: const ValueKey('ezber-arabic'),
      children: [
        if (audioPlan.available) ...[
          _EzberListenCard(
            color: category.color,
            title: 'Dinle',
            playing: _audioBusy,
            paused: _audioPaused,
            repeatCount: _audioRepeatCount,
            roundLabel: _audioCurrentRound > 0
                ? '$_audioCurrentRound/$_audioRepeatCount'
                : null,
            enabled: audioPlan.available,
            onPlay: _playAudioSequence,
            onPause: _pauseAudioSequence,
            onReplay: _replayAudioSequence,
            onSelectRepeat: (repeat) {
              if (_audioBusy || _audioPaused) {
                _stopAudioSequence();
              }
              setState(() {
                _audioRepeatCount = repeat;
              });
            },
          ),
          const SizedBox(height: 18),
        ],
        const PageTitle('Arapça Metin', center: true),
        const SizedBox(height: 18),
        _EzberArabicDisplayCard(ezber: ezber, color: category.color),
      ],
    );
  }

  Widget _transliterationStep() {
    return Column(
      key: const ValueKey('ezber-transliteration'),
      children: [
        const PageTitle('Okunuşu', center: true),
        const SizedBox(height: 18),
        _DuaDetailBlock(
          label: 'Yavaş ve Net Oku',
          color: category.color,
          child: Text(
            ezber.transliteration,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: category.color,
              fontSize: 21,
              fontWeight: FontWeight.w900,
              height: 1.5,
            ),
          ),
        ),
        const SizedBox(height: 14),
        _SoftInfoRow(
          icon: Icons.repeat_rounded,
          text: ezber.childNote,
          color: category.color,
        ),
      ],
    );
  }

  Widget _meaningStep() {
    return Column(
      key: const ValueKey('ezber-meaning'),
      children: [
        const PageTitle('Anlamı', center: true),
        const SizedBox(height: 18),
        _DuaDetailBlock(
          label: 'Çocuk Diliyle Anlam',
          color: SayeColors.secondary,
          child: Text(
            ezber.meaning,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _practiceStep() {
    return Column(
      key: const ValueKey('ezber-practice'),
      children: [
        const PageTitle('Tekrar Planı', center: true),
        const SizedBox(height: 18),
        _DuaInfoCard(
          icon: Icons.child_care_rounded,
          title: 'Çocuk İçin',
          body: ezber.childNote,
          color: category.color,
        ),
        const SizedBox(height: 12),
        _DuaInfoCard(
          icon: Icons.family_restroom_rounded,
          title: 'Ebeveyn İçin',
          body: ezber.parentHelp,
          color: SayeColors.accent,
        ),
        const SizedBox(height: 12),
        _DuaInfoCard(
          icon: Icons.menu_book_rounded,
          title: 'Kaynak',
          body: '${ezber.sourceLabel}\n${ezber.sourceAttribution}',
          color: SayeColors.primary,
        ),
      ],
    );
  }
}

class _DuaDetailBlock extends StatelessWidget {
  const _DuaDetailBlock({
    required this.label,
    required this.color,
    required this.child,
  });

  final String label;
  final Color color;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      color: color.withValues(alpha: .08),
      borderColor: color.withValues(alpha: .18),
      child: Column(
        children: [Overline(label), const SizedBox(height: 10), child],
      ),
    );
  }
}

class _DuaInfoCard extends StatelessWidget {
  const _DuaInfoCard({
    required this.icon,
    required this.title,
    required this.body,
    required this.color,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      color: color.withValues(alpha: .08),
      borderColor: color.withValues(alpha: .16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleBadge(icon: icon, color: color, size: 44, white: true),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  body,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EzberListenCard extends StatelessWidget {
  const _EzberListenCard({
    required this.color,
    required this.title,
    required this.playing,
    required this.paused,
    required this.repeatCount,
    required this.enabled,
    required this.onPlay,
    required this.onPause,
    required this.onReplay,
    required this.onSelectRepeat,
    this.roundLabel,
  });

  final Color color;
  final String title;
  final bool playing;
  final bool paused;
  final int repeatCount;
  final bool enabled;
  final Future<void> Function() onPlay;
  final Future<void> Function() onPause;
  final Future<void> Function() onReplay;
  final ValueChanged<int> onSelectRepeat;
  final String? roundLabel;

  @override
  Widget build(BuildContext context) {
    final primaryAction = playing && !paused ? onPause : onPlay;
    final primarySurface = _EzberPrimarySurface(
      color: color,
      label: playing && !paused ? 'Dinleniyor' : title,
      playing: playing,
      paused: paused,
      enabled: enabled,
      onTap: primaryAction,
      onPause: onPause,
    );
    return Opacity(
      opacity: enabled ? 1 : .72,
      child: SayeCard(
        color: color.withValues(alpha: .08),
        borderColor: color.withValues(alpha: .18),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 620;
            final controlActions = Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _EzberAudioIconAction(
                  icon: Icons.replay_rounded,
                  tooltip: 'Baştan Dinle',
                  color: color,
                  enabled: enabled,
                  onTap: onReplay,
                ),
              ],
            );
            final repeatSelector = Wrap(
              spacing: 8,
              runSpacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Text(
                  'Tekrar',
                  style: TextStyle(
                    color: color.withValues(alpha: .9),
                    fontWeight: FontWeight.w900,
                  ),
                ),
                for (final option in [3, 5, 7])
                  _EzberRepeatPill(
                    label: '$option kez',
                    color: color,
                    selected: repeatCount == option,
                    onTap: enabled ? () => onSelectRepeat(option) : null,
                  ),
                if (roundLabel != null) MiniBadge(roundLabel!, color: color),
              ],
            );
            final rightControls = Wrap(
              spacing: 10,
              runSpacing: 10,
              crossAxisAlignment: WrapCrossAlignment.center,
              alignment: WrapAlignment.end,
              children: [repeatSelector, controlActions],
            );

            if (compact) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  primarySurface,
                  const SizedBox(height: 12),
                  rightControls,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(child: primarySurface),
                const SizedBox(width: 12),
                Flexible(child: rightControls),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _EzberPrimarySurface extends StatelessWidget {
  const _EzberPrimarySurface({
    required this.color,
    required this.label,
    required this.playing,
    required this.paused,
    required this.enabled,
    required this.onTap,
    required this.onPause,
  });

  final Color color;
  final String label;
  final bool playing;
  final bool paused;
  final bool enabled;
  final Future<void> Function() onTap;
  final Future<void> Function() onPause;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: enabled ? () => onTap() : null,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          color: playing && !paused
              ? color.withValues(alpha: .06)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            _EzberPlaybackAvatar(
              color: color,
              playing: playing,
              paused: paused,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            if (playing && !paused) ...[
              _EzberAudioIconAction(
                icon: Icons.pause_rounded,
                tooltip: 'Duraklat',
                color: color,
                enabled: enabled,
                onTap: onPause,
              ),
              const SizedBox(width: 8),
            ],
            Icon(Icons.volume_up_rounded, color: color),
          ],
        ),
      ),
    );
  }
}

class _EzberArabicDisplayCard extends StatelessWidget {
  const _EzberArabicDisplayCard({required this.ezber, required this.color});

  final EzberItem ezber;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final lines = ezber.arabic
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
    final stripeColors = <Color>[
      color.withValues(alpha: .09),
      SayeColors.accent.withValues(alpha: .09),
      SayeColors.secondary.withValues(alpha: .09),
    ];
    final textStyle = ezber.kind == EzberKind.dua
        ? GoogleFonts.scheherazadeNew(
            fontSize: 31,
            height: 1.9,
            fontWeight: FontWeight.w700,
            color: SayeColors.text,
          )
        : GoogleFonts.amiriQuran(
            fontSize: 34,
            height: 1.85,
            fontWeight: FontWeight.w700,
            color: SayeColors.text,
          );

    return SayeCard(
      color: SayeColors.sand.withValues(alpha: .74),
      borderColor: color.withValues(alpha: .16),
      child: Column(
        children: [
          for (final entry in lines.asMap().entries)
            Padding(
              padding: EdgeInsets.only(
                bottom: entry.key == lines.length - 1 ? 0 : 10,
              ),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: stripeColors[entry.key % stripeColors.length],
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: stripeColors[entry.key % stripeColors.length]
                        .withValues(alpha: .75),
                  ),
                ),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: Text(
                    entry.value,
                    textAlign: TextAlign.center,
                    style: textStyle,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _EzberPlaybackAvatar extends StatefulWidget {
  const _EzberPlaybackAvatar({
    required this.color,
    required this.playing,
    required this.paused,
  });

  final Color color;
  final bool playing;
  final bool paused;

  @override
  State<_EzberPlaybackAvatar> createState() => _EzberPlaybackAvatarState();
}

class _EzberRepeatPill extends StatelessWidget {
  const _EzberRepeatPill({
    required this.label,
    required this.color,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final Color color;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(99),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? color.withValues(alpha: .14) : Colors.white,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(
            color: selected ? color : color.withValues(alpha: .18),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? color : SayeColors.muted,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class _EzberAudioIconAction extends StatelessWidget {
  const _EzberAudioIconAction({
    required this.icon,
    required this.tooltip,
    required this.color,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final Color color;
  final bool enabled;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: enabled ? () => onTap() : null,
        borderRadius: BorderRadius.circular(16),
        child: Opacity(
          opacity: enabled ? 1 : .45,
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withValues(alpha: .08),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: color.withValues(alpha: .16)),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
        ),
      ),
    );
  }
}

class _EzberPlaybackAvatarState extends State<_EzberPlaybackAvatar>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );
    if (widget.playing) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant _EzberPlaybackAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.playing && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.playing && _controller.isAnimating) {
      _controller.stop();
      _controller.value = 0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final icon = widget.playing
        ? Icons.graphic_eq_rounded
        : widget.paused
        ? Icons.pause_circle_outline_rounded
        : Icons.play_arrow_rounded;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final pulse = widget.playing ? (_controller.value * 10) : 0.0;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: widget.playing
                ? [
                    BoxShadow(
                      color: widget.color.withValues(
                        alpha: .18 + (_controller.value * .12),
                      ),
                      blurRadius: 16 + pulse,
                      spreadRadius: 1 + (_controller.value * 2),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: Icon(
              icon,
              color: widget.color,
              size: widget.playing ? 24 + (_controller.value * 2) : 24,
            ),
          ),
        );
      },
    );
  }
}

class _SoftInfoRow extends StatelessWidget {
  const _SoftInfoRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  final IconData icon;
  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: .74),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withValues(alpha: .12)),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: SayeColors.text,
                fontWeight: FontWeight.w800,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

DuaItem duaById(String id) {
  return duas.firstWhere((dua) => dua.id == id, orElse: () => duas.first);
}

DuaCategory categoryForDua(DuaItem dua) {
  return duaCategories.firstWhere(
    (category) => category.id == dua.categoryId,
    orElse: () => duaCategories.first,
  );
}

String categoryLabel(String categoryId) {
  if (categoryId == 'Tümü') return 'Tümü';
  return duaCategories
      .firstWhere(
        (category) => category.id == categoryId,
        orElse: () => duaCategories.first,
      )
      .title;
}

Color categoryColor(String categoryId) {
  if (categoryId == 'Tümü') return SayeColors.primary;
  return duaCategories
      .firstWhere(
        (category) => category.id == categoryId,
        orElse: () => duaCategories.first,
      )
      .color;
}

EzberCategory categoryForEzber(EzberItem ezber) {
  return ezberCategories.firstWhere(
    (category) => category.id == ezber.category,
    orElse: () => ezberCategories.first,
  );
}

String ezberKindLabel(EzberKind kind) {
  return switch (kind) {
    EzberKind.dua => 'Dua',
    EzberKind.sure => 'Sure',
    EzberKind.ayet => 'Ayet',
  };
}

Color ezberFilterColor(String categoryTitle) {
  if (categoryTitle == 'Tümü') return SayeColors.primary;
  return ezberCategories
      .firstWhere(
        (category) => category.title == categoryTitle,
        orElse: () => ezberCategories.first,
      )
      .color;
}

String _duaStepTitle(int step) {
  return switch (step) {
    1 => 'Duayı Tanı',
    2 => 'Arapça Oku',
    3 => 'Okunuş ve Anlam',
    4 => 'Zaman ve Kaynak',
    _ => '',
  };
}

String _ezberStepTitle(int step) {
  return switch (step) {
    1 => 'Ezberi Tanı',
    2 => 'Arapça Oku',
    3 => 'Okunuşu',
    4 => 'Anlamı',
    5 => 'Tekrar Planı',
    _ => '',
  };
}

class BadgesScreen extends StatefulWidget {
  const BadgesScreen({super.key});

  @override
  State<BadgesScreen> createState() => _BadgesScreenState();
}

class _BadgesScreenState extends State<BadgesScreen> {
  String selected = 'Tümü';
  final categories = const [
    'Tümü',
    'Harfler',
    'Değerler',
    'Paketler',
    'Gelişim',
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = badges
        .where((badge) => selected == 'Tümü' || badge.category == selected)
        .toList();
    return Column(
      children: [
        const CircleBadge(
          icon: Icons.workspace_premium_rounded,
          color: SayeColors.accent,
          size: 82,
          white: true,
        ),
        const SizedBox(height: 14),
        const PageTitle('Başarı Vitrinim', center: true),
        const SizedBox(height: 8),
        const Text(
          'Öğrendikçe ve iyilik yaptıkça rozetlerin parlayacak.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
            fontStyle: FontStyle.italic,
          ),
        ),
        const SizedBox(height: 22),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              for (final category in categories)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selected == category,
                    selectedColor: SayeColors.accent,
                    labelStyle: TextStyle(
                      color: selected == category
                          ? Colors.white
                          : SayeColors.muted,
                      fontWeight: FontWeight.w900,
                    ),
                    side: const BorderSide(color: SayeColors.clay),
                    onSelected: (_) => setState(() => selected = category),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 820
                ? 3
                : constraints.maxWidth >= 560
                ? 2
                : 1;
            return GridView.count(
              crossAxisCount: columns,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 1.0,
              children: [
                for (final badge in filtered)
                  InkWell(
                    onTap: () => showBadgeDialog(context, badge),
                    borderRadius: BorderRadius.circular(28),
                    child: BadgeCard(badge: badge),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class BadgeCard extends StatelessWidget {
  const BadgeCard({super.key, required this.badge});

  final BadgeItem badge;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      child: Opacity(
        opacity: badge.unlocked ? 1 : .55,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleBadge(
              icon: badge.category == 'Değerler'
                  ? Icons.star_rounded
                  : badge.category == 'Paketler'
                  ? Icons.bolt_rounded
                  : Icons.workspace_premium_rounded,
              color: badge.color,
              size: 96,
              white: true,
            ),
            const SizedBox(height: 16),
            Text(
              badge.name,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 7),
            Text(
              badge.description,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: SayeColors.muted,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            if (!badge.unlocked) ...[
              const SizedBox(height: 16),
              SayeProgressBar(
                value: badge.progress / badge.total,
                color: SayeColors.clay,
              ),
            ] else ...[
              const SizedBox(height: 12),
              const MiniBadge('Tamam', color: SayeColors.secondary),
            ],
          ],
        ),
      ),
    );
  }
}

void showBadgeDialog(BuildContext context, BadgeItem badge) {
  showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: SayeColors.background,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: Text(
        badge.name,
        style: const TextStyle(fontWeight: FontWeight.w900),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleBadge(
            icon: Icons.workspace_premium_rounded,
            color: badge.color,
            size: 108,
            white: true,
          ),
          const SizedBox(height: 16),
          Text(
            badge.description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: SayeColors.muted,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 18),
          SayeCard(
            color: SayeColors.sand.withValues(alpha: .5),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Overline('Pedagojik Not'),
                const SizedBox(height: 6),
                Text(
                  badge.note,
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),
                const Overline('Veli Tavsiyesi'),
                const SizedBox(height: 6),
                Text(
                  badge.tip,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Harika!'),
        ),
      ],
    ),
  );
}

class ParentStudentSelectionScreen extends StatelessWidget {
  const ParentStudentSelectionScreen({
    super.key,
    required this.students,
    required this.onSelect,
    required this.onBack,
  });

  final List<ParentStudentRecord> students;
  final ValueChanged<String> onSelect;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 980),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      IconButton.filledTonal(
                        onPressed: onBack,
                        icon: const Icon(Icons.arrow_back_rounded),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'Ebeveyn Girişi',
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Önce öğrenciyi seçelim. Panel içinde yalnızca seçtiğiniz öğrencinin verileri görünür.',
                    style: TextStyle(
                      color: SayeColors.muted,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      height: 1.45,
                    ),
                  ),
                  const SizedBox(height: 22),
                  Expanded(
                    child: students.isEmpty
                        ? Center(
                            child: SayeCard(
                              child: const Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  CircleBadge(
                                    icon: Icons.groups_rounded,
                                    color: SayeColors.primary,
                                    size: 78,
                                    white: true,
                                  ),
                                  SizedBox(height: 18),
                                  Text(
                                    'Henüz öğrenci yok',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Önce Uswa Çocuk içinde kurulumu tamamlayın ya da Uswa Hafız bölümünde bir öğrenci ekleyin.',
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      color: SayeColors.muted,
                                      fontWeight: FontWeight.w600,
                                      height: 1.45,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : LayoutBuilder(
                            builder: (context, constraints) {
                              final columns = constraints.maxWidth >= 860
                                  ? 3
                                  : constraints.maxWidth >= 560
                                  ? 2
                                  : 1;
                              final itemWidth =
                                  (constraints.maxWidth -
                                      ((columns - 1) * 16)) /
                                  columns;
                              return SingleChildScrollView(
                                child: Wrap(
                                  spacing: 16,
                                  runSpacing: 16,
                                  children: [
                                    for (final student in students)
                                      SizedBox(
                                        width: itemWidth,
                                        child: ChildProfileCard(
                                          student: student,
                                          selected: false,
                                          onTap: () => onSelect(student.id),
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ParentDashboardScreen extends StatelessWidget {
  const ParentDashboardScreen({
    super.key,
    required this.selectedStudent,
    required this.students,
    required this.activeScreen,
    required this.onNavigate,
    required this.onSelectStudent,
    required this.parentPinMasked,
    required this.onChangeParentPin,
    required this.onOpenStudentPicker,
  });

  final ParentStudentRecord selectedStudent;
  final List<ParentStudentRecord> students;
  final ParentScreen activeScreen;
  final ValueChanged<ParentScreen> onNavigate;
  final ValueChanged<String> onSelectStudent;
  final String parentPinMasked;
  final Future<void> Function() onChangeParentPin;
  final VoidCallback onOpenStudentPicker;

  @override
  Widget build(BuildContext context) {
    if (activeScreen == ParentScreen.reports) {
      return ReportsScreen(student: selectedStudent);
    }

    if (activeScreen != ParentScreen.dashboard) {
      return ParentSectionScreen(
        screen: activeScreen,
        selectedStudent: selectedStudent,
        students: students,
        parentPinMasked: parentPinMasked,
        onChangeParentPin: onChangeParentPin,
        onOpenStudentPicker: onOpenStudentPicker,
        onSelectStudent: (id) {
          onSelectStudent(id);
          onNavigate(ParentScreen.dashboard);
        },
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SayeCard(
          color: selectedStudent.badgeColor.withValues(alpha: .08),
          borderColor: selectedStudent.badgeColor.withValues(alpha: .18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: selectedStudent.badgeColor,
                child: Text(
                  selectedStudent.name.isNotEmpty
                      ? selectedStudent.name[0].toUpperCase()
                      : '?',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${selectedStudent.name} Paneli',
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      selectedStudent.todaySummary,
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontWeight: FontWeight.w600,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              SayeButton(
                label: 'Öğrenci Değiştir',
                icon: Icons.swap_horiz_rounded,
                color: Colors.white,
                textColor: SayeColors.text,
                borderColor: SayeColors.clay,
                onTap: () => onNavigate(ParentScreen.children),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 960
                ? 3
                : constraints.maxWidth >= 560
                ? 2
                : 1;
            final itemWidth =
                (constraints.maxWidth - ((columns - 1) * 14)) / columns;
            final stats = [
              StatCard(
                selectedStudent.primaryStatLabel,
                selectedStudent.primaryStatValue,
                selectedStudent.levelLabel,
                (selectedStudent.progress * 100).round(),
                selectedStudent.badgeColor,
              ),
              StatCard(
                selectedStudent.secondaryStatLabel,
                selectedStudent.secondaryStatValue,
                'Canlı veri',
                (selectedStudent.progress * 100).round(),
                SayeColors.secondary,
              ),
              StatCard(
                'Toplam Puan',
                '${selectedStudent.totalPoints}',
                selectedStudent.kind == ParentStudentKind.child
                    ? 'Çocuk Modu'
                    : 'Hafız Takibi',
                (selectedStudent.progress * 100).round(),
                SayeColors.accent,
              ),
              StatCard(
                'İlerleme',
                '%${(selectedStudent.progress * 100).round()}',
                'Bugün güncel',
                (selectedStudent.progress * 100).round(),
                SayeColors.success,
              ),
            ];
            return Wrap(
              spacing: 14,
              runSpacing: 14,
              children: [
                for (final stat in stats)
                  SizedBox(width: itemWidth, child: stat),
              ],
            );
          },
        ),
        const SizedBox(height: 28),
        LayoutBuilder(
          builder: (context, constraints) {
            final row = constraints.maxWidth >= 860;
            final overview = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Yakın Takip',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                SayeCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              selectedStudent.focusTitle,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          MiniBadge(
                            selectedStudent.kind == ParentStudentKind.child
                                ? 'Çocuk'
                                : 'Hafız',
                            color: selectedStudent.badgeColor,
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        selectedStudent.focusBody,
                        style: const TextStyle(
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w600,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Overline('Son Yapılanlar'),
                      const SizedBox(height: 8),
                      for (final item in selectedStudent.recentItems.take(5))
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            children: [
                              CircleBadge(
                                icon: Icons.check_rounded,
                                color: selectedStudent.badgeColor,
                                size: 30,
                                white: true,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  item,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            );
            final actions = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Hızlı İşlemler',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                QuickAction(
                  icon: Icons.groups_rounded,
                  title: 'Öğrenci Kartları',
                  description: '${students.length} öğrenci arasında geçiş yap',
                  onTap: () => onNavigate(ParentScreen.children),
                ),
                QuickAction(
                  icon: Icons.article_rounded,
                  title: 'İçerik Takibi',
                  description: 'Açık modülleri ve içerikleri incele',
                  onTap: () => onNavigate(ParentScreen.content),
                ),
                QuickAction(
                  icon: Icons.insights_rounded,
                  title: 'Gelişim Raporu',
                  description: '${selectedStudent.name} için detaylı özet',
                  onTap: () => onNavigate(ParentScreen.reports),
                ),
                QuickAction(
                  icon: Icons.settings_rounded,
                  title: 'Ayarlar',
                  description: 'PIN, süre ve güvenlik tercihlerine bak',
                  onTap: () => onNavigate(ParentScreen.settings),
                ),
              ],
            );
            return row
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 2, child: overview),
                      const SizedBox(width: 24),
                      Expanded(child: actions),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [overview, const SizedBox(height: 22), actions],
                  );
          },
        ),
      ],
    );
  }
}

class ParentSectionScreen extends StatelessWidget {
  const ParentSectionScreen({
    super.key,
    required this.screen,
    required this.selectedStudent,
    required this.students,
    required this.parentPinMasked,
    required this.onChangeParentPin,
    required this.onOpenStudentPicker,
    required this.onSelectStudent,
  });

  final ParentScreen screen;
  final ParentStudentRecord selectedStudent;
  final List<ParentStudentRecord> students;
  final String parentPinMasked;
  final Future<void> Function() onChangeParentPin;
  final VoidCallback onOpenStudentPicker;
  final ValueChanged<String> onSelectStudent;

  @override
  Widget build(BuildContext context) {
    return switch (screen) {
      ParentScreen.children => _ParentChildrenScreen(
        students: students,
        selectedStudentId: selectedStudent.id,
        onSelectStudent: onSelectStudent,
      ),
      ParentScreen.content => _ParentContentScreen(student: selectedStudent),
      ParentScreen.subscription => _ParentSubscriptionScreen(
        student: selectedStudent,
      ),
      ParentScreen.settings => _ParentSettingsScreen(
        student: selectedStudent,
        parentPinMasked: parentPinMasked,
        onChangeParentPin: onChangeParentPin,
        onOpenStudentPicker: onOpenStudentPicker,
      ),
      _ => _ParentContentScreen(student: selectedStudent),
    };
  }
}

class _ParentChildrenScreen extends StatelessWidget {
  const _ParentChildrenScreen({
    required this.students,
    required this.selectedStudentId,
    required this.onSelectStudent,
  });

  final List<ParentStudentRecord> students;
  final String selectedStudentId;
  final ValueChanged<String> onSelectStudent;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Öğrenciler'),
        const SizedBox(height: 6),
        const Text(
          'Sistemdeki öğrenciler burada. Bir karta dokununca panel o öğrenciye geçer.',
          style: TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final columns = constraints.maxWidth >= 720 ? 2 : 1;
            final itemWidth =
                (constraints.maxWidth - ((columns - 1) * 16)) / columns;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                for (final student in students)
                  SizedBox(
                    width: itemWidth,
                    child: ChildProfileCard(
                      student: student,
                      selected: student.id == selectedStudentId,
                      onTap: () => onSelectStudent(student.id),
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class ChildProfileCard extends StatelessWidget {
  const ChildProfileCard({
    super.key,
    required this.student,
    required this.selected,
    required this.onTap,
  });

  final ParentStudentRecord student;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(28),
      onTap: onTap,
      child: SayeCard(
        borderColor: selected ? student.badgeColor : SayeColors.clay,
        color: selected
            ? student.badgeColor.withValues(alpha: .08)
            : Colors.white,
        padding: const EdgeInsets.all(18),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final compact =
                constraints.maxWidth < 295 || constraints.maxHeight < 190;
            final stacked =
                constraints.maxWidth < 320 || constraints.maxHeight < 190;
            final avatar = CircleAvatar(
              radius: compact ? 28 : 34,
              backgroundColor: student.badgeColor,
              child: Text(
                student.name.isNotEmpty ? student.name[0].toUpperCase() : '?',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: compact ? 22 : 26,
                  fontWeight: FontWeight.w900,
                ),
              ),
            );
            final content = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  student.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: compact ? 18 : 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: compact ? 2 : 4),
                Wrap(
                  spacing: 8,
                  runSpacing: compact ? 6 : 8,
                  children: [
                    MiniBadge(
                      student.kind == ParentStudentKind.child
                          ? 'Çocuk'
                          : 'Hafız',
                      color: student.badgeColor,
                    ),
                    if (!compact)
                      MiniBadge(
                        student.levelLabel,
                        color: SayeColors.secondary,
                      ),
                  ],
                ),
                SizedBox(height: compact ? 10 : 16),
                SayeProgressBar(
                  label: compact
                      ? null
                      : '${student.primaryStatLabel}: ${student.primaryStatValue}',
                  value: student.progress,
                  color: student.badgeColor,
                ),
                if (compact) ...[
                  const SizedBox(height: 8),
                  Text(
                    student.primaryStatValue,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: student.badgeColor,
                      fontSize: 12,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ],
            );

            if (stacked) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  avatar,
                  SizedBox(height: compact ? 10 : 14),
                  content,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                avatar,
                SizedBox(width: compact ? 14 : 18),
                Expanded(child: content),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _ParentContentScreen extends StatelessWidget {
  const _ParentContentScreen({required this.student});

  final ParentStudentRecord student;

  @override
  Widget build(BuildContext context) {
    final isChild = student.kind == ParentStudentKind.child;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('İçerik Yönetimi'),
        const SizedBox(height: 6),
        Text(
          '${student.name} için açık içerikleri ve mevcut akışı burada görüyoruz.',
          style: const TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 22),
        ParentSettingTile(
          icon: isChild ? Icons.menu_book_rounded : Icons.auto_stories_rounded,
          title: isChild ? 'Harf Bahçesi' : 'Sure Takibi',
          desc: isChild
              ? 'Kur’an harfleri, yazma adımları ve ses çalışmaları aktif.'
              : 'Tam sure listesi, ayet bazlı tekrar ve okuyucu seçimi aktif.',
          badge: isChild ? '28 Harf' : '114 Sure',
        ),
        ParentSettingTile(
          icon: Icons.favorite_rounded,
          title: 'Değerler ve Dualar',
          desc:
              '12 değer içeriği, 10 dua ve 13 ezber günlük öğrenme akışında görünür.',
          badge: '35 İçerik',
        ),
        ParentSettingTile(
          icon: Icons.workspace_premium_rounded,
          title: 'Rozet ve İlerleme',
          desc:
              'İlerleme kartları, rozetler ve günlük hedefler seçilen öğrenciye göre güncellenir.',
          badge: isChild ? 'Çocuk Modu' : 'Hafız Modu',
        ),
      ],
    );
  }
}

class _ParentSubscriptionScreen extends StatelessWidget {
  const _ParentSubscriptionScreen({required this.student});

  final ParentStudentRecord student;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Abonelik'),
        const SizedBox(height: 6),
        Text(
          '${student.name} için içerik erişimi ve aile paketi durumu.',
          style: const TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 22),
        SayeCard(
          color: SayeColors.primary.withValues(alpha: .08),
          borderColor: SayeColors.primary.withValues(alpha: .16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const MiniBadge(
                'Aile Paketi',
                color: SayeColors.terracotta,
                solid: true,
              ),
              const SizedBox(height: 14),
              Text(
                '${student.name} için tüm içerikler açık',
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Dualar, ezberler, harfler, değerler ve gelişim raporları aile görünümünde izlenebilir.',
                style: TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: const [
                  InfoPill(
                    icon: Icons.check_rounded,
                    label: 'Canlı Takip',
                    color: SayeColors.secondary,
                  ),
                  InfoPill(
                    icon: Icons.check_rounded,
                    label: 'Ezber Sesleri',
                    color: SayeColors.accent,
                  ),
                  InfoPill(
                    icon: Icons.check_rounded,
                    label: 'Gelişim Raporu',
                    color: SayeColors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ParentSettingsScreen extends StatelessWidget {
  const _ParentSettingsScreen({
    required this.student,
    required this.parentPinMasked,
    required this.onChangeParentPin,
    required this.onOpenStudentPicker,
  });

  final ParentStudentRecord student;
  final String parentPinMasked;
  final Future<void> Function() onChangeParentPin;
  final VoidCallback onOpenStudentPicker;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const PageTitle('Ayarlar'),
        const SizedBox(height: 6),
        Text(
          '${student.name} için güvenlik, hedef ve görünüm ayarları.',
          style: const TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 22),
        ParentSettingTile(
          icon: Icons.lock_rounded,
          title: 'Veli PIN',
          desc:
              'Tüm modlardan ebeveyn paneline girerken bu 4 haneli PIN istenir.',
          badge: parentPinMasked,
          actionLabel: 'Değiştir',
          onAction: () => onChangeParentPin(),
        ),
        ParentSettingTile(
          icon: Icons.timer_rounded,
          title: 'Günlük Hedef',
          desc: '${student.name} için mevcut takip hedefi burada görünür.',
          badge: student.primaryStatValue,
        ),
        ParentSettingTile(
          icon: Icons.groups_rounded,
          title: 'Öğrenci Seçimi',
          desc:
              'Sistemdeki diğer çocuk veya hafız öğrencilerine dönüp paneli değiştirebilirsiniz.',
          badge: student.name,
          actionLabel: 'Aç',
          onAction: onOpenStudentPicker,
        ),
        ParentSettingTile(
          icon: Icons.analytics_rounded,
          title: 'Anlık İlerleme',
          desc: student.todaySummary,
          badge: '%${(student.progress * 100).round()}',
        ),
        const ParentSettingTile(
          icon: Icons.shield_rounded,
          title: 'Güvenli Alan',
          desc: 'Çocuk deneyiminde reklam ve dış bağlantı gösterilmez.',
          badge: 'Güvenli',
        ),
      ],
    );
  }
}

class ParentSettingTile extends StatelessWidget {
  const ParentSettingTile({
    super.key,
    required this.icon,
    required this.title,
    required this.desc,
    required this.badge,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String desc;
  final String badge;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleBadge(
            icon: icon,
            color: SayeColors.accent,
            size: 52,
            white: true,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              MiniBadge(badge, color: SayeColors.primary),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 10),
                SayeButton(
                  label: actionLabel!,
                  icon: Icons.arrow_forward_rounded,
                  color: SayeColors.sand,
                  textColor: SayeColors.text,
                  borderColor: SayeColors.clay,
                  onTap: onAction,
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key, required this.student});

  final ParentStudentRecord student;

  @override
  Widget build(BuildContext context) {
    final isChild = student.kind == ParentStudentKind.child;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const PageTitle('Gelişim Raporu'),
                  const SizedBox(height: 6),
                  Text(
                    '${student.name} için son oturum özeti ve canlı ilerleme görünümü.',
                    style: const TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            const SayeButton(
              label: 'PDF İndir',
              icon: Icons.download_rounded,
              color: SayeColors.sand,
              textColor: SayeColors.text,
              borderColor: SayeColors.clay,
              onTap: null,
            ),
          ],
        ),
        const SizedBox(height: 22),
        SayeCard(
          color: SayeColors.sand,
          child: Row(
            children: [
              CircleBadge(
                icon: isChild ? Icons.bolt_rounded : Icons.auto_stories_rounded,
                color: student.badgeColor,
                size: 78,
              ),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Overline('Mevcut Seviye'),
                    const SizedBox(height: 5),
                    Text(
                      student.levelLabel,
                      style: const TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      student.todaySummary,
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final row = constraints.maxWidth >= 820;
            final analytics = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Analitik Detaylar',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                ReportMetric(
                  title: student.primaryStatLabel,
                  body:
                      '${student.name} için ana ilerleme alanı takip ediliyor.',
                  value: student.progress.clamp(.08, 1),
                  color: student.badgeColor,
                ),
                ReportMetric(
                  title: student.secondaryStatLabel,
                  body: '${student.secondaryStatValue} düzeyine ulaşıldı.',
                  value: (student.progress * .82).clamp(.05, 1),
                  color: SayeColors.primary,
                ),
                ReportMetric(
                  title: 'Odak ve Devam',
                  body: student.focusBody,
                  value: (student.progress * .9).clamp(.08, 1),
                  color: SayeColors.terracotta,
                ),
              ],
            );
            final suggestions = Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isChild ? 'Aile Önerileri' : 'Ezber Önerileri',
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 12),
                SuggestionTile(
                  title: isChild ? 'Birlikte Tekrar' : 'Dinleyerek Ezber',
                  desc: isChild
                      ? 'Bugün çalıştığı modülü akşam kısa bir tekrar turuyla pekiştirin.'
                      : 'Son çalışılan sureleri seçilen okuyucu ile birlikte yeniden dinletin.',
                ),
                SuggestionTile(
                  title: 'Takip Sorusu',
                  desc:
                      '${student.name} bugün en çok hangi bölümden keyif aldığını anlatsın.',
                ),
                SuggestionTile(
                  title: 'Yumuşak Kapanış',
                  desc:
                      'Oturum sonunda kısa bir tebrik cümlesiyle çalışmayı olumlu kapatın.',
                ),
              ],
            );
            return row
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: analytics),
                      const SizedBox(width: 24),
                      Expanded(child: suggestions),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      analytics,
                      const SizedBox(height: 22),
                      suggestions,
                    ],
                  );
          },
        ),
      ],
    );
  }
}

class StatCard extends StatelessWidget {
  const StatCard(
    this.label,
    this.value,
    this.note,
    this.progress,
    this.color, {
    super.key,
  });

  final String label;
  final String value;
  final String note;
  final int progress;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact =
              constraints.maxHeight < 132 || constraints.maxWidth < 230;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Overline(label),
              SizedBox(height: compact ? 6 : 8),
              compact
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          value,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          note,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: color,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                          child: Text(
                            value,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Flexible(
                          child: Text(
                            note,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            textAlign: TextAlign.right,
                            style: TextStyle(
                              color: color,
                              fontSize: 12,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                    ),
              SizedBox(height: compact ? 8 : 10),
              SayeProgressBar(value: progress / 100, color: color),
            ],
          );
        },
      ),
    );
  }
}

class QuickAction extends StatelessWidget {
  const QuickAction({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: SayeCard(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              CircleBadge(
                icon: icon,
                color: SayeColors.accent,
                size: 44,
                white: true,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                    Text(
                      description,
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right_rounded, color: SayeColors.clay),
            ],
          ),
        ),
      ),
    );
  }
}

class ReportMetric extends StatelessWidget {
  const ReportMetric({
    super.key,
    required this.title,
    required this.body,
    required this.value,
    required this.color,
  });

  final String title;
  final String body;
  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: SayeCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(fontWeight: FontWeight.w900),
                  ),
                ),
                MiniBadge(value > .7 ? 'Tamam' : 'Yeni', color: color),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              body,
              style: const TextStyle(
                color: SayeColors.muted,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            SayeProgressBar(value: value, color: color),
          ],
        ),
      ),
    );
  }
}

class SuggestionTile extends StatelessWidget {
  const SuggestionTile({super.key, required this.title, required this.desc});

  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          const CircleBadge(
            icon: Icons.auto_awesome_rounded,
            color: SayeColors.accent,
            size: 42,
            white: true,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

enum HafizTab { home, surahs, program }

class HafizSurah {
  const HafizSurah({
    required this.id,
    required this.arabicName,
    required this.turkishName,
    required this.ayahCount,
    required this.juz,
    required this.page,
    required this.kind,
    required this.meaning,
  });

  final int id;
  final String arabicName;
  final String turkishName;
  final int ayahCount;
  final int juz;
  final int page;
  final String kind;
  final String meaning;
}

class HafizAyah {
  const HafizAyah({
    required this.id,
    required this.arabic,
    required this.meaning,
    this.verseKey = '',
  });

  final int id;
  final String arabic;
  final String meaning;
  final String verseKey;
}

class HafizReciterOption {
  const HafizReciterOption({
    required this.id,
    required this.label,
    required this.shortLabel,
    required this.baseUrl,
  });

  final String id;
  final String label;
  final String shortLabel;
  final String baseUrl;
}

class HafizFontOption {
  const HafizFontOption({required this.id, required this.label});

  final String id;
  final String label;
}

const hafizReciterOptions = [
  HafizReciterOption(
    id: 'eymen-rusdu-suveyd',
    label: 'Eymen Rüşdî Süveyd',
    shortLabel: 'Eymen',
    baseUrl: 'https://everyayah.com/data/Ayman_Sowaid_64kbps',
  ),
  HafizReciterOption(
    id: 'husari',
    label: 'Hüsarî',
    shortLabel: 'Hüsarî',
    baseUrl: 'https://everyayah.com/data/Husary_64kbps',
  ),
];

const hafizFontOptions = [
  HafizFontOption(id: 'font-hamdullah', label: 'Shaikh Hamdullah'),
  HafizFontOption(id: 'font-xbzar', label: 'XB Zar'),
  HafizFontOption(id: 'font-mushaf', label: 'Medine Mushaf'),
  HafizFontOption(id: 'font-quran', label: 'Amiri Quran'),
];

HafizReciterOption hafizReciterOptionById(String id) {
  return hafizReciterOptions.firstWhere(
    (option) => option.id == id,
    orElse: () => hafizReciterOptions.first,
  );
}

TextStyle hafizArabicTextStyle(
  String fontId, {
  required double fontSize,
  required double height,
  Color? color,
}) {
  switch (fontId) {
    case 'font-hamdullah':
      return GoogleFonts.lateef(
        fontSize: fontSize,
        height: height,
        fontWeight: FontWeight.w700,
        color: color,
      );
    case 'font-xbzar':
      return GoogleFonts.scheherazadeNew(
        fontSize: fontSize,
        height: height,
        fontWeight: FontWeight.w700,
        color: color,
      );
    case 'font-quran':
      return GoogleFonts.amiriQuran(
        fontSize: fontSize,
        height: height,
        fontWeight: FontWeight.w700,
        color: color,
      );
    default:
      return GoogleFonts.amiri(
        fontSize: fontSize,
        height: height,
        fontWeight: FontWeight.w700,
        color: color,
      );
  }
}

String hafizVerseAudioUrl(String verseKey, String reciterId) {
  final reciter = hafizReciterOptionById(reciterId);
  final parts = verseKey.split(':');
  final chapter = int.parse(parts.first).toString().padLeft(3, '0');
  final verse = int.parse(parts.last).toString().padLeft(3, '0');
  return '${reciter.baseUrl}/$chapter$verse.mp3';
}

class HafizLearner {
  HafizLearner({
    required this.name,
    required this.badgeColor,
    this.dailyGoal = 5,
    this.todayDone = 0,
    this.streak = 3,
    Set<int>? memorizedSurahs,
    Map<int, Set<int>>? memorizedAyahs,
    Map<int, int>? currentAyahBySurah,
    List<int>? recentSurahs,
  }) : memorizedSurahs = Set<int>.unmodifiable(memorizedSurahs ?? <int>{}),
       memorizedAyahs = _cloneAyahMap(memorizedAyahs ?? const {}),
       currentAyahBySurah = Map<int, int>.unmodifiable(
         currentAyahBySurah ?? const <int, int>{},
       ),
       recentSurahs = List<int>.unmodifiable(
         recentSurahs ?? const [112, 113, 114, 108, 1],
       );

  final String name;
  final Color badgeColor;
  final int dailyGoal;
  final int todayDone;
  final int streak;
  final Set<int> memorizedSurahs;
  final Map<int, Set<int>> memorizedAyahs;
  final Map<int, int> currentAyahBySurah;
  final List<int> recentSurahs;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'badgeColor': badgeColor.toARGB32(),
      'dailyGoal': dailyGoal,
      'todayDone': todayDone,
      'streak': streak,
      'memorizedSurahs': memorizedSurahs.toList(),
      'memorizedAyahs': {
        for (final entry in memorizedAyahs.entries)
          '${entry.key}': entry.value.toList(),
      },
      'currentAyahBySurah': {
        for (final entry in currentAyahBySurah.entries)
          '${entry.key}': entry.value,
      },
      'recentSurahs': recentSurahs,
    };
  }

  factory HafizLearner.fromJson(Map<String, dynamic> json) {
    final memorizedAyahsJson =
        json['memorizedAyahs'] as Map<String, dynamic>? ?? const {};
    final currentAyahJson =
        json['currentAyahBySurah'] as Map<String, dynamic>? ?? const {};

    return HafizLearner(
      name: (json['name'] ?? '') as String,
      badgeColor: Color(
        (json['badgeColor'] ?? SayeColors.primary.toARGB32()) as int,
      ),
      dailyGoal: (json['dailyGoal'] ?? 5) as int,
      todayDone: (json['todayDone'] ?? 0) as int,
      streak: (json['streak'] ?? 3) as int,
      memorizedSurahs: (json['memorizedSurahs'] as List<dynamic>? ?? const [])
          .map((item) => item as int)
          .toSet(),
      memorizedAyahs: {
        for (final entry in memorizedAyahsJson.entries)
          int.parse(entry.key): (entry.value as List<dynamic>? ?? const [])
              .map((item) => item as int)
              .toSet(),
      },
      currentAyahBySurah: {
        for (final entry in currentAyahJson.entries)
          int.parse(entry.key): entry.value as int,
      },
      recentSurahs: (json['recentSurahs'] as List<dynamic>? ?? const [])
          .map((item) => item as int)
          .toList(),
    );
  }

  HafizLearner copyWith({
    String? name,
    Color? badgeColor,
    int? dailyGoal,
    int? todayDone,
    int? streak,
    Set<int>? memorizedSurahs,
    Map<int, Set<int>>? memorizedAyahs,
    Map<int, int>? currentAyahBySurah,
    List<int>? recentSurahs,
  }) {
    return HafizLearner(
      name: name ?? this.name,
      badgeColor: badgeColor ?? this.badgeColor,
      dailyGoal: dailyGoal ?? this.dailyGoal,
      todayDone: todayDone ?? this.todayDone,
      streak: streak ?? this.streak,
      memorizedSurahs: memorizedSurahs ?? this.memorizedSurahs,
      memorizedAyahs: memorizedAyahs ?? this.memorizedAyahs,
      currentAyahBySurah: currentAyahBySurah ?? this.currentAyahBySurah,
      recentSurahs: recentSurahs ?? this.recentSurahs,
    );
  }
}

List<HafizLearner> buildInitialHafizLearners() {
  return [];
}

String hafizSurahNameById(int surahId) {
  final match = hafizSurahs.where((surah) => surah.id == surahId);
  if (match.isEmpty) return 'Sure $surahId';
  return match.first.turkishName;
}

Map<int, Set<int>> _cloneAyahMap(Map<int, Set<int>> source) {
  return {
    for (final entry in source.entries) entry.key: Set<int>.from(entry.value),
  };
}

const hafizSurahs = [
  HafizSurah(
    id: 1,
    arabicName: 'الفاتحة',
    turkishName: 'Fatiha',
    ayahCount: 7,
    juz: 1,
    page: 1,
    kind: 'Mekki',
    meaning: 'Açış',
  ),
  HafizSurah(
    id: 2,
    arabicName: 'البقرة',
    turkishName: 'Bakara',
    ayahCount: 286,
    juz: 1,
    page: 2,
    kind: 'Medeni',
    meaning: 'Sığır',
  ),
  HafizSurah(
    id: 3,
    arabicName: 'آل عمران',
    turkishName: 'Âl-i İmrân',
    ayahCount: 200,
    juz: 3,
    page: 50,
    kind: 'Medeni',
    meaning: 'İmran Ailesi',
  ),
  HafizSurah(
    id: 4,
    arabicName: 'النساء',
    turkishName: 'Nisâ',
    ayahCount: 176,
    juz: 4,
    page: 77,
    kind: 'Medeni',
    meaning: 'Kadınlar',
  ),
  HafizSurah(
    id: 5,
    arabicName: 'المائدة',
    turkishName: 'Mâide',
    ayahCount: 120,
    juz: 6,
    page: 106,
    kind: 'Medeni',
    meaning: 'Sofra',
  ),
  HafizSurah(
    id: 6,
    arabicName: 'الأنعام',
    turkishName: 'En\'âm',
    ayahCount: 165,
    juz: 7,
    page: 128,
    kind: 'Mekki',
    meaning: 'Hayvanlar',
  ),
  HafizSurah(
    id: 7,
    arabicName: 'الأعراف',
    turkishName: 'A\'râf',
    ayahCount: 206,
    juz: 8,
    page: 151,
    kind: 'Mekki',
    meaning: 'Yüksek Yerler',
  ),
  HafizSurah(
    id: 8,
    arabicName: 'الأنفال',
    turkishName: 'Enfâl',
    ayahCount: 75,
    juz: 9,
    page: 177,
    kind: 'Medeni',
    meaning: 'Ganimetler',
  ),
  HafizSurah(
    id: 9,
    arabicName: 'التوبة',
    turkishName: 'Tevbe',
    ayahCount: 129,
    juz: 10,
    page: 187,
    kind: 'Medeni',
    meaning: 'Tövbe',
  ),
  HafizSurah(
    id: 10,
    arabicName: 'يونس',
    turkishName: 'Yûnus',
    ayahCount: 109,
    juz: 11,
    page: 208,
    kind: 'Mekki',
    meaning: 'Yunus',
  ),
  HafizSurah(
    id: 36,
    arabicName: 'يس',
    turkishName: 'Yâsîn',
    ayahCount: 83,
    juz: 22,
    page: 440,
    kind: 'Mekki',
    meaning: 'Yâ-Sîn',
  ),
  HafizSurah(
    id: 55,
    arabicName: 'الرحمن',
    turkishName: 'Rahmân',
    ayahCount: 78,
    juz: 27,
    page: 531,
    kind: 'Medeni',
    meaning: 'Rahmân',
  ),
  HafizSurah(
    id: 56,
    arabicName: 'الواقعة',
    turkishName: 'Vâkıa',
    ayahCount: 96,
    juz: 27,
    page: 534,
    kind: 'Mekki',
    meaning: 'Kıyamet',
  ),
  HafizSurah(
    id: 67,
    arabicName: 'الملك',
    turkishName: 'Mülk',
    ayahCount: 30,
    juz: 29,
    page: 562,
    kind: 'Mekki',
    meaning: 'Mülk',
  ),
  HafizSurah(
    id: 78,
    arabicName: 'النبأ',
    turkishName: 'Nebe',
    ayahCount: 40,
    juz: 30,
    page: 582,
    kind: 'Mekki',
    meaning: 'Haber',
  ),
  HafizSurah(
    id: 87,
    arabicName: 'الأعلى',
    turkishName: 'A\'lâ',
    ayahCount: 19,
    juz: 30,
    page: 591,
    kind: 'Mekki',
    meaning: 'En Yüce',
  ),
  HafizSurah(
    id: 93,
    arabicName: 'الضحى',
    turkishName: 'Duhâ',
    ayahCount: 11,
    juz: 30,
    page: 596,
    kind: 'Mekki',
    meaning: 'Kuşluk',
  ),
  HafizSurah(
    id: 94,
    arabicName: 'الشرح',
    turkishName: 'İnşirâh',
    ayahCount: 8,
    juz: 30,
    page: 596,
    kind: 'Mekki',
    meaning: 'Açma',
  ),
  HafizSurah(
    id: 95,
    arabicName: 'التين',
    turkishName: 'Tîn',
    ayahCount: 8,
    juz: 30,
    page: 597,
    kind: 'Mekki',
    meaning: 'İncir',
  ),
  HafizSurah(
    id: 96,
    arabicName: 'العلق',
    turkishName: 'Alak',
    ayahCount: 19,
    juz: 30,
    page: 597,
    kind: 'Mekki',
    meaning: 'Asılıp Tutunan',
  ),
  HafizSurah(
    id: 97,
    arabicName: 'القدر',
    turkishName: 'Kadir',
    ayahCount: 5,
    juz: 30,
    page: 598,
    kind: 'Mekki',
    meaning: 'Kadir Gecesi',
  ),
  HafizSurah(
    id: 99,
    arabicName: 'الزلزلة',
    turkishName: 'Zilzâl',
    ayahCount: 8,
    juz: 30,
    page: 599,
    kind: 'Medeni',
    meaning: 'Deprem',
  ),
  HafizSurah(
    id: 100,
    arabicName: 'العاديات',
    turkishName: 'Âdiyât',
    ayahCount: 11,
    juz: 30,
    page: 599,
    kind: 'Mekki',
    meaning: 'Koşanlar',
  ),
  HafizSurah(
    id: 101,
    arabicName: 'القارعة',
    turkishName: 'Kâria',
    ayahCount: 11,
    juz: 30,
    page: 600,
    kind: 'Mekki',
    meaning: 'Çarpan',
  ),
  HafizSurah(
    id: 102,
    arabicName: 'التكاثر',
    turkishName: 'Tekâsür',
    ayahCount: 8,
    juz: 30,
    page: 600,
    kind: 'Mekki',
    meaning: 'Çokluk',
  ),
  HafizSurah(
    id: 103,
    arabicName: 'العصر',
    turkishName: 'Asr',
    ayahCount: 3,
    juz: 30,
    page: 601,
    kind: 'Mekki',
    meaning: 'İkindi Vakti',
  ),
  HafizSurah(
    id: 104,
    arabicName: 'الهمزة',
    turkishName: 'Hümeze',
    ayahCount: 9,
    juz: 30,
    page: 601,
    kind: 'Mekki',
    meaning: 'Dedikoducu',
  ),
  HafizSurah(
    id: 105,
    arabicName: 'الفيل',
    turkishName: 'Fîl',
    ayahCount: 5,
    juz: 30,
    page: 601,
    kind: 'Mekki',
    meaning: 'Fil',
  ),
  HafizSurah(
    id: 106,
    arabicName: 'قريش',
    turkishName: 'Kureyş',
    ayahCount: 4,
    juz: 30,
    page: 602,
    kind: 'Mekki',
    meaning: 'Kureyş Kabilesi',
  ),
  HafizSurah(
    id: 107,
    arabicName: 'الماعون',
    turkishName: 'Mâûn',
    ayahCount: 7,
    juz: 30,
    page: 602,
    kind: 'Mekki',
    meaning: 'Yardım',
  ),
  HafizSurah(
    id: 108,
    arabicName: 'الكوثر',
    turkishName: 'Kevser',
    ayahCount: 3,
    juz: 30,
    page: 602,
    kind: 'Mekki',
    meaning: 'Kevser Havuzu',
  ),
  HafizSurah(
    id: 109,
    arabicName: 'الكافرون',
    turkishName: 'Kâfirûn',
    ayahCount: 6,
    juz: 30,
    page: 603,
    kind: 'Mekki',
    meaning: 'Kâfirler',
  ),
  HafizSurah(
    id: 110,
    arabicName: 'النصر',
    turkishName: 'Nasr',
    ayahCount: 3,
    juz: 30,
    page: 603,
    kind: 'Medeni',
    meaning: 'Yardım',
  ),
  HafizSurah(
    id: 111,
    arabicName: 'المسد',
    turkishName: 'Tebbet',
    ayahCount: 5,
    juz: 30,
    page: 603,
    kind: 'Mekki',
    meaning: 'Bükülmüş İp',
  ),
  HafizSurah(
    id: 112,
    arabicName: 'الإخلاص',
    turkishName: 'İhlâs',
    ayahCount: 4,
    juz: 30,
    page: 604,
    kind: 'Mekki',
    meaning: 'Samimiyet',
  ),
  HafizSurah(
    id: 113,
    arabicName: 'الفلق',
    turkishName: 'Felak',
    ayahCount: 5,
    juz: 30,
    page: 604,
    kind: 'Mekki',
    meaning: 'Şafak',
  ),
  HafizSurah(
    id: 114,
    arabicName: 'الناس',
    turkishName: 'Nâs',
    ayahCount: 6,
    juz: 30,
    page: 604,
    kind: 'Mekki',
    meaning: 'İnsanlar',
  ),
];

const hafizAyahData = {
  1: [
    HafizAyah(
      id: 1,
      arabic: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ',
      meaning: 'Rahmân ve Rahîm olan Allah\'ın adıyla.',
    ),
    HafizAyah(
      id: 2,
      arabic: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ',
      meaning: 'Hamd, âlemlerin Rabbi Allah\'a mahsustur.',
    ),
    HafizAyah(
      id: 3,
      arabic: 'الرَّحْمَٰنِ الرَّحِيمِ',
      meaning: 'O, Rahmân\'dır, Rahîm\'dir.',
    ),
    HafizAyah(
      id: 4,
      arabic: 'مَالِكِ يَوْمِ الدِّينِ',
      meaning: 'Din gününün sahibidir.',
    ),
    HafizAyah(
      id: 5,
      arabic: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ',
      meaning: 'Yalnız Sana ibadet eder, yalnız Senden yardım dileriz.',
    ),
    HafizAyah(
      id: 6,
      arabic: 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ',
      meaning: 'Bizi doğru yola ilet.',
    ),
    HafizAyah(
      id: 7,
      arabic:
          'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ',
      meaning:
          'Nimet verdiklerinin yoluna; gazaba uğrayanların ve sapıtanların yoluna değil.',
    ),
  ],
  97: [
    HafizAyah(
      id: 1,
      arabic: 'إِنَّا أَنزَلْنَاهُ فِي لَيْلَةِ الْقَدْرِ',
      meaning: 'Şüphesiz biz onu Kadir gecesinde indirdik.',
    ),
    HafizAyah(
      id: 2,
      arabic: 'وَمَا أَدْرَاكَ مَا لَيْلَةُ الْقَدْرِ',
      meaning: 'Kadir gecesinin ne olduğunu sen bilir misin?',
    ),
    HafizAyah(
      id: 3,
      arabic: 'لَيْلَةُ الْقَدْرِ خَيْرٌ مِّنْ أَلْفِ شَهْرٍ',
      meaning: 'Kadir gecesi bin aydan hayırlıdır.',
    ),
    HafizAyah(
      id: 4,
      arabic:
          'تَنَزَّلُ الْمَلَائِكَةُ وَالرُّوحُ فِيهَا بِإِذْنِ رَبِّهِم مِّن كُلِّ أَمْرٍ',
      meaning:
          'Melekler ve Ruh o gecede Rablerinin izniyle her türlü iş için inerler.',
    ),
    HafizAyah(
      id: 5,
      arabic: 'سَلَامٌ هِيَ حَتَّىٰ مَطْلَعِ الْفَجْرِ',
      meaning: 'O gece tan yeri ağarıncaya kadar esenliktir.',
    ),
  ],
  103: [
    HafizAyah(id: 1, arabic: 'وَالْعَصْرِ', meaning: 'Asra yemin olsun ki,'),
    HafizAyah(
      id: 2,
      arabic: 'إِنَّ الْإِنسَانَ لَفِي خُسْرٍ',
      meaning: 'İnsan gerçekten ziyan içindedir.',
    ),
    HafizAyah(
      id: 3,
      arabic:
          'إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ',
      meaning:
          'Ancak iman edip salih amel işleyenler, birbirlerine hakkı ve sabrı tavsiye edenler müstesna.',
    ),
  ],
  105: [
    HafizAyah(
      id: 1,
      arabic: 'أَلَمْ تَرَ كَيْفَ فَعَلَ رَبُّكَ بِأَصْحَابِ الْفِيلِ',
      meaning: 'Rabbinin fil sahiplerine ne yaptığını görmedin mi?',
    ),
    HafizAyah(
      id: 2,
      arabic: 'أَلَمْ يَجْعَلْ كَيْدَهُمْ فِي تَضْلِيلٍ',
      meaning: 'Onların tuzaklarını boşa çıkarmadı mı?',
    ),
    HafizAyah(
      id: 3,
      arabic: 'وَأَرْسَلَ عَلَيْهِمْ طَيْرًا أَبَابِيلَ',
      meaning: 'Üzerlerine sürü sürü kuşlar gönderdi.',
    ),
    HafizAyah(
      id: 4,
      arabic: 'تَرْمِيهِم بِحِجَارَةٍ مِّن سِجِّيلٍ',
      meaning: 'Onlara pişkin çamurdan taşlar atıyorlardı.',
    ),
    HafizAyah(
      id: 5,
      arabic: 'فَجَعَلَهُمْ كَعَصْفٍ مَّأْكُولٍ',
      meaning: 'Sonunda onları yenilmiş ekin yaprağı gibi yaptı.',
    ),
  ],
  106: [
    HafizAyah(
      id: 1,
      arabic: 'لِإِيلَافِ قُرَيْشٍ',
      meaning: 'Kureyş\'in güvenliği için,',
    ),
    HafizAyah(
      id: 2,
      arabic: 'إِيلَافِهِمْ رِحْلَةَ الشِّتَاءِ وَالصَّيْفِ',
      meaning: 'Kış ve yaz seyahatlerindeki güvenlikleri için,',
    ),
    HafizAyah(
      id: 3,
      arabic: 'فَلْيَعْبُدُوا رَبَّ هَٰذَا الْبَيْتِ',
      meaning: 'Bu Evin Rabbine kulluk etsinler.',
    ),
    HafizAyah(
      id: 4,
      arabic: 'الَّذِي أَطْعَمَهُم مِّن جُوعٍ وَآمَنَهُم مِّنْ خَوْفٍ',
      meaning:
          'O ki, kendilerini açlıktan doyurmuş ve korkudan emin kılmıştır.',
    ),
  ],
  108: [
    HafizAyah(
      id: 1,
      arabic: 'إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ',
      meaning: 'Şüphesiz biz sana Kevser\'i verdik.',
    ),
    HafizAyah(
      id: 2,
      arabic: 'فَصَلِّ لِرَبِّكَ وَانْحَرْ',
      meaning: 'O halde Rabbin için namaz kıl ve kurban kes.',
    ),
    HafizAyah(
      id: 3,
      arabic: 'إِنَّ شَانِئَكَ هُوَ الْأَبْتَرُ',
      meaning: 'Asıl sonu kesik olan, sana buğzeden kimsedir.',
    ),
  ],
  109: [
    HafizAyah(
      id: 1,
      arabic: 'قُلْ يَا أَيُّهَا الْكَافِرُونَ',
      meaning: 'De ki: Ey kâfirler!',
    ),
    HafizAyah(
      id: 2,
      arabic: 'لَا أَعْبُدُ مَا تَعْبُدُونَ',
      meaning: 'Ben sizin taptıklarınıza tapmam.',
    ),
    HafizAyah(
      id: 3,
      arabic: 'وَلَا أَنتُمْ عَابِدُونَ مَا أَعْبُدُ',
      meaning: 'Siz de benim taptığıma tapmazsınız.',
    ),
    HafizAyah(
      id: 4,
      arabic: 'وَلَا أَنَا عَابِدٌ مَّا عَبَدتُّمْ',
      meaning: 'Ben sizin taptıklarınıza tapacak değilim.',
    ),
    HafizAyah(
      id: 5,
      arabic: 'وَلَا أَنتُمْ عَابِدُونَ مَا أَعْبُدُ',
      meaning: 'Siz de benim taptığıma tapacak değilsiniz.',
    ),
    HafizAyah(
      id: 6,
      arabic: 'لَكُمْ دِينُكُمْ وَلِيَ دِينِ',
      meaning: 'Sizin dininiz size, benim dinim banadır.',
    ),
  ],
  110: [
    HafizAyah(
      id: 1,
      arabic: 'إِذَا جَاءَ نَصْرُ اللَّهِ وَالْفَتْحُ',
      meaning: 'Allah\'ın yardımı ve fetih geldiğinde,',
    ),
    HafizAyah(
      id: 2,
      arabic: 'وَرَأَيْتَ النَّاسَ يَدْخُلُونَ فِي دِينِ اللَّهِ أَفْوَاجًا',
      meaning:
          'İnsanların bölük bölük Allah\'ın dinine girdiklerini gördüğünde,',
    ),
    HafizAyah(
      id: 3,
      arabic:
          'فَسَبِّحْ بِحَمْدِ رَبِّكَ وَاسْتَغْفِرْهُ ۚ إِنَّهُ كَانَ تَوَّابًا',
      meaning: 'Rabbini hamd ile tesbih et ve O\'ndan mağfiret dile.',
    ),
  ],
  111: [
    HafizAyah(
      id: 1,
      arabic: 'تَبَّتْ يَدَا أَبِي لَهَبٍ وَتَبَّ',
      meaning: 'Ebû Leheb\'in iki eli kurusun! Kurudu da.',
    ),
    HafizAyah(
      id: 2,
      arabic: 'مَا أَغْنَىٰ عَنْهُ مَالُهُ وَمَا كَسَبَ',
      meaning: 'Malı ve kazandıkları ona fayda vermedi.',
    ),
    HafizAyah(
      id: 3,
      arabic: 'سَيَصْلَىٰ نَارًا ذَاتَ لَهَبٍ',
      meaning: 'Alevli bir ateşe girecektir.',
    ),
    HafizAyah(
      id: 4,
      arabic: 'وَامْرَأَتُهُ حَمَّالَةَ الْحَطَبِ',
      meaning: 'Karısı da odun taşıyıcı olarak.',
    ),
    HafizAyah(
      id: 5,
      arabic: 'فِي جِيدِهَا حَبْلٌ مِّن مَّسَدٍ',
      meaning: 'Boynunda bükülmüş hurma lifinden bir ip olduğu halde.',
    ),
  ],
  112: [
    HafizAyah(
      id: 1,
      arabic: 'قُلْ هُوَ اللَّهُ أَحَدٌ',
      meaning: 'De ki: O, Allah birdir.',
    ),
    HafizAyah(id: 2, arabic: 'اللَّهُ الصَّمَدُ', meaning: 'Allah Samed\'dir.'),
    HafizAyah(
      id: 3,
      arabic: 'لَمْ يَلِدْ وَلَمْ يُولَدْ',
      meaning: 'Doğurmamış ve doğurulmamıştır.',
    ),
    HafizAyah(
      id: 4,
      arabic: 'وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ',
      meaning: 'Hiçbir şey O\'nun dengi değildir.',
    ),
  ],
  113: [
    HafizAyah(
      id: 1,
      arabic: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ',
      meaning: 'De ki: Sabahın Rabbine sığınırım.',
    ),
    HafizAyah(
      id: 2,
      arabic: 'مِن شَرِّ مَا خَلَقَ',
      meaning: 'Yarattığı şeylerin şerrinden,',
    ),
    HafizAyah(
      id: 3,
      arabic: 'وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ',
      meaning: 'Karanlığı çöktüğü zaman gecenin şerrinden,',
    ),
    HafizAyah(
      id: 4,
      arabic: 'وَمِن شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ',
      meaning: 'Düğümlere üfleyenlerin şerrinden,',
    ),
    HafizAyah(
      id: 5,
      arabic: 'وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ',
      meaning: 'Haset ettiği zaman hasetçinin şerrinden.',
    ),
  ],
  114: [
    HafizAyah(
      id: 1,
      arabic: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ',
      meaning: 'De ki: İnsanların Rabbine sığınırım.',
    ),
    HafizAyah(
      id: 2,
      arabic: 'مَلِكِ النَّاسِ',
      meaning: 'İnsanların Melikine,',
    ),
    HafizAyah(
      id: 3,
      arabic: 'إِلَٰهِ النَّاسِ',
      meaning: 'İnsanların İlahına,',
    ),
    HafizAyah(
      id: 4,
      arabic: 'مِن شَرِّ الْوَسْوَاسِ الْخَنَّاسِ',
      meaning: 'Sinsi vesvesecinin şerrinden.',
    ),
    HafizAyah(
      id: 5,
      arabic: 'الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ',
      meaning: 'O ki insanların göğüslerine vesvese verir.',
    ),
    HafizAyah(
      id: 6,
      arabic: 'مِنَ الْجِنَّةِ وَالنَّاسِ',
      meaning: 'Gerek cinlerden, gerek insanlardan.',
    ),
  ],
};

List<HafizAyah> hafizAyahsFor(HafizSurah surah) {
  final data = hafizAyahData[surah.id];
  if (data != null) return data;
  final visibleCount = surah.ayahCount > 15 ? 15 : surah.ayahCount;
  return List.generate(
    visibleCount,
    (index) => HafizAyah(
      id: index + 1,
      arabic: '﴿ ${surah.arabicName} ${index + 1} ﴾',
      meaning: '${surah.turkishName} suresi ${index + 1}. ayetin anlam alanı.',
    ),
  );
}

int hafizVisibleAyahCount(HafizSurah surah) => hafizAyahsFor(surah).length;

final hafizTotalAyahCount = hafizSurahs.fold(
  0,
  (sum, surah) => sum + surah.ayahCount,
);

class UswaHafizShell extends StatefulWidget {
  const UswaHafizShell({
    super.key,
    required this.learners,
    required this.initialActiveLearnerIndex,
    required this.onBack,
    required this.onParentAccess,
    required this.onLearnersChanged,
    required this.onActiveLearnerChanged,
  });

  final List<HafizLearner> learners;
  final int initialActiveLearnerIndex;
  final VoidCallback onBack;
  final VoidCallback onParentAccess;
  final ValueChanged<List<HafizLearner>> onLearnersChanged;
  final ValueChanged<int> onActiveLearnerChanged;

  @override
  State<UswaHafizShell> createState() => _UswaHafizShellState();
}

class _UswaHafizShellState extends State<UswaHafizShell> {
  final TextEditingController _searchController = TextEditingController();
  final AudioPlayer _hafizPlayer = AudioPlayer();
  final ScrollController _detailScrollController = ScrollController();
  final List<Color> _learnerColors = const [
    SayeColors.primary,
    SayeColors.secondary,
    SayeColors.terracotta,
  ];
  late List<HafizLearner> _learners;
  final Map<String, GlobalKey> _ayahCardKeys = {};

  HafizTab _tab = HafizTab.home;
  late int _activeLearnerIndex;
  bool _hasSelectedLearner = false;
  HafizSurah? _selectedSurah;
  final Map<int, List<HafizAyah>> _verseCache = {};
  List<HafizSurah> _remoteSurahs = const [];
  List<HafizAyah> _selectedVerses = const [];
  bool _loadingSurahs = true;
  bool _loadingVerses = false;
  String? _loadError;
  String _filter = 'all';
  bool _showMeaning = true;
  int _repeatCount = 3;
  double _speed = 1.0;
  String _selectedReciterId = 'eymen-rusdu-suveyd';
  String _selectedFontId = 'font-quran';
  double _arabicFontSize = 30;
  final double _arabicLineHeight = 1.85;
  int? _playingAyahId;
  int _currentRepeat = 0;
  Timer? _repeatTimer;
  int _practiceSessionId = 0;
  Completer<void>? _practicePlaybackCompleter;
  StreamSubscription<void>? _practicePlaybackSubscription;

  HafizLearner get _activeLearner => _learners[_activeLearnerIndex];

  @override
  void initState() {
    super.initState();
    _learners = List<HafizLearner>.from(widget.learners);
    _activeLearnerIndex = widget.initialActiveLearnerIndex.clamp(
      0,
      _learners.isEmpty ? 0 : _learners.length - 1,
    );
    unawaited(_hafizPlayer.setReleaseMode(ReleaseMode.stop));
    _loadSurahs();
  }

  @override
  void dispose() {
    _repeatTimer?.cancel();
    _practicePlaybackSubscription?.cancel();
    _hafizPlayer.dispose();
    _searchController.dispose();
    _detailScrollController.dispose();
    super.dispose();
  }

  List<HafizSurah> get _allSurahs =>
      _remoteSurahs.isNotEmpty ? _remoteSurahs : hafizSurahs;
  int get _allAyahCount =>
      _allSurahs.fold(0, (sum, surah) => sum + surah.ayahCount);

  void _increaseArabicFontSize() {
    setState(() => _arabicFontSize = (_arabicFontSize + 2).clamp(24.0, 42.0));
  }

  void _decreaseArabicFontSize() {
    setState(() => _arabicFontSize = (_arabicFontSize - 2).clamp(24.0, 42.0));
  }

  HafizSurah? _surahById(int surahId) {
    for (final surah in _allSurahs) {
      if (surah.id == surahId) return surah;
    }
    return null;
  }

  MapEntry<int, int>? _continueEntryFor(HafizLearner learner) {
    for (final surahId in learner.recentSurahs) {
      final ayahId = learner.currentAyahBySurah[surahId];
      if (ayahId != null) {
        return MapEntry(surahId, ayahId);
      }
    }
    if (learner.currentAyahBySurah.isEmpty) return null;
    final first = learner.currentAyahBySurah.entries.first;
    return MapEntry(first.key, first.value);
  }

  String _ayahCardKeyName(int surahId, int ayahId) => '$surahId-$ayahId';

  GlobalKey _ayahCardKeyFor(int surahId, int ayahId) {
    final keyName = _ayahCardKeyName(surahId, ayahId);
    return _ayahCardKeys.putIfAbsent(keyName, GlobalKey.new);
  }

  void _scrollToAyah(int surahId, int ayahId) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final key = _ayahCardKeys[_ayahCardKeyName(surahId, ayahId)];
      final context = key?.currentContext;
      if (context == null) return;
      Scrollable.ensureVisible(
        context,
        duration: const Duration(milliseconds: 420),
        curve: Curves.easeOutCubic,
        alignment: .12,
      );
    });
  }

  List<HafizSurah> get _filteredSurahs {
    final query = _searchController.text.trim().toLowerCase();
    return _allSurahs.where((surah) {
      final matchesQuery =
          query.isEmpty ||
          surah.turkishName.toLowerCase().contains(query) ||
          surah.arabicName.contains(query) ||
          surah.meaning.toLowerCase().contains(query);
      final memorized = _activeLearner.memorizedSurahs.contains(surah.id);
      final matchesFilter = switch (_filter) {
        'mekki' => surah.kind == 'Mekki',
        'medeni' => surah.kind == 'Medeni',
        'memorized' => memorized,
        'working' => !memorized,
        _ => true,
      };
      return matchesQuery && matchesFilter;
    }).toList();
  }

  Future<void> _loadSurahs() async {
    setState(() {
      _loadingSurahs = true;
      _loadError = null;
    });

    try {
      final client = HttpClient();
      final uri = Uri.parse(
        'https://api.quran.com/api/v4/chapters?language=tr',
      );
      final request = await client.getUrl(uri);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.headers.set(HttpHeaders.userAgentHeader, 'UswaHafizFlutter/1.0');
      final response = await request.close();
      final body = await utf8.decodeStream(response);
      client.close(force: true);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('Sure listesi alınamadı: ${response.statusCode}');
      }
      final json = jsonDecode(body) as Map<String, dynamic>;
      final chapters = json['chapters'] as List<dynamic>? ?? const [];
      final fetched = chapters.whereType<Map<String, dynamic>>().map((chapter) {
        final translated =
            chapter['translated_name'] as Map<String, dynamic>? ??
            const <String, dynamic>{};
        return HafizSurah(
          id: chapter['id'] as int,
          arabicName: (chapter['name_arabic'] ?? '') as String,
          turkishName: (chapter['name_simple'] ?? '') as String,
          ayahCount: chapter['verses_count'] as int? ?? 0,
          juz: chapter['revelation_order'] as int? ?? 0,
          page:
              chapter['pages'] is List && (chapter['pages'] as List).isNotEmpty
              ? ((chapter['pages'] as List).first as num).toInt()
              : 0,
          kind:
              ((chapter['revelation_place'] ?? '') as String).toLowerCase() ==
                  'madinah'
              ? 'Medeni'
              : 'Mekki',
          meaning: (translated['name'] ?? '') as String,
        );
      }).toList();

      if (!mounted) return;
      setState(() {
        _remoteSurahs = fetched;
        _loadingSurahs = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadingSurahs = false;
        _loadError = 'Sure listesi çevrim içi yüklenemedi.';
      });
    }
  }

  Future<void> _loadVersesForSurah(int surahId) async {
    if (_verseCache.containsKey(surahId)) {
      setState(() => _selectedVerses = _verseCache[surahId]!);
      return;
    }

    setState(() {
      _loadingVerses = true;
      _selectedVerses = const [];
    });

    try {
      final client = HttpClient();
      final uri = Uri.parse(
        'https://api.quran.com/api/v4/verses/by_chapter/$surahId?language=tr&words=false&translations=77&fields=text_uthmani',
      );
      final request = await client.getUrl(uri);
      request.headers.set(HttpHeaders.acceptHeader, 'application/json');
      request.headers.set(HttpHeaders.userAgentHeader, 'UswaHafizFlutter/1.0');
      final response = await request.close();
      final body = await utf8.decodeStream(response);
      client.close(force: true);
      if (response.statusCode < 200 || response.statusCode >= 300) {
        throw HttpException('Ayetler alınamadı: ${response.statusCode}');
      }
      final json = jsonDecode(body) as Map<String, dynamic>;
      final verses = json['verses'] as List<dynamic>? ?? const [];
      final fetched = verses.whereType<Map<String, dynamic>>().map((verse) {
        final translations =
            verse['translations'] as List<dynamic>? ?? const [];
        final firstTranslation = translations.isNotEmpty
            ? translations.first as Map<String, dynamic>
            : const <String, dynamic>{};
        final meaning = ((firstTranslation['text'] ?? '') as String)
            .replaceAll(RegExp(r'<[^>]*>'), '')
            .trim();
        return HafizAyah(
          id: verse['verse_number'] as int? ?? 0,
          arabic: (verse['text_uthmani'] ?? '') as String,
          meaning: meaning,
          verseKey: (verse['verse_key'] ?? '') as String,
        );
      }).toList();

      if (!mounted) return;
      setState(() {
        _verseCache[surahId] = fetched;
        _selectedVerses = fetched;
        _loadingVerses = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loadingVerses = false;
        _selectedVerses = hafizAyahsFor(_selectedSurah!);
      });
    }
  }

  void _selectLearner(int index) {
    setState(() {
      _activeLearnerIndex = index;
      _hasSelectedLearner = true;
      _repeatTimer?.cancel();
    });
    unawaited(_stopPractice());
    widget.onActiveLearnerChanged(_activeLearnerIndex);
  }

  void _updateActiveLearner(
    HafizLearner Function(HafizLearner learner) update,
  ) {
    setState(() {
      _learners[_activeLearnerIndex] = update(_activeLearner);
    });
    widget.onLearnersChanged(List<HafizLearner>.from(_learners));
  }

  List<int> _pushRecent(List<int> source, int surahId) {
    final result = [surahId, ...source.where((item) => item != surahId)];
    return result.take(5).toList();
  }

  Future<void> _openSurah(HafizSurah surah) async {
    await _stopPractice();
    final continueAyahId = _activeLearner.currentAyahBySurah[surah.id];
    setState(() {
      _selectedSurah = surah;
    });
    _updateActiveLearner(
      (learner) => learner.copyWith(
        recentSurahs: _pushRecent(learner.recentSurahs, surah.id),
      ),
    );
    await _loadVersesForSurah(surah.id);
    if (continueAyahId != null) {
      _scrollToAyah(surah.id, continueAyahId);
    }
  }

  void _closeSurah() {
    unawaited(_stopPractice());
    setState(() {
      _selectedSurah = null;
      _selectedVerses = const [];
    });
  }

  void _toggleSurahMemorized(HafizSurah surah) {
    final ayahs = _selectedSurah?.id == surah.id && _selectedVerses.isNotEmpty
        ? _selectedVerses
        : hafizAyahsFor(surah);
    _updateActiveLearner((learner) {
      final memorizedSurahs = Set<int>.from(learner.memorizedSurahs);
      final memorizedAyahs = _cloneAyahMap(learner.memorizedAyahs);
      final currentAyahBySurah = Map<int, int>.from(learner.currentAyahBySurah);
      var todayDone = learner.todayDone;
      if (memorizedSurahs.contains(surah.id)) {
        memorizedSurahs.remove(surah.id);
        memorizedAyahs.remove(surah.id);
        todayDone = todayDone > 0 ? todayDone - 1 : 0;
      } else {
        memorizedSurahs.add(surah.id);
        memorizedAyahs[surah.id] = {for (final ayah in ayahs) ayah.id};
        currentAyahBySurah.remove(surah.id);
        todayDone += 1;
      }
      return learner.copyWith(
        memorizedSurahs: memorizedSurahs,
        memorizedAyahs: memorizedAyahs,
        currentAyahBySurah: currentAyahBySurah,
        todayDone: todayDone,
        recentSurahs: _pushRecent(learner.recentSurahs, surah.id),
      );
    });
  }

  void _toggleAyahMemorized(HafizSurah surah, int ayahId) {
    final ayahs = _selectedSurah?.id == surah.id && _selectedVerses.isNotEmpty
        ? _selectedVerses
        : hafizAyahsFor(surah);
    _updateActiveLearner((learner) {
      final memorizedAyahs = _cloneAyahMap(learner.memorizedAyahs);
      final memorizedSurahs = Set<int>.from(learner.memorizedSurahs);
      final currentAyahBySurah = Map<int, int>.from(learner.currentAyahBySurah);
      final ayahSet = Set<int>.from(memorizedAyahs[surah.id] ?? <int>{});
      var todayDone = learner.todayDone;

      if (ayahSet.contains(ayahId)) {
        ayahSet.remove(ayahId);
        todayDone = todayDone > 0 ? todayDone - 1 : 0;
      } else {
        ayahSet.add(ayahId);
        todayDone += 1;
      }

      if (ayahSet.isEmpty) {
        memorizedAyahs.remove(surah.id);
      } else {
        memorizedAyahs[surah.id] = ayahSet;
      }

      if (ayahSet.length == ayahs.length) {
        memorizedSurahs.add(surah.id);
        currentAyahBySurah.remove(surah.id);
      } else {
        memorizedSurahs.remove(surah.id);
      }

      return learner.copyWith(
        memorizedAyahs: memorizedAyahs,
        memorizedSurahs: memorizedSurahs,
        currentAyahBySurah: currentAyahBySurah,
        todayDone: todayDone,
        recentSurahs: _pushRecent(learner.recentSurahs, surah.id),
      );
    });
  }

  void _toggleContinueSpot(HafizSurah surah, int ayahId) {
    _updateActiveLearner((learner) {
      final currentAyahBySurah = Map<int, int>.from(learner.currentAyahBySurah);
      if (currentAyahBySurah[surah.id] == ayahId) {
        currentAyahBySurah.remove(surah.id);
      } else {
        currentAyahBySurah[surah.id] = ayahId;
      }
      return learner.copyWith(
        currentAyahBySurah: currentAyahBySurah,
        recentSurahs: _pushRecent(learner.recentSurahs, surah.id),
      );
    });
  }

  void _continueFromAyah(HafizSurah surah, HafizAyah ayah) {
    _updateActiveLearner((learner) {
      final currentAyahBySurah = Map<int, int>.from(learner.currentAyahBySurah);
      currentAyahBySurah[surah.id] = ayah.id;
      return learner.copyWith(
        currentAyahBySurah: currentAyahBySurah,
        recentSurahs: _pushRecent(learner.recentSurahs, surah.id),
      );
    });
    _scrollToAyah(surah.id, ayah.id);
    unawaited(_startPractice(ayah));
  }

  Future<void> _stopPractice() async {
    _practiceSessionId += 1;
    _repeatTimer?.cancel();
    await _practicePlaybackSubscription?.cancel();
    _practicePlaybackSubscription = null;
    if (_practicePlaybackCompleter != null &&
        !_practicePlaybackCompleter!.isCompleted) {
      _practicePlaybackCompleter!.complete();
    }
    _practicePlaybackCompleter = null;
    await _hafizPlayer.stop();
    if (!mounted) return;
    setState(() {
      _playingAyahId = null;
      _currentRepeat = 0;
    });
  }

  Future<void> _playPracticeIteration(String url, int sessionId) async {
    final completer = Completer<void>();
    Duration? trackDuration;
    var lastPosition = Duration.zero;

    void completePlayback() {
      if (!completer.isCompleted) {
        completer.complete();
      }
    }

    _practicePlaybackCompleter = completer;
    final completeSubscription = _hafizPlayer.onPlayerComplete.listen((_) {
      completePlayback();
    });
    final durationSubscription = _hafizPlayer.onDurationChanged.listen((
      duration,
    ) {
      trackDuration = duration;
    });
    final positionSubscription = _hafizPlayer.onPositionChanged.listen((
      position,
    ) {
      lastPosition = position;
      final duration = trackDuration;
      if (duration == null) return;
      if (duration.inMilliseconds <= 0) return;
      if (position >= duration - const Duration(milliseconds: 180)) {
        completePlayback();
      }
    });

    _practicePlaybackSubscription = completeSubscription;

    try {
      await _hafizPlayer.stop();
      await _hafizPlayer.setPlaybackRate(_speed);
      await _hafizPlayer.play(UrlSource(url));
      await completer.future.timeout(
        const Duration(minutes: 2),
        onTimeout: () => completePlayback(),
      );

      if (sessionId != _practiceSessionId) {
        return;
      }

      final duration = trackDuration;
      if (duration != null &&
          duration.inMilliseconds > 0 &&
          lastPosition < duration - const Duration(milliseconds: 180)) {
        final remaining = duration - lastPosition;
        var buffer = remaining + const Duration(milliseconds: 220);
        if (buffer < const Duration(milliseconds: 180)) {
          buffer = const Duration(milliseconds: 180);
        } else if (buffer > const Duration(seconds: 8)) {
          buffer = const Duration(seconds: 8);
        }
        await Future<void>.delayed(buffer);
      }
    } finally {
      await completeSubscription.cancel();
      await durationSubscription.cancel();
      await positionSubscription.cancel();
      if (identical(_practicePlaybackCompleter, completer)) {
        _practicePlaybackCompleter = null;
      }
      if (identical(_practicePlaybackSubscription, completeSubscription)) {
        _practicePlaybackSubscription = null;
      }
    }
  }

  Future<void> _startPractice(HafizAyah ayah) async {
    if (_playingAyahId == ayah.id) {
      await _stopPractice();
      return;
    }

    await _stopPractice();
    final sessionId = ++_practiceSessionId;

    if (ayah.verseKey.isEmpty) {
      if (!mounted) return;
      setState(() {
        _playingAyahId = ayah.id;
        _currentRepeat = 1;
      });
      _repeatTimer = Timer.periodic(
        Duration(milliseconds: (2200 / _speed).round()),
        (timer) {
          if (!mounted || sessionId != _practiceSessionId) {
            timer.cancel();
            return;
          }
          if (_currentRepeat >= _repeatCount) {
            timer.cancel();
            unawaited(_stopPractice());
            return;
          }
          setState(() => _currentRepeat += 1);
        },
      );
      return;
    }

    final url = hafizVerseAudioUrl(ayah.verseKey, _selectedReciterId);
    final repeatTarget = _repeatCount;
    if (!mounted) return;
    setState(() {
      _playingAyahId = ayah.id;
      _currentRepeat = 1;
    });

    try {
      for (var i = 1; i <= repeatTarget; i++) {
        if (!mounted || sessionId != _practiceSessionId) return;
        if (_currentRepeat != i) {
          setState(() => _currentRepeat = i);
        }
        await _playPracticeIteration(url, sessionId);

        if (!mounted || sessionId != _practiceSessionId) return;
      }
      await _stopPractice();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Bu ayetin sesi şu an oynatılamadı.')),
      );
      await _stopPractice();
    }
  }

  Future<void> _showAddLearnerDialog() async {
    if (_learners.length >= 3) return;
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => const _AddHafizLearnerDialog(),
    );

    if (!mounted || name == null || name.isEmpty) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        _learners.add(
          HafizLearner(
            name: name,
            badgeColor: _learnerColors[_learners.length],
            dailyGoal: 4,
            todayDone: 0,
            streak: 1,
          ),
        );
        _activeLearnerIndex = _learners.length - 1;
        _hasSelectedLearner = true;
      });
      widget.onLearnersChanged(List<HafizLearner>.from(_learners));
      widget.onActiveLearnerChanged(_activeLearnerIndex);
    });
  }

  double _overallProgress(HafizLearner learner) {
    var memorizedAyahCount = 0;
    for (final surah in _allSurahs) {
      if (learner.memorizedSurahs.contains(surah.id)) {
        memorizedAyahCount += surah.ayahCount;
        continue;
      }
      memorizedAyahCount += learner.memorizedAyahs[surah.id]?.length ?? 0;
    }
    return _allAyahCount == 0 ? 0 : memorizedAyahCount / _allAyahCount;
  }

  int _memorizedAyahCount(HafizLearner learner) {
    var total = 0;
    for (final surah in _allSurahs) {
      if (learner.memorizedSurahs.contains(surah.id)) {
        total += surah.ayahCount;
      } else {
        total += learner.memorizedAyahs[surah.id]?.length ?? 0;
      }
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 768;

    if (!_hasSelectedLearner) {
      return Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 920),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          IconButton.filledTonal(
                            onPressed: widget.onBack,
                            icon: const Icon(Icons.arrow_back_rounded),
                          ),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'Uswa Hafız',
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Önce hafız öğrencisini seçelim. Her öğrencinin sure, ayet ve tekrar verisi birbirinden ayrı kalır.',
                        style: TextStyle(
                          color: SayeColors.muted,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 22),
                      _buildLearnerStrip(
                        title: 'Hafız Öğrencileri',
                        compact: false,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: Row(
        children: [
          if (isTablet)
            _HafizSidebar(
              activeTab: _tab,
              selectedSurah: _selectedSurah,
              learner: _activeLearner,
              onSelectTab: (tab) {
                setState(() {
                  _tab = tab;
                  _selectedSurah = null;
                });
              },
              onBack: widget.onBack,
              onParentAccess: widget.onParentAccess,
            ),
          Expanded(
            child: Column(
              children: [
                if (!isTablet)
                  _HafizMobileHeader(
                    title: _selectedSurah != null
                        ? _selectedSurah!.turkishName
                        : hafizTabLabel(_tab),
                    showBackToSurahs: _selectedSurah != null,
                    onBack: _selectedSurah != null
                        ? _closeSurah
                        : widget.onBack,
                    onParentAccess: widget.onParentAccess,
                  ),
                Expanded(
                  child: SingleChildScrollView(
                    controller: _detailScrollController,
                    padding: EdgeInsets.fromLTRB(
                      isTablet ? 32 : 20,
                      28,
                      isTablet ? 32 : 20,
                      110,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1040),
                        child: _selectedSurah != null
                            ? _buildDetail(_selectedSurah!)
                            : switch (_tab) {
                                HafizTab.home => _buildHome(),
                                HafizTab.surahs => _buildSurahs(),
                                HafizTab.program => _buildProgram(),
                              },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: !isTablet && _selectedSurah == null
          ? _HafizBottomNav(
              selected: _tab,
              onSelect: (tab) => setState(() => _tab = tab),
            )
          : null,
    );
  }

  Widget _buildHome() {
    final learner = _activeLearner;
    final progress = _overallProgress(learner);
    final memorizedAyahs = _memorizedAyahCount(learner);
    final allSurahs = _allSurahs;
    final continueEntry = _continueEntryFor(learner);
    final continueSurah = continueEntry != null
        ? _surahById(continueEntry.key)
        : null;
    final recent = learner.recentSurahs
        .map(
          (id) => allSurahs.firstWhere(
            (surah) => surah.id == id,
            orElse: () => allSurahs.first,
          ),
        )
        .toList();
    final suggested = allSurahs
        .where(
          (surah) =>
              surah.juz == 30 && !learner.memorizedSurahs.contains(surah.id),
        )
        .take(4)
        .toList();
    final dailyProgress = learner.dailyGoal == 0
        ? 0.0
        : learner.todayDone / learner.dailyGoal;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCompactHafizHeader(null),
        const SizedBox(height: 18),
        const PageTitle('Uswa Hafız'),
        const SizedBox(height: 22),
        LayoutBuilder(
          builder: (context, constraints) {
            final double cardWidth = constraints.maxWidth >= 780
                ? (constraints.maxWidth - 16) / 2
                : constraints.maxWidth;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                SizedBox(
                  width: cardWidth,
                  child: SayeCard(
                    child: Row(
                      children: [
                        _HafizCircleProgress(
                          value: progress,
                          color: learner.badgeColor,
                        ),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Genel İlerleme',
                                style: TextStyle(
                                  color: SayeColors.muted,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                '${learner.memorizedSurahs.length} / ${allSurahs.length} sure',
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '$memorizedAyahs / ${_allAyahCount == 0 ? hafizTotalAyahCount : _allAyahCount} ayet',
                                style: const TextStyle(
                                  color: SayeColors.muted,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: cardWidth,
                  child: Column(
                    children: [
                      if (continueEntry != null && continueSurah != null) ...[
                        SayeCard(
                          color: SayeColors.terracotta.withValues(alpha: .08),
                          borderColor: SayeColors.terracotta.withValues(
                            alpha: .18,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Expanded(
                                    child: Text(
                                      'Kaldığım Ayet',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                  MiniBadge(
                                    '${continueEntry.value}. ayet',
                                    color: SayeColors.terracotta,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Text(
                                continueSurah.turkishName,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${continueSurah.arabicName} icinde kaldigin yer kayitli.',
                                style: const TextStyle(
                                  color: SayeColors.muted,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 14),
                              SayeButton(
                                label: 'Kaldigim Yerden Devam Et',
                                icon: Icons.play_arrow_rounded,
                                fullWidth: true,
                                color: SayeColors.terracotta,
                                onTap: () => _openSurah(continueSurah),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                      ],
                      SayeCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Expanded(
                                  child: Text(
                                    'Günlük Hedef',
                                    style: TextStyle(
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                                MiniBadge(
                                  '${learner.todayDone}/${learner.dailyGoal}',
                                  color: learner.badgeColor,
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            SayeProgressBar(
                              value: dailyProgress.clamp(0, 1),
                              color: learner.badgeColor,
                              label: 'BUGÜN TAMAMLANAN',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SayeCard(
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            final compact = constraints.maxWidth < 520;
                            final textContent = Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${learner.streak} gün seri',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: compact ? 20 : 22,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Text(
                                  learner.todayDone == 0
                                      ? 'Bugün henüz ayet işaretlenmedi'
                                      : 'Bugün ${learner.todayDone} ayet işlendi',
                                  maxLines: compact ? 2 : 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: SayeColors.muted,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            );

                            if (compact) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  CircleBadge(
                                    icon: Icons.local_fire_department_rounded,
                                    color: learner.badgeColor,
                                    size: 54,
                                  ),
                                  const SizedBox(height: 12),
                                  textContent,
                                ],
                              );
                            }

                            return Row(
                              children: [
                                CircleBadge(
                                  icon: Icons.local_fire_department_rounded,
                                  color: learner.badgeColor,
                                  size: 54,
                                ),
                                const SizedBox(width: 14),
                                Expanded(child: textContent),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 24),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 820;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                SizedBox(
                  width: isWide
                      ? (constraints.maxWidth - 16) / 2
                      : constraints.maxWidth,
                  child: _HafizSectionCard(
                    title: 'Son Çalışılan Sureler',
                    child: Column(
                      children: [
                        for (final surah in recent)
                          _HafizSurahRow(
                            surah: surah,
                            memorized: learner.memorizedSurahs.contains(
                              surah.id,
                            ),
                            onTap: () => _openSurah(surah),
                          ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: isWide
                      ? (constraints.maxWidth - 16) / 2
                      : constraints.maxWidth,
                  child: _HafizSectionCard(
                    title: 'Çalışılacak Sureler',
                    badge: '${suggested.length}',
                    child: Column(
                      children: [
                        for (final surah in suggested)
                          _HafizSurahRow(
                            surah: surah,
                            memorized: false,
                            onTap: () => _openSurah(surah),
                          ),
                        const SizedBox(height: 10),
                        SayeButton(
                          label: 'Tüm Sureleri Aç',
                          icon: Icons.arrow_forward_rounded,
                          fullWidth: true,
                          color: SayeColors.sand,
                          textColor: SayeColors.text,
                          borderColor: SayeColors.clay,
                          onTap: () => setState(() => _tab = HafizTab.surahs),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildSurahs() {
    final learner = _activeLearner;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCompactHafizHeader('Sureler'),
        const SizedBox(height: 18),
        const PageTitle('Sureler'),
        const SizedBox(height: 8),
        const Text(
          'Ek dosyadaki hafızlık akışını mevcut kart yapısı ve tonlarla Flutter tarafına taşıdık.',
          style: TextStyle(
            color: SayeColors.muted,
            fontWeight: FontWeight.w600,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 18),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: SayeColors.clay),
            boxShadow: softShadow(),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              icon: Icon(Icons.search_rounded, color: learner.badgeColor),
              hintText: 'Sure ara, Arapça adı ya da anlamı yaz...',
              border: InputBorder.none,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (final item in const [
              ('all', 'Tümü'),
              ('mekki', 'Mekkî'),
              ('medeni', 'Medenî'),
              ('memorized', 'Ezberledim'),
              ('working', 'Çalışılıyor'),
            ])
              _HafizChoicePill(
                label: item.$2,
                selected: _filter == item.$1,
                color: learner.badgeColor,
                onTap: () => setState(() => _filter = item.$1),
              ),
          ],
        ),
        const SizedBox(height: 18),
        if (_loadingSurahs)
          const Padding(
            padding: EdgeInsets.only(top: 60),
            child: Center(child: CircularProgressIndicator()),
          )
        else if (_loadError != null)
          Padding(
            padding: const EdgeInsets.only(top: 24),
            child: SayeCard(
              child: Column(
                children: [
                  Text(
                    _loadError!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  SayeButton(
                    label: 'Tekrar Dene',
                    icon: Icons.refresh_rounded,
                    color: SayeColors.secondary,
                    onTap: _loadSurahs,
                  ),
                ],
              ),
            ),
          )
        else
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 960
                  ? 4
                  : constraints.maxWidth >= 720
                  ? 3
                  : constraints.maxWidth >= 460
                  ? 2
                  : 1;
              final width =
                  (constraints.maxWidth - ((columns - 1) * 14)) / columns;
              return Wrap(
                spacing: 14,
                runSpacing: 14,
                children: [
                  for (final surah in _filteredSurahs)
                    SizedBox(
                      width: width,
                      child: _HafizSurahCard(
                        surah: surah,
                        color: learner.badgeColor,
                        memorized: learner.memorizedSurahs.contains(surah.id),
                        onTap: () => _openSurah(surah),
                        onToggle: () => _toggleSurahMemorized(surah),
                      ),
                    ),
                ],
              );
            },
          ),
        if (_filteredSurahs.isEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 28),
            child: SayeCard(
              color: SayeColors.sand,
              child: const Center(
                child: Text(
                  'Aradığın filtrede bir sure görünmedi.',
                  style: TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildProgram() {
    final learner = _activeLearner;
    final totalSurahs = _allSurahs.length;
    final juzThirtySurahs = _allSurahs
        .where((surah) => surah.juz == 30)
        .toList();
    final nextSurahs = _allSurahs
        .where(
          (surah) =>
              surah.juz == 30 && !learner.memorizedSurahs.contains(surah.id),
        )
        .take(4)
        .toList();
    final continueItems = learner.currentAyahBySurah.entries
        .map((entry) => MapEntry(_surahById(entry.key), entry.value))
        .where((entry) => entry.key != null)
        .cast<MapEntry<HafizSurah, int>>()
        .toList();
    final workingSurahs = learner.memorizedAyahs.entries
        .where(
          (entry) =>
              entry.value.isNotEmpty &&
              !learner.memorizedSurahs.contains(entry.key),
        )
        .length;
    final memorizedJuzThirty = juzThirtySurahs
        .where((surah) => learner.memorizedSurahs.contains(surah.id))
        .length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildCompactHafizHeader('Programım'),
        const SizedBox(height: 18),
        const PageTitle('Programım'),
        const SizedBox(height: 20),
        SayeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      'Haftalık Görünüm',
                      style: TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                  MiniBadge(
                    '${learner.streak} gün seri',
                    color: learner.badgeColor,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: List.generate(7, (index) {
                  final active = index >= 7 - learner.streak.clamp(0, 7);
                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(right: index == 6 ? 0 : 8),
                      child: Column(
                        children: [
                          Text(
                            const [
                              'Pzt',
                              'Sal',
                              'Çar',
                              'Per',
                              'Cum',
                              'Cmt',
                              'Paz',
                            ][index],
                            style: const TextStyle(
                              color: SayeColors.muted,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: active
                                  ? learner.badgeColor.withValues(alpha: .14)
                                  : SayeColors.sand,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(
                              active
                                  ? Icons.check_rounded
                                  : Icons.remove_rounded,
                              color: active
                                  ? learner.badgeColor
                                  : SayeColors.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 820;
            return Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                SizedBox(
                  width: isWide
                      ? (constraints.maxWidth - 16) / 2
                      : constraints.maxWidth,
                  child: _HafizSectionCard(
                    title: 'Gerçek İlerleme Özeti',
                    child: Column(
                      children: [
                        _HafizMilestoneRow(
                          title: 'Toplam Sure',
                          progress: totalSurahs == 0
                              ? 0
                              : learner.memorizedSurahs.length / totalSurahs,
                          value:
                              '${learner.memorizedSurahs.length}/$totalSurahs',
                          color: learner.badgeColor,
                          icon: Icons.menu_book_rounded,
                        ),
                        _HafizMilestoneRow(
                          title: 'Amme Cüzü',
                          progress: juzThirtySurahs.isEmpty
                              ? 0
                              : memorizedJuzThirty / juzThirtySurahs.length,
                          value:
                              '$memorizedJuzThirty/${juzThirtySurahs.length}',
                          color: SayeColors.accent,
                          icon: Icons.auto_stories_rounded,
                        ),
                        _HafizMilestoneRow(
                          title: 'Aktif Çalışılan Sure',
                          progress: totalSurahs == 0
                              ? 0
                              : workingSurahs / totalSurahs,
                          value: '$workingSurahs/$totalSurahs',
                          color: SayeColors.secondary,
                          icon: Icons.play_lesson_rounded,
                        ),
                        _HafizMilestoneRow(
                          title: 'Günlük Hedef',
                          progress: learner.dailyGoal == 0
                              ? 0
                              : learner.todayDone / learner.dailyGoal,
                          value: '${learner.todayDone}/${learner.dailyGoal}',
                          color: SayeColors.terracotta,
                          icon: Icons.flag_rounded,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: isWide
                      ? (constraints.maxWidth - 16) / 2
                      : constraints.maxWidth,
                  child: Column(
                    children: [
                      _HafizSectionCard(
                        title: 'Kaldığım Yerler',
                        badge: continueItems.isEmpty
                            ? '0'
                            : '${continueItems.length}',
                        child: Column(
                          children: [
                            if (continueItems.isEmpty)
                              const Padding(
                                padding: EdgeInsets.symmetric(vertical: 8),
                                child: Text(
                                  'Henüz devam işareti bırakılmadı.',
                                  style: TextStyle(
                                    color: SayeColors.muted,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              )
                            else
                              for (final entry in continueItems.take(4))
                                _HafizContinueRow(
                                  surah: entry.key,
                                  ayahId: entry.value,
                                  color: learner.badgeColor,
                                  onTap: () => _openSurah(entry.key),
                                ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SayeCard(
                        color: learner.badgeColor.withValues(alpha: .08),
                        borderColor: learner.badgeColor.withValues(alpha: .18),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Günlük Hedef: ${learner.dailyGoal} ayet',
                              style: TextStyle(
                                color: learner.badgeColor,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Slider(
                              value: learner.dailyGoal.toDouble(),
                              min: 1,
                              max: 30,
                              divisions: 29,
                              activeColor: learner.badgeColor,
                              onChanged: (value) {
                                _updateActiveLearner(
                                  (current) => current.copyWith(
                                    dailyGoal: value.round(),
                                  ),
                                );
                              },
                            ),
                            if (nextSurahs.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              const Text(
                                'Siradaki uygun sureler',
                                style: TextStyle(
                                  color: SayeColors.muted,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  for (final surah in nextSurahs)
                                    _HafizChoicePill(
                                      label: surah.turkishName,
                                      selected: false,
                                      color: learner.badgeColor,
                                      onTap: () => _openSurah(surah),
                                    ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildDetail(HafizSurah surah) {
    final learner = _activeLearner;
    final ayahs = _selectedVerses;
    final memorizedAyahs = learner.memorizedAyahs[surah.id] ?? <int>{};
    final continueAyahId = learner.currentAyahBySurah[surah.id];
    final progress = ayahs.isEmpty ? 0.0 : memorizedAyahs.length / ayahs.length;
    final selectedReciter = hafizReciterOptionById(_selectedReciterId);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SayeButton(
          label: 'Geri',
          icon: Icons.arrow_back_rounded,
          color: SayeColors.sand,
          textColor: SayeColors.text,
          borderColor: SayeColors.clay,
          onTap: _closeSurah,
        ),
        const SizedBox(height: 18),
        _buildDetailTopControls(learner),
        const SizedBox(height: 18),
        _buildCompactHafizHeader(surah.turkishName),
        const SizedBox(height: 18),
        SayeCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                surah.arabicName,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  color: learner.badgeColor,
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                surah.turkishName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 6),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 10,
                runSpacing: 10,
                children: [
                  InfoPill(
                    icon: Icons.list_alt_rounded,
                    label: '${surah.ayahCount} ayet',
                    color: learner.badgeColor,
                  ),
                  InfoPill(
                    icon: Icons.bookmark_outline_rounded,
                    label: surah.page > 0
                        ? 'Sayfa ${surah.page}'
                        : 'Cüz ${surah.juz}',
                    color: SayeColors.accent,
                  ),
                  InfoPill(
                    icon: Icons.layers_outlined,
                    label: surah.kind,
                    color: SayeColors.secondary,
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SayeProgressBar(
                value: progress,
                color: learner.badgeColor,
                label: 'EZBER TAMAMLAMA',
              ),
              const SizedBox(height: 14),
              Text(
                'Okuyucu: ${selectedReciter.label}',
                style: const TextStyle(
                  color: SayeColors.muted,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        if (_loadingVerses)
          const Padding(
            padding: EdgeInsets.only(top: 50),
            child: Center(child: CircularProgressIndicator()),
          )
        else ...[
          for (final ayah in ayahs) ...[
            _HafizAyahCard(
              key: _ayahCardKeyFor(surah.id, ayah.id),
              ayah: ayah,
              accentColor: learner.badgeColor,
              memorized: memorizedAyahs.contains(ayah.id),
              showMeaning: _showMeaning,
              active: _playingAyahId == ayah.id,
              isContinueSpot: continueAyahId == ayah.id,
              selectedFontId: _selectedFontId,
              arabicFontSize: _arabicFontSize,
              arabicLineHeight: _arabicLineHeight,
              repeatCount: _repeatCount,
              speed: _speed,
              repeatLabel: _playingAyahId == ayah.id
                  ? '$_currentRepeat/$_repeatCount'
                  : null,
              repeatProgress: _playingAyahId == ayah.id && _repeatCount > 0
                  ? _currentRepeat / _repeatCount
                  : null,
              onSelectRepeat: (repeat) => setState(() => _repeatCount = repeat),
              onSelectSpeed: (speed) => setState(() => _speed = speed),
              onIncreaseFont: _increaseArabicFontSize,
              onDecreaseFont: _decreaseArabicFontSize,
              onToggleContinueSpot: () => _toggleContinueSpot(surah, ayah.id),
              onContinue: () => _continueFromAyah(surah, ayah),
              onPlay: () => _startPractice(ayah),
              onToggle: () => _toggleAyahMemorized(surah, ayah.id),
            ),
            const SizedBox(height: 12),
          ],
        ],
        if (!_loadingVerses && ayahs.isEmpty)
          SayeCard(
            color: SayeColors.sand,
            child: const Text(
              'Bu sure için ayetler şu an yüklenemedi.',
              style: TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w700,
                height: 1.45,
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildLearnerStrip({
    String title = 'Hafız Öğrencileri',
    bool compact = true,
  }) {
    return SayeCard(
      color: SayeColors.sand.withValues(alpha: .55),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              MiniBadge('${_learners.length}/3', color: SayeColors.accent),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (var index = 0; index < _learners.length; index++)
                _HafizLearnerChip(
                  learner: _learners[index],
                  selected: _activeLearnerIndex == index,
                  compact: compact,
                  onTap: () => _selectLearner(index),
                ),
              if (_learners.length < 3)
                InkWell(
                  onTap: _showAddLearnerDialog,
                  borderRadius: BorderRadius.circular(24),
                  child: Container(
                    width: compact ? 152 : 180,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: SayeColors.clay,
                        style: BorderStyle.solid,
                      ),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CircleBadge(
                          icon: Icons.person_add_alt_rounded,
                          color: SayeColors.accent,
                          size: 46,
                        ),
                        SizedBox(height: 12),
                        Text(
                          'Öğrenci Ekle',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'En fazla 3 öğrenci ayrı veriyle çalışır.',
                          style: TextStyle(
                            color: SayeColors.muted,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            height: 1.4,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCompactHafizHeader(String? sectionLabel) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked = constraints.maxWidth < 560;
        final info = Row(
          children: [
            CircleBadge(
              icon: Icons.person_rounded,
              color: _activeLearner.badgeColor,
              size: 46,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _activeLearner.name,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  if (sectionLabel != null && sectionLabel.isNotEmpty)
                    Text(
                      sectionLabel,
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                ],
              ),
            ),
          ],
        );
        final action = SayeButton(
          label: 'Öğrenci Değiştir',
          icon: Icons.swap_horiz_rounded,
          color: SayeColors.sand,
          textColor: SayeColors.text,
          borderColor: SayeColors.clay,
          fullWidth: stacked,
          onTap: () => setState(() => _hasSelectedLearner = false),
        );

        if (stacked) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [info, const SizedBox(height: 12), action],
          );
        }

        return Row(
          children: [
            Expanded(child: info),
            const SizedBox(width: 12),
            action,
          ],
        );
      },
    );
  }

  Widget _buildDetailTopControls(HafizLearner learner) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: [
        _HafizSelectCard(
          title: 'Hafız Öğrenci',
          icon: Icons.person_rounded,
          color: learner.badgeColor,
          onTap: () => _showHafizOptionSheet(
            title: 'Hafız Öğrenci',
            color: learner.badgeColor,
            options: [
              for (var i = 0; i < _learners.length; i++)
                _HafizControlOption(
                  label: _learners[i].name,
                  selected: _activeLearnerIndex == i,
                  onTap: () => _selectLearner(i),
                ),
            ],
          ),
        ),
        _HafizSelectCard(
          title: 'Okuyucu',
          icon: Icons.graphic_eq_rounded,
          color: SayeColors.secondary,
          onTap: () => _showHafizOptionSheet(
            title: 'Okuyucu',
            color: SayeColors.secondary,
            options: [
              for (final reciter in hafizReciterOptions)
                _HafizControlOption(
                  label: reciter.shortLabel,
                  selected: _selectedReciterId == reciter.id,
                  onTap: () => setState(() => _selectedReciterId = reciter.id),
                ),
            ],
          ),
        ),
        _HafizSelectCard(
          title: 'Arapça Font',
          icon: Icons.text_fields_rounded,
          color: SayeColors.accent,
          onTap: () => _showHafizOptionSheet(
            title: 'Arapça Font',
            color: SayeColors.accent,
            options: [
              for (final font in hafizFontOptions)
                _HafizControlOption(
                  label: font.label,
                  selected: _selectedFontId == font.id,
                  onTap: () => setState(() => _selectedFontId = font.id),
                ),
            ],
          ),
        ),
        _HafizSelectCard(
          title: 'Meal',
          icon: _showMeaning
              ? Icons.visibility_rounded
              : Icons.visibility_off_rounded,
          color: SayeColors.terracotta,
          onTap: () => _showHafizOptionSheet(
            title: 'Meal',
            color: SayeColors.terracotta,
            options: [
              _HafizControlOption(
                label: 'Açık',
                selected: _showMeaning,
                onTap: () => setState(() => _showMeaning = true),
              ),
              _HafizControlOption(
                label: 'Kapalı',
                selected: !_showMeaning,
                onTap: () => setState(() => _showMeaning = false),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _showHafizOptionSheet({
    required String title,
    required Color color,
    required List<_HafizControlOption> options,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: SayeCard(
              padding: const EdgeInsets.all(18),
              borderColor: color.withValues(alpha: .2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleBadge(
                        icon: Icons.tune_rounded,
                        color: color,
                        size: 36,
                        white: true,
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.of(context).pop(),
                        icon: const Icon(Icons.close_rounded),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      for (final option in options)
                        _HafizChoicePill(
                          label: option.label,
                          selected: option.selected,
                          color: color,
                          onTap: () {
                            Navigator.of(context).pop();
                            option.onTap();
                          },
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _HafizSidebar extends StatelessWidget {
  const _HafizSidebar({
    required this.activeTab,
    required this.selectedSurah,
    required this.learner,
    required this.onSelectTab,
    required this.onBack,
    required this.onParentAccess,
  });

  final HafizTab activeTab;
  final HafizSurah? selectedSurah;
  final HafizLearner learner;
  final ValueChanged<HafizTab> onSelectTab;
  final VoidCallback onBack;
  final VoidCallback onParentAccess;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 264,
      color: SayeColors.sand,
      padding: const EdgeInsets.fromLTRB(28, 36, 28, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const LogoMark(size: 50),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        'Uswa Hafız',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    Container(
                      width: 46,
                      height: 2,
                      margin: const EdgeInsets.only(top: 4),
                      color: SayeColors.secondary.withValues(alpha: .35),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 50),
          _NavTile(
            label: 'Ana Sayfa',
            icon: Icons.home_rounded,
            selected: activeTab == HafizTab.home && selectedSurah == null,
            onTap: () => onSelectTab(HafizTab.home),
          ),
          _NavTile(
            label: 'Sureler',
            icon: Icons.menu_book_rounded,
            selected: activeTab == HafizTab.surahs || selectedSurah != null,
            onTap: () => onSelectTab(HafizTab.surahs),
          ),
          _NavTile(
            label: 'Programım',
            icon: Icons.track_changes_rounded,
            selected: activeTab == HafizTab.program && selectedSurah == null,
            onTap: () => onSelectTab(HafizTab.program),
          ),
          const Spacer(),
          SayeButton(
            label: 'Ebeveyn',
            icon: Icons.lock_rounded,
            fullWidth: true,
            color: SayeColors.clay,
            textColor: SayeColors.text,
            onTap: onParentAccess,
          ),
          const SizedBox(height: 10),
          SayeButton(
            label: 'Girişe Dön',
            icon: Icons.arrow_back_rounded,
            fullWidth: true,
            color: Colors.white,
            textColor: SayeColors.text,
            borderColor: SayeColors.clay,
            onTap: onBack,
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: .58),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: SayeColors.clay.withValues(alpha: .65)),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: learner.badgeColor,
                  child: Text(
                    learner.name.isNotEmpty
                        ? learner.name[0].toUpperCase()
                        : '?',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        learner.name,
                        style: const TextStyle(fontWeight: FontWeight.w900),
                      ),
                      Text(
                        '${learner.memorizedSurahs.length} SURE',
                        style: const TextStyle(
                          fontSize: 10,
                          color: SayeColors.muted,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _HafizMobileHeader extends StatelessWidget {
  const _HafizMobileHeader({
    required this.title,
    required this.showBackToSurahs,
    required this.onBack,
    required this.onParentAccess,
  });

  final String title;
  final bool showBackToSurahs;
  final VoidCallback onBack;
  final VoidCallback onParentAccess;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(18, 12, 18, 12),
        decoration: BoxDecoration(
          color: SayeColors.background.withValues(alpha: .92),
          border: const Border(bottom: BorderSide(color: SayeColors.clay)),
        ),
        child: Row(
          children: [
            IconButton.filledTonal(
              onPressed: onBack,
              icon: Icon(
                showBackToSurahs
                    ? Icons.arrow_back_rounded
                    : Icons.apps_rounded,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            IconButton.filledTonal(
              onPressed: onParentAccess,
              icon: const Icon(Icons.lock_rounded),
            ),
          ],
        ),
      ),
    );
  }
}

class _HafizBottomNav extends StatelessWidget {
  const _HafizBottomNav({required this.selected, required this.onSelect});

  final HafizTab selected;
  final ValueChanged<HafizTab> onSelect;

  @override
  Widget build(BuildContext context) {
    final items = [
      (HafizTab.home, Icons.home_rounded, 'Ana Sayfa'),
      (HafizTab.surahs, Icons.menu_book_rounded, 'Sureler'),
      (HafizTab.program, Icons.track_changes_rounded, 'Programım'),
    ];

    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 16),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(32),
          border: Border.all(color: SayeColors.clay),
          boxShadow: softShadow(),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            for (final item in items)
              InkWell(
                onTap: () => onSelect(item.$1),
                borderRadius: BorderRadius.circular(18),
                child: SizedBox(
                  width: 82,
                  height: 48,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        item.$2,
                        color: selected == item.$1
                            ? SayeColors.secondary
                            : SayeColors.muted.withValues(alpha: .55),
                      ),
                      Text(
                        selected == item.$1 ? item.$3 : '',
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          color: SayeColors.secondary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HafizLearnerChip extends StatelessWidget {
  const _HafizLearnerChip({
    required this.learner,
    required this.selected,
    this.compact = false,
    required this.onTap,
  });

  final HafizLearner learner;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        width: compact ? 152 : 180,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: selected ? Colors.white : SayeColors.background,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: selected ? learner.badgeColor : SayeColors.clay,
            width: selected ? 2 : 1,
          ),
          boxShadow: selected
              ? softShadow(learner.badgeColor.withValues(alpha: .15))
              : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleBadge(
              icon: Icons.person_rounded,
              color: learner.badgeColor,
              size: compact ? 40 : 44,
            ),
            const SizedBox(height: 12),
            Text(
              learner.name,
              style: const TextStyle(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 6),
            Text(
              '${learner.dailyGoal} ayet hedef • ${learner.streak} gün seri',
              style: const TextStyle(
                color: SayeColors.muted,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HafizSectionCard extends StatelessWidget {
  const _HafizSectionCard({
    required this.title,
    required this.child,
    this.badge,
  });

  final String title;
  final Widget child;
  final String? badge;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
              if (badge != null) MiniBadge(badge!, color: SayeColors.accent),
            ],
          ),
          const SizedBox(height: 14),
          child,
        ],
      ),
    );
  }
}

class _HafizSurahRow extends StatelessWidget {
  const _HafizSurahRow({
    required this.surah,
    required this.memorized,
    required this.onTap,
  });

  final HafizSurah surah;
  final bool memorized;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: SayeColors.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: SayeColors.clay),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: memorized
                      ? SayeColors.secondary.withValues(alpha: .14)
                      : SayeColors.primary.withValues(alpha: .1),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    '${surah.id}',
                    style: TextStyle(
                      color: memorized
                          ? SayeColors.secondary
                          : SayeColors.primary,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      surah.turkishName,
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${surah.ayahCount} ayet • ${surah.meaning}',
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                surah.arabicName,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  color: SayeColors.accent,
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HafizContinueRow extends StatelessWidget {
  const _HafizContinueRow({
    required this.surah,
    required this.ayahId,
    required this.color,
    required this.onTap,
  });

  final HafizSurah surah;
  final int ayahId;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            color: SayeColors.background,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: SayeColors.clay),
          ),
          child: Row(
            children: [
              CircleBadge(
                icon: Icons.bookmark_rounded,
                color: SayeColors.terracotta,
                size: 40,
                white: true,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      surah.turkishName,
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '$ayahId. ayetten devam et',
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_rounded, color: color),
            ],
          ),
        ),
      ),
    );
  }
}

class _HafizSurahCard extends StatelessWidget {
  const _HafizSurahCard({
    required this.surah,
    required this.color,
    required this.memorized,
    required this.onTap,
    required this.onToggle,
  });

  final HafizSurah surah;
  final Color color;
  final bool memorized;
  final VoidCallback onTap;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: SayeCard(
        padding: const EdgeInsets.all(18),
        color: Colors.white,
        borderColor: memorized ? color : SayeColors.clay,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: memorized
                        ? color.withValues(alpha: .14)
                        : SayeColors.sand,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Center(
                    child: Text(
                      '${surah.id}',
                      style: TextStyle(
                        color: memorized ? color : SayeColors.text,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: onToggle,
                  icon: Icon(
                    memorized
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: memorized ? color : SayeColors.muted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              surah.turkishName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              '${surah.ayahCount} ayet • Cüz ${surah.juz}',
              style: const TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              surah.arabicName,
              textDirection: TextDirection.rtl,
              style: TextStyle(
                color: color,
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 6),
            MiniBadge(surah.kind, color: SayeColors.accent),
          ],
        ),
      ),
    );
  }
}

class _HafizChoicePill extends StatelessWidget {
  const _HafizChoicePill({
    required this.label,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(99),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: selected ? color.withValues(alpha: .14) : Colors.white,
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: selected ? color : SayeColors.clay),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? color : SayeColors.muted,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _HafizControlOption {
  const _HafizControlOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
}

class _AddHafizLearnerDialog extends StatefulWidget {
  const _AddHafizLearnerDialog();

  @override
  State<_AddHafizLearnerDialog> createState() => _AddHafizLearnerDialogState();
}

class _AddHafizLearnerDialogState extends State<_AddHafizLearnerDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final trimmedName = _controller.text.trim();
    if (trimmedName.isEmpty) return;
    FocusScope.of(context).unfocus();
    Navigator.of(context).pop(trimmedName);
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: SayeColors.background,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      title: const Text(
        'Yeni Hafız Öğrencisi',
        style: TextStyle(fontWeight: FontWeight.w900),
      ),
      content: TextField(
        controller: _controller,
        autofocus: false,
        textInputAction: TextInputAction.done,
        onSubmitted: (_) => _submit(),
        decoration: const InputDecoration(
          hintText: 'Öğrenci adı',
          prefixIcon: Icon(Icons.person_add_alt_rounded),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Vazgeç'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(
            backgroundColor: SayeColors.primary,
            foregroundColor: Colors.white,
          ),
          onPressed: _submit,
          child: const Text('Ekle'),
        ),
      ],
    );
  }
}

class _HafizSelectCard extends StatelessWidget {
  const _HafizSelectCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minWidth: 148, maxWidth: 168),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: SayeCard(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          borderColor: color.withValues(alpha: .18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleBadge(icon: icon, color: color, size: 34, white: true),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.expand_more_rounded,
                    color: color.withValues(alpha: .9),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HafizMilestoneRow extends StatelessWidget {
  const _HafizMilestoneRow({
    required this.title,
    required this.progress,
    required this.value,
    required this.color,
    required this.icon,
  });

  final String title;
  final double progress;
  final String value;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          CircleBadge(icon: icon, color: color, size: 40, white: true),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w900),
                ),
                const SizedBox(height: 6),
                SayeProgressBar(value: progress.clamp(0, 1), color: color),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            style: const TextStyle(
              color: SayeColors.muted,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _HafizAyahCard extends StatelessWidget {
  const _HafizAyahCard({
    super.key,
    required this.ayah,
    required this.accentColor,
    required this.memorized,
    required this.showMeaning,
    required this.active,
    required this.isContinueSpot,
    required this.selectedFontId,
    required this.arabicFontSize,
    required this.arabicLineHeight,
    required this.repeatCount,
    required this.speed,
    required this.onSelectRepeat,
    required this.onSelectSpeed,
    required this.onIncreaseFont,
    required this.onDecreaseFont,
    required this.onToggleContinueSpot,
    required this.onContinue,
    required this.onPlay,
    required this.onToggle,
    this.repeatLabel,
    this.repeatProgress,
  });

  final HafizAyah ayah;
  final Color accentColor;
  final bool memorized;
  final bool showMeaning;
  final bool active;
  final bool isContinueSpot;
  final String selectedFontId;
  final double arabicFontSize;
  final double arabicLineHeight;
  final int repeatCount;
  final double speed;
  final ValueChanged<int> onSelectRepeat;
  final ValueChanged<double> onSelectSpeed;
  final VoidCallback onIncreaseFont;
  final VoidCallback onDecreaseFont;
  final VoidCallback onToggleContinueSpot;
  final VoidCallback onContinue;
  final VoidCallback onPlay;
  final VoidCallback onToggle;
  final String? repeatLabel;
  final double? repeatProgress;

  @override
  Widget build(BuildContext context) {
    return SayeCard(
      color: active ? accentColor.withValues(alpha: .08) : Colors.white,
      borderColor: active ? accentColor : SayeColors.clay,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 560;
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (compact)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        _HafizAyahNumberBadge(
                          ayahId: ayah.id,
                          memorized: memorized,
                        ),
                        SayeButton(
                          label: active ? 'Duraklat' : 'Çalış',
                          icon: active
                              ? Icons.pause_circle_outline_rounded
                              : Icons.play_circle_outline_rounded,
                          color: active
                              ? accentColor
                              : accentColor.withValues(alpha: .12),
                          textColor: active ? Colors.white : accentColor,
                          borderColor: active
                              ? accentColor
                              : accentColor.withValues(alpha: .2),
                          onTap: onPlay,
                        ),
                        _HafizInlineIconBadge(
                          icon: Icons.repeat_rounded,
                          label: '${repeatCount}x',
                          color: accentColor,
                        ),
                        if (repeatLabel != null)
                          MiniBadge(repeatLabel!, color: accentColor),
                        _HafizIconControl(
                          icon: isContinueSpot
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          color: isContinueSpot
                              ? SayeColors.terracotta
                              : accentColor,
                          onTap: onToggleContinueSpot,
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        if (isContinueSpot)
                          Expanded(
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: SayeButton(
                                label: 'Devam Et',
                                icon: Icons.play_arrow_rounded,
                                color: SayeColors.terracotta.withValues(
                                  alpha: .12,
                                ),
                                textColor: SayeColors.terracotta,
                                borderColor: SayeColors.terracotta.withValues(
                                  alpha: .22,
                                ),
                                onTap: onContinue,
                              ),
                            ),
                          )
                        else
                          const Spacer(),
                        SayeButton(
                          label: memorized ? 'Ezber' : 'Ezberle',
                          icon: Icons.check_rounded,
                          color: memorized
                              ? SayeColors.secondary.withValues(alpha: .15)
                              : SayeColors.sand,
                          textColor: memorized
                              ? SayeColors.secondary
                              : SayeColors.text,
                          borderColor: memorized
                              ? SayeColors.secondary
                              : SayeColors.clay,
                          onTap: onToggle,
                        ),
                      ],
                    ),
                  ],
                )
              else
                Row(
                  children: [
                    _HafizAyahNumberBadge(
                      ayahId: ayah.id,
                      memorized: memorized,
                    ),
                    const SizedBox(width: 10),
                    SayeButton(
                      label: active ? 'Duraklat' : 'Çalış',
                      icon: active
                          ? Icons.pause_circle_outline_rounded
                          : Icons.play_circle_outline_rounded,
                      color: active
                          ? accentColor
                          : accentColor.withValues(alpha: .12),
                      textColor: active ? Colors.white : accentColor,
                      borderColor: active
                          ? accentColor
                          : accentColor.withValues(alpha: .2),
                      onTap: onPlay,
                    ),
                    const SizedBox(width: 10),
                    _HafizInlineIconBadge(
                      icon: Icons.repeat_rounded,
                      label: '${repeatCount}x',
                      color: accentColor,
                    ),
                    if (repeatLabel != null) ...[
                      const SizedBox(width: 10),
                      MiniBadge(repeatLabel!, color: accentColor),
                    ],
                    const SizedBox(width: 10),
                    _HafizIconControl(
                      icon: isContinueSpot
                          ? Icons.bookmark_rounded
                          : Icons.bookmark_border_rounded,
                      color: isContinueSpot
                          ? SayeColors.terracotta
                          : accentColor,
                      onTap: onToggleContinueSpot,
                    ),
                    const Spacer(),
                    if (isContinueSpot) ...[
                      SayeButton(
                        label: 'Devam Et',
                        icon: Icons.play_arrow_rounded,
                        color: SayeColors.terracotta.withValues(alpha: .12),
                        textColor: SayeColors.terracotta,
                        borderColor: SayeColors.terracotta.withValues(
                          alpha: .22,
                        ),
                        onTap: onContinue,
                      ),
                      const SizedBox(width: 10),
                    ],
                    SayeButton(
                      label: memorized ? 'Ezber' : 'Ezberle',
                      icon: Icons.check_rounded,
                      color: memorized
                          ? SayeColors.secondary.withValues(alpha: .15)
                          : SayeColors.sand,
                      textColor: memorized
                          ? SayeColors.secondary
                          : SayeColors.text,
                      borderColor: memorized
                          ? SayeColors.secondary
                          : SayeColors.clay,
                      onTap: onToggle,
                    ),
                  ],
                ),
              const SizedBox(height: 16),
              if (isContinueSpot) ...[
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    MiniBadge('Kaldığın Yer', color: SayeColors.terracotta),
                    Text(
                      'Bu ayetten devam edebilirsin.',
                      style: const TextStyle(
                        color: SayeColors.muted,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
              ],
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  const Text(
                    'Tekrar',
                    style: TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  for (final option in [1, 3, 5, 7])
                    _HafizChoicePill(
                      label: '${option}x',
                      selected: repeatCount == option,
                      color: accentColor,
                      onTap: () => onSelectRepeat(option),
                    ),
                  const SizedBox(width: 4),
                  const Text(
                    'Hız',
                    style: TextStyle(
                      color: SayeColors.muted,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  for (final option in [0.75, 1.0, 1.25])
                    _HafizChoicePill(
                      label: '${option}x',
                      selected: speed == option,
                      color: accentColor,
                      onTap: () => onSelectSpeed(option),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _HafizIconControl(
                      icon: Icons.text_decrease_rounded,
                      color: accentColor,
                      onTap: onDecreaseFont,
                    ),
                    _HafizInlineIconBadge(
                      icon: Icons.format_size_rounded,
                      label: '${arabicFontSize.round()}',
                      color: accentColor,
                    ),
                    _HafizIconControl(
                      icon: Icons.text_increase_rounded,
                      color: accentColor,
                      onTap: onIncreaseFont,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  ayah.arabic,
                  textDirection: TextDirection.rtl,
                  textAlign: TextAlign.right,
                  style: hafizArabicTextStyle(
                    selectedFontId,
                    fontSize: arabicFontSize,
                    height: arabicLineHeight,
                    color: SayeColors.text,
                  ),
                ),
              ),
              if (showMeaning) ...[
                const SizedBox(height: 10),
                const Divider(color: SayeColors.clay),
                const SizedBox(height: 10),
                Text(
                  ayah.meaning,
                  style: const TextStyle(
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w700,
                    height: 1.45,
                  ),
                ),
              ],
              if (repeatProgress != null) ...[
                const SizedBox(height: 12),
                SayeProgressBar(value: repeatProgress!, color: accentColor),
              ],
            ],
          );
        },
      ),
    );
  }
}

class _HafizAyahNumberBadge extends StatelessWidget {
  const _HafizAyahNumberBadge({required this.ayahId, required this.memorized});

  final int ayahId;
  final bool memorized;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: memorized
            ? SayeColors.secondary.withValues(alpha: .14)
            : SayeColors.sand,
        borderRadius: BorderRadius.circular(11),
      ),
      child: Center(
        child: Text(
          '$ayahId',
          style: TextStyle(
            color: memorized ? SayeColors.secondary : SayeColors.text,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}

class _HafizInlineIconBadge extends StatelessWidget {
  const _HafizInlineIconBadge({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .08),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: color.withValues(alpha: .18)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(color: color, fontWeight: FontWeight.w800),
          ),
        ],
      ),
    );
  }
}

class _HafizIconControl extends StatelessWidget {
  const _HafizIconControl({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(99),
      child: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: color.withValues(alpha: .08),
          borderRadius: BorderRadius.circular(99),
          border: Border.all(color: color.withValues(alpha: .18)),
        ),
        child: Icon(icon, size: 18, color: color),
      ),
    );
  }
}

class _HafizCircleProgress extends StatelessWidget {
  const _HafizCircleProgress({required this.value, required this.color});

  final double value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final percent = (value.clamp(0, 1) * 100).round();
    return SizedBox(
      width: 122,
      height: 122,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CircularProgressIndicator(
            value: value.clamp(0, 1),
            strokeWidth: 8,
            backgroundColor: SayeColors.sand,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '%$percent',
                  style: TextStyle(
                    color: color,
                    fontSize: 24,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Text(
                  'tamamlandı',
                  style: TextStyle(
                    color: SayeColors.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SayeCard extends StatelessWidget {
  const SayeCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(22),
    this.color = Colors.white,
    this.borderColor = SayeColors.clay,
    this.width,
    this.margin,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color color;
  final Color borderColor;
  final double? width;
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: borderColor.withValues(alpha: .65)),
        boxShadow: color == Colors.white || color == SayeColors.background
            ? softShadow()
            : null,
      ),
      child: child,
    );
  }
}

class SayeButton extends StatelessWidget {
  const SayeButton({
    super.key,
    required this.label,
    required this.color,
    this.textColor = Colors.white,
    this.borderColor,
    this.icon,
    this.fullWidth = false,
    this.large = false,
    required this.onTap,
  });

  final String label;
  final Color color;
  final Color textColor;
  final Color? borderColor;
  final IconData? icon;
  final bool fullWidth;
  final bool large;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final child = Row(
      mainAxisSize: fullWidth ? MainAxisSize.max : MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          Icon(icon, color: textColor, size: large ? 24 : 19),
          if (label.isNotEmpty) const SizedBox(width: 8),
        ],
        if (label.isNotEmpty)
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: textColor,
                fontSize: large ? 18 : 15,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
      ],
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(large ? 28 : 20),
      child: Opacity(
        opacity: onTap == null ? .82 : 1,
        child: Container(
          width: fullWidth ? double.infinity : null,
          padding: EdgeInsets.symmetric(
            horizontal: large ? 24 : 18,
            vertical: large ? 17 : 13,
          ),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(large ? 28 : 20),
            border: Border.all(color: borderColor ?? color),
            boxShadow:
                color == Colors.white ||
                    color == SayeColors.sand ||
                    color == SayeColors.clay
                ? null
                : softShadow(color.withValues(alpha: .2)),
          ),
          child: child,
        ),
      ),
    );
  }
}

class FlowFooter extends StatelessWidget {
  const FlowFooter({
    super.key,
    required this.backEnabled,
    required this.onBack,
    required this.nextLabel,
    required this.nextIcon,
    required this.color,
    required this.onNext,
  });

  final bool backEnabled;
  final VoidCallback onBack;
  final String nextLabel;
  final IconData nextIcon;
  final Color color;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final stacked = constraints.maxWidth < 430;
        final backButton = SayeButton(
          label: 'Geri',
          icon: Icons.arrow_back_rounded,
          color: SayeColors.sand,
          textColor: SayeColors.text,
          borderColor: SayeColors.clay,
          fullWidth: stacked,
          onTap: backEnabled ? onBack : null,
        );
        final nextButton = SayeButton(
          label: nextLabel,
          icon: nextIcon,
          fullWidth: true,
          large: true,
          color: color,
          onTap: onNext,
        );

        return Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: stacked
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      nextButton,
                      const SizedBox(height: 10),
                      backButton,
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(width: 136, child: backButton),
                      const SizedBox(width: 12),
                      Flexible(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            maxWidth: 360,
                            minWidth: 230,
                          ),
                          child: nextButton,
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class SayeProgressBar extends StatelessWidget {
  const SayeProgressBar({
    super.key,
    required this.value,
    required this.color,
    this.label,
  });

  final double value;
  final Color color;
  final String? label;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Row(
            children: [
              Expanded(
                child: Text(
                  label!,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    color: SayeColors.muted,
                    fontWeight: FontWeight.w900,
                    letterSpacing: .7,
                  ),
                ),
              ),
              Text(
                '%${(value * 100).round()}',
                style: const TextStyle(
                  fontSize: 11,
                  color: SayeColors.accent,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: LinearProgressIndicator(
            value: value.clamp(0, 1),
            minHeight: 9,
            backgroundColor: SayeColors.sand,
            color: color,
          ),
        ),
      ],
    );
  }
}

class CircleBadge extends StatelessWidget {
  const CircleBadge({
    super.key,
    required this.icon,
    required this.color,
    required this.size,
    this.square = false,
    this.white = false,
  });

  final IconData icon;
  final Color color;
  final double size;
  final bool square;
  final bool white;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: white ? Colors.white : color,
        borderRadius: BorderRadius.circular(square ? 22 : size / 2.9),
        border: white ? Border.all(color: color.withValues(alpha: .16)) : null,
        boxShadow: softShadow(color.withValues(alpha: .18)),
      ),
      child: Icon(icon, color: white ? color : Colors.white, size: size * .48),
    );
  }
}

class MiniBadge extends StatelessWidget {
  const MiniBadge(
    this.label, {
    super.key,
    required this.color,
    this.solid = false,
  });

  final String label;
  final Color color;
  final bool solid;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: solid ? color : color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(99),
        border: Border.all(color: solid ? color : color.withValues(alpha: .22)),
      ),
      child: Text(
        label,
        overflow: TextOverflow.ellipsis,
        style: TextStyle(
          color: solid ? Colors.white : color,
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: .4,
        ),
      ),
    );
  }
}

class InfoPill extends StatelessWidget {
  const InfoPill({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .1),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: .12)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 7),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: SayeColors.muted,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class InfoTiny extends StatelessWidget {
  const InfoTiny({super.key, required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: SayeColors.muted),
        const SizedBox(width: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: SayeColors.muted,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}

class LogoMark extends StatelessWidget {
  const LogoMark({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * .32),
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(size * .32),
          boxShadow: softShadow(SayeColors.primary.withValues(alpha: .18)),
          border: Border.all(color: SayeColors.clay.withValues(alpha: .7)),
        ),
        child: Padding(
          padding: EdgeInsets.all(size * .08),
          child: Image.asset(_uswaLogoAsset, fit: BoxFit.contain),
        ),
      ),
    );
  }
}

class PageTitle extends StatelessWidget {
  const PageTitle(this.text, {super.key, this.center = false});

  final String text;
  final bool center;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: center ? TextAlign.center : TextAlign.start,
      style: const TextStyle(
        fontSize: 30,
        fontWeight: FontWeight.w900,
        letterSpacing: 0,
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 5,
          height: 26,
          decoration: BoxDecoration(
            color: SayeColors.accent,
            borderRadius: BorderRadius.circular(99),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
          ),
        ),
      ],
    );
  }
}

class Overline extends StatelessWidget {
  const Overline(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        color: SayeColors.accent,
        fontSize: 10,
        fontWeight: FontWeight.w900,
        letterSpacing: 1.4,
      ),
    );
  }
}

class SearchBox extends StatelessWidget {
  const SearchBox({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: SayeColors.clay),
        boxShadow: softShadow(),
      ),
      child: TextField(
        decoration: InputDecoration(
          icon: const Icon(Icons.search_rounded, color: SayeColors.accent),
          hintText: label,
          border: InputBorder.none,
          hintStyle: TextStyle(
            color: SayeColors.muted.withValues(alpha: .5),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

class _PinKey extends StatelessWidget {
  const _PinKey({required this.label, required this.onTap, this.color});

  final String label;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          color: color ?? SayeColors.sand,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: SayeColors.clay),
        ),
        child: Center(
          child: Text(
            label,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900),
          ),
        ),
      ),
    );
  }
}

List<BoxShadow> softShadow([Color color = const Color(0x1A594A3A)]) {
  return [BoxShadow(color: color, blurRadius: 22, offset: const Offset(0, 10))];
}

bool isQuranGardenScreen(ChildScreen screen) {
  return switch (screen) {
    ChildScreen.quranGarden ||
    ChildScreen.letters ||
    ChildScreen.quranSounds ||
    ChildScreen.quranLetterForms ||
    ChildScreen.quranJoining ||
    ChildScreen.quranWords ||
    ChildScreen.quranReading ||
    ChildScreen.quranSurahs => true,
    _ => false,
  };
}

String childScreenLabel(ChildScreen screen) {
  return switch (screen) {
    ChildScreen.home => 'Ana Sayfa',
    ChildScreen.quranGarden => 'Kur’an Bahçesi',
    ChildScreen.letters => 'Harf Bahçesi',
    ChildScreen.quranSounds => 'Ses Bahçesi',
    ChildScreen.quranLetterForms => 'Harf Halleri Bahçesi',
    ChildScreen.quranJoining => 'Birleştirme Bahçesi',
    ChildScreen.quranWords => 'Kelime Bahçesi',
    ChildScreen.quranReading => 'Okuma Bahçesi',
    ChildScreen.quranSurahs => 'Sure Bahçesi',
    ChildScreen.virtues => 'Değerler',
    ChildScreen.duas => 'Dualarım',
    ChildScreen.badges => 'Rozetler',
  };
}

String hafizTabLabel(HafizTab tab) {
  return switch (tab) {
    HafizTab.home => 'Ana Sayfa',
    HafizTab.surahs => 'Sureler',
    HafizTab.program => 'Programım',
  };
}

String parentScreenLabel(ParentScreen screen) {
  return switch (screen) {
    ParentScreen.dashboard => 'Panel',
    ParentScreen.children => 'Çocuklar',
    ParentScreen.content => 'İçerik',
    ParentScreen.reports => 'Raporlar',
    ParentScreen.subscription => 'Abonelik',
    ParentScreen.settings => 'Ayarlar',
  };
}
