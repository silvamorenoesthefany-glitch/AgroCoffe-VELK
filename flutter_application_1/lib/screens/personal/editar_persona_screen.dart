import 'package:flutter/material.dart';
import '../models/persona_model.dart'; // ✅ Import correcto
import 'dart:io';

class EditarPersonaScreen extends StatefulWidget {
  final Persona? persona;

  const EditarPersonaScreen({Key? key, this.persona}) : super(key: key);

  @override
  _EditarPersonaScreenState createState() => _EditarPersonaScreenState();
}

class _EditarPersonaScreenState extends State<EditarPersonaScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nombreController;
  late TextEditingController _rolController;
  late TextEditingController _cargoController;
  late TextEditingController _pagoController;
  late TextEditingController _diasController;
  late TextEditingController _tareaController;
  late TextEditingController _telefonoController;
  late DateTime _fechaIngreso;
  String? _imagePath;

  @override
  void initState() {
    super.initState();
    final persona = widget.persona;
    _nombreController = TextEditingController(text: persona?.nombre ?? '');
    _rolController = TextEditingController(text: persona?.rol ?? '');
    _cargoController = TextEditingController(text: persona?.cargo ?? '');
    _pagoController =
        TextEditingController(text: persona?.pago.toString() ?? '');
    _diasController =
        TextEditingController(text: persona?.diasTrabajados.toString() ?? '');
    _tareaController = TextEditingController(text: persona?.tarea ?? '');
    _telefonoController = TextEditingController(text: persona?.telefono ?? '');
    _fechaIngreso = persona?.fechaIngreso ?? DateTime.now();
    _imagePath = persona?.imagePath;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            widget.persona == null ? 'Agregar Personal' : 'Editar Personal'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: _guardarPersona,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildFotoSeccion(),
              SizedBox(height: 24),
              _buildFormulario(),
            ],
          ),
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
              backgroundImage: _imagePath != null
                  ? FileImage(File(_imagePath!))
                  : AssetImage('assets/default_avatar.png') as ImageProvider,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: CircleAvatar(
                radius: 20,
                backgroundColor: Colors.brown,
                child: IconButton(
                  icon: Icon(Icons.camera_alt, size: 20, color: Colors.white),
                  onPressed: _seleccionarFoto,
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        Text(
          'Foto de perfil',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  Widget _buildFormulario() {
    return Column(
      children: [
        TextFormField(
          controller: _nombreController,
          decoration: InputDecoration(
            labelText: 'Nombre completo',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.person),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Por favor ingresa el nombre';
            }
            return null;
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _rolController,
          decoration: InputDecoration(
            labelText: 'Rol',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.work_outline),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Por favor ingresa el rol';
            }
            return null;
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _cargoController,
          decoration: InputDecoration(
            labelText: 'Cargo',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.business_center),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Por favor ingresa el cargo';
            }
            return null;
          },
        ),
        SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _pagoController,
                decoration: InputDecoration(
                  labelText: 'Pago por día',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.attach_money),
                ),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingresa el pago';
                  }
                  if (double.tryParse(value) == null) {
                    return 'Ingresa un número válido';
                  }
                  return null;
                },
              ),
            ),
            SizedBox(width: 16),
            Expanded(
              child: TextFormField(
                controller: _diasController,
                decoration: InputDecoration(
                  labelText: 'Días trabajados',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Ingresa los días';
                  }
                  if (int.tryParse(value) == null) {
                    return 'Ingresa un número válido';
                  }
                  return null;
                },
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _tareaController,
          decoration: InputDecoration(
            labelText: 'Tarea específica',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.assignment),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Por favor ingresa la tarea';
            }
            return null;
          },
        ),
        SizedBox(height: 16),
        TextFormField(
          controller: _telefonoController,
          decoration: InputDecoration(
            labelText: 'Teléfono',
            border: OutlineInputBorder(),
            prefixIcon: Icon(Icons.phone),
          ),
          keyboardType: TextInputType.phone,
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Por favor ingresa el teléfono';
            }
            return null;
          },
        ),
        SizedBox(height: 16),
        InkWell(
          onTap: _seleccionarFecha,
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: 'Fecha de ingreso',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.date_range),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(_formatearFecha(_fechaIngreso)),
                Icon(Icons.calendar_today, color: Colors.grey),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _seleccionarFoto() async {
    // Implementar lógica para seleccionar foto de la galería o cámara
    // Usar image_picker package
  }

  void _seleccionarFecha() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fechaIngreso,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _fechaIngreso) {
      setState(() {
        _fechaIngreso = picked;
      });
    }
  }

  void _guardarPersona() {
    if (_formKey.currentState!.validate()) {
      final persona = Persona(
        id: widget.persona?.id,
        nombre: _nombreController.text,
        rol: _rolController.text,
        cargo: _cargoController.text,
        pago: double.parse(_pagoController.text),
        diasTrabajados: int.parse(_diasController.text),
        tarea: _tareaController.text,
        fechaIngreso: _fechaIngreso,
        telefono: _telefonoController.text,
        imagePath: _imagePath,
        asistencia: widget.persona?.asistencia ?? 0,
      );

      Navigator.pop(context, persona);
    }
  }

  String _formatearFecha(DateTime fecha) {
    return '${fecha.day}/${fecha.month}/${fecha.year}';
  }

  @override
  void dispose() {
    _nombreController.dispose();
    _rolController.dispose();
    _cargoController.dispose();
    _pagoController.dispose();
    _diasController.dispose();
    _tareaController.dispose();
    _telefonoController.dispose();
    super.dispose();
  }
}
