import 'package:flutter/material.dart';
import 'package:flutter_application/core/di/locator.dart';
import 'package:flutter_application/data/repositories/auth_repository.dart';


class LoginPage extends StatefulWidget {
  const LoginPage({super.key}); // Добавь const и Key

  @override
  State<LoginPage> createState() => _LoginPageState();
}
class _LoginPageState extends State<LoginPage> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isLoading = false; // Добавим индикатор загрузки

  Future<void> _handleLogin() async {
    // Валидация
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Заполните все поля")),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Вызов репозитория через Service Locator
    final success = await getIt<AuthRepository>().login(
      username: _usernameController.text,
      password: _passwordController.text,
    );

    if (mounted) {
      setState(() => _isLoading = false);
      if (success) {
        // Успех — переходим на главную
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        // Ошибка — показываем сообщение
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Ошибка авторизации")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Color(0xFFD4BB8D), // Фоновый цвет
          // Если нужны линии как на фото, лучше использовать Image.asset как фон
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Вход",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                  SizedBox(height: 20),
                  Text("Логин", style: TextStyle(fontWeight: FontWeight.w500)),
                  TextField(
                    controller: _usernameController,
                    enabled: !_isLoading,
                    decoration: InputDecoration(
                      hintText: "Введите имя пользователя",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text("Пароль", style: TextStyle(fontWeight: FontWeight.w500)),
                  TextField(
                    controller: _passwordController,
                    enabled: !_isLoading,
                    obscureText: !_isPasswordVisible,
                    decoration: InputDecoration(
                      hintText: "Введите пароль",
                      suffixIcon: IconButton(
                        icon: Icon(_isPasswordVisible ? Icons.visibility : Icons.visibility_off),
                        onPressed: () => setState(() => _isPasswordVisible = !_isPasswordVisible),
                      ),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {},
                      child: Text("Забыли пароль?", style: TextStyle(color: Colors.blueGrey)),
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                     onPressed: _isLoading ? null : _handleLogin, 
  style: ElevatedButton.styleFrom(
    backgroundColor: const Color(0xFFB89352),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    disabledBackgroundColor: Colors.grey, // Цвет, когда кнопка заблокирована
  ),
  child: _isLoading 
      ? const SizedBox(
          height: 20,
          width: 20,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: Colors.white,
          ),
        )
      : const Text(
          "Войти",
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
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