// File: lib/screens/main_page.dart
// 🎯 PANTALLA PRINCIPAL DE AGROCOFFEE VELK - DISEÑO

import 'dart:async'; // ⏰ Para Timer y animaciones
import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/calendar_page.dart';
import 'package:flutter_application_1/screens/Informe.dart';
import 'package:flutter_application_1/screens/tweenAnimationBuilder.dart';
import 'package:flutter_application_1/screens/personal/personal_screen.dart';

// ==================================================
// CLASE PRINCIPAL - PANTALLA DE INICIO
// ==================================================
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

// ==================================================
// ESTADO DE LA PANTALLA PRINCIPAL
// ==================================================
class _MainPageState extends State<MainPage> {
  // CONTROLADORES DE PÁGINAS Y SCROLL
  int _currentPage = 0;
  final PageController _pageController = PageController(viewportFraction: 0.75);
  final ScrollController _buttonsController = ScrollController();
  final ScrollController _mainScrollController = ScrollController();

  // VARIABLES PARA ANIMACIÓN DE TEXTO MEJORADA
  bool _showAnimatedText = false;
  String _animatedText = "";
  int _currentTextIndex = 0;
  final String _fullText =
      "Cultivando excelencia, cosechando éxito en cada taza";
  Timer? _typingTimer;
  Timer? _resetTimer;
  double _textOpacity = 0.0;
  double _cursorOpacity = 0.0;
  bool _cursorVisible = true;

  // ==================================================
  // DATOS DE LAS SECCIONES PRINCIPALES
  // ==================================================
  final List<Map<String, dynamic>> _sections = [
    {
      'title': 'Calendario',
      'page': const CalendarPage(),
      'imagePath': 'assets/images/calender.jpg',
    },
    {
      'title': 'Informe',
      'page': const InformeFinancieroScreen(),
      'imagePath': 'assets/images/informe.jpg',
    },
    {
      'title': 'Personal',
      'page': PersonalScreen(),
      'imagePath': 'assets/images/personal.jpg',
    },
    {
      'title': 'Balance',
      'page': const CalendarPage(),
      'imagePath': 'assets/images/balance.jpg',
    },
  ];

  // ==================================================
  // DATOS DE BOTONES INFERIORES
  // ==================================================
  final List<Map<String, dynamic>> _bottomButtons = [
    {
      'title': 'Inventario',
      'icon': Icons.inventory_2_rounded,
      'page': const CalendarPage(),
      'gradient': [Color(0xFF5D4037), Color(0xFF3E2723)],
    },
    {
      'title': 'Estadísticas',
      'icon': Icons.analytics_rounded,
      'page': const CalendarPage(),
      'gradient': [Color(0xFF6D1910), Color(0xFF4A0E08)],
    },
    {
      'title': 'Chat',
      'icon': Icons.chat_rounded,
      'page': const CalendarPage(),
      'gradient': [Color(0xFF8D6E63), Color(0xFF5D4037)],
    },
  ];

