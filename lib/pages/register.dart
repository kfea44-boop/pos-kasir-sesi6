import 'package:flutter/material.dart';
import 'package:flutter_application_1/colors.dart';
import 'package:flutter_application_1/components/components.dart';
import 'package:flutter_application_1/pages/main.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool isAccept = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void daftar() {
    // Validasi form dulu
    if (_formKey.currentState?.validate() != true) return;

    // Syarat dan kebijakan wajib disetujui
    if (!isAccept) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Syarat dan kebijakan wajib disetujui.'),
        ),
      );
      return;
    }

    // Berhasil: masuk ke halaman utama
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const MainPage()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 16,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 4,
                children: [
                  HeadingText('Selamat Datang', color: AppColors.primary),
                  RegularText('Hi, silakan daftar akun terlebih dahulu'),
                ],
              ),
              const SizedBox(height: 8),
              // Pengganti gambar ilustrasi (aset belum didaftarkan di pubspec)
              const SizedBox(
                height: 165,
                child: Icon(
                  Icons.person_add_alt_1,
                  size: 100,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
              RegularFormInput(
                controller: nameController,
                hint: 'Nama',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama tidak boleh kosong!';
                  } else if (value.length < 3) {
                    return 'Nama minimal 3 karakter';
                  }
                  return null;
                },
              ),
              RegularFormInput(
                controller: emailController,
                hint: 'Email',
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Email tidak boleh kosong!';
                  } else if (!value.contains('@')) {
                    return 'Format email tidak valid!';
                  }
                  return null;
                },
              ),
              PasswordFormInput(
                controller: passwordController,
                hint: 'Password',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Password tidak boleh kosong!';
                  } else if (value.length < 6) {
                    return 'Password minimal 6 karakter';
                  }
                  return null;
                },
              ),
              Row(
                spacing: 8,
                children: [
                  Checkbox(
                    value: isAccept,
                    onChanged: (value) {
                      setState(() => isAccept = value ?? false);
                    },
                  ),
                  const Expanded(
                    child: RegularText(
                      'Dengan menekan daftar anda setuju dengan Syarat dan Kebijakan',
                      maxLines: 3,
                    ),
                  ),
                ],
              ),
              ElevatedButton(
                onPressed: daftar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Daftar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}