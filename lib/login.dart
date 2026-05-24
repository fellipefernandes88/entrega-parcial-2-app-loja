import 'dart:convert';
import 'dart:developer';
import 'package:aula2_1/home.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'services/auth_service.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final String url = 'https://api.liliaborges.com.br/api/auth/login';
  final _email = TextEditingController();
  final _senha = TextEditingController();

  Future<void> salvarToken(token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("token", token);
  }

  bool _carregando = false;
  final _authService = AuthService();
  // Funçao assincrona, precisa aguradar a resposta async await
  Future<void> _login() async {
    setState(() {
      //alterar o estado da variável
      _carregando = true;
    });
    final token = await _authService.login(_email.text, _senha.text);
    setState(() {
      //alterar o estado da variável
      _carregando = false;
    });
    if (token != '') {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => Home()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Email ou senha incorreta")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      //Corpo da tela de login
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.purple],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        //Centralizar a tela
        child: Center(
          //Card para o formulário de login
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsetsGeometry.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("images/shop.png", width: 56, height: 56),
                  SizedBox(height: 12),
                  Text(
                    "Entrar no MySHop",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),

                  TextField(
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      label: Text("Email"),
                      prefixIcon: Icon(Icons.email_outlined),
                    ),
                  ),

                  SizedBox(height: 12),

                  TextField(
                    controller: _senha,
                    decoration: InputDecoration(
                      label: Text("Senha"),
                      prefixIcon: Icon(Icons.lock_outline),
                    ),
                    obscureText: true,
                  ),

                  SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.blue,
                        padding: EdgeInsets.only(bottom: 16, top: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => { _carregando ? null : _login()},
                      child: _carregando ? CircularProgressIndicator() : Text("Entrar"),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
