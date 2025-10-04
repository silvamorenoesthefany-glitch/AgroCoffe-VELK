// File: lib/screens/login_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/register_screen.dart'; // Pantalla de registro
import 'package:flutter_application_1/screens/forgot_password_screen.dart'; // Pantalla para recuperar contraseña
import 'package:flutter_application_1/screens/main_page.dart'; // Pantalla principal tras login

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controladores de los campos de texto
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Control de estado
  bool _showPassword = false; // Muestra o no la contraseña
  bool _isLoading =
      false; // Muestra el loader cuando se presiona "Iniciar Sesión"

  @override
  void dispose() {
    // Limpia los controladores cuando se destruye el widget
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      body: Stack(
        children: [
          // Imagen de fondo
          Container(
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/fondo1.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          // Capa de sombra para que los campos resalten sobre el fondo
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.8),
                  Colors.black.withOpacity(0.4),
                  Colors.black.withOpacity(0.8),
                ],
              ),
            ),
          ),

          // Contenido central
          Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: 24,
                vertical:
                    screenHeight *
                    0.1, //  reducir para que el fondo sea más corto
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildLogo(), // Logo redondeado
                  const SizedBox(height: 24),
                  _buildTitle(), // Título "Agrocooffe-VELK"
                  const SizedBox(height: 40),
                  _buildEmailField(), // Campo de Usuario
                  const SizedBox(height: 20),
                  _buildPasswordField(), // Campo de Contraseña con toggle de visibilidad
                  const SizedBox(height: 30),
                  _buildLoginButton(), // Botón "INICIAR SESIÓN"
                  const SizedBox(height: 16),
                  _buildForgotPasswordLink(), // Enlace "¿Olvidaste tu contraseña?"
                  _buildRegisterLink(), // Enlace "¿No tienes cuenta? Regístrate"
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // LOGO DE LA APP
  Widget _buildLogo() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(60),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(60),
        child: Image.asset(
          'assets/images/icono1.png',
          height: 120,
          width: 120,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            padding: const EdgeInsets.all(20),
            child: const Icon(
              Icons.coffee_rounded,
              size: 60,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  // TÍTULO CENTRAL
  Widget _buildTitle() {
    return const Column(
      children: [
        Text(
          'Agrocooffe-VELK',
          style: TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                color: Colors.black45,
                offset: Offset(2, 2),
                blurRadius: 6,
              ),
            ],
          ),
        ),
        SizedBox(height: 8), // Espacio entre título y frase
        Text(
          '  Tu esfuerzo hoy , el aroma de mañana ☕🌱  ',
          style: TextStyle(
            fontSize: 14,
            color: Colors.white70,
            fontStyle: FontStyle.italic,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  // CAMPO DE USUARIO
  Widget _buildEmailField() {
    return Center(
      child: SizedBox(
        width: 400, // Ajusta el ancho según necesites
        child: TextField(
          controller: _emailController,
          keyboardType: TextInputType.emailAddress,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: 'Usuario',
            labelStyle: const TextStyle(color: Colors.white70),
            prefixIcon: const Icon(Icons.person_outline, color: Colors.white70),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 20,
            ),
          ),
        ),
      ),
    );
  }

  // CAMPO DE CONTRASEÑA CON TOGGLE
  Widget _buildPasswordField() {
    return Center(
      child: SizedBox(
        width: 400,
        child: TextField(
          controller: _passwordController,
          obscureText: !_showPassword,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            labelText: 'Contraseña',
            labelStyle: const TextStyle(color: Colors.white70),
            prefixIcon: const Icon(Icons.lock_outline, color: Colors.white70),
            suffixIcon: IconButton(
              icon: Icon(
                _showPassword ? Icons.visibility_off : Icons.visibility,
                color: Colors.white70,
              ),
              onPressed: () {
                setState(() {
                  _showPassword = !_showPassword;
                });
              },
            ),
            filled: true,
            fillColor: Colors.white.withOpacity(0.1),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding: const EdgeInsets.symmetric(
              vertical: 16,
              horizontal: 20,
            ),
          ),
        ),
      ),
    );
  }

  // BOTÓN "INICIAR SESIÓN"
  Widget _buildLoginButton() {
    return Center(
      child: SizedBox(
        width: 250, // Ajustar el tamaño deseado
        child: ElevatedButton(
          onPressed: _isLoading ? null : _handleLogin,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF6D4C41),
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 5,
          ),
          child: _isLoading
              ? const SizedBox(
                  width: 10,
                  height: 10,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: Colors.white,
                  ),
                )
              : const Text(
                  'INICIAR SESIÓN',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5,
                  ),
                ),
        ),
      ),
    );
  }

  // ENLACE "¿Olvidaste tu contraseña?"
  Widget _buildForgotPasswordLink() {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
        );
      },
      style: TextButton.styleFrom(foregroundColor: Colors.white70),
      child: const Text('¿Olvidaste tu contraseña?'),
    );
  }

  // ENLACE "¿No tienes cuenta? Regístrate"
  Widget _buildRegisterLink() {
    return TextButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const RegisterScreen()),
        );
      },
      style: TextButton.styleFrom(foregroundColor: Colors.white),
      child: const Text(
        '¿No tienes cuenta? Regístrate',
        style: TextStyle(fontWeight: FontWeight.w500),
      ),
    );
  }

  // FUNCIÓN DE LOGIN SIMULADA
  Future<void> _handleLogin() async {
    if (_emailController.text.isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('❗ Por favor, completa todos los campos')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // Simula un proceso de login (puedes reemplazar esto por Firebase u otro)
    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isLoading = false);

    // Redirige a la pantalla principal
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const MainPage()),
    );
  }
}
