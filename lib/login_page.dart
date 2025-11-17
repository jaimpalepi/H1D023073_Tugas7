import 'package:flutter/material.dart';
import 'package:router_flutter/home_page.dart';
import 'package:router_flutter/register_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  var namauser;
  
  // Fungsi untuk menyimpan username ke local storage
  void _saveUsername() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('username', _usernameController.text);
  }
  
  // Fungsi untuk menampilkan input pada form login
  _showInput(namacontroller, placeholder, isPassword) {
    return TextField(
      controller: namacontroller,
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: placeholder,
      ),
    );
  }
  
  // Fungsi untuk menampilkan alert pada form login
  _showDialog(pesan, alamat) {
    return showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: Text(pesan),
          actions: [
            TextButton(
              child: const Text('OK'),
              onPressed: () {
                if (alamat != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => alamat,
                    ),
                  );
                } else {
                  Navigator.pop(context);
                }
              },
            ),
          ],
        );
      });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.pink, Colors.pinkAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFCE4EC), Color(0xFFF8BBD9)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Welcome Back!',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.pink),
            ),
            const SizedBox(height: 40),
            _showInput(_usernameController, 'Masukkan Username', false),
            const SizedBox(height: 20),
            _showInput(_passwordController, 'Masukkan Password', true),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                String? storedUsername = prefs.getString('username');
                String? storedPassword = prefs.getString('password');
                if ((storedUsername != null && storedPassword != null &&
                     _usernameController.text == storedUsername &&
                     _passwordController.text == storedPassword) ||
                    (_usernameController.text == 'admin' &&
                     _passwordController.text == 'admin')) {
                  _saveUsername();
                  // Set saldo to 0 if not present
                  SharedPreferences prefs = await SharedPreferences.getInstance();
                  if (prefs.getInt('saldo') == null) {
                    prefs.setInt('saldo', 0);
                  }
                  _showDialog('Anda Berhasil Login', const HomePage());
                } else {
                  _showDialog('Username dan Password Salah', null);
                }
              },
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                elevation: 5,
              ),
              child: const Text('Login', style: TextStyle(fontSize: 18)),
            ),
            const SizedBox(height: 20),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RegisterPage(),
                  ),
                );
              },
              child: const Text('Register', style: TextStyle(fontSize: 16, color: Colors.pinkAccent)),
            ),
          ],
        ),
      ),
    );
  }
}