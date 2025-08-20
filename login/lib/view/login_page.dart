import 'package:flutter/material.dart';
import 'home_page.dart';
import '../viewmodel/login_viewmodel.dart';

class LoginPage extends StatefulWidget {
  // ignore: use_super_parameters
  const LoginPage({Key? key}) : super(key: key);

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final LoginViewModel _viewModel = LoginViewModel();

  void _goToHome() async {
    await _viewModel.login();
    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HomePage(username: _viewModel.username),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              decoration: const InputDecoration(
                labelText: 'Nome de usuário',
                border: OutlineInputBorder(), // deixa em formato de caixa
              ),
              onChanged: (value) {
                _viewModel.setUsername(value);
              },
            ),
            const SizedBox(height: 20),
            AnimatedBuilder(
              animation: _viewModel, // escuta mudanças do ChangeNotifier
              builder: (_, __) {
                return SizedBox(
                  width: double.infinity, // botão ocupa toda a largura
                  child: ElevatedButton(
                    onPressed: _viewModel.canLogin ? _goToHome : null,
                    child: _viewModel.isLoading
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text('Entrar'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
