import 'package:material_ui/material_ui.dart';
import 'package:recipebook/features/auth/models/login_request.dart';
import 'package:recipebook/features/auth/models/login_response.dart';
import 'package:recipebook/features/auth/repositories/auth_repository.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _username = TextEditingController(text: "emilys");
  final _password = TextEditingController(text: "emilyspass");

  String username = "";

  @override
  Widget build(BuildContext context) {
    final authRepo = AuthRepository();

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            TextField(
              controller: _username,
              decoration: InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 16),

            TextField(
              controller: _password,
              decoration: InputDecoration(
                labelText: "Password",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 24),

            ElevatedButton(
              onPressed: () async {
                final data = await authRepo.login(
                  LoginRequest(
                    username: _username.text,
                    password: _password.text,
                  ),
                );

                setState(() {
                  username = '${data.firstName} ${data.lastName}';
                });
              },

              child: Text(username.isNotEmpty ? username : "Login"),
            ),
          ],
        ),
      ),
    );
  }
}
