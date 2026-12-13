import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

const bg = Color(0xFF090B16), panel = Color(0xFF15192B), violet = Color(0xFF8B6CFF), cyan = Color(0xFF54D6E8);

void main() => runApp(const AcademyApp());

class AcademyApp extends StatelessWidget {
  const AcademyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'AI Academy', debugShowCheckedModeBanner: false,
    theme: ThemeData(
      brightness: Brightness.dark, scaffoldBackgroundColor: bg,
      colorScheme: ColorScheme.fromSeed(seedColor: violet, brightness: Brightness.dark),
      textTheme: GoogleFonts.cairoTextTheme(ThemeData.dark().textTheme), useMaterial3: true,
    ),
    home: const MainShell(),
  );
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int index = 0;
  final pages = const [HomePage(), CoursesPage(), ToolsPage(), CommunityPage(), ProfilePage()];
  @override
  Widget build(BuildContext context) => Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      body: Stack(children: [
        Positioned(top: -110, left: -90, child: Container(width: 250, height: 250, decoration: BoxDecoration(shape: BoxShape.circle, boxShadow: [BoxShadow(color: violet.withValues(alpha: .2), blurRadius: 110, spreadRadius: 35)]))),
        SafeArea(child: AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: KeyedSubtree(key: ValueKey(index), child: pages[index]))),
      ]),
      bottomNavigationBar: NavigationBar(
        height: 72, backgroundColor: const Color(0xFF111422), indicatorColor: violet.withValues(alpha: .2),
        selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'کور'),
          NavigationDestination(icon: Icon(Icons.play_circle_outline_rounded), label: 'کورسونه'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_rounded), label: 'وسایل'),
          NavigationDestination(icon: Icon(Icons.forum_outlined), label: 'ټولنه'),
          NavigationDestination(icon: Icon(Icons.person_outline_rounded), label: 'پروفایل'),
        ],
      ),
    ),
  );
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28), children: [
    Row(children: [
      Container(width: 46, height: 46, decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), gradient: const LinearGradient(colors: [violet, Color(0xFF438BFF)]), boxShadow: [BoxShadow(color: violet.withValues(alpha: .3), blurRadius: 18)]), child: const Icon(Icons.auto_awesome_rounded)),
      const SizedBox(width: 12),
      const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('AI ACADEMY', style: TextStyle(letterSpacing: 2, color: cyan, fontSize: 12, fontWeight: FontWeight.w900)),
        Text('د راتلونکي مهارتونه زده کړه', style: TextStyle(color: Colors.white60, fontSize: 10)),
      ])),
      IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none_rounded), style: IconButton.styleFrom(backgroundColor: Colors.white.withValues(alpha: .06))),
    ]),
    const SizedBox(height: 27),
    const Text('سلام، زده‌کوونکي! 👋', style: TextStyle(fontSize: 23, fontWeight: FontWeight.w900)),
    const SizedBox(height: 5),
    const Text('نن د مصنوعي ځیرکتیا نړۍ کې یو ګام مخکې لاړ شه.', style: TextStyle(color: Colors.white60, fontSize: 11)),
    const SizedBox(height: 21),
    const HeroLearningCard(),
    const SizedBox(height: 27),
    const SectionTitle('د زده‌کړې لارې', 'خپل د خوښې مهارت وټاکه'),
    const SizedBox(height: 13),
    SizedBox(height: 132, child: ListView(scrollDirection: Axis.horizontal, children: const [
      CategoryCard(Icons.psychology_alt_rounded, 'د AI بنسټونه', '۸ درسونه', violet),
      CategoryCard(Icons.terminal_rounded, 'Prompt Engineering', '۱۲ درسونه', cyan),
      CategoryCard(Icons.image_outlined, 'انځور جوړونه', '۹ درسونه', Color(0xFFE49A58)),
      CategoryCard(Icons.movie_creation_outlined, 'ویډیو جوړونه', '۷ درسونه', Color(0xFFDB6F9E)),
    ])),
    const SizedBox(height: 26),
    const SectionTitle('زده‌کړې ته دوام ورکړه', 'له هماغه ځایه پیل کړه چې پاتې وې'),
    const SizedBox(height: 13),
    const ProgressCard(),
    const SizedBox(height: 26),
    const SectionTitle('د AI مشهور وسایل', 'د کار لپاره ګټورې سرچینې'),
    const SizedBox(height: 13),
    const ToolTile(Icons.auto_awesome, 'Gemini', 'څېړنه، لیکنه او نظرونه', Color(0xFF4D9DFF)),
    const SizedBox(height: 9),
    const ToolTile(Icons.palette_outlined, 'Canva AI', 'ډیزاین او تخلیقي کارونه', Color(0xFF43C7B2)),
  ]);
}

