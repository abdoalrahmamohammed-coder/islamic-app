import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const IslamicCompanionApp());
}

class IslamicCompanionApp extends StatelessWidget {
  const IslamicCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'رفيق المسلم - مصحف وأذكار وسبحة',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D2B52),
          primary: const Color(0xFF0D2B52),
          secondary: const Color(0xFFD4AF37),
        ),
      ),
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: MainHomeScreen(),
      ),
    );
  }
}

class MainHomeScreen extends StatefulWidget {
  const MainHomeScreen({super.key});

  @override
  State<MainHomeScreen> createState() => _MainHomeScreenState();
}

class _MainHomeScreenState extends State<MainHomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    QuranPage(),
    AdhkarPage(),
    SebhaPage(),
    QiblaPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final bool isSebha = _selectedIndex == 2;
    final Color navBg = isSebha ? const Color(0xFF062C1E) : const Color(0xFF0A2240);
    final Color gold = const Color(0xFFD4AF37);

    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: navBg,
          border: Border(
            top: BorderSide(color: gold.withOpacity(0.5), width: 1.5),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.35),
              blurRadius: 12,
              offset: const Offset(0, -3),
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _selectedIndex,
          onTap: (index) => setState(() => _selectedIndex = index),
          backgroundColor: Colors.transparent,
          elevation: 0,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: gold,
          unselectedItemColor: Colors.white70,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
          unselectedLabelStyle: const TextStyle(fontSize: 12),
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.menu_book_rounded),
              label: 'المصحف',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.auto_awesome_rounded),
              label: 'الأذكار',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.brightness_7_rounded),
              label: 'السبحة',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.explore_rounded),
              label: 'القبلة',
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// زخرفة هندسية إسلامية للخلفيات (أزرق وذهبي / أخضر وذهبي)
// ============================================================================
class IslamicGeometricPainter extends CustomPainter {
  final Color lineColor;
  final double step;

