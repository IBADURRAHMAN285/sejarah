import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme.dart';

class AdminPage extends StatefulWidget {
  const AdminPage({super.key});

  @override
  State<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends State<AdminPage> {
  final List<Map<String, dynamic>> articles = [
    {
      'id': 1,
      'title': "Piramida Giza: Misteri Konstruksi Mesir",
      'category': "Kuno",
      'author': "Dr. Wirawan",
      'date': "15 Mar 2024",
      'status': "published",
      'views': 1234,
      'image': "https://images.unsplash.com/photo-1546453667-8a8d2d07bc20?ixlib=rb-4.0.3",
    },
    {
      'id': 2,
      'title': "Demokrasi Athena: Fondasi Politik Modern",
      'category': "Klasik",
      'author': "Prof. Aditya",
      'date': "10 Mar 2024",
      'status': "published",
      'views': 2341,
      'image': "https://images.unsplash.com/photo-1551183053-bf91a1d81141?ixlib=rb-4.0.3",
    },
    {
      'id': 6,
      'title': "Borobudur: Keajaiban Arsitektur Buddha",
      'category': "Arkeologi",
      'author': "Dr. Lestari",
      'date': "30 Jan 2024",
      'status': "draft",
      'views': 123,
      'image': "https://images.unsplash.com/photo-1565346259417-25c5c61b1d81?ixlib=rb-4.0.3",
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0E9E0),
      body: Row(
        children: [
          _buildSidebar(context),
          Expanded(child: _buildMainContent(context)),
        ],
      ),
    );
  }