  // ==================================================
  // INICIALIZACIÓN DEL WIDGET
  // ==================================================
  @override
  void initState() {
    super.initState();
    // Iniciar animación después de que la pantalla se construya
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startTextAnimation();
    });
  }

  // ==================================================
  // LIMPIEZA DE RECURSOS
  // ==================================================
  @override
  void dispose() {
    _typingTimer?.cancel();
    _resetTimer?.cancel();
    super.dispose();
  }

  // ==================================================
  // MÉTODO PARA ANIMACIÓN DE TEXTO MEJORADA
  // ==================================================
  void _startTextAnimation() {
    setState(() {
      _showAnimatedText = true;
      _animatedText = "";
      _currentTextIndex = 0;
      _textOpacity = 0.0;
      _cursorOpacity = 1.0;
    });

    // Esperar un poco antes de empezar la animación
    Future.delayed(const Duration(milliseconds: 300), () {
      _animateTextFadeIn();

      _typingTimer = Timer.periodic(const Duration(milliseconds: 35), (timer) {
        setState(() {
          if (_currentTextIndex < _fullText.length) {
            _animatedText += _fullText[_currentTextIndex];
            _currentTextIndex++;

            // Efecto de vibración sutil en cada letra
            if (_currentTextIndex % 2 == 0) {
              _textOpacity = 1.0;
            }
          } else {
            timer.cancel();
            // Mostrar texto completo por 5 segundos
            _resetTimer = Timer(const Duration(seconds: 5), () {
              _resetTextAnimation();
            });
          }
        });
      });
    });

    // Animación de parpadeo del cursor más suave
    Timer.periodic(const Duration(milliseconds: 600), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        _cursorVisible = !_cursorVisible;
      });
    });
  }

  // ==================================================
  // ANIMACIÓN DE FADE IN DEL TEXTO (CORREGIDA)
  // ==================================================
  void _animateTextFadeIn() {
    const fadeDuration = Duration(
      milliseconds: 1000,
    ); // Más lento para mejor efecto
    const totalSteps = 25; // Más pasos para mayor suavidad

    final stepDuration = Duration(
      milliseconds: fadeDuration.inMilliseconds ~/ totalSteps,
    );

    int step = 0;
    Timer.periodic(stepDuration, (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        // Curva de easing para efecto más natural
        _textOpacity = Curves.easeInOutCubic.transform(step / totalSteps);
        step++;
      });

      if (step > totalSteps) {
        timer.cancel();
        setState(() {
          _textOpacity = 1.0;
        });
      }
    });
  }

  // ==================================================
  // MÉTODO PARA REINICIAR LA ANIMACIÓN (CORREGIDA)
  // ==================================================
  void _resetTextAnimation() {
    // Animación de fade out más elaborada
    const fadeOutDuration = Duration(milliseconds: 800);
    const totalSteps = 20;

    final stepDuration = Duration(
      milliseconds: fadeOutDuration.inMilliseconds ~/ totalSteps,
    );

    int step = 0;
    Timer.periodic(stepDuration, (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      setState(() {
        // Efecto de desvanecimiento con curva
        double progress = step / totalSteps;
        _textOpacity = 1.0 - Curves.easeInOutCubic.transform(progress);
        _cursorOpacity = 1.0 - progress;
        step++;
      });

      if (step > totalSteps) {
        timer.cancel();
        setState(() {
          _animatedText = "";
          _currentTextIndex = 0;
          _showAnimatedText = false;
          _textOpacity = 0.0;
          _cursorOpacity = 0.0;
        });

        // Pausa más larga antes de reiniciar
        Future.delayed(const Duration(milliseconds: 1200), () {
          if (mounted) {
            _startTextAnimation();
          }
        });
      }
    });
  }

  // ==================================================
  // CONSTRUCCIÓN PRINCIPAL DE LA PANTALLA
  // ==================================================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(0, 139, 103, 103),
      drawer: _buildDrawer(context),
      appBar: _buildAppBar(),
      body: _buildBody(),
    );
  }

  // ==================================================
  // CONSTRUCCIÓN DE LA BARRA SUPERIOR (APPBAR)
  // ==================================================
  AppBar _buildAppBar() {
    return AppBar(
      elevation: 8,
      backgroundColor: Colors.transparent,
      toolbarHeight: 70,
      leading: Builder(
        builder: (context) => IconButton(
          onPressed: () => Scaffold.of(context).openDrawer(),
          tooltip: 'Abrir menú',
          icon: const Icon(Icons.menu, color: Colors.white),
        ),
      ),
      flexibleSpace: _buildAppBarBackground(),
      title: _buildAppBarTitle(),
      actions: _buildAppBarActions(),
    );
  }

  // ==================================================
  // FONDO GRADIENTE DEL APPBAR
  // ==================================================
  Widget _buildAppBarBackground() {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF3E2723), // Marrón oscuro
            Color(0xFF6D1910), // Vino/café
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
    );
  }

  // ==================================================
  // TÍTULO PERSONALIZADO DEL APPBAR (MEJORADO)
  // ==================================================
  Widget _buildAppBarTitle() {
    return Row(
      children: [
        // 👇 LOGO SIN MARCO - MÁS NATURAL
        SizedBox(
          width: 40,
          height: 40,
          child: Image.asset(
            'assets/images/logoVelk.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.coffee, color: Colors.white, size: 28),
          ),
        ),
        const SizedBox(width: 12),

        // 👇 TEXTO RECTO EN UNA SOLA LÍNEA
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [
              Color(0xFFFFD700), // Dorado
              Color(0xFFFFEC8B), // Dorado claro
              Color(0xFFFFD700), // Dorado
            ],
            stops: [0.0, 0.5, 1.0],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: const Text(
            'Estado Coffee VELK',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 1.1,
            ),
          ),
        ),
      ],
    );
  }

  // ==================================================
  // ACCIONES DEL APPBAR (ICONOS DERECHOS)
  // ==================================================
  List<Widget> _buildAppBarActions() {
    return [
      IconButton(
        icon: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
          ),
          child: const Icon(Icons.notifications, color: Colors.white, size: 20),
        ),
        onPressed: () {},
        tooltip: 'Notificaciones',
      ),
      IconButton(
        icon: Container(
          padding: const EdgeInsets.all(6),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white.withOpacity(0.3), width: 1),
          ),
          child: const Icon(Icons.more_vert, color: Colors.white, size: 20),
        ),
        onPressed: () {},
        tooltip: 'Más',
      ),
      const SizedBox(width: 8),
    ];
  }

  // ==================================================
  // CUERPO PRINCIPAL DE LA PANTALLA - MEJORADO
  // ==================================================
  Widget _buildBody() {
    return FuturistaBackground(
      child: Stack(
        children: [
          Container(color: Colors.transparent),
          SafeArea(
            child: SingleChildScrollView(
              controller: _mainScrollController,
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 👇 SECCIÓN DE ANIMACIÓN CON ALTURA FIJA
                  SizedBox(
                    height: 180, // Altura fija para evitar movimientos
                    child: _buildBeautifulHeader(),
                  ),

                  // 👇 SEPARADOR FIJO
                  const SizedBox(height: 10),

                  // 👇 SECCIÓN DE BOTONES SUPERIORES
                  _buildCenteredButtonsRow(),
                  const SizedBox(height: 25), // Más espacio
                  // 👇 SLIDER
                  _buildOptimizedSliderSection(),
                  const SizedBox(height: 15),

                  // 👇 INDICADORES DEL SLIDER
                  _buildSliderDots(),
                  const SizedBox(height: 30), // Más espacio
                  // 👇 BOTONES INFERIORES
                  _buildBottomButtons(),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // ENCABEZADO CON ANIMACIÓN DE TEXTO MEJORADA
  // ==================================================
  Widget _buildBeautifulHeader() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.symmetric(
        horizontal: 0,
        vertical: 0,
      ), // Menos padding
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center, // Centrado vertical
        children: [
          // Línea decorativa superior con animación
          AnimatedContainer(
            duration: const Duration(milliseconds: 1000),
            width: _showAnimatedText ? 60 : 0,
            height: 4,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6D1910), Color(0xFF8D6E63)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 12), // Menos espacio
          // Texto principal "¿QUÉ DESEAS HACER HOY?"
          AnimatedOpacity(
            opacity: _showAnimatedText ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 800),
            child: RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: '¿QUÉ DESEAS HACER ',
                    style: TextStyle(
                      fontSize: 20, // Un poco más pequeño
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                      letterSpacing: 1.1,
                      shadows: [
                        Shadow(
                          color: Colors.black54,
                          blurRadius: 8,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                  ),
                  TextSpan(
                    text: 'HOY?',
                    style: TextStyle(
                      fontSize: 20, // Un poco más pequeño
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF6D1910),
                      letterSpacing: 1.1,
                      shadows: [
                        Shadow(
                          color: Colors.white30,
                          blurRadius: 10,
                          offset: Offset(1, 1),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6), // Menos espacio
          // Nombre de la empresa con animación
          AnimatedOpacity(
            opacity: _showAnimatedText ? 1.0 : 0.0,
            duration: const Duration(milliseconds: 600),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 2),
              child: Text(
                'AgroCoffee VELK',
                style: TextStyle(
                  fontSize: 14, // Un poco más pequeño
                  fontWeight: FontWeight.w700,
                  color: Colors.white.withOpacity(0.95),
                  letterSpacing: 1.0,
                  shadows: [
                    Shadow(
                      color: Colors.black.withOpacity(0.6),
                      blurRadius: 4,
                      offset: const Offset(1, 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 8), // Menos espacio
          // 👇 FRASE CON ANIMACIÓN MEJORADA
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
            decoration: BoxDecoration(
              border: Border(
                left: BorderSide(
                  color: const Color(
                    0xFF6D1910,
                  ).withOpacity(_showAnimatedText ? 0.6 : 0.0),
                  width: 3,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Texto con animación de fade in/out
                  AnimatedOpacity(
                    opacity: _textOpacity,
                    duration: const Duration(milliseconds: 200),
                    child: Container(
                      transform: Matrix4.identity()
                        ..translate(0.0, _textOpacity < 1.0 ? 2.0 : 0.0),
                      child: ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            Colors.white.withOpacity(0.9),
                            const Color(0xFFFFD700), // Dorado en el centro
                            Colors.white.withOpacity(0.9),
                          ],
                          stops: const [0.0, 0.5, 1.0],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ).createShader(bounds),
                        child: Text(
                          _animatedText,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
                            fontStyle: FontStyle.italic,
                            letterSpacing: 0.9,
                            height: 1.2,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.8),
                                blurRadius: 8,
                                offset: const Offset(2, 2),
                              ),
                              Shadow(
                                // Sombra adicional para profundidad
                                color: const Color(0xFF6D1910).withOpacity(0.4),
                                blurRadius: 15,
                                offset: const Offset(0, 0),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Cursor animado con efectos mejorados
                  if (_showAnimatedText && _currentTextIndex < _fullText.length)
                    AnimatedOpacity(
                      opacity: _cursorVisible ? _cursorOpacity : 0.0,
                      duration: const Duration(milliseconds: 300),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: 3,
                        height: 18,
                        margin: const EdgeInsets.only(top: 3),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFFFFD700),
                              const Color(0xFFFFFFAA),
                              const Color(0xFFFFD700),
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
                          borderRadius: BorderRadius.circular(1),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFFFD700).withOpacity(0.8),
                              blurRadius: 10,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==================================================
  // FILA DE BOTONES SUPERIORES CENTRADOS
  // ==================================================
  Widget _buildCenteredButtonsRow() {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Center(
        child: SingleChildScrollView(
          controller: _buttonsController,
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(_sections.length, (index) {
              return _buildButtonItem(index);
            }),
          ),
        ),
      ),
    );
  }

  // ==================================================
  // CONSTRUCCIÓN DE CADA BOTÓN SUPERIOR
  // ==================================================
  Widget _buildButtonItem(int index) {
    bool isSelected = _currentPage == index;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 6),
      child: ElevatedButton(
        onPressed: () {
          setState(() {
            _currentPage = index;
          });
          _pageController.animateToPage(
            index,
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
          );
          _scrollButtonToCenter(index);

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => _sections[index]['page']),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelected
              ? const Color(0xFF6D1910)
              : Colors.white.withOpacity(0.15),
          foregroundColor:
              isSelected ? Colors.white : Colors.white.withOpacity(0.9),
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: BorderSide(
              color: isSelected
                  ? const Color(0xFF8D6E63)
                  : Colors.white.withOpacity(0.3),
              width: 1.5,
            ),
          ),
          elevation: isSelected ? 6 : 2,
          shadowColor: Colors.black.withOpacity(0.3),
        ),
        child: Text(
          _sections[index]['title'],
          style: TextStyle(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            fontSize: 13,
            letterSpacing: 0.5,
          ),
        ),
      ),
    );
  }

  // ==================================================
  // SECCIÓN DEL SLIDER OPTIMIZADA
  // ==================================================
  Widget _buildOptimizedSliderSection() {
    return Container(
      height: 300,
      margin: const EdgeInsets.symmetric(horizontal: 5),
      child: _buildMainCardsWithArrows(),
    );
  }

  // ==================================================
  // SLIDER PRINCIPAL CON FLECHAS DE NAVEGACIÓN
  // ==================================================
  Widget _buildMainCardsWithArrows() {
    return Row(
      children: [
        // Flecha izquierda
        SizedBox(
          width: 40,
          child: IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.arrow_back_ios,
                color: Colors.white,
                size: 18,
              ),
            ),
            onPressed: () {
              if (_currentPage > 0) {
                setState(() => _currentPage--);
                _pageController.previousPage(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                );
                _scrollButtonToCenter(_currentPage);
              }
            },
          ),
        ),

        // Contenedor del PageView
        Expanded(
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (index) {
              setState(() => _currentPage = index);
              _scrollButtonToCenter(index);
            },
            itemCount: _sections.length,
            itemBuilder: (context, index) {
              return AnimatedBuilder(
                animation: _pageController,
                builder: (context, child) {
                  double value = 1.0;
                  if (_pageController.position.haveDimensions) {
                    value = _pageController.page! - index;
                    value = (1 - (value.abs() * 0.25)).clamp(0.8, 1.0);
                  }

                  return Transform.scale(scale: value, child: child);
                },
                child: _MainCard(
                  imagePath: _sections[index]['imagePath'],
                  title: _sections[index]['title'].toString().toUpperCase(),
                  isActive: index == _currentPage,
                ),
              );
            },
          ),
        ),

        // Flecha derecha
        SizedBox(
          width: 40,
          child: IconButton(
            icon: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withOpacity(0.3),
                  width: 1,
                ),
              ),
              child: const Icon(
                Icons.arrow_forward_ios,
                color: Colors.white,
                size: 18,
              ),
            ),
            onPressed: () {
              if (_currentPage < _sections.length - 1) {
                setState(() => _currentPage++);
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOut,
                );
                _scrollButtonToCenter(_currentPage);
              }
            },
          ),
        ),
      ],
    );
  }

  // ==================================================
  // INDICADORES DE PUNTOS DEL SLIDER
  // ==================================================
  Widget _buildSliderDots() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: List.generate(_sections.length, (index) {
          return AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.symmetric(horizontal: 3),
            width: _currentPage == index ? 18 : 7,
            height: 7,
            decoration: BoxDecoration(
              color: _currentPage == index
                  ? const Color(0xFF6D1910)
                  : Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(3.5),
              boxShadow: _currentPage == index
                  ? [
                      BoxShadow(
                        color: const Color(0xFF6D1910).withOpacity(0.4),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ]
                  : null,
            ),
          );
        }),
      ),
    );
  }

  // ==================================================
  // DESPLAZAMIENTO DE BOTONES AL CENTRO
  // ==================================================
  void _scrollButtonToCenter(int index) {
    final screenWidth = MediaQuery.of(context).size.width;
    final buttonWidth = 90.0;
    final targetPosition =
        (index * buttonWidth) - (screenWidth / 2) + (buttonWidth / 2);

    _buttonsController.animateTo(
      targetPosition.clamp(0.0, _buttonsController.position.maxScrollExtent),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeInOut,
    );
  }

  // ==================================================
  // CONSTRUCCIÓN DE BOTONES INFERIORES
  // ==================================================
  Widget _buildBottomButtons() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.35),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 15,
            offset: const Offset(0, 4),
            spreadRadius: 1,
          ),
        ],
        border: Border.all(color: Colors.white.withOpacity(0.12), width: 1),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: _bottomButtons.asMap().entries.map((entry) {
          final index = entry.key;
          final button = entry.value;
          return _buildBottomButton(
            button['icon'],
            button['title'],
            button['page'],
            button['gradient'],
            index,
          );
        }).toList(),
      ),
    );
  }

  // ==================================================
  // CONSTRUCCIÓN DE CADA BOTÓN INFERIOR
  // ==================================================
  Widget _buildBottomButton(
    IconData icon,
    String label,
    Widget page,
    List<Color> gradientColors,
    int index,
  ) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 250 + (index * 80)),
      curve: Curves.easeInOut,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => page),
            );
          },
          borderRadius: BorderRadius.circular(18),
          splashColor: Colors.white.withOpacity(0.2),
          highlightColor: Colors.white.withOpacity(0.1),
          child: Container(
            width: 95,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: gradientColors[0].withOpacity(0.25),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                  spreadRadius: 1,
                ),
              ],
              border: Border.all(
                color: Colors.white.withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withOpacity(0.35),
                      width: 1.2,
                    ),
                  ),
                  child: Icon(icon, color: Colors.white, size: 22),
                ),
                const SizedBox(height: 6),
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.2,
                    shadows: [
                      Shadow(
                        color: Colors.black45,
                        blurRadius: 2,
                        offset: Offset(1, 1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ==================================================
  // MENÚ LATERAL (DRAWER)
  // ==================================================
  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF3E2723), Color(0xFF6D1910)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Text(
              'Menú Agrocooffe-VELK',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.calendar_today, color: Color(0xFF6D1910)),
            title: const Text('Calendario'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CalendarPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.insert_chart, color: Color(0xFF6D1910)),
            title: const Text('Informe'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const InformeFinancieroScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Color(0xFF6D1910)),
            title: const Text('Personal'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(
              Icons.account_balance_wallet,
              color: Color(0xFF6D1910),
            ),
            title: const Text('Balance'),
            onTap: () {},
          ),
          const Divider(),
          ListTile(
            leading: const Icon(
              Icons.inventory_2_rounded,
              color: Color(0xFF5D4037),
            ),
            title: const Text('Inventario'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CalendarPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.analytics_rounded,
              color: Color(0xFF6D1910),
            ),
            title: const Text('Estadísticas'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CalendarPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.chat_rounded, color: Color(0xFF8D6E63)),
            title: const Text('Chat'),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CalendarPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ==================================================
// WIDGET DE TARJETA PARA EL SLIDER
// ==================================================
class _MainCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final bool isActive;

  const _MainCard({
    required this.imagePath,
    required this.title,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 5),
        child: Container(
          height: 280,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 12,
                offset: const Offset(0, 6),
                spreadRadius: 1,
              ),
              if (isActive)
                BoxShadow(
                  color: const Color(0xFF6D1910).withOpacity(0.25),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                  spreadRadius: 2,
                ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Stack(
              children: [
                // Imagen de fondo
                Image.asset(
                  imagePath,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: Colors.grey[800],
                    child: const Center(
                      child: Icon(Icons.image, size: 40, color: Colors.white54),
                    ),
                  ),
                ),

                // Gradiente overlay
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.transparent,
                        Colors.black.withOpacity(0.6),
                      ],
                    ),
                  ),
                ),

                // Borde decorativo
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isActive
                          ? const Color(0xFF6D1910).withOpacity(0.7)
                          : Colors.white.withOpacity(0.15),
                      width: isActive ? 2.5 : 1.2,
                    ),
                  ),
                ),

                // Contenido de la tarjeta
                Positioned(
                  bottom: 15,
                  left: 15,
                  right: 15,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: isActive
                              ? const Color(0xFF6D1910).withOpacity(0.85)
                              : Colors.black.withOpacity(0.6),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.25),
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            letterSpacing: 1.1,
                            shadows: [
                              Shadow(
                                color: Colors.black.withOpacity(0.7),
                                blurRadius: 3,
                                offset: const Offset(1, 1),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      if (isActive)
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.85),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Text(
                                'Explorar →',
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF3E2723),
                                ),
                              ),
                            ),
                          ],
                        ),
                    ],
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