class HeroLearningCard extends StatelessWidget {
  const HeroLearningCard({super.key});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(21),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(27),
      gradient: const LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [Color(0xFF5942B7), Color(0xFF29275E), Color(0xFF171B38)]),
      border: Border.all(color: Colors.white.withValues(alpha: .14)),
      boxShadow: [BoxShadow(color: violet.withValues(alpha: .17), blurRadius: 28, offset: const Offset(0, 13))],
    ),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5), decoration: BoxDecoration(color: Colors.white.withValues(alpha: .13), borderRadius: BorderRadius.circular(30)), child: const Text('ستاسې د پرمختګ پیل', style: TextStyle(fontSize: 10))),
      const SizedBox(height: 15),
      const Text('مصنوعي ځیرکتیا\nپه عملي ډول زده کړه', style: TextStyle(fontSize: 24, height: 1.45, fontWeight: FontWeight.w900)),
      const SizedBox(height: 7),
      const Text('له بنسټونو تر پرمختللو پروژو پورې', style: TextStyle(fontSize: 11, color: Colors.white70)),
      const SizedBox(height: 17),
      FilledButton.icon(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CourseDetailPage())), icon: const Icon(Icons.arrow_back_rounded, size: 17), label: const Text('زده‌کړه پیل کړه'), style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: const Color(0xFF30245F))),
    ]),
  );
}

class SectionTitle extends StatelessWidget {
  final String title, subtitle;
  const SectionTitle(this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Row(children: [
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w900)),
      const SizedBox(height: 2), Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.white54)),
    ])),
    const Icon(Icons.arrow_back_ios_new_rounded, size: 13, color: Colors.white38),
  ]);
}

class CategoryCard extends StatelessWidget {
  final IconData icon; final String title, count; final Color color;
  const CategoryCard(this.icon, this.title, this.count, this.color, {super.key});
  @override
  Widget build(BuildContext context) => Container(width: 145, margin: const EdgeInsets.only(left: 10), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withValues(alpha: .06))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Container(width: 37, height: 37, decoration: BoxDecoration(color: color.withValues(alpha: .16), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color)),
    const Spacer(), Text(title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w800)),
    Text(count, style: const TextStyle(fontSize: 9, color: Colors.white54)),
  ]));
}

class ProgressCard extends StatelessWidget {
  const ProgressCard({super.key});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withValues(alpha: .07))), child: Row(children: [
    Container(width: 56, height: 56, decoration: BoxDecoration(borderRadius: BorderRadius.circular(15), gradient: const LinearGradient(colors: [Color(0xFF357C9D), Color(0xFF5140A5)])), child: const Icon(Icons.lightbulb_outline_rounded, size: 27)),
    const SizedBox(width: 12),
    const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('د AI پېژندنه', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w800)),
      Text('لومړی فصل • ۴ له ۱۰ درسونو', style: TextStyle(fontSize: 10, color: Colors.white54)),
      SizedBox(height: 9),
      ClipRRect(borderRadius: BorderRadius.all(Radius.circular(8)), child: LinearProgressIndicator(value: .4, minHeight: 5, backgroundColor: Colors.white12, color: cyan)),
    ])),
    const SizedBox(width: 9), const Icon(Icons.play_circle_fill_rounded, color: violet, size: 31),
  ]));
}

class ToolTile extends StatelessWidget {
  final IconData icon; final String title, subtitle; final Color color;
  const ToolTile(this.icon, this.title, this.subtitle, this.color, {super.key});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(17), border: Border.all(color: Colors.white.withValues(alpha: .05))), child: Row(children: [
    Container(width: 39, height: 39, decoration: BoxDecoration(color: color.withValues(alpha: .14), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: color)),
    const SizedBox(width: 11),
    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)), Text(subtitle, style: const TextStyle(fontSize: 10, color: Colors.white54))])),
    const Icon(Icons.north_west_rounded, size: 15, color: Colors.white38),
  ]));
}

