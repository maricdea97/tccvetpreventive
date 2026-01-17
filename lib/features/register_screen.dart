import 'package:flutter/material.dart';

import '../core/user_role.dart';
import '../services/auth_service.dart';
import 'home_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  UserRole _role = UserRole.citizen;

  final _auth = AuthService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cadastro')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            TextField(
              controller: _email,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _password,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Senha'),
            ),
            const SizedBox(height: 16),

            DropdownButtonFormField<UserRole>(
              value: _role,
              items: const [
                DropdownMenuItem(
                  value: UserRole.citizen,
                  child: Text('Cidadão'),
                ),
                DropdownMenuItem(
                  value: UserRole.academic,
                  child: Text('Acadêmico'),
                ),
                DropdownMenuItem(
                  value: UserRole.institution,
                  child: Text('Instituição'),
                ),
              ],
              onChanged: (value) {
                setState(() => _role = value!);
              },
              decoration:
                  const InputDecoration(labelText: 'Tipo de conta'),
            ),
            const SizedBox(height: 24),

            ElevatedButton(
              child: const Text('Cadastrar'),
              onPressed: () async {
                final user = await _auth.register(
                  email: _email.text,
                  password: _password.text,
                  role: _role,
                );

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => HomeScreen(user: user),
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
