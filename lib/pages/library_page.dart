import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme.dart';
import '../widgets/navbar.dart';
import '../widgets/footer.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  String selectedCategory = 'Semua';

  final List<String> categories = [
    'Semua', 'Kuno', 'Klasik', 'Pertengahan', 'Modern', 'Kontemporer', 'Biografi', 'Arkeologi'
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const SharedNavbar(activeRoute: '/library'),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildHeader(context),
            _buildMainContent(context),
            const SharedFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 60, bottom: 40, left: 30, right: 30),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2C3E4E), Color(0xFF1F2E3A)],
        ),
        border: Border(bottom: BorderSide(color: AppTheme.accentColor, width: 5)),
      ),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const FaIcon(FontAwesomeIcons.landmark, color: Color(0xFFE3B37C), size: 48),
                  const SizedBox(width: 20),
                  Text(
                    'Perpustakaan Sejarah',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(color: Colors.white, fontSize: 48),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: 700,
                child: Text(
                  'Jelajahi ribuan artikel, manuskrip, dan dokumen sejarah dari berbagai peradaban. Setiap tulisan adalah jendela menuju masa lalu.',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: Colors.white.withOpacity(0.9),
                    fontStyle: FontStyle.italic,
                    fontSize: 18,
                  ),
                ),
              ),
              const SizedBox(height: 40),
              LayoutBuilder(
                builder: (context, constraints) {
                  return Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    children: [
                      Container(
                        width: constraints.maxWidth > 500 ? 400 : constraints.maxWidth,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.15),
                          borderRadius: BorderRadius.circular(60),
                          border: Border.all(color: AppTheme.accentColor.withOpacity(0.3), width: 2),
                        ),
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            hintText: 'Cari artikel, tokoh, atau peristiwa...',
                            hintStyle: TextStyle(color: Colors.white70, fontStyle: FontStyle.italic),
                            prefixIcon: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: FaIcon(FontAwesomeIcons.magnifyingGlass, color: AppTheme.accentColor, size: 18),
                            ),
                            prefixIconConstraints: BoxConstraints(minWidth: 50),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(vertical: 18),
                          ),
                        ),
                      ),
                      ElevatedButton.icon(
                        onPressed: () {},
                        icon: const FaIcon(FontAwesomeIcons.sliders, size: 16, color: Colors.white),
                        label: const Text('Filter', style: TextStyle(color: Colors.white, fontSize: 16)),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentColor.withOpacity(0.3),
                          side: const BorderSide(color: AppTheme.accentColor, width: 2),
                          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 18),
                          elevation: 0,
                        ),
                      ),
                    ],
                  );
                }
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 30),
      child: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFilterBar(),
              const SizedBox(height: 40),
              _buildStats(),
              const SizedBox(height: 30),
              _buildArticleGrid(),
              const SizedBox(height: 60),
              _buildFeaturedCollection(context),
              const SizedBox(height: 50),
              _buildPagination(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFilterBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8D9CC)),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 30, offset: Offset(0, 10))],
      ),
      child: Wrap(
        spacing: 15,
        runSpacing: 15,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Wrap(
            spacing: 15,
            runSpacing: 15,
            children: categories.map((cat) {
              bool isActive = cat == selectedCategory;
              return InkWell(
                onTap: () => setState(() => selectedCategory = cat),
                borderRadius: BorderRadius.circular(40),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  decoration: BoxDecoration(
                    color: isActive ? AppTheme.navColor : const Color(0xFFF3EDE5),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: isActive ? AppTheme.accentColor : Colors.transparent, width: 2),
                  ),
                  child: Text(
                    cat,
                    style: TextStyle(
                      color: isActive ? Colors.white : const Color(0xFF4F3F35),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(40),
              border: Border.all(color: const Color(0xFFE8D9CC), width: 2),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: 'Terbaru',
                icon: const FaIcon(FontAwesomeIcons.chevronDown, size: 14, color: AppTheme.navColor),
                style: const TextStyle(fontFamily: 'Inter', fontWeight: FontWeight.w500, color: AppTheme.navColor),
                onChanged: (String? newValue) {},
                items: <String>['Terbaru', 'Terpopuler', 'Judul A-Z', 'Judul Z-A'].map<DropdownMenuItem<String>>((String value) {
                  return DropdownMenuItem<String>(value: value, child: Text(value));
                }).toList(),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Row(
      children: [
        _statItem(FontAwesomeIcons.bookOpen, '1.234 artikel'),
        const SizedBox(width: 30),
        _statItem(FontAwesomeIcons.featherPointed, '56 penulis'),
        const SizedBox(width: 30),
        _statItem(FontAwesomeIcons.hourglassHalf, '12 era'),
      ],
    );
  }

  Widget _statItem(IconData icon, String text) {
    return Row(
      children: [
        FaIcon(icon, color: AppTheme.accentColor, size: 18),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(color: Color(0xFF6B5B4E), fontWeight: FontWeight.w500)),
      ],
    );
  }

  Widget _buildArticleGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = 3;
        if (constraints.maxWidth < 768) {
          crossAxisCount = 1;
        } else if (constraints.maxWidth < 1100) {
          crossAxisCount = 2;
        }

        return GridView.count(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 30,
          mainAxisSpacing: 30,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: 0.75, // Adjust according to realistic content height
          children: [
            _articleCard('Kuno', '2024', 'Dr. Wirawan', 'Piramida Giza: Misteri Konstruksi Mesir', 'Mengungkap teknik luar biasa pembangunan piramia yang masih menjadi teka-teki hingga kini...', '8', 'https://images.unsplash.com/photo-1546453667-8a8d2d07bc20?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'),
            _articleCard('Klasik', '2024', 'Prof. Aditya', 'Demokrasi Athena: Fondasi Politik Modern', 'Bagaimana sistem demokrasi pertama di dunia beroperasi dan pengaruhnya hingga saat ini...', '12', 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'),
            _articleCard('Pertengahan', '2023', 'Dr. Kartika', 'Jalur Sutra: Jembatan Peradaban Dunia', 'Jaringan perdagangan yang menghubungkan Timur dan Barat, membawa tidak hanya barang tapi juga ide...', '15', 'https://images.unsplash.com/photo-1590077428593-a55c07c466f6?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'),
            _articleCard('Biografi', '2024', 'Dr. Purnomo', 'Cleopatra: Firaun Terakhir Mesir', 'Kisah hidup ratu legendaris yang memikat dua penguasa Romawi dan mempertahankan kemerdekaan Mesir...', '10', 'https://images.unsplash.com/photo-1604921557168-2b27e2c5c6ff?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'),
            _articleCard('Modern', '2023', 'Prof. Santoso', 'Revolusi Industri: Mengubah Wajah Dunia', 'Bagaimana penemuan mesin uap mengubah tatanan sosial, ekonomi, dan politik global...', '20', 'https://images.unsplash.com/photo-1614204424926-196a80bf0be8?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'),
            _articleCard('Arkeologi', '2024', 'Dr. Lestari', 'Borobudur: Keajaiban Arsitektur Buddha', 'Mengungkap makna filosofis di balik 2.672 panel relief Candi Borobudur...', '12', 'https://images.unsplash.com/photo-1565346259417-25c5c61b1d81?ixlib=rb-4.0.3&auto=format&fit=crop&w=800&q=80'),
          ],
        );
      }
    );
  }

  Widget _articleCard(String category, String year, String author, String title, String excerpt, String readTime, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE8D9CC)),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 20, offset: Offset(0, 10))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Image.network(imageUrl, height: 220, width: double.infinity, fit: BoxFit.cover),
              Positioned(
                top: 20, right: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: const Color(0xFFF5E6D3), width: 2),
                  ),
                  child: Text(
                    category.toUpperCase(),
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: AppTheme.navColor, letterSpacing: 0.5),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const FaIcon(FontAwesomeIcons.calendar, size: 14, color: AppTheme.accentColor),
                    const SizedBox(width: 5),
                    Text(year, style: const TextStyle(color: Color(0xFF8A7A6B), fontSize: 14)),
                    const SizedBox(width: 20),
                    const FaIcon(FontAwesomeIcons.user, size: 14, color: AppTheme.accentColor),
                    const SizedBox(width: 5),
                    Text(author, style: const TextStyle(color: Color(0xFF8A7A6B), fontSize: 14)),
                  ],
                ),
                const SizedBox(height: 15),
                Text(title, style: const TextStyle(fontSize: 22, fontFamily: 'Playfair Display', fontWeight: FontWeight.bold, color: AppTheme.navColor, height: 1.3)),
                const SizedBox(height: 15),
                Text(excerpt, style: const TextStyle(color: Color(0xFF5F5246), height: 1.7)),
                const SizedBox(height: 20),
                Container(
                  padding: const EdgeInsets.only(top: 20),
                  decoration: const BoxDecoration(border: Border(top: BorderSide(color: Color(0xFFF0E7DC), width: 2))),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const FaIcon(FontAwesomeIcons.clock, size: 14, color: Color(0xFF6B5B4E)),
                          const SizedBox(width: 8),
                          Text('$readTime menit', style: const TextStyle(color: Color(0xFF6B5B4E), fontSize: 14)),
                        ],
                      ),
                      Row(
                        children: const [
                          Text('Baca', style: TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.bold)),
                          SizedBox(width: 8),
                          FaIcon(FontAwesomeIcons.arrowRight, size: 14, color: AppTheme.accentColor),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFeaturedCollection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(50),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [Color(0xFFF3EDE5), Color(0xFFE8DFD2)]),
        borderRadius: BorderRadius.circular(40),
        border: Border.all(color: AppTheme.accentColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const FaIcon(FontAwesomeIcons.star, color: AppTheme.accentColor, size: 30),
                  const SizedBox(width: 15),
                  Text('Koleksi Spesial', style: Theme.of(context).textTheme.displayMedium?.copyWith(color: AppTheme.navColor)),
                ],
              ),
              Row(
                children: const [
                  Text('Lihat semua', style: TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.bold, fontSize: 16)),
                  SizedBox(width: 8),
                  FaIcon(FontAwesomeIcons.arrowRight, size: 14, color: AppTheme.accentColor),
                ],
              )
            ],
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 25,
                runSpacing: 25,
                children: [
                  _collectionItem(constraints.maxWidth, FontAwesomeIcons.crown, 'Seri Raja-Raja Nusantara', '12 artikel • 8 jam baca'),
                  _collectionItem(constraints.maxWidth, FontAwesomeIcons.earthAsia, 'Perang dan Damai', '24 artikel • 15 jam baca'),
                  _collectionItem(constraints.maxWidth, FontAwesomeIcons.flask, 'Penemuan yang Mengubah Dunia', '18 artikel • 10 jam baca'),
                ],
              );
            }
          ),
        ],
      ),
    );
  }

  Widget _collectionItem(double parentWidth, IconData icon, String title, String stats) {
    double width = (parentWidth - 50) / 3;
    if (parentWidth < 768) width = parentWidth;
    else if (parentWidth < 1000) width = (parentWidth - 25) / 2;

    return Container(
      width: width,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.transparent, width: 2),
      ),
      child: Row(
        children: [
          Container(
            width: 70, height: 70,
            decoration: BoxDecoration(
              color: AppTheme.navColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppTheme.accentColor, width: 3),
            ),
            child: Center(child: FaIcon(icon, color: const Color(0xFFE3B37C), size: 30)),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppTheme.navColor)),
                const SizedBox(height: 5),
                Text(stats, style: const TextStyle(color: Color(0xFF8A7A6B), fontSize: 14)),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPagination() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _pageItem(icon: FontAwesomeIcons.chevronLeft),
        _pageItem(text: '1', isActive: true),
        _pageItem(text: '2'),
        _pageItem(text: '3'),
        _pageItem(text: '4'),
        _pageItem(text: '5'),
        _pageItem(text: '...'),
        _pageItem(text: 'Selanjutnya', iconSuffix: FontAwesomeIcons.chevronRight, isWide: true),
      ],
    );
  }

  Widget _pageItem({String? text, IconData? icon, IconData? iconSuffix, bool isActive = false, bool isWide = false}) {
    return Container(
      height: 50,
      width: isWide ? null : 50,
      padding: isWide ? const EdgeInsets.symmetric(horizontal: 25) : null,
      margin: const EdgeInsets.symmetric(horizontal: 6),
      decoration: BoxDecoration(
        color: isActive ? AppTheme.navColor : Colors.white,
        borderRadius: isWide ? BorderRadius.circular(60) : BorderRadius.circular(25),
        border: Border.all(color: isActive ? AppTheme.accentColor : const Color(0xFFE8D9CC), width: 2),
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) FaIcon(icon, size: 14, color: isActive ? Colors.white : AppTheme.navColor),
            if (text != null) Text(text, style: TextStyle(fontWeight: FontWeight.bold, color: isActive ? Colors.white : AppTheme.navColor)),
            if (iconSuffix != null) ...[const SizedBox(width: 10), FaIcon(iconSuffix, size: 14, color: AppTheme.navColor)],
          ],
        ),
      ),
    );
  }
}
