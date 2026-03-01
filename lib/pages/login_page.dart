import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../core/theme.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isLogin = true;
  final _loginFormKey = GlobalKey<FormState>();
  final _registerFormKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          color: AppTheme.bgColor,
          // Pattern SVG placeholder (can be implemented via an image asset or CustomPaint if needed)
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              constraints: const BoxConstraints(maxWidth: 1200, minHeight: 650),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFCF8),
                borderRadius: BorderRadius.circular(40),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 40, offset: Offset(0, 10))
                ],
              ),
              clipBehavior: Clip.antiAlias,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth > 900) {
                    return IntrinsicHeight(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(flex: 12, child: _buildBrandPanel()),
                          Expanded(flex: 10, child: _buildFormPanel()),
                        ],
                      ),
                    );
                  } else {
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildBrandPanel(isMobile: true),
                        _buildFormPanel(),
                      ],
                    );
                  }
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrandPanel({bool isMobile = false}) {
    return Container(
      padding: EdgeInsets.all(isMobile ? 40 : 50),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2C3E4E), Color(0xFF1F2E3A)],
        ),
        border: Border(right: BorderSide(color: AppTheme.accentColor, width: 5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const FaIcon(FontAwesomeIcons.scroll, color: Color(0xFFE3B37C), size: 40),
              const SizedBox(width: 15),
              Text(
                'JEJAK SEJARAH',
                style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  color: const Color(0xFFF5E6D3),
                  fontSize: 28,
                  letterSpacing: 2,
                ),
              )
            ],
          ),
          const SizedBox(height: 60),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '"Historia est magistra vitae"',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: const Color(0xFFECDCC9),
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Sejarah adalah guru kehidupan',
                  style: TextStyle(color: Color(0xFFECDCC9), fontSize: 18),
                ),
                const SizedBox(height: 15),
                const Text('— Cicero', style: TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          if (!isMobile) const Spacer(),
          if (!isMobile)
            Column(
              children: [
                _featureItem(FontAwesomeIcons.bookOpen, 'Akses ribuan artikel sejarah'),
                _featureItem(FontAwesomeIcons.users, 'Diskusi dengan komunitas'),
                _featureItem(FontAwesomeIcons.video, 'Dokumenter eksklusif'),
                _featureItem(FontAwesomeIcons.mapLocationDot, 'Jelajahi timeline interaktif'),
              ],
            )
        ],
      ),
    );
  }

  Widget _featureItem(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        children: [
          SizedBox(width: 30, child: FaIcon(icon, color: AppTheme.accentColor, size: 20)),
          const SizedBox(width: 15),
          Text(text, style: const TextStyle(color: Color(0xFFCDC1B2), fontSize: 15)),
        ],
      ),
    );
  }

  Widget _buildFormPanel() {
    return Container(
      padding: const EdgeInsets.all(50),
      color: const Color(0xFFFFFCF8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButton(onPressed: () => Navigator.pop(context)),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'Selamat Datang',
            style: Theme.of(context).textTheme.displayMedium?.copyWith(color: AppTheme.navColor),
          ),
          const SizedBox(height: 10),
          const Text(
            'Masuk atau buka akun untuk melanjutkan perjalanan sejarah',
            style: TextStyle(color: Color(0xFF6B5B4E)),
          ),
          const SizedBox(height: 40),
          Row(
            children: [
              _tab('Masuk', true),
              const SizedBox(width: 30),
              _tab('Daftar', false),
            ],
          ),
          const SizedBox(height: 40),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: isLogin ? _buildLoginForm() : _buildRegisterForm(),
          )
        ],
      ),
    );
  }

  Widget _tab(String title, bool isLoginTab) {
    bool active = isLogin == isLoginTab;
    return InkWell(
      onTap: () {
        setState(() {
          isLogin = isLoginTab;
        });
      },
      child: Container(
        padding: const EdgeInsets.only(bottom: 15),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: active ? AppTheme.accentColor : Colors.transparent,
              width: 4,
            ),
          ),
        ),
        child: Text(
          title,
          style: TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: active ? AppTheme.navColor : const Color(0xFF9A8B7C),
          ),
        ),
      ),
    );
  }

  Widget _buildLoginForm() {
    return Form(
      key: _loginFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _inputGroup('Email atau Username', FontAwesomeIcons.user, 'sejarawan@example.com'),
          _inputGroup('Kata Sandi', FontAwesomeIcons.lock, '••••••••', obscure: true),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Checkbox(value: true, onChanged: (v) {}, activeColor: AppTheme.accentColor),
                  const Text('Ingat saya', style: TextStyle(color: Color(0xFF5F5246))),
                ],
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Lupa sandi?',
                  style: TextStyle(color: AppTheme.accentColor, decoration: TextDecoration.underline),
                ),
              )
            ],
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                if (_loginFormKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Login berhasil!')));
                  Navigator.pushReplacementNamed(context, '/');
                }
              },
              icon: const FaIcon(FontAwesomeIcons.rightToBracket, size: 18, color: Colors.white),
              label: const Text('Masuk', style: TextStyle(fontSize: 18, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.navColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: AppTheme.accentColor),
              ),
            ),
          ),
          const SizedBox(height: 30),
          const Center(child: Text('Atau masuk dengan', style: TextStyle(color: Color(0xFF8A7A6B)))),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _socialBtn(FontAwesomeIcons.google),
              const SizedBox(width: 20),
              _socialBtn(FontAwesomeIcons.facebookF),
              const SizedBox(width: 20),
              _socialBtn(FontAwesomeIcons.twitter),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRegisterForm() {
    return Form(
      key: _registerFormKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _inputGroup('Nama Lengkap', FontAwesomeIcons.circleUser, 'Misal: Cut Nyak Dhien'),
          _inputGroup('Email', FontAwesomeIcons.envelope, 'email@sejarah.id', type: TextInputType.emailAddress),
          _inputGroup('Username', FontAwesomeIcons.at, 'sejarawan.muda'),
          _inputGroup('Kata Sandi', FontAwesomeIcons.key, 'Minimal 8 karakter', obscure: true),
          _inputGroup('Konfirmasi Sandi', FontAwesomeIcons.circleCheck, 'Ketik ulang sandi', obscure: true),
          const SizedBox(height: 10),
          Row(
            children: [
              Checkbox(value: true, onChanged: (v) {}, activeColor: AppTheme.accentColor),
              Expanded(
                child: RichText(
                  text: const TextSpan(
                    style: TextStyle(color: Color(0xFF5F5246), fontFamily: 'Inter'),
                    children: [
                      TextSpan(text: 'Saya setuju dengan '),
                      TextSpan(text: 'syarat & ketentuan', style: TextStyle(color: AppTheme.accentColor, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 30),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: () {
                if (_registerFormKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Pendaftaran berhasil!')));
                }
              },
              icon: const FaIcon(FontAwesomeIcons.userPlus, size: 18, color: Colors.white),
              label: const Text('Daftar Sekarang', style: TextStyle(fontSize: 18, color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.navColor,
                padding: const EdgeInsets.symmetric(vertical: 16),
                side: const BorderSide(color: AppTheme.accentColor),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _inputGroup(String label, IconData icon, String hint, {bool obscure = false, TextInputType type = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF4A3F37))),
          const SizedBox(height: 8),
          TextFormField(
            obscureText: obscure,
            keyboardType: type,
            validator: (v) => v!.isEmpty ? 'Wajib diisi' : null,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(color: Color(0xFFBCAE9E), fontStyle: FontStyle.italic),
              prefixIcon: Padding(
                padding: const EdgeInsets.only(left: 16, right: 12),
                child: FaIcon(icon, color: AppTheme.accentColor, size: 18),
              ),
              prefixIconConstraints: const BoxConstraints(minWidth: 40),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE8D9CC), width: 2),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE8D9CC), width: 2),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: AppTheme.accentColor, width: 2),
              ),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _socialBtn(IconData icon) {
    return InkWell(
      onTap: () {},
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: const Color(0xFFF3EDE5),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.transparent, width: 2),
        ),
        child: Center(
          child: FaIcon(icon, color: AppTheme.navColor),
        ),
      ),
    );
  }
}