  Widget _buildSidebar(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 768;
    return Container(
      width: isMobile ? 80 : 280,
      color: const Color(0xFF1F2E3A),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(isMobile ? 15 : 25),
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: Color(0xFF3A4B58), width: 2)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
                  children: [
                    const FaIcon(FontAwesomeIcons.scroll, color: AppTheme.accentColor, size: 30),
                    if (!isMobile) const SizedBox(width: 12),
                    if (!isMobile) Text('JEJAK SEJARAH', style: TextStyle(fontFamily: 'Playfair Display', color: AppTheme.accentColor, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
                if (!isMobile) const SizedBox(height: 20),
                if (!isMobile) Container(
                  padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  decoration: BoxDecoration(
                    color: AppTheme.navColor,
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: AppTheme.accentColor),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      FaIcon(FontAwesomeIcons.shieldHalved, size: 14, color: Color(0xFFE3B37C)),
                      SizedBox(width: 8),
                      Text('Administrator', style: TextStyle(color: Color(0xFFE3B37C), fontSize: 13)),
                    ],
                  ),
                )
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _sidebarItem(FontAwesomeIcons.gauge, 'Dashboard', isActive: true, isMobile: isMobile),
                _sidebarItem(FontAwesomeIcons.bookOpen, 'Artikel', isMobile: isMobile),
                _sidebarItem(FontAwesomeIcons.users, 'Penulis', isMobile: isMobile),
                _sidebarItem(FontAwesomeIcons.tags, 'Kategori', isMobile: isMobile),
                _sidebarItem(FontAwesomeIcons.images, 'Galeri', isMobile: isMobile),
                _sidebarItem(FontAwesomeIcons.comments, 'Komentar', isMobile: isMobile),
              ],
            ),
          ),
          _sidebarItem(FontAwesomeIcons.arrowRightFromBracket, 'Keluar', isMobile: isMobile, onTap: () => Navigator.pushReplacementNamed(context, '/')),
        ],
      ),
    );
  }

  Widget _sidebarItem(IconData icon, String title, {bool isActive = false, bool isMobile = false, VoidCallback? onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 25),
        decoration: BoxDecoration(
          color: isActive ? const Color(0xFF2C4050) : Colors.transparent,
          border: Border(left: BorderSide(color: isActive ? AppTheme.accentColor : Colors.transparent, width: 4)),
        ),
        child: Row(
          mainAxisAlignment: isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            FaIcon(icon, color: isActive ? const Color(0xFFE3B37C) : const Color(0xFFCDC1B2), size: 18),
            if (!isMobile) const SizedBox(width: 15),
            if (!isMobile) Text(title, style: TextStyle(color: isActive ? const Color(0xFFE3B37C) : const Color(0xFFCDC1B2), fontSize: 16)),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Column(
      children: [
        _buildTopBar(context),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                _buildStatsGrid(context),
                _buildActionBar(context),
                _buildTable(context),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(30).copyWith(bottom: 0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8D9CC)),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, 5))],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Kelola Artikel', style: Theme.of(context).textTheme.headlineMedium?.copyWith(color: AppTheme.navColor)),
              const SizedBox(height: 5),
              const Text('1 Maret 2026 • Perpustakaan Sejarah', style: TextStyle(color: Color(0xFF8A7A6B))),
            ],
          ),
          Row(
            children: [
              Stack(
                children: [
                  const FaIcon(FontAwesomeIcons.bell, color: Color(0xFF8A7A6B), size: 24),
                  Positioned(
                    right: 0, top: 0,
                    child: Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(color: AppTheme.accentColor, shape: BoxShape.circle),
                      child: const Text('3', style: TextStyle(fontSize: 10, color: AppTheme.navColor, fontWeight: FontWeight.bold)),
                    ),
                  )
                ],
              ),
              const SizedBox(width: 20),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFF3EDE5),
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(color: const Color(0xFFE8D9CC), width: 2),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40, height: 40,
                      decoration: const BoxDecoration(color: AppTheme.navColor, shape: BoxShape.circle),
                      child: const Center(child: FaIcon(FontAwesomeIcons.userGear, color: Color(0xFFE3B37C), size: 20)),
                    ),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('Dr. Wirawan', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navColor)),
                        Text('Admin Sejarah', style: TextStyle(fontSize: 12, color: Color(0xFF8A7A6B))),
                      ],
                    ),
                    const SizedBox(width: 10),
                  ],
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStatsGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int crossAxisCount = 4;
        if (constraints.maxWidth < 1024) crossAxisCount = 2;
        if (constraints.maxWidth < 600) crossAxisCount = 1;

        return GridView.count(
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: 25,
          mainAxisSpacing: 25,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          childAspectRatio: constraints.maxWidth < 600 ? 3 : 2.5,
          children: [
            _statCard(FontAwesomeIcons.book, '1.234', 'Total Artikel'),
            _statCard(FontAwesomeIcons.penNib, '56', 'Penulis Aktif'),
            _statCard(FontAwesomeIcons.hourglassHalf, '23', 'Draft'),
            _statCard(FontAwesomeIcons.eye, '45.6K', 'Total Views'),
          ],
        );
      }
    );
  }

  Widget _statCard(IconData icon, String value, String label) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8D9CC)),
      ),
      child: Row(
        children: [
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              color: const Color(0xFFF3EDE5),
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: const Color(0xFFE8D9CC), width: 2),
            ),
            child: Center(child: FaIcon(icon, color: AppTheme.accentColor, size: 24)),
          ),
          const SizedBox(width: 20),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppTheme.navColor)),
              const SizedBox(height: 5),
              Text(label, style: const TextStyle(color: Color(0xFF8A7A6B))),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildActionBar(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 30),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Cari artikel berdasarkan judul, penulis, atau kategori...',
                prefixIcon: const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: FaIcon(FontAwesomeIcons.magnifyingGlass, color: AppTheme.accentColor, size: 18),
                ),
                prefixIconConstraints: const BoxConstraints(minWidth: 50),
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(60),
                  borderSide: const BorderSide(color: Color(0xFFE8D9CC), width: 2),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(60),
                  borderSide: const BorderSide(color: Color(0xFFE8D9CC), width: 2),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(60),
                  borderSide: const BorderSide(color: AppTheme.accentColor, width: 2),
                ),
              ),
            ),
          ),
          const SizedBox(width: 20),
          ElevatedButton.icon(
            onPressed: () => _showArticleModal(-1),
            icon: const FaIcon(FontAwesomeIcons.circlePlus, size: 18, color: Colors.white),
            label: const Text('Tambah Artikel Baru', style: TextStyle(color: Colors.white, fontSize: 16)),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.navColor,
              side: const BorderSide(color: AppTheme.accentColor, width: 2),
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTable(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE8D9CC)),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(25),
        child: DataTable(
          columns: const [
            DataColumn(label: Text('Artikel', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navColor))),
            DataColumn(label: Text('Kategori', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navColor))),
            DataColumn(label: Text('Penulis', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navColor))),
            DataColumn(label: Text('Tanggal', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navColor))),
            DataColumn(label: Text('Status', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navColor))),
            DataColumn(label: Text('Views', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navColor))),
            DataColumn(label: Text('Aksi', style: TextStyle(fontWeight: FontWeight.bold, color: AppTheme.navColor))),
          ],
          rows: articles.map((article) {
            bool isPublished = article['status'] == 'published';
            return DataRow(
              cells: [
                DataCell(Row(
                  children: [
                    Container(
                      width: 60, height: 60,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFE8D9CC), width: 2),
                        image: DecorationImage(image: NetworkImage(article['image']), fit: BoxFit.cover),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(article['title'], style: const TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.bold, color: AppTheme.navColor, fontSize: 16)),
                        Text('ID: ART-${article['id'].toString().padLeft(4, '0')}', style: const TextStyle(color: Color(0xFF8A7A6B), fontSize: 12)),
                      ],
                    )
                  ],
                )),
                DataCell(Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF3EDE5),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: const Color(0xFFD4C3B2)),
                  ),
                  child: Text(article['category'], style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF5F5246))),
                )),
                DataCell(Text(article['author'])),
                DataCell(Text(article['date'])),
                DataCell(Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: isPublished ? const Color(0xFFDFF0D8) : const Color(0xFFFCF2D7),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(color: isPublished ? const Color(0xFF9FC59F) : const Color(0xFFE6C99C)),
                  ),
                  child: Text(isPublished ? 'Terbit' : 'Draft', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: isPublished ? const Color(0xFF2E6B2E) : const Color(0xFF8A6D3B))),
                )),
                DataCell(Text(article['views'].toString())),
                DataCell(Row(
                  children: [
                    IconButton(
                      icon: const FaIcon(FontAwesomeIcons.penToSquare, size: 16, color: Color(0xFF5F5246)),
                      onPressed: () => _showArticleModal(article['id']),
                    ),
                    IconButton(
                      icon: const FaIcon(FontAwesomeIcons.trashCan, size: 16, color: Color(0xFF5F5246)),
                      onPressed: () => _showDeleteDialog(article['id'], article['title']),
                    ),
                  ],
                )),
              ]
            );
          }).toList(),
        ),
      ),
    );
  }

  void _showArticleModal(int articleId) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
          titlePadding: const EdgeInsets.all(30),
          contentPadding: const EdgeInsets.symmetric(horizontal: 30),
          title: Text(articleId == -1 ? 'Tambah Artikel Baru' : 'Edit Artikel', style: const TextStyle(fontFamily: 'Playfair Display', fontWeight: FontWeight.bold)),
          content: SizedBox(
            width: 600,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(decoration: const InputDecoration(labelText: 'Judul Artikel', border: OutlineInputBorder())),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: TextField(decoration: const InputDecoration(labelText: 'Kategori', border: OutlineInputBorder()))),
                      const SizedBox(width: 20),
                      Expanded(child: TextField(decoration: const InputDecoration(labelText: 'Penulis', border: OutlineInputBorder()))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  TextField(decoration: const InputDecoration(labelText: 'URL Gambar', border: OutlineInputBorder())),
                  const SizedBox(height: 20),
                  TextField(maxLines: 5, decoration: const InputDecoration(labelText: 'Konten Artikel', border: OutlineInputBorder())),
                ],
              ),
            ),
          ),
          actionsPadding: const EdgeInsets.all(30),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            ElevatedButton(onPressed: () => Navigator.pop(context), child: const Text('Simpan Artikel')),
          ],
        );
      }
    );
  }

  void _showDeleteDialog(int articleId, String title) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
          contentPadding: const EdgeInsets.all(40),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const FaIcon(FontAwesomeIcons.triangleExclamation, color: Color(0xFFC44B4B), size: 60),
              const SizedBox(height: 20),
              const Text('Hapus Artikel', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('Apakah Anda yakin ingin menghapus artikel "$title"? Tindakan ini tidak dapat dibatalkan.', textAlign: TextAlign.center),
            ],
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC44B4B), foregroundColor: Colors.white),
              child: const Text('Hapus'),
            ),
          ],
        );
      }
    );
  }
}