  IslamicGeometricPainter({
    required this.lineColor,
    this.step = 64.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    for (double x = 0; x < size.width + step; x += step) {
      for (double y = 0; y < size.height + step; y += step) {
        final center = Offset(x, y);
        final r = step * 0.36;

        // نجمة ثمانية إسلامية متداخلة
        final path1 = Path();
        final path2 = Path();
        for (int i = 0; i < 4; i++) {
          final a1 = (i * math.pi / 2);
          final a2 = a1 + (math.pi / 4);
          final p1 = Offset(center.dx + r * math.cos(a1), center.dy + r * math.sin(a1));
          final p2 = Offset(center.dx + r * math.cos(a2), center.dy + r * math.sin(a2));
          if (i == 0) {
            path1.moveTo(p1.dx, p1.dy);
            path2.moveTo(p2.dx, p2.dy);
          } else {
            path1.lineTo(p1.dx, p1.dy);
            path2.lineTo(p2.dx, p2.dy);
          }
        }
        path1.close();
        path2.close();
        canvas.drawPath(path1, paint);
        canvas.drawPath(path2, paint);
        canvas.drawCircle(center, r * 0.25, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant IslamicGeometricPainter oldDelegate) =>
      oldDelegate.lineColor != lineColor || oldDelegate.step != step;
}

// إطار زخرفي ذهبي للقوس الإسلامي
class IslamicArchHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final List<Color> gradientColors;
  final Color goldColor;
  final Widget? trailing;

  const IslamicArchHeader({
    super.key,
    required this.title,
    required this.subtitle,
    required this.gradientColors,
    this.goldColor = const Color(0xFFD4AF37),
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 44, 20, 22),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradientColors,
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(32),
          bottomRight: Radius.circular(32),
        ),
        border: Border(
          bottom: BorderSide(color: goldColor, width: 2.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.28),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: IslamicGeometricPainter(
                lineColor: goldColor.withOpacity(0.14),
                step: 56,
              ),
            ),
          ),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: goldColor, width: 1.5),
                  color: Colors.white.withOpacity(0.08),
                ),
                child: Icon(Icons.mosque_rounded, color: goldColor, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        color: goldColor,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 1. صفحة المصحف الشريف (أزرق ملكي في ذهبي مزخرف مع سور متعددة وآيات كاملة)
// ============================================================================
class QuranPage extends StatefulWidget {
  const QuranPage({super.key});

  @override
  State<QuranPage> createState() => _QuranPageState();
}

class _QuranPageState extends State<QuranPage> {
  String _searchQuery = '';

  static const Color royalBlueDark = Color(0xFF081D38);
  static const Color royalBlue = Color(0xFF0F3460);
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF6E6B4);

  final List<Map<String, String>> _surahs = const [
    {
      'number': '1',
      'name': 'سورة الفاتحة',
      'type': 'مكية',
      'ayahCount': '7 آيات',
      'verses':
          'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ ﴿١﴾ الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ ﴿٢﴾ الرَّحْمَٰنِ الرَّحِيمِ ﴿٣﴾ مَالِكِ يَوْمِ الدِّينِ ﴿٤﴾ إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ ﴿٥﴾ اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ ﴿٦﴾ صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ ﴿٧﴾',
    },
    {
      'number': '2',
      'name': 'آية الكرسي (البقرة)',
      'type': 'مدنية',
      'ayahCount': 'آية 255',
      'verses':
          'اللَّهُ لَا إِلَٰهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ ۚ لَا تَأْخُذُهُ سِنَةٌ وَلَا نَوْمٌ ۚ لَهُ مَا فِي السَّمَاوَاتِ وَمَا فِي الْأَرْضِ ۗ مَنْ ذَا الَّذِي يَشْفَعُ عِنْدَهُ إِلَّا بِإِذْنِهِ ۚ يَعْلَمُ مَا بَيْنَ أَيْدِيهِمْ وَمَا خَلْفَهُمْ ۖ وَلَا يُحِيطُونَ بِشَيْءٍ مِنْ عِلْمِهِ إِلَّا بِمَا شَاءَ ۚ وَسِعَ كُرْسِيُّهُ السَّمَاوَاتِ وَالْأَرْضَ ۖ وَلَا يَئُودُهُ حِفْظُهُمَا ۚ وَهُوَ الْعَلِيُّ الْعَظِيمُ ﴿٢٥٥﴾',
    },
    {
      'number': '3',
      'name': 'خواتيم سورة البقرة',
      'type': 'مدنية',
      'ayahCount': 'آية 285-286',
      'verses':
          'آمَنَ الرَّسُولُ بِمَا أُنْزِلَ إِلَيْهِ مِنْ رَبِّهِ وَالْمُؤْمِنُونَ ۚ كُلٌّ آمَنَ بِاللَّهِ وَمَلَائِكَتِهِ وَكُتُبِهِ وَرُسُلِهِ لَا نُفَرِّقُ بَيْنَ أَحَدٍ مِنْ رُسُلِهِ ۚ وَقَالُوا سَمِعْنَا وَأَطَعْنَا ۖ غُفْرَانَكَ رَبَّنَا وَإِلَيْكَ الْمَصِيرُ ﴿٢٨٥﴾ لَا يُكَلِّفُ اللَّهُ نَفْسًا إِلَّا وُسْعَهَا ۚ لَهَا مَا كَسَبَتْ وَعَلَيْهَا مَا اكْتَسَبَتْ ۗ رَبَّنَا لَا تُؤَاخِذْنَا إِنْ نَسِينَا أَوْ أَخْطَأْنَا ۚ رَبَّنَا وَلَا تَحْمِلْ عَلَيْنَا إِصْرًا كَمَا حَمَلْتَهُ عَلَى الَّذِينَ مِنْ قَبْلِنَا ۚ رَبَّنَا وَلَا تُحَمِّلْنَا مَا لَا طَاقَةَ لَنَا بِهِ ۖ وَاعْفُ عَنَّا وَاغْفِرْ لَنَا وَارْحَمْنَا ۚ أَنْتَ مَوْلَانَا فَانْصُرْنَا عَلَى الْقَوْمِ الْكَافِرِينَ ﴿٢٨٦﴾',
    },
    {
      'number': '18',
      'name': 'فواتح سورة الكهف',
      'type': 'مكية',
      'ayahCount': 'آية 1-10',
      'verses':
          'الْحَمْدُ لِلَّهِ الَّذِي أَنْزَلَ عَلَىٰ عَبْدِهِ الْكِتَابَ وَلَمْ يَجْعَلْ لَهُ عِوَجًا ﴿١﴾ قَيِّمًا لِيُنْذِرَ بَأْسًا شَدِيدًا مِنْ لَدُنْهُ وَيُبَشِّرَ الْمُؤْمِنِينَ الَّذِينَ يَعْمَلُونَ الصَّالِحَاتِ أَنَّ لَهُمْ أَجْرًا حَسَنًا ﴿٢﴾ مَاكِثِينَ فِيهِ أَبَدًا ﴿٣﴾ وَيُنْذِرَ الَّذِينَ قَالُوا اتَّخَذَ اللَّهُ وَلَدًا ﴿٤﴾ مَا لَهُمْ بِهِ مِنْ عِلْمٍ وَلَا لِآبَائِهِمْ ۚ كَبُرَتْ كَلِمَةً تَخْرُجُ مِنْ أَفْوَاهِهِمْ ۚ إِنْ يَقُولُونَ إِلَّا كَذِبًا ﴿٥﴾ فَلَعَلَّكَ بَاخِعٌ نَفْسَكَ عَلَىٰ آثَارِهِمْ إِنْ لَمْ يُؤْمِنُوا بِهَٰذَا الْحَدِيثِ أَسَفًا ﴿٦﴾ إِنَّا جَعَلْنَا مَا عَلَى الْأَرْضِ زِينَةً لَهَا لِنَبْلُوَهُمْ أَيُّهُمْ أَحْسَنُ عَمَلًا ﴿٧﴾ وَإِنَّا لَجَاعِلُونَ مَا عَلَيْهَا صَعِيدًا جُرُزًا ﴿٨﴾ أَمْ حَسِبْتَ أَنَّ أَصْحَابَ الْكَهْفِ وَالرَّقِيمِ كَانُوا مِنْ آيَاتِنَا عَجَبًا ﴿٩﴾ إِذْ أَوَى الْفِتْيَةُ إِلَى الْكَهْفِ فَقَالُوا رَبَّنَا آتِنَا مِنْ لَدُنْكَ رَحْمَةً وَهَيِّئْ لَنَا مِنْ أَمْرِنَا رَشَدًا ﴿١٠﴾',
    },
    {
      'number': '36',
      'name': 'فواتح سورة يس',
      'type': 'مكية',
      'ayahCount': 'آية 1-12',
      'verses':
          'يس ﴿١﴾ وَالْقُرْآنِ الْحَكِيمِ ﴿٢﴾ إِنَّكَ لَمِنَ الْمُرْسَلِينَ ﴿٣﴾ عَلَىٰ صِرَاطٍ مُسْتَقِيمٍ ﴿٤﴾ تَنْزِيلَ الْعَزِيزِ الرَّحِيمِ ﴿٥﴾ لِتُنْذِرَ قَوْمًا مَا أُنْذِرَ آبَاؤُهُمْ فَهُمْ غَافِلُونَ ﴿٦﴾ لَقَدْ حَقَّ الْقَوْلُ عَلَىٰ أَكْثَرِهِمْ فَهُمْ لَا يُؤْمِنُونَ ﴿٧﴾ إِنَّا جَعَلْنَا فِي أَعْنَاقِهِمْ أَغْلَالًا فَهِيَ إِلَى الْأَذْقَانِ فَهُمْ مُقْمَحُونَ ﴿٨﴾ وَجَعَلْنَا مِنْ بَيْنِ أَيْدِيهِمْ سَدًّا وَمِنْ خَلْفِهِمْ سَدًّا فَأَغْشَيْنَاهُمْ فَهُمْ لَا يُبْصِرُونَ ﴿٩﴾ وَسَوَاءٌ عَلَيْهِمْ أَأَنْذَرْتَهُمْ أَمْ لَمْ تُنْذِرْهُمْ لَا يُؤْمِنُونَ ﴿١٠﴾ إِنَّمَا تُنْذِرُ مَنِ اتَّبَعَ الذِّكْرَ وَخَشِيَ الرَّحْمَٰنَ بِالْغَيْبِ ۖ فَبَشِّرْهُ بِمَغْفِرَةٍ وَأَجْرٍ كَرِيمٍ ﴿١١﴾ إِنَّا نَحْنُ نُحْيِي الْمَوْتَىٰ وَنَكْتُبُ مَا قَدَّمُوا وَآثَارَهُمْ ۚ وَكُلَّ شَيْءٍ أَحْصَيْنَاهُ فِي إِمَامٍ مُبِينٍ ﴿١٢﴾',
    },
    {
      'number': '67',
      'name': 'فواتح سورة الملك',
      'type': 'مكية',
      'ayahCount': 'آية 1-8',
      'verses':
          'تَبَارَكَ الَّذِي بِيَدِهِ الْمُلْكُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِيرٌ ﴿١﴾ الَّذِي خَلَقَ الْمَوْتَ وَالْحَيَاةَ لِيَبْلُوَكُمْ أَيُّكُمْ أَحْسَنُ عَمَلًا ۚ وَهُوَ الْعَزِيزُ الْغَفُورُ ﴿٢﴾ الَّذِي خَلَقَ سَبْعَ سَمَاوَاتٍ طِبَاقًا ۖ مَا تَرَىٰ فِي خَلْقِ الرَّحْمَٰنِ مِنْ تَفَاوُتٍ ۖ فَارْجِعِ الْبَصَرَ هَلْ تَرَىٰ مِنْ فُطُورٍ ﴿٣﴾ ثُمَّ ارْجِعِ الْبَصَرَ كَرَّتَيْنِ يَنْقَلِبْ إِلَيْكَ الْبَصَرُ خَاسِئًا وَهُوَ حَسِيرٌ ﴿٤﴾ وَلَقَدْ زَيَّنَّا السَّمَاءَ الدُّنْيَا بِمَصَابِيحَ وَجَعَلْنَاهَا رُجُومًا لِلشَّيَاطِينِ ۖ وَأَعْتَدْنَا لَهُمْ عَذَابَ السَّعِيرِ ﴿٥﴾ وَلِلَّذِينَ كَفَرُوا بِرَبِّهِمْ عَذَابُ جَهَنَّمَ ۖ وَبِئْسَ الْمَصِيرُ ﴿٦﴾',
    },
    {
      'number': '87',
      'name': 'سورة الأعلى',
      'type': 'مكية',
      'ayahCount': '19 آية',
      'verses':
          'سَبِّحِ اسْمَ رَبِّكَ الْأَعْلَى ﴿١﴾ الَّذِي خَلَقَ فَسَوَّىٰ ﴿٢﴾ وَالَّذِي قَدَّرَ فَهَدَىٰ ﴿٣﴾ وَالَّذِي أَخْرَجَ الْمَرْعَىٰ ﴿٤﴾ فَجَعَلَهُ غُثَاءً أَحْوَىٰ ﴿٥﴾ سَنُقْرِئُكَ فَلَا تَنْسَىٰ ﴿٦﴾ إِلَّا مَا شَاءَ اللَّهُ ۚ إِنَّهُ يَعْلَمُ الْجَهْرَ وَمَا يَخْفَىٰ ﴿٧﴾ وَنُيَسِّرُكَ لِلْيُسْرَىٰ ﴿٨﴾ فَذَكِّرْ إِنْ نَفَعَتِ الذِّكْرَىٰ ﴿٩﴾ سَيَذَّكَّرُ مَنْ يَخْشَىٰ ﴿١٠﴾ وَيَتَجَنَّبُهَا الْأَشْقَى ﴿١١﴾ الَّذِي يَصْلَى النَّارَ الْكُبْرَىٰ ﴿١٢﴾ ثُمَّ لَا يَمُوتُ فِيهَا وَلَا يَحْيَىٰ ﴿١٣﴾ قَدْ أَفْلَحَ مَنْ تَزَكَّىٰ ﴿١٤﴾ وَذَكَرَ اسْمَ رَبِّهِ فَصَلَّىٰ ﴿١٥﴾ بَلْ تُؤْثِرُونَ الْحَيَاةَ الدُّنْيَا ﴿١٦﴾ وَالْآخِرَةُ خَيْرٌ وَأَبْقَىٰ ﴿١٧﴾ إِنَّ هَٰذَا لَفِي الصُّحُفِ الْأُولَىٰ ﴿١٨﴾ صُحُفِ إِبْرَاهِيمَ وَمُوسَىٰ ﴿١٩﴾',
    },
    {
      'number': '93',
      'name': 'سورة الضحى',
      'type': 'مكية',
      'ayahCount': '11 آية',
      'verses':
          'وَالضُّحَىٰ ﴿١﴾ وَاللَّيْلِ إِذَا سَجَىٰ ﴿٢﴾ مَا وَدَّعَكَ رَبُّكَ وَمَا قَلَىٰ ﴿٣﴾ وَلَلْآخِرَةُ خَيْرٌ لَكَ مِنَ الْأُولَىٰ ﴿٤﴾ وَلَسَوْفَ يُعْطِيكَ رَبُّكَ فَتَرْضَىٰ ﴿٥﴾ أَلَمْ يَجِدْكَ يَتِيمًا فَآوَىٰ ﴿٦﴾ وَوَجَدَكَ ضَالًّا فَهَدَىٰ ﴿٧﴾ وَوَجَدَكَ عَائِلًا فَأَغْنَىٰ ﴿٨﴾ فَأَمَّا الْيَتِيمَ فَلَا تَقْهَرْ ﴿٩﴾ وَأَمَّا السَّائِلَ فَلَا تَنْهَرْ ﴿١٠﴾ وَأَمَّا بِنِعْمَةِ رَبِّكَ فَحَدِّثْ ﴿١١﴾',
    },
    {
      'number': '94',
      'name': 'سورة الشرح',
      'type': 'مكية',
      'ayahCount': '8 آيات',
      'verses':
          'أَلَمْ نَشْرَحْ لَكَ صَدْرَكَ ﴿١﴾ وَوَضَعْنَا عَنْكَ وِزْرَكَ ﴿٢﴾ الَّذِي أَنْقَضَ ظَهْرَكَ ﴿٣﴾ وَرَفَعْنَا لَكَ ذِكْرَكَ ﴿٤﴾ فَإِنَّ مَعَ الْعُسْرِ يُسْرًا ﴿٥﴾ إِنَّ مَعَ الْعُسْرِ يُسْرًا ﴿٦﴾ فَإِذَا فَرَغْتَ فَانْصَبْ ﴿٧﴾ وَإِلَىٰ رَبِّكَ فَارْغَبْ ﴿٨﴾',
    },
    {
      'number': '97',
      'name': 'سورة القدر',
      'type': 'مكية',
      'ayahCount': '5 آيات',
      'verses':
          'إِنَّا أَنْزَلْنَاهُ فِي لَيْلَةِ الْقَدْرِ ﴿١﴾ وَمَا أَدْرَاكَ مَا لَيْلَةُ الْقَدْرِ ﴿٢﴾ لَيْلَةُ الْقَدْرِ خَيْرٌ مِنْ أَلْفِ شَهْرٍ ﴿٣﴾ تَنَزَّلُ الْمَلَائِكَةُ وَالرُّوحُ فِيهَا بِإِذْنِ رَبِّهِمْ مِنْ كُلِّ أَمْرٍ ﴿٤﴾ سَلَامٌ هِيَ حَتَّىٰ مَطْلَعِ الْفَجْرِ ﴿٥﴾',
    },
    {
      'number': '103',
      'name': 'سورة العصر',
      'type': 'مكية',
      'ayahCount': '3 آيات',
      'verses':
          'وَالْعَصْرِ ﴿١﴾ إِنَّ الْإِنْسَانَ لَفِي خُسْرٍ ﴿٢﴾ إِلَّا الَّذِينَ آمَنُوا وَعَمِلُوا الصَّالِحَاتِ وَتَوَاصَوْا بِالْحَقِّ وَتَوَاصَوْا بِالصَّبْرِ ﴿٣﴾',
    },
    {
      'number': '108',
      'name': 'سورة الكوثر',
      'type': 'مكية',
      'ayahCount': '3 آيات',
      'verses':
          'إِنَّا أَعْطَيْنَاكَ الْكَوْثَرَ ﴿١﴾ فَصَلِّ لِرَبِّكَ وَانْحَرْ ﴿٢﴾ إِنَّ شَانِئَكَ هُوَ الْأَبْتَرُ ﴿٣﴾',
    },
    {
      'number': '112',
      'name': 'سورة الإخلاص',
      'type': 'مكية',
      'ayahCount': '4 آيات',
      'verses':
          'قُلْ هُوَ اللَّهُ أَحَدٌ ﴿١﴾ اللَّهُ الصَّمَدُ ﴿٢﴾ لَمْ يَلِدْ وَلَمْ يُولَدْ ﴿٣﴾ وَلَمْ يَكُنْ لَهُ كُفُوًا أَحَدٌ ﴿٤﴾',
    },
    {
      'number': '113',
      'name': 'سورة الفلق',
      'type': 'مكية',
      'ayahCount': '5 آيات',
      'verses':
          'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ ﴿١﴾ مِنْ شَرِّ مَا خَلَقَ ﴿٢﴾ وَمِنْ شَرِّ غَاسِقٍ إِذَا وَقَبَ ﴿٣﴾ وَمِنْ شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ ﴿٤﴾ وَمِنْ شَرِّ حَاسِدٍ إِذَا حَسَدَ ﴿٥﴾',
    },
    {
      'number': '114',
      'name': 'سورة الناس',
      'type': 'مكية',
      'ayahCount': '6 آيات',
      'verses':
          'قُلْ أَعُوذُ بِرَبِّ النَّاسِ ﴿١﴾ مَلِكِ النَّاسِ ﴿٢﴾ إِلَٰهِ النَّاسِ ﴿٣﴾ مِنْ شَرِّ الْوَسْوَاسِ الْخَنَّاسِ ﴿٤﴾ الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ ﴿٥﴾ مِنَ الْجِنَّةِ وَالنَّاسِ ﴿٦﴾',
    },
  ];

  void _openSurahSheet(BuildContext context, Map<String, String> surah) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Container(
        height: MediaQuery.of(context).size.height * 0.82,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [royalBlueDark, royalBlue],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          border: Border.all(color: gold, width: 2),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: IslamicGeometricPainter(
                  lineColor: gold.withOpacity(0.10),
                  step: 60,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
              child: Column(
                children: [
                  Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: gold,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
                    decoration: BoxDecoration(
                      color: royalBlueDark.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: gold, width: 1.5),
                    ),
                    child: Column(
                      children: [
                        Text(
                          surah['name']!,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: gold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${surah['type']} • ${surah['ayahCount']}',
                          style: const TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B274B).withOpacity(0.92),
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: gold.withOpacity(0.75), width: 1.5),
                      ),
                      child: SingleChildScrollView(
                        child: Text(
                          surah['verses']!,
                          textAlign: TextAlign.justify,
                          textDirection: TextDirection.rtl,
                          style: const TextStyle(
                            fontSize: 22,
                            height: 2.0,
                            color: goldLight,
                            fontWeight: FontWeight.w500,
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _surahs
        .where((s) => s['name']!.contains(_searchQuery.trim()))
        .toList();

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [royalBlueDark, royalBlue, Color(0xFF154379)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: IslamicGeometricPainter(
                lineColor: gold.withOpacity(0.11),
                step: 62,
              ),
            ),
          ),
          Column(
            children: [
              const IslamicArchHeader(
                title: 'المصحف الشريف',
                subtitle: 'تلاوة عطرة بتصميم أزرق ملكي وذهبي مزخرف',
                gradientColors: [Color(0xFF06162B), royalBlue],
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
                child: TextField(
                  onChanged: (val) => setState(() => _searchQuery = val),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'ابحث عن اسم السورة...',
                    hintStyle: const TextStyle(color: Colors.white60),
                    prefixIcon: const Icon(Icons.search_rounded, color: gold),
                    filled: true,
                    fillColor: royalBlueDark.withOpacity(0.75),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: BorderSide(color: gold.withOpacity(0.6)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(18),
                      borderSide: const BorderSide(color: gold, width: 1.8),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final surah = filtered[index];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            royalBlueDark.withOpacity(0.92),
                            royalBlue.withOpacity(0.92),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: gold.withOpacity(0.65), width: 1.3),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.22),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      // تغليف ListTile بـ Material لحل خطأ ListTile نهائياً
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(18),
                        child: ListTile(
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: Container(
                            width: 44,
                            height: 44,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: gold.withOpacity(0.15),
                              border: Border.all(color: gold, width: 1.5),
                            ),
                            child: Text(
                              surah['number']!,
                              style: const TextStyle(
                                color: gold,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          title: Text(
                            surah['name']!,
                            style: const TextStyle(
                              color: goldLight,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          subtitle: Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              '${surah['type']} • ${surah['ayahCount']}',
                              style: const TextStyle(color: Colors.white70, fontSize: 13),
                            ),
                          ),
                          trailing: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: gold.withOpacity(0.18),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: gold.withOpacity(0.7)),
                            ),
                            child: const Text(
                              'قراءة',
                              style: TextStyle(
                                color: gold,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          onTap: () => _openSurahSheet(context, surah),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 2. صفحة الأذكار اليومية (أزرق ملكي في ذهبي مزخرف)
// ============================================================================
class AdhkarPage extends StatefulWidget {
  const AdhkarPage({super.key});

  @override
  State<AdhkarPage> createState() => _AdhkarPageState();
}

class _AdhkarPageState extends State<AdhkarPage> {
  static const Color royalBlueDark = Color(0xFF081D38);
  static const Color royalBlue = Color(0xFF0F3460);
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF6E6B4);

  int _selectedCategory = 0;
  final List<String> _categories = ['أذكار الصباح', 'أذكار المساء', 'أذكار بعد الصلاة', 'أذكار النوم'];

  late List<List<Map<String, dynamic>>> _adhkarData;

  @override
  void initState() {
    super.initState();
    _adhkarData = [
      [
        {
          'text': 'أَصْبَحْنَا وَأَصْبَحَ الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ.',
          'target': 1,
          'current': 0,
        },
        {
          'text': 'اللَّهُمَّ بِكَ أَصْبَحْنَا، وَبِكَ أَمْسَيْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ وَإِلَيْكَ النُّشُورُ.',
          'target': 1,
          'current': 0,
        },
        {
          'text': 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ: عَدَدَ خَلْقِهِ، وَرِضَا نَفْسِهِ، وَزِنَةَ عَرْشِهِ، وَمِدَادَ كَلِمَاتِهِ.',
          'target': 3,
          'current': 0,
        },
        {
          'text': 'بِسْمِ اللَّهِ الَّذِي لَا يَضُرُّ مَعَ اسْمِهِ شَيْءٌ فِي الْأَرْضِ وَلَا فِي السَّمَاءِ وَهُوَ السَّمِيعُ الْعَلِيمُ.',
          'target': 3,
          'current': 0,
        },
      ],
      [
        {
          'text': 'أَمْسَيْنَا وَأَمْسَى الْمُلْكُ لِلَّهِ، وَالْحَمْدُ لِلَّهِ، لَا إِلَهَ إِلَّا اللَّهُ وَحْدَهُ لَا شَرِيكَ لَهُ، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَى كُلِّ شَيْءٍ قَدِيرٌ.',
          'target': 1,
          'current': 0,
        },
        {
          'text': 'اللَّهُمَّ بِكَ أَمْسَيْنَا، وَبِكَ أَصْبَحْنَا، وَبِكَ نَحْيَا، وَبِكَ نَمُوتُ وَإِلَيْكَ الْمَصِيرُ.',
          'target': 1,
          'current': 0,
        },
        {
          'text': 'أَعُوذُ بِكَلِمَاتِ اللَّهِ التَّامَّاتِ مِنْ شَرِّ مَا خَلَقَ.',
          'target': 3,
          'current': 0,
        },
      ],
      [
        {
          'text': 'أَسْتَغْفِرُ اللَّهَ (ثلاثاً) اللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ، تَبَارَكْتَ يَا ذَا الْجَلَالِ وَالْإِكْرَامِ.',
          'target': 1,
          'current': 0,
        },
        {
          'text': 'سُبْحَانَ اللَّهِ، وَالْحَمْدُ لِلَّهِ، وَاللَّهُ أَكْبَرُ (ثلاثاً وثلاثين).',
          'target': 33,
          'current': 0,
        },
      ],
      [
        {
          'text': 'بِاسْمِكَ اللَّهُمَّ أَمُوتُ وَأَحْيَا.',
          'target': 1,
          'current': 0,
        },
        {
          'text': 'اللَّهُمَّ قِنِي عَذَابَكَ يَوْمَ تَبْعَثُ عِبَادَكَ.',
          'target': 3,
          'current': 0,
        },
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final currentList = _adhkarData[_selectedCategory];

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [royalBlueDark, royalBlue, Color(0xFF154379)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: IslamicGeometricPainter(
                lineColor: gold.withOpacity(0.11),
                step: 62,
              ),
            ),
          ),
          Column(
            children: [
              const IslamicArchHeader(
                title: 'حصن المسلم والأذكار',
                subtitle: 'اضغط على البطاقة لاحتساب التكرار',
                gradientColors: [Color(0xFF06162B), royalBlue],
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 44,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  itemCount: _categories.length,
                  itemBuilder: (context, idx) {
                    final selected = _selectedCategory == idx;
                    return Padding(
                      padding: const EdgeInsets.only(left: 8),
                      child: ChoiceChip(
                        label: Text(_categories[idx]),
                        selected: selected,
                        onSelected: (_) => setState(() => _selectedCategory = idx),
                        backgroundColor: royalBlueDark,
                        selectedColor: gold,
                        labelStyle: TextStyle(
                          color: selected ? royalBlueDark : goldLight,
                          fontWeight: FontWeight.bold,
                        ),
                        side: BorderSide(color: gold.withOpacity(0.7)),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 20),
                  itemCount: currentList.length,
                  itemBuilder: (context, index) {
                    final item = currentList[index];
                    final int current = item['current'];
                    final int target = item['target'];
                    final bool done = current >= target;

                    return GestureDetector(
                      onTap: () {
                        if (!done) {
                          HapticFeedback.lightImpact();
                          setState(() => item['current'] = current + 1);
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: done
                                ? [const Color(0xFF103C5C), const Color(0xFF1A5276)]
                                : [royalBlueDark.withOpacity(0.92), royalBlue.withOpacity(0.92)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: done ? Colors.amberAccent : gold.withOpacity(0.7),
                            width: done ? 2.0 : 1.3,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              item['text'],
                              style: const TextStyle(
                                color: goldLight,
                                fontSize: 18,
                                height: 1.75,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: done ? gold : gold.withOpacity(0.18),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: gold),
                                  ),
                                  child: Text(
                                    done ? 'اكتمل الذكر ✓' : 'التكرار: $current / $target',
                                    style: TextStyle(
                                      color: done ? royalBlueDark : gold,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => setState(() => item['current'] = 0),
                                  icon: const Icon(Icons.refresh_rounded, color: gold),
                                  tooltip: 'إعادة العداد',
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 3. صفحة السبحة الإلكترونية (أخضر زمردي فاخر في ذهبي مزخرف)
// ============================================================================
class SebhaPage extends StatefulWidget {
  const SebhaPage({super.key});

  @override
  State<SebhaPage> createState() => _SebhaPageState();
}

class _SebhaPageState extends State<SebhaPage> {
  static const Color emeraldDark = Color(0xFF042418);
  static const Color emerald = Color(0xFF0B4630);
  static const Color emeraldLight = Color(0xFF126345);
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF9E79F);

  int _count = 0;
  int _totalCount = 0;
  int _target = 33;
  int _dhikrIndex = 0;

  final List<String> _adhkarList = [
    'سُبْحَانَ اللَّهِ',
    'الْحَمْدُ لِلَّهِ',
    'لَا إِلَهَ إِلَّا اللَّهُ',
    'اللَّهُ أَكْبَرُ',
    'أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ',
    'اللَّهُمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّدٍ',
  ];

  void _increment() {
    HapticFeedback.mediumImpact();
    setState(() {
      _count++;
      _totalCount++;
      if (_count > _target) {
        _count = 1;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double progress = (_count / _target).clamp(0.0, 1.0);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [emeraldDark, emerald, emeraldLight],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: IslamicGeometricPainter(
                lineColor: gold.withOpacity(0.14),
                step: 58,
              ),
            ),
          ),
          Column(
            children: [
              IslamicArchHeader(
                title: 'السبحة الإلكترونية',
                subtitle: 'مجموع التسبيحات الكلي: $_totalCount',
                gradientColors: const [Color(0xFF021810), emerald],
                trailing: IconButton(
                  onPressed: () => setState(() => _count = 0),
                  icon: const Icon(Icons.restart_alt_rounded, color: gold, size: 28),
                  tooltip: 'تصفير الدورة الحالية',
                ),
              ),
              const SizedBox(height: 18),
              // اختيار الذكر
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: emeraldDark.withOpacity(0.88),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: gold, width: 1.5),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<int>(
                      value: _dhikrIndex,
                      isExpanded: true,
                      dropdownColor: emeraldDark,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: gold),
                      style: const TextStyle(
                        color: goldLight,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      items: List.generate(
                        _adhkarList.length,
                        (i) => DropdownMenuItem(
                          value: i,
                          child: Center(child: Text(_adhkarList[i])),
                        ),
                      ),
                      onChanged: (val) {
                        if (val != null) {
                          setState(() {
                            _dhikrIndex = val;
                            _count = 0;
                          });
                        }
                      },
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              // اختيار الهدف
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [33, 99, 100, 1000].map((t) {
                  final active = _target == t;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: ChoiceChip(
                      label: Text('$t'),
                      selected: active,
                      onSelected: (_) => setState(() {
                        _target = t;
                        _count = 0;
                      }),
                      backgroundColor: emeraldDark,
                      selectedColor: gold,
                      labelStyle: TextStyle(
                        color: active ? emeraldDark : goldLight,
                        fontWeight: FontWeight.bold,
                      ),
                      side: BorderSide(color: gold.withOpacity(0.75)),
                    ),
                  );
                }).toList(),
              ),
              const Spacer(),
              // زر السبحة الدائري المزخرف باللون الأخضر والذهبي
              GestureDetector(
                onTap: _increment,
                child: Container(
                  width: 245,
                  height: 245,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const RadialGradient(
                      colors: [emeraldLight, emeraldDark],
                    ),
                    border: Border.all(color: gold, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: gold.withOpacity(0.28),
                        blurRadius: 24,
                        spreadRadius: 4,
                      ),
                    ],
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 215,
                        height: 215,
                        child: CircularProgressIndicator(
                          value: progress,
                          strokeWidth: 8,
                          backgroundColor: gold.withOpacity(0.18),
                          valueColor: const AlwaysStoppedAnimation<Color>(gold),
                        ),
                      ),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            '$_count',
                            style: const TextStyle(
                              color: goldLight,
                              fontSize: 56,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'من $_target',
                            style: const TextStyle(
                              color: gold,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'اضغط للتسبيح',
                            style: TextStyle(color: Colors.white70, fontSize: 13),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// 4. صفحة اتجاه القبلة (أزرق ملكي في ذهبي مزخرف)
// ============================================================================
class QiblaPage extends StatefulWidget {
  const QiblaPage({super.key});

  @override
  State<QiblaPage> createState() => _QiblaPageState();
}

class _QiblaPageState extends State<QiblaPage> {
  static const Color royalBlueDark = Color(0xFF081D38);
  static const Color royalBlue = Color(0xFF0F3460);
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldLight = Color(0xFFF6E6B4);

  double _heading = 136.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [royalBlueDark, royalBlue, Color(0xFF154379)],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(
              painter: IslamicGeometricPainter(
                lineColor: gold.withOpacity(0.11),
                step: 62,
              ),
            ),
          ),
          Column(
            children: [
              const IslamicArchHeader(
                title: 'اتجاه القبلة الشريفة',
                subtitle: 'مكة المكرمة - الكعبة المشرفة',
                gradientColors: [Color(0xFF06162B), royalBlue],
              ),
              const Spacer(),
              Container(
                width: 260,
                height: 260,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: royalBlueDark.withOpacity(0.9),
                  border: Border.all(color: gold, width: 3.5),
                  boxShadow: [
                    BoxShadow(
                      color: gold.withOpacity(0.25),
                      blurRadius: 22,
                      spreadRadius: 3,
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const Positioned(
                      top: 14,
                      child: Text('شمال', style: TextStyle(color: gold, fontWeight: FontWeight.bold)),
                    ),
                    const Positioned(
                      bottom: 14,
                      child: Text('جنوب', style: TextStyle(color: Colors.white70)),
                    ),
                    const Positioned(
                      right: 16,
                      child: Text('شرق', style: TextStyle(color: Colors.white70)),
                    ),
                    const Positioned(
                      left: 16,
                      child: Text('غرب', style: TextStyle(color: Colors.white70)),
                    ),
                    Transform.rotate(
                      angle: _heading * math.pi / 180,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: gold,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(Icons.mosque_rounded, color: royalBlueDark, size: 28),
                          ),
                          Container(
                            width: 4,
                            height: 85,
                            color: gold,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'زاوية القبلة: ${_heading.toInt()}°',
                style: const TextStyle(
                  color: goldLight,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 10),
                child: Slider(
                  value: _heading,
                  min: 0,
                  max: 360,
                  activeColor: gold,
                  inactiveColor: Colors.white24,
                  onChanged: (v) => setState(() => _heading = v),
                ),
              ),
              const Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}
