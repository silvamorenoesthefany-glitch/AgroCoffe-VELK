import 'package:flutter/material.dart';
import '../models/persona_model.dart'; // ✅ Import correcto
import 'detalle_persona_screen.dart';
import 'editar_persona_screen.dart';
import 'dart:io';

class PersonalScreen extends StatefulWidget {
  @override
  _PersonalScreenState createState() => _PersonalScreenState();
}

class _PersonalScreenState extends State<PersonalScreen> {
  List<Persona> personal = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Personal del Cultivo'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: personal.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.people_outline, size: 80, color: Colors.grey),
                  SizedBox(height: 16),
                  Text(
                    'No hay personal registrado',
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                ],
              ),
            )
          : GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemCount: personal.length,
              itemBuilder: (context, index) {
                return _buildPersonaCard(personal[index]);
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _navigateToAddPersona(),
        child: Icon(Icons.add),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
    );
  }

  Widget _buildPersonaCard(Persona persona) {
    return Card(
      elevation: 4,
      child: Column(
        children: [
          Expanded(
            flex: 3,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.vertical(top: Radius.circular(4)),
                image: persona.imagePath != null
                    ? DecorationImage(
                        image: FileImage(File(persona.imagePath!)),
                        fit: BoxFit.cover,
                      )
                    : DecorationImage(
                        image: AssetImage('assets/default_avatar.png'),
                        fit: BoxFit.cover,
                      ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Padding(
              padding: EdgeInsets.all(8),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    persona.nombre,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 4),
                  Text(
                    persona.rol,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ),
          Container(
            height: 40,
            child: Row(
              children: [
                Expanded(
                  child: IconButton(
                    icon: Icon(Icons.edit, size: 20),
                    onPressed: () => _navigateToEditPersona(persona),
                  ),
                ),
                Expanded(
                  child: IconButton(
                    icon: Icon(Icons.visibility, size: 20),
                    onPressed: () => _navigateToDetallePersona(persona),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _navigateToAddPersona() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => EditarPersonaScreen()),
    );
    if (result != null) {
      setState(() {
        personal.add(result);
      });
    }
  }

  void _navigateToEditPersona(Persona persona) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditarPersonaScreen(persona: persona),
      ),
    );
    if (result != null) {
      setState(() {
        final index = personal.indexWhere((p) => p.id == persona.id);
        if (index != -1) {
          personal[index] = result;
        }
      });
    }
  }

  void _navigateToDetallePersona(Persona persona) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DetallePersonaScreen(persona: persona),
      ),
    );
  }
}