class CoursesPage extends StatelessWidget {
  const CoursesPage({super.key});
  static const courses = [
    ['د AI بنسټونه', 'د مصنوعي ځیرکتیا نړۍ وپېژنئ', '۸ درسونه'],
    ['Prompt Engineering', 'د اغېزمنو لارښوونو لیکل زده کړئ', '۱۲ درسونه'],
    ['AI انځور جوړونه', 'له متن څخه انځورونه جوړ کړئ', '۹ درسونه'],
    ['AI ویډیو جوړونه', 'د ویډیو تولید نوې لارې زده کړئ', '۷ درسونه'],
    ['AI غږ او موسیقي', 'غږ، وینا او موسیقي تولید کړئ', '۶ درسونه'],
    ['Machine Learning', 'د ماشین زده‌کړې بنسټونه', '۱۴ درسونه'],
    ['Deep Learning', 'د عصبي شبکو پېژندنه', '۱۰ درسونه'],
    ['Python Programming', 'د پروګرام‌لیکنې عملي پیل', '۱۵ درسونه'],
    ['AI Automation', 'هوښیار کاري بهیرونه جوړ کړئ', '۸ درسونه'],
    ['عملي AI پروژې', 'خپل مهارتونه په پروژو کې وازمویئ', '۵ پروژې'],
  ];
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const PageHeader('LEARNING PATHS', 'ټول کورسونه', 'خپل مهارتونه په منظم ډول لوړ کړئ.'),
    const SizedBox(height: 18),
    Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15)), child: const Row(children: [Icon(Icons.search_rounded, color: Colors.white54), SizedBox(width: 9), Text('کورس ولټوه...', style: TextStyle(color: Colors.white38, fontSize: 12))])),
    const SizedBox(height: 16),
    ...courses.map((c) => Padding(padding: const EdgeInsets.only(bottom: 10), child: InkWell(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CourseDetailPage())), child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(18), border: Border.all(color: Colors.white.withValues(alpha: .06))), child: Row(children: [
      const CircleAvatar(backgroundColor: Color(0x338B6CFF), child: Icon(Icons.school_outlined, color: violet)),
      const SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(c[0], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w800)), Text(c[1], style: const TextStyle(fontSize: 10, color: Colors.white54)), Text(c[2], style: const TextStyle(fontSize: 9, color: cyan))])),
      const Icon(Icons.chevron_left_rounded, color: Colors.white38),
    ]))))),
  ]);
}

class ToolsPage extends StatelessWidget {
  const ToolsPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: const [
    PageHeader('AI TOOLBOX', 'د AI وسایل', 'د بېلابېلو موخو لپاره هوښیار وسایل.'),
    SizedBox(height: 20),
    ToolTile(Icons.auto_awesome, 'Gemini', 'څېړنه، لیکنه او نظرونه', Color(0xFF4D9DFF)),
    SizedBox(height: 10), ToolTile(Icons.palette_outlined, 'Canva AI', 'ډیزاین او ګرافیک', Color(0xFF43C7B2)),
    SizedBox(height: 10), ToolTile(Icons.brush_outlined, 'Adobe Firefly', 'تخلیقي انځورونه', Color(0xFFE49A58)),
    SizedBox(height: 10), ToolTile(Icons.video_camera_back_outlined, 'Runway', 'د AI ویډیو تولید', Color(0xFFDB6F9E)),
    SizedBox(height: 10), ToolTile(Icons.graphic_eq_rounded, 'ElevenLabs', 'طبیعي غږ او وینا', Color(0xFF69C99B)),
    SizedBox(height: 20), InfoCard(Icons.tips_and_updates_outlined, 'د وسایلو لارښود', 'د هرې وسیلې موخه، مهمې ځانګړنې او د پیل لارښوونې به دلته وي.'),
  ]);
}

class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: const [
    PageHeader('STUDENT COMMUNITY', 'زده‌کوونکو ټولنه', 'پوښتنې، تجربې او خپلې پروژې شریکې کړئ.'),
    SizedBox(height: 20),
    InfoCard(Icons.groups_2_outlined, 'ټولنه ژر پرانیستل کېږي', 'زده‌کوونکي به خپلې پروژې خپروي، پوښتنې کوي او له یو بل سره علمي تجربې شریکوي.'),
    SizedBox(height: 13),
    ToolTile(Icons.question_answer_outlined, 'پوښتنې او ځوابونه', 'د AI پوښتنې او د زده‌کوونکو ځوابونه', cyan),
    SizedBox(height: 10), ToolTile(Icons.rocket_launch_outlined, 'د پروژو نندارتون', 'خپل عملي کارونه شریک کړئ', violet),
    SizedBox(height: 10), ToolTile(Icons.verified_user_outlined, 'خوندي چاپېریال', 'د خپرونو د مدیریت او څارنې سیستم', Color(0xFF69C99B)),
  ]);
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [
    const PageHeader('YOUR SPACE', 'زما پروفایل', 'خپلې زده‌کړې او لاسته راوړنې تعقیب کړئ.'),
    const SizedBox(height: 20),
    Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(borderRadius: BorderRadius.circular(23), gradient: const LinearGradient(colors: [Color(0xFF39316F), Color(0xFF1A2442)])), child: const Column(children: [
      CircleAvatar(radius: 34, backgroundColor: violet, child: Icon(Icons.person_rounded, size: 37)),
      SizedBox(height: 10), Text('زده‌کوونکی', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
      Text('د AI Academy غړی', style: TextStyle(fontSize: 11, color: Colors.white60)),
    ])),
    const SizedBox(height: 15),
    const Row(children: [Expanded(child: StatCard('۰', 'بشپړ کورسونه')), SizedBox(width: 9), Expanded(child: StatCard('۰', 'زده شوي درسونه')), SizedBox(width: 9), Expanded(child: StatCard('۰', 'سندونه'))]),
    const SizedBox(height: 20),
    const SettingTile(Icons.bookmark_border_rounded, 'زما خوندي شوي درسونه'),
    const SettingTile(Icons.workspace_premium_outlined, 'زما سندونه'),
    const SettingTile(Icons.language_rounded, 'ژبه: پښتو'),
    const SettingTile(Icons.dark_mode_outlined, 'بڼه: تیاره'),
    const SettingTile(Icons.settings_outlined, 'تنظیمات'),
  ]);
}

