import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme.dart';
import '../widgets/navbar.dart';
import '../widgets/footer.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SharedNavbar(activeRoute: '/'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHero(context),
            _buildIntro(context),
            _buildTimeline(context),
            _buildFigures(context),
            const QuizSection(),
            const SharedFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHero(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 500),
      decoration: const BoxDecoration(
        color: AppTheme.navColor,
        border: Border(bottom: BorderSide(color: AppTheme.accentColor, width: 6)),
        image: DecorationImage(
          image: NetworkImage('https://images.unsplash.com/photo-1461360370896-922624d12aa4?ixlib=rb-4.0.3&auto=format&fit=crop&w=1950&q=80'),
          fit: BoxFit.cover,
          colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Menelusuri Lorong Waktu',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: Colors.white,
                  shadows: [
                    const Shadow(color: Colors.black45, blurRadius: 8, offset: Offset(4, 4))
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Text(
                '"Sejarah adalah saksi bisu peradaban, guru kehidupan, dan cahaya kebenaran."',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Colors.white.withAlpha(230),
                  fontStyle: FontStyle.italic,
                  fontWeight: FontWeight.normal,
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const FaIcon(FontAwesomeIcons.bookOpen, size: 18),
                label: const Text('Mulai Eksplorasi', style: TextStyle(fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 36, vertical: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIntro(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      decoration: const BoxDecoration(
        color: Color(0xFFFFFCF8),
        border: Border(bottom: BorderSide(color: Color(0xFFCBB89E), width: 1, style: BorderStyle.none)),
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mengapa Sejarah Penting?',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(color: AppTheme.navColor),
                  ),
                  const SizedBox(height: 8),
                  Container(width: 80, height: 4, color: AppTheme.accentColor),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: 900,
                child: Text(
                  'Sejarah bukan sekadar kumpulan tanggal dan nama. Ia adalah narasi tentang kegigihan, kehancuran, kejayaan, dan pembelajaran umat manusia. Dengan memahami masa lalu, kita dapat membaca pola, menghargai warisan, dan membangun masa depan yang lebih bermakna. Jejak Sejarah hadir untuk mengajak Anda menyelami kisah-kisah agung dari berbagai peradaban.',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: const Color(0xFF3A312A),
                    height: 1.6,
                    fontSize: 20,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTimeline(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF3EDE5),
      padding: const EdgeInsets.symmetric(vertical: 70, horizontal: 24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Text(
                'Peradaban & Era',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(color: const Color(0xFF1F2B33)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'Dari Mesopotamia hingga revolusi industri, setiap era menyimpan pelajaran berharga',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: const Color(0xFF4F4A45)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 4;
                  if (constraints.maxWidth < 600) {
                    crossAxisCount = 1;
                  } else if (constraints.maxWidth < 900) {
                    crossAxisCount = 2;
                  }
                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 30,
                    mainAxisSpacing: 30,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 0.85,
                    children: [
                      _eraCard(
                        context,
                        FontAwesomeIcons.chessQueen,
                        'Mesir Kuno',
                        'Piramida, Firaun, dan sistem irigasi maju. Peradaban yang mewarisi ilmu astronomi dan arsitektur monumental.',
                        '± 3150 SM – 31 SM',
                      ),
                      _eraCard(
                        context,
                        FontAwesomeIcons.columns, // Use columns as replacement for fa-columns
                        'Yunani Klasik',
                        'Filsafat, demokrasi, dan seni. Socrates, Plato, serta warisan Olimpiade menjadi fondasi dunia Barat.',
                        '± 800 SM – 146 SM',
                      ),
                      _eraCard(
                        context,
                        FontAwesomeIcons.dragon,
                        'Dinasti Tang',
                        'Zaman keemasan Tiongkok: puisi, teknologi percetakan, dan jalur sutra yang menghubungkan Timur dan Barat.',
                        '618 – 907 M',
                      ),
                      _eraCard(
                        context,
                        FontAwesomeIcons.crown,
                        'Eropa Abad Pertengahan',
                        'Kastil, ksatria, dan lahirnya universitas. Jembatan antara zaman kuno dan renaissance.',
                        '± 500 – 1500 M',
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _eraCard(BuildContext context, IconData icon, String title, String desc, String year) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, 10))
        ],
        border: const Border(bottom: BorderSide(color: AppTheme.accentColor, width: 5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FaIcon(icon, size: 48, color: const Color(0xFF866E4E)),
          const SizedBox(height: 20),
          Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppTheme.navColor)),
          const SizedBox(height: 12),
          Expanded(child: Text(desc, style: const TextStyle(color: Color(0xFF4E3F35)))),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF2E5D8),
              borderRadius: BorderRadius.circular(40),
            ),
            child: Text(
              year,
              style: const TextStyle(color: Color(0xFFB07D44), fontWeight: FontWeight.bold, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFigures(BuildContext context) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFE8DFD2),
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Text(
                'Tokoh yang Mengubah Dunia',
                style: Theme.of(context).textTheme.displayMedium?.copyWith(color: const Color(0xFF1F2B33)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              Text(
                'Mereka yang namanya terukir dalam sejarah karena gagasan dan perjuangannya',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: const Color(0xFF4F4A45)),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              LayoutBuilder(
                builder: (context, constraints) {
                  int crossAxisCount = 4;
                  if (constraints.maxWidth < 600) {
                    crossAxisCount = 1;
                  } else if (constraints.maxWidth < 900) {
                    crossAxisCount = 2;
                  }
                  return GridView.count(
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 25,
                    mainAxisSpacing: 25,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 0.65,
                    children: [
                      _figureCard(
                        context,
                        'https://images.unsplash.com/photo-1604921557168-2b27e2c5c6ff?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80',
                        'Cleopatra',
                        'Firaun Mesir',
                        'Pemimpin karismatik, diplomat ulung, simbol kecerdasan dan kekuasaan di dunia kuno.',
                      ),
                      _figureCard(
                        context,
                        'https://images.unsplash.com/photo-1591697911955-5f8964c0b61b?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80',
                        'Soekarno',
                        'Proklamator RI',
                        'Arsitek kemerdekaan Indonesia, orator ulung, penggali Pancasila dan persatuan Nusantara.',
                      ),
                      _figureCard(
                        context,
                        'https://images.unsplash.com/photo-1566577739116-c87ce8e9e7d2?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80',
                        'Marie Curie',
                        'Ilmuwan',
                        'Peraih Nobel Fisika dan Kimia, penemu radium, pelopor riset radioaktivitas.',
                      ),
                      _figureCard(
                        context,
                        'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?ixlib=rb-4.0.3&auto=format&fit=crop&w=400&q=80',
                        'Confucius',
                        'Filsuf',
                        'Ajarannya tentang etika dan moral membentuk peradaban Asia Timur selama ribuan tahun.',
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _figureCard(BuildContext context, String imageUrl, String name, String role, String desc) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFCF7F0),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(40),
          topRight: Radius.circular(40),
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 15, offset: Offset(0, 8))
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Image.network(
            imageUrl,
            height: 220,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: const Alignment(0, -0.6), // center 20%
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(name, style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: const Color(0xFF2A3A44), fontSize: 24)),
                const SizedBox(height: 8),
                Text(
                  role.toUpperCase(),
                  style: const TextStyle(color: Color(0xFFA57241), fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1),
                ),
                const SizedBox(height: 16),
                Text(
                  desc,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Color(0xFF3F332B), fontSize: 14),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class QuizSection extends StatefulWidget {
  const QuizSection({super.key});

  @override
  State<QuizSection> createState() => _QuizSectionState();
}

class _QuizSectionState extends State<QuizSection> {
  String? selectedAnswer;
  final String correctAnswer = 'a';
  bool hasAnswered = false;

  void _selectAnswer(String id) {
    if (hasAnswered) return;
    setState(() {
      selectedAnswer = id;
      hasAnswered = true;
    });
  }

  void _resetQuiz() {
    setState(() {
      selectedAnswer = null;
      hasAnswered = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppTheme.navColor,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const FaIcon(FontAwesomeIcons.circleQuestion, color: Color(0xFFF5DDC4), size: 36),
                  const SizedBox(width: 16),
                  Text(
                    'Uji Wawasan Sejarahmu',
                    style: Theme.of(context).textTheme.displayMedium?.copyWith(color: const Color(0xFFF5DDC4)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'Jawab pertanyaan sederhana ini dan lihat sejauh mana pengetahuanmu tentang masa lalu.',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: Colors.white),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              Container(
                constraints: const BoxConstraints(maxWidth: 500),
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0E7DC),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  children: [
                    const Text(
                      'Siapa penemu benua Amerika (untuk dunia Eropa)?',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, color: Color(0xFF1F2A30)),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    _quizOption('a', 'A. Christopher Columbus'),
                    _quizOption('b', 'B. Vasco da Gama'),
                    _quizOption('c', 'C. Marco Polo'),
                    _quizOption('d', 'D. Ferdinand Magellan'),
                    const SizedBox(height: 24),
                    _buildFeedback(),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _resetQuiz,
                      icon: const FaIcon(FontAwesomeIcons.arrowRotateRight, size: 16),
                      label: const Text('Ulangi'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppTheme.accentColor,
                        foregroundColor: const Color(0xFF1D2B33),
                        side: const BorderSide(color: Color(0xFFE2C7A8)),
                      ),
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

  Widget _quizOption(String id, String text) {
    bool isSelected = selectedAnswer == id;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: () => _selectAnswer(id),
        borderRadius: BorderRadius.circular(60),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFEADAC8) : Colors.white,
            borderRadius: BorderRadius.circular(60),
            border: Border.all(
              color: isSelected ? const Color(0xFF9F7E5C) : const Color(0xFFD9C5B0),
              width: 2,
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: isSelected ? const Color(0xFF1D1A16) : Colors.black87,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFeedback() {
    if (!hasAnswered) {
      return const Text('Klik jawaban di atas ✨', style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2E5D3E)));
    }
    if (selectedAnswer == correctAnswer) {
      return const Text(
        '✅ Tepat sekali! Christopher Columbus memulai kontak Eropa dengan Amerika tahun 1492.',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF1F7A3D)),
      );
    } else {
      return const Text(
        '❌ Belum tepat. Coba baca lagi sejarah pelayaran Eropa.',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.w600, color: Color(0xFFA13D2F)),
      );
    }
  }
}
