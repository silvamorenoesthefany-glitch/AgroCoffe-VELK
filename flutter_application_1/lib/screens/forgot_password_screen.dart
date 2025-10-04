// File: lib/screens/forgot_password_screen.dart

import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/verification_screen.dart'; // Para redirigir después de enviar el código

// Pantalla de recuperación de contraseña (Stateless porque no tiene estado interno que cambie dinámicamente)
class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Controlador para leer el número de teléfono ingresado por el usuario
    final TextEditingController phoneController = TextEditingController();

    return Scaffold(
      // AppBar con título y estilos personalizados
      appBar: AppBar(
        title: const Text('Recuperar contraseña'),
        backgroundColor: const Color(0xFF6D1910), // Café oscuro
        foregroundColor: Colors.white,
        elevation: 5,
      ),

      // Cuerpo principal con fondo en degradado
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFB67D6B),
              Color(0xFFF5E2D0),
            ], // Degradado de fondo
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ícono decorativo para indicar que es recuperación de acceso
                const Icon(Icons.lock_reset, size: 90, color: Colors.white),

                const SizedBox(height: 20),

                // Mensaje de explicación al usuario
                const Text(
                  'Ingresa tu número de teléfono para enviar el código de verificación',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color.fromARGB(255, 70, 66, 66),
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),

                // Campo de texto para ingresar el número
                TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: InputDecoration(
                    labelText: 'Número de teléfono',
                    prefixIcon: const Icon(Icons.phone),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.9),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // Botón para enviar el código de verificación
                ElevatedButton.icon(
                  onPressed: () {
                    final phone = phoneController.text.trim();

                    // Validación: si está vacío, mostrar advertencia
                    if (phone.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            '⚠️ Por favor, ingresa tu número de teléfono',
                          ),
                          backgroundColor: Colors.redAccent,
                        ),
                      );
                      return;
                    }

                    // Confirmación: mostrar mensaje de éxito
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          '📨 Código enviado para recuperación de contraseña.',
                        ),
                        backgroundColor: Color(0xFF6D1910),
                      ),
                    );

                    // Redirigir a pantalla de verificación con los datos
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VerificationScreen(
                          phoneNumber: phone,
                          isPasswordRecovery: true,
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.send),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(
                      0xFF6D1910,
                    ), // Color de fondo del botón
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 4,
                  ),
                  label: const Text(
                    'Enviar código',
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
