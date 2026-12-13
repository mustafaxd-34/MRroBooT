import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data.dart';
import 'info.dart';

const teal = Color(0xFF30D5C8);
const bg = Color(0xFF0A0E14);
const card = Color(0xFF151B24);
const roadmap = ['Help Desk', 'Desktop Support', 'SysAdmin', 'Network Engineer', 'Senior / Cloud'];

class Store {
  static final xp = ValueNotifier<int>(0);
  static final done = ValueNotifier<Set<String>>({});

  static Future<void> load() async {
    await loadTracks();
    final p = await SharedPreferences.getInstance();
    xp.value = p.getInt('xp') ?? 0;
    done.value = (p.getStringList('done') ?? []).toSet();
  }

  static Future<void> save() async {
    final p = await SharedPreferences.getInstance();
    await p.setInt('xp', xp.value);
    await p.setStringList('done', done.value.toList());
  }

  static Future<void> reset() async {
    xp.value = 0;
    done.value = {};
    await save();
  }

  static String get rank {
    final x = xp.value;
    return x < 100
        ? 'مبتدئ 🌱'
        : x < 300
            ? 'Help Desk Junior 🎧'
            : x < 600
                ? 'IT Pro ⚡'
                : x < 1000
                    ? 'مهندس 🔧'
                    : x < 1400
                        ? 'خبير 🛡️'
                        : 'أسطورة IT 👑';
  }

  static int get total => tracks.fold(0, (a, t) => a + t.count);
  static int doneIn(int t) => done.value.where((k) => k.startsWith('t$t-')).length;
  static bool complete(int t) => tracks[t].count > 0 && doneIn(t) >= tracks[t].count;

  static bool unlocked(int t, int l) =>
      l == 0 ||
      List.generate(tracks[t].levels[l - 1].ls.length, (i) => i)
          .every((i) => done.value.contains('t$t-${l - 1}-$i'));
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Store.load();
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => CupertinoApp(
        title: 'MrRoboot',
        debugShowCheckedModeBanner: false,
        theme: const CupertinoThemeData(
            brightness: Brightness.dark, primaryColor: teal, scaffoldBackgroundColor: bg),
        builder: (c, w) => Directionality(textDirection: TextDirection.rtl, child: w!),
        home: const Root(),
      );
}

class Root extends StatelessWidget {
  const Root({super.key});
  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const LearnTab(),
      const InfoTab('سيرفرات', servers),
      const InfoTab('شبكات', networking),
      const InfoTab('شهادات', certs),
      const ProfileTab(),
    ];
    return CupertinoTabScaffold(
      tabBar: CupertinoTabBar(
        backgroundColor: card,
        items: const [
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.book_fill), label: 'تعلّم'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.desktopcomputer), label: 'سيرفرات'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.wifi), label: 'شبكات'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.rosette), label: 'شهادات'),
          BottomNavigationBarItem(icon: Icon(CupertinoIcons.person_fill), label: 'أنا'),
        ],
      ),
      tabBuilder: (c, i) => CupertinoTabView(builder: (c) => pages[i]),
    );
  }
}

class LargePage extends StatelessWidget {
  final String title;
  final List<Widget> kids;
  const LargePage({super.key, required this.title, required this.kids});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        child: CustomScrollView(slivers: [
          CupertinoSliverNavigationBar(largeTitle: Text(title)),
          SliverSafeArea(top: false, sliver: SliverToBoxAdapter(child: Column(children: kids))),
        ]),
      );
}

Widget box({required Widget child}) => Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: card, borderRadius: BorderRadius.circular(18)),
      child: child,
    );

Widget bar(double v) => ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: SizedBox(
        height: 6,
        child: Stack(children: [
          Container(color: const Color(0xFF2A3340)),
          FractionallySizedBox(alignment: AlignmentDirectional.centerStart, widthFactor: v.clamp(0.0, 1.0), child: Container(color: teal)),
        ]),
      ),
    );

Future<void> info(BuildContext c, String t, String m) => showCupertinoDialog(
      context: c,
      builder: (x) => CupertinoAlertDialog(
        title: Text(t),
        content: Text(m),
        actions: [CupertinoDialogAction(child: const Text('تمام'), onPressed: () => Navigator.pop(x))],
      ),
    );

// ---------- تعلّم ----------
class LearnTab extends StatefulWidget {
  const LearnTab({super.key});
  @override
  State<LearnTab> createState() => _LearnTabState();
}

class _LearnTabState extends State<LearnTab> {
  int t = 0;

  Future<void> openLesson(BuildContext c, int l, int i) async {
    final lesson = tracks[t].levels[l].ls[i];
    final s = await Navigator.of(c).push<int>(CupertinoPageRoute(builder: (_) => LessonPage(lesson: lesson)));
    if (s == null) return;
    Store.xp.value += s * 10;
    if (s * 2 >= lesson.qs.length) Store.done.value = {...Store.done.value, 't$t-$l-$i'};
    Store.save();
  }

