import 'package:flutter/material.dart';
import 'package:e_tani/db_helper.dart';
import 'package:e_tani/mainpage.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  bool isLogin = true;
  bool isHidden = true;

  final DbHelper db = DbHelper();

  final TextEditingController username = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController konfirmasi = TextEditingController();

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    konfirmasi.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (username.text.isEmpty || password.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Username dan Password wajib diisi"),
        ),
      );
      return;
    }

    bool cek = await db.checkLogin(
      username.text.trim(),
      password.text.trim(),
    );

    if (cek) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const mainPage(),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text("Username atau Password salah"),
        ),
      );
    }
  }

  Future<void> register() async {
    if (username.text.isEmpty ||
        password.text.isEmpty ||
        konfirmasi.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Semua data harus diisi"),
        ),
      );
      return;
    }

    if (password.text != konfirmasi.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text("Konfirmasi password tidak sama"),
        ),
      );
      return;
    }

    try {
      await db.register(
        username.text.trim(),
        password.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.green,
          content: Text("Registrasi berhasil"),
        ),
      );

      username.clear();
      password.clear();
      konfirmasi.clear();

      setState(() {
        isLogin = true;
      });
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text("Username sudah digunakan"),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [

              const SizedBox(height: 30),

              Image.asset(
                "images/image.png",
                height: 180,
              ),

              const SizedBox(height: 20),

              Text(
                isLogin ? "LOGIN" : "REGISTER",
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 30),

              TextField(
                controller: username,
                decoration: InputDecoration(
                  labelText: "Username",
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: password,
                obscureText: isHidden,
                decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon: const Icon(Icons.lock),
                  suffixIcon: IconButton(
                    icon: Icon(
                      isHidden
                          ? Icons.visibility
                          : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        isHidden = !isHidden;
                      });
                    },
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              if (!isLogin) ...[
                const SizedBox(height: 20),

                TextField(
                  controller: konfirmasi,
                  obscureText: isHidden,
                  decoration: InputDecoration(
                    labelText: "Konfirmasi Password",
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    if (isLogin) {
                      login();
                    } else {
                      register();
                    }
                  },
                  child: Text(
                    isLogin ? "LOGIN" : "DAFTAR",
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {
                  username.clear();
                  password.clear();
                  konfirmasi.clear();

                  setState(() {
                    isLogin = !isLogin;
                  });
                },
                child: Text(
                  isLogin
                      ? "Belum punya akun? Daftar"
                      : "Sudah punya akun? Login",
                  style: const TextStyle(
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}