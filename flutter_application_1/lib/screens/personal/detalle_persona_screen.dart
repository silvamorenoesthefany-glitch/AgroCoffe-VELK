import 'package:flutter/material.dart';
import '../models/persona_model.dart'; // ✅ Import correcto
import 'dart:io';
import 'editar_persona_screen.dart';

class DetallePersonaScreen extends StatelessWidget {
  final Persona persona;

  const DetallePersonaScreen({Key? key, required this.persona})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detalle del Personal'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.edit),
            onPressed: () => _editarPersona(context),
          ),
          IconButton(
            icon: Icon(Icons.delete),
            onPressed: () => _eliminarPersona(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Sección de foto y información básica
            _buildFotoSeccion(),
            SizedBox(height: 24),
            // Tres casillas horizontales
            _buildTresCasillasHorizontales(),
            SizedBox(height: 24),
            // Tabla de 6 casillas
            _buildTablaInformacion(),
            SizedBox(height: 24),
            // Botones de acción
            _buildBotonesAccion(context),
          ],
        ),
      ),
    );
  }

  Widget _buildFotoSeccion() {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              radius: 60,
              backgroundImage: persona.imagePath != null
                  ? FileImage(File(persona.imagePath!))
                  : AssetImage('assets/default_avatar.png') as ImageProvider,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: CircleAvatar(
                radius: 18,
                backgroundColor: Colors.brown,
                child: IconButton(
                  icon: Icon(Icons.camera_alt, size: 18, color: Colors.white),
                  onPressed: () {
                    // Lógica para cambiar foto
                  },
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        Text(
          persona.nombre,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 8),
        Text(
          persona.rol,
          style: TextStyle(fontSize: 18, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildTresCasillasHorizontales() {
    return Row(
      children: [
        Expanded(
          child: _buildCasillaHorizontal(
            titulo: 'Pago',
            valor: '\$${persona.pago.toStringAsFixed(2)}',
            icono: Icons.attach_money,
            color: Colors.green,
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: _buildCasillaHorizontal(
            titulo: 'Asistencia',
            valor: '${persona.asistencia} días',
            icono: Icons.calendar_today,
            color: Colors.blue,
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: _buildCasillaHorizontal(
            titulo: 'Tarea',
            valor: persona.tarea,
            icono: Icons.work,
            color: Colors.orange,
          ),
        ),
      ],
    );
  }

  Widget _buildCasillaHorizontal({
    required String titulo,
    required String valor,
    required IconData icono,
    required Color color,
  }) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          Icon(icono, color: color, size: 24),
          SizedBox(height: 8),
          Text(
            titulo,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 4),
          Text(
            valor,
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  Widget _buildTablaInformacion() {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          _buildFilaTabla('Nombre', persona.nombre),
          _buildDivider(),
          _buildFilaTabla('Cargo', persona.cargo),
          _buildDivider(),
          _buildFilaTabla(
            'Pago por días',
            '\$${(persona.pago * persona.diasTrabajados).toStringAsFixed(2)}',
          ),
          _buildDivider(),
          _buildFilaTabla(
            'Fecha de Ingreso',
            _formatearFecha(persona.fechaIngreso),
          ),
          _buildDivider(),
          _buildFilaTabla('Tarea', persona.tarea),
          _buildDivider(),
          _buildFilaTabla('Teléfono', persona.telefono),
        ],
      ),
    );
  }

  Widget _buildFilaTabla(String titulo, String valor) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              titulo,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(flex: 3, child: Text(valor, style: TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  Widget _buildDivider() {
    return Container(height: 1, color: Colors.grey[300]);
  }

  Widget _buildBotonesAccion(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            icon: Icon(Icons.edit),
            label: Text('Editar'),
            onPressed: () => _editarPersona(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            icon: Icon(Icons.delete),
            label: Text('Eliminar'),
            onPressed: () => _eliminarPersona(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  String _formatearFecha(DateTime fecha) {
    return '${fecha.day}/${fecha.month}/${fecha.year}';
  }

  void _editarPersona(BuildContext context) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditarPersonaScreen(persona: persona),
      ),
    );
    if (result != null) {
      Navigator.pop(context, result);
    }
  }

  void _eliminarPersona(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Eliminar Personal'),
        content: Text(
          '¿Estás seguro de que quieres eliminar a ${persona.nombre}?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context, 'delete');
            },
            child: Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