  Future<void> practice(BuildContext c) async {
    final qs = (tracks[t].pool..shuffle()).take(10).toList();
    final s = await Navigator.of(c).push<int>(CupertinoPageRoute(builder: (_) => QuizPage(qs: qs)));
    if (s == null) return;
    Store.xp.value += s * 5;
    Store.save();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([Store.xp, Store.done]),
        builder: (c, _) {
          final tr = tracks[t];
          final done = Store.done.value;
          final total = Store.total;
          return LargePage(title: 'MrRoboot', kids: [
            box(
              child: Row(children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.asset('assets/icon.png', width: 64, height: 64, fit: BoxFit.cover),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(Store.rank, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text('${Store.xp.value} XP  •  ${done.length}/$total درس',
                        style: const TextStyle(color: CupertinoColors.systemGrey)),
                    const SizedBox(height: 10),
                    bar(done.length / total),
                  ]),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
              child: SizedBox(
                width: double.infinity,
                child: CupertinoSlidingSegmentedControl<int>(
                  groupValue: t,
                  children: {
                    for (int i = 0; i < tracks.length; i++)
                      i: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text('${tracks[i].emoji}\n${tracks[i].short}',
                            textAlign: TextAlign.center, style: const TextStyle(fontSize: 11)),
                      ),
                  },
                  onValueChanged: (v) => setState(() => t = v ?? 0),
                ),
              ),
            ),
            box(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${tr.emoji} ${tr.name}', style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text('${Store.doneIn(t)} من ${tr.count} درس • ${tr.pool.length} سؤال',
                    style: const TextStyle(color: CupertinoColors.systemGrey)),
                const SizedBox(height: 8),
                bar(Store.doneIn(t) / tr.count),
                if (Store.complete(t)) ...[
                  const SizedBox(height: 10),
                  const Text('🏅 خلصت المسار! شهادتك في تاب "أنا"', style: TextStyle(color: teal)),
                ],
                const SizedBox(height: 8),
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: () => practice(c),
                  child: const Text('🎯 تدريب عشوائي (10 أسئلة)'),
                ),
              ]),
            ),
            box(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Text('🗺️ الـ Roadmap بتاعك', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                Wrap(spacing: 6, runSpacing: 6, crossAxisAlignment: WrapCrossAlignment.center, children: [
                  for (int i = 0; i < roadmap.length; i++) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(color: const Color(0xFF2A3340), borderRadius: BorderRadius.circular(12)),
                      child: Text(roadmap[i], style: const TextStyle(fontSize: 13)),
                    ),
                    if (i < roadmap.length - 1) const Icon(CupertinoIcons.chevron_left, size: 12, color: teal),
                  ]
                ]),
              ]),
            ),
            for (int l = 0; l < tr.levels.length; l++)
              CupertinoListSection.insetGrouped(
                header: Text('${tr.levels[l].emoji} ${tr.levels[l].name}'),
                footer: Text(Store.unlocked(t, l) ? 'بعدها: ${tr.levels[l].job}' : '🔒 خلّص المستوى اللي قبله'),
                children: [
                  for (int i = 0; i < tr.levels[l].ls.length; i++)
                    CupertinoListTile(
                      title: Text(tr.levels[l].ls[i].title),
                      trailing: done.contains('t$t-$l-$i')
                          ? const Icon(CupertinoIcons.checkmark_circle_fill, color: CupertinoColors.activeGreen)
                          : const CupertinoListTileChevron(),
                      onTap: () => Store.unlocked(t, l)
                          ? openLesson(c, l, i)
                          : info(c, 'المستوى مقفول 🔒', 'خلّص كل دروس المستوى اللي قبله الأول.'),
                    ),
                ],
              ),
            const SizedBox(height: 24),
          ]);
        },
      );
}

class LessonPage extends StatelessWidget {
  final Lesson lesson;
  const LessonPage({super.key, required this.lesson});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(middle: Text(lesson.title)),
        child: SafeArea(
          child: ListView(padding: const EdgeInsets.all(20), children: [
            Text(lesson.body, style: const TextStyle(fontSize: 17, height: 1.9)),
            const SizedBox(height: 24),
            CupertinoButton.filled(
              child: const Text('ابدأ الاختبار'),
              onPressed: () async {
                final s = await Navigator.of(context)
                    .push<int>(CupertinoPageRoute(builder: (_) => QuizPage(qs: lesson.qs)));
                if (s != null && context.mounted) Navigator.pop(context, s);
              },
            ),
          ]),
        ),
      );
}

class QuizPage extends StatefulWidget {
  final List<Q> qs;
  const QuizPage({super.key, required this.qs});
  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int i = 0, score = 0;
  int? picked;
  late final List<List<int>> order = [
    for (final q in widget.qs) (List.generate(q.o.length, (x) => x)..shuffle())
  ];

