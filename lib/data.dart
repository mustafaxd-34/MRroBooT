import 'package:flutter/services.dart';

class Q {
  final String q;
  final List<String> o;
  final int a;
  const Q(this.q, this.o, this.a);
}

class Lesson {
  final String title, body;
  final List<Q> qs;
  const Lesson(this.title, this.body, this.qs);
}

class Level {
  final String name, emoji, job;
  final List<Lesson> ls;
  const Level(this.name, this.emoji, this.job, this.ls);
}

class Track {
  final String name, short, emoji, file;
  List<Level> levels = [];
  Track(this.name, this.short, this.emoji, this.file);
  int get count => levels.fold(0, (a, l) => a + l.ls.length);
  List<Q> get pool => [
        for (final l in levels)
          for (final s in l.ls) ...s.qs
      ];
}

final tracks = <Track>[
  Track('Help Desk والدعم الفني', 'Help Desk', '🎧', 'helpdesk'),
  Track('Windows والسيرفرات (MCSA)', 'سيرفرات', '🖥️', 'windows'),
  Track('الشبكات: Network+ و CCNA', 'شبكات', '🌐', 'network'),
  Track('الأمن السيبراني و Red Team', 'سايبر', '🛡️', 'security'),
];

Future<void> loadTracks() async {
  for (final t in tracks) {
    t.levels = parseLevels(await rootBundle.loadString('assets/content/${t.file}.txt'));
  }
}

// صيغة الملفات:
// @LEVEL إيموجي | اسم المستوى | الوظيفة بعده
// @LESSON عنوان الدرس   (السطور اللي بعده = شرح الدرس)
// @Q السؤال | خيار1 | خيار2 | خيار3 | رقم الإجابة الصح (من 1)
List<Level> parseLevels(String s) {
  final out = <Level>[];
  String? lname, lemoji, ljob, title;
  var ls = <Lesson>[];
  var body = StringBuffer();
  var qs = <Q>[];

  void flushLesson() {
    if (title != null) ls.add(Lesson(title!, body.toString().trim(), qs));
    title = null;
    body = StringBuffer();
    qs = <Q>[];
  }

  void flushLevel() {
    flushLesson();
    if (lname != null) out.add(Level(lname!, lemoji!, ljob!, ls));
    ls = <Lesson>[];
    lname = null;
  }

  for (final raw in s.split('\n')) {
    final line = raw.trimRight();
    if (line.startsWith('@LEVEL ')) {
      flushLevel();
      final p = line.substring(7).split('|').map((e) => e.trim()).toList();
      lemoji = p[0];
      lname = p[1];
      ljob = p[2];
    } else if (line.startsWith('@LESSON ')) {
      flushLesson();
      title = line.substring(8).trim();
    } else if (line.startsWith('@Q ')) {
      final p = line.substring(3).split('|').map((e) => e.trim()).toList();
      qs.add(Q(p[0], p.sublist(1, p.length - 1), int.parse(p.last) - 1));
    } else if (title != null) {
      body.writeln(line);
    }
  }
  flushLevel();
  return out;
}
