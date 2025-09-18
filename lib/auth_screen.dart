import 'package:flutter/material.dart';
import 'calendar_screen.dart'; // Importa a tela do calendário

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  // Controladores para os campos de texto
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nameController =
      TextEditingController(); // Para o cadastro
  // Estado para controlar se está na tela de login ou cadastro
  bool _isLogin = true;

  // Método para alternar entre login e cadastro
  void _toggleAuthMode() {
    setState(() {
      _isLogin = !_isLogin;
    });
  }

  // Método para simular o login/cadastro e navegar para a próxima tela
  void _submit() {
    // Simples validação para garantir que o nome (no caso de cadastro) ou email não esteja vazio
    final name =
        _nameController.text.isNotEmpty ? _nameController.text : "Usuário";
    if (name.isNotEmpty) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (ctx) => CalendarScreen(userName: name),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Gradiente de fundo
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Theme.of(context).primaryColor, const Color(0xFFCE93D8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32.0),
            child: Card(
              color: Colors.white.withOpacity(0.85),
              elevation: 8,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25)),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Ícone decorativo no topo
                    Icon(Icons.task_alt,
                        size: 60, color: Theme.of(context).primaryColor),
                    const SizedBox(height: 16),
                    // Título dinâmico (Login ou Cadastro)
                    Text(
                      _isLogin ? 'Bem Vindo!' : 'Crie sua Conta',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).primaryColor,
                      ),
                    ),
                    const SizedBox(height: 24),
                    // Campo de nome (visível apenas no modo de cadastro)
                    if (!_isLogin)
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          labelText: 'Nome',
                          prefixIcon: Icon(Icons.person),
                        ),
                        keyboardType: TextInputType.name,
                      ),
                    const SizedBox(height: 16),
                    // Campo de email
                    TextField(
                      controller: _emailController,
                      decoration: const InputDecoration(
                        labelText: 'Email',
                        prefixIcon: Icon(Icons.email),
                      ),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    // Campo de senha
                    const TextField(
                      decoration: InputDecoration(
                        labelText: 'Senha',
                        prefixIcon: Icon(Icons.lock),
                      ),
                      obscureText: true,
                    ),
                    const SizedBox(height: 24),
                    // Botão principal (Entrar ou Cadastrar)
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _submit,
                        child: Text(_isLogin ? 'Entrar' : 'Cadastrar'),
                      ),
                    ),
                    const SizedBox(height: 12),
                    // Botão para alternar o modo
                    TextButton(
                      onPressed: _toggleAuthMode,
                      child: Text(
                        _isLogin
                            ? 'Não é cadastrado? Cadastre-se'
                            : 'Já tem uma conta? Entre',
                        style: TextStyle(color: Theme.of(context).primaryColor),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