  @override
  Widget build(BuildContext context) {
    if (i >= widget.qs.length) {
      final ok = score * 2 >= widget.qs.length;
      return CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(middle: Text('النتيجة')),
        child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text(ok ? '🎉 برافو!' : '💪 حاول تاني', style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 12),
            Text('جاوبت $score من ${widget.qs.length}', style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 20),
            CupertinoButton.filled(onPressed: () => Navigator.pop(context, score), child: const Text('تمام')),
          ]),
        ),
      );
    }
    final q = widget.qs[i];
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text('سؤال ${i + 1} من ${widget.qs.length}')),
      child: SafeArea(
        child: ListView(padding: const EdgeInsets.all(20), children: [
          Text(q.q, style: const TextStyle(fontSize: 20, height: 1.6)),
          const SizedBox(height: 16),
          for (final k in order[i])
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Builder(builder: (_) {
                final col = picked == null
                    ? card
                    : k == q.a
                        ? const Color(0x6634C759)
                        : k == picked
                            ? const Color(0x66FF453A)
                            : card;
                return CupertinoButton(
                  padding: const EdgeInsets.all(16),
                  color: col,
                  disabledColor: col,
                  borderRadius: BorderRadius.circular(14),
                  onPressed: picked != null
                      ? null
                      : () => setState(() {
                            picked = k;
                            if (k == q.a) score++;
                          }),
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(q.o[k], style: const TextStyle(fontSize: 16, color: CupertinoColors.white)),
                  ),
                );
              }),
            ),
          if (picked != null)
            CupertinoButton.filled(
              child: const Text('التالي'),
              onPressed: () => setState(() {
                i++;
                picked = null;
              }),
            ),
        ]),
      ),
    );
  }
}

// ---------- معلومات (سيرفرات / شبكات) ----------
class InfoTab extends StatelessWidget {
  final String title;
  final List<Section> sections;
  const InfoTab(this.title, this.sections, {super.key});
  @override
  Widget build(BuildContext context) => LargePage(title: title, kids: [
        for (final s in sections)
          CupertinoListSection.insetGrouped(
            header: Text(s.name),
            children: [
              for (final t in s.topics)
                CupertinoListTile(
                  title: Text(t.year.isEmpty ? t.title : '${t.year}  •  ${t.title}'),
                  trailing: const CupertinoListTileChevron(),
                  onTap: () => Navigator.of(context).push(CupertinoPageRoute(builder: (_) => DetailPage(t))),
                ),
            ],
          ),
        const SizedBox(height: 24),
      ]);
}

class DetailPage extends StatelessWidget {
  final Topic t;
  const DetailPage(this.t, {super.key});
  @override
  Widget build(BuildContext context) => CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(middle: Text(t.title)),
        child: SafeArea(
          child: ListView(padding: const EdgeInsets.all(20), children: [
            Text(t.body, style: const TextStyle(fontSize: 17, height: 1.9)),
          ]),
        ),
      );
}

// ---------- أنا ----------
class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});
  @override
  Widget build(BuildContext context) => ListenableBuilder(
        listenable: Listenable.merge([Store.xp, Store.done]),
        builder: (c, _) => LargePage(title: 'أنا', kids: [
          box(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(Store.rank, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700)),
              const SizedBox(height: 8),
              Text('النقاط: ${Store.xp.value} XP'),
              Text('الدروس المكتملة: ${Store.done.value.length} من ${Store.total}'),
              const SizedBox(height: 10),
              bar(Store.done.value.length / Store.total),
            ]),
          ),
          for (int t = 0; t < tracks.length; t++)
            if (Store.complete(t))
              Container(
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: card,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: teal, width: 1.5),
                ),
                child: Column(children: [
                  const Text('🏅', style: TextStyle(fontSize: 36)),
                  const Text('شهادة إتمام', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text('أتممت مسار', style: const TextStyle(color: CupertinoColors.systemGrey)),
                  Text(tracks[t].name, textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, color: teal)),
                  const SizedBox(height: 6),
                  const Text('MrRoboot', style: TextStyle(color: CupertinoColors.systemGrey)),
                ]),
              ),
          CupertinoButton(
            child: const Text('مسح التقدم', style: TextStyle(color: CupertinoColors.destructiveRed)),
            onPressed: () => showCupertinoDialog(
              context: c,
              builder: (x) => CupertinoAlertDialog(
                title: const Text('مسح كل التقدم؟'),
                actions: [
                  CupertinoDialogAction(child: const Text('إلغاء'), onPressed: () => Navigator.pop(x)),
                  CupertinoDialogAction(
                    isDestructiveAction: true,
                    child: const Text('مسح'),
                    onPressed: () {
                      Store.reset();
                      Navigator.pop(x);
                    },
                  ),
                ],
              ),
            ),
          ),
        ]),
      );
}