class PageHeader extends StatelessWidget {
  final String tag, title, subtitle;
  const PageHeader(this.tag, this.title, this.subtitle, {super.key});
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(tag, style: const TextStyle(color: cyan, letterSpacing: 2, fontSize: 9, fontWeight: FontWeight.w900)),
    const SizedBox(height: 5), Text(title, style: const TextStyle(fontSize: 25, fontWeight: FontWeight.w900)),
    const SizedBox(height: 3), Text(subtitle, style: const TextStyle(color: Colors.white54, fontSize: 11)),
  ]);
}

class InfoCard extends StatelessWidget {
  final IconData icon; final String title, body;
  const InfoCard(this.icon, this.title, this.body, {super.key});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(21), border: Border.all(color: violet.withValues(alpha: .18))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Icon(icon, color: violet, size: 28), const SizedBox(height: 13), Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
    const SizedBox(height: 6), Text(body, style: const TextStyle(color: Colors.white60, fontSize: 11, height: 1.8)),
  ]));
}

class StatCard extends StatelessWidget {
  final String value, label;
  const StatCard(this.value, this.label, {super.key});
  @override
  Widget build(BuildContext context) => Container(padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 4), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15)), child: Column(children: [
    Text(value, style: const TextStyle(fontSize: 20, color: cyan, fontWeight: FontWeight.w900)),
    const SizedBox(height: 4), Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 9, color: Colors.white60)),
  ]));
}

class SettingTile extends StatelessWidget {
  final IconData icon; final String title;
  const SettingTile(this.icon, this.title, {super.key});
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 9), child: Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15)), child: Row(children: [
    Icon(icon, color: Colors.white70, size: 20), const SizedBox(width: 12), Expanded(child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))), const Icon(Icons.chevron_left_rounded, color: Colors.white38),
  ])));
}

class CourseDetailPage extends StatelessWidget {
  const CourseDetailPage({super.key});
  @override
  Widget build(BuildContext context) => Directionality(textDirection: TextDirection.rtl, child: Scaffold(
    appBar: AppBar(title: const Text('د AI پېژندنه'), backgroundColor: bg),
    body: ListView(padding: const EdgeInsets.all(20), children: [
      Container(height: 165, decoration: BoxDecoration(borderRadius: BorderRadius.circular(23), gradient: const LinearGradient(colors: [Color(0xFF5744B5), Color(0xFF1D3456)])), child: const Icon(Icons.psychology_alt_rounded, size: 75)),
      const SizedBox(height: 18), const Text('د مصنوعي ځیرکتیا بنسټونه', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900)),
      const SizedBox(height: 7), const Text('په دې کورس کې به د مصنوعي ځیرکتیا بنسټیز مفاهیم، مهمې څانګې او عملي استعمالونه وپېژنئ.', style: TextStyle(color: Colors.white60, height: 1.8, fontSize: 12)),
      const SizedBox(height: 22), const Text('د کورس درسونه', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
      const SizedBox(height: 12),
      ...['مصنوعي ځیرکتیا څه ده؟', 'د AI لنډ تاریخ', 'د AI مهمې څانګې', 'ماشین زده‌کړه څه ده؟', 'AI په ورځني ژوند کې'].asMap().entries.map((entry) => Container(margin: const EdgeInsets.only(bottom: 9), padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: panel, borderRadius: BorderRadius.circular(15)), child: Row(children: [
        CircleAvatar(radius: 15, backgroundColor: violet.withValues(alpha: .18), child: Text((entry.key + 1).toString(), style: const TextStyle(color: violet, fontSize: 11))),
        const SizedBox(width: 12), Expanded(child: Text(entry.value, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700))),
        const Icon(Icons.lock_outline_rounded, size: 17, color: Colors.white38),
      ]))),
      const SizedBox(height: 10), const Text('دا لومړنۍ ډیزایني نسخه ده؛ د درسونو بشپړ محتوا او حسابي سیستم به په راتلونکو پړاوونو کې ورزیات شي.', style: TextStyle(color: Colors.white38, fontSize: 10, height: 1.7)),
    ]),
  ));
}
