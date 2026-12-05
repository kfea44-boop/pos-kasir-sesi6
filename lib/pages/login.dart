import 'package:flutter/material.dart';
import 'package:flutter_application_1/colors.dart';
import 'package:flutter_application_1/components/components.dart';
import 'package:flutter_application_1/pages/main.dart';
import 'package:flutter_application_1/pages/register.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void masuk() {
    // Validasi form dulu
    if (_formKey.currentState?.validate() != true) return;

    // Berhasil: masuk ke halaman utama (menu bawah)
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const MainPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Masuk')),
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
                  RegularText('Silakan masuk ke akun kamu'),
                ],
              ),
              const SizedBox(height: 8),
              const SizedBox(
                height: 165,
                child: Icon(
                  Icons.point_of_sale,
                  size: 100,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 8),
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
              ElevatedButton(
                onPressed: masuk,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.white,
                  minimumSize: const Size(double.infinity, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Masuk'),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const RegularText('Belum punya akun?'),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RegisterPage(),
                        ),
                      );
                    },
                    child: const Text('Daftar'),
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