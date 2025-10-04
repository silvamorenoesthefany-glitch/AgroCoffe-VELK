// File: lib/screens/Informe.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

class InformeFinancieroScreen extends StatefulWidget {
  const InformeFinancieroScreen({super.key});

  @override
  State<InformeFinancieroScreen> createState() =>
      _InformeFinancieroScreenState();
}

class _InformeFinancieroScreenState extends State<InformeFinancieroScreen> {
  bool showDetails = false;

  final List<double> gastos = [1000000, 800000, 700000, 500000];
  final List<String> categorias = [
    'Insumos',
    'Mano de obra',
    'Transporte',
    'Otros'
  ];

  double get totalGastos => gastos.reduce((a, b) => a + b);

  /// 🔹 Función para exportar PDF
  Future<void> _exportPDF() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text(
                "Informe Financiero",
                style: pw.TextStyle(
                  fontSize: 24,
                  fontWeight: pw.FontWeight.bold,
                ),
              ),
              pw.SizedBox(height: 20),
              pw.Text("Detalle de gastos:"),
              pw.SizedBox(height: 10),
              ...List.generate(
                gastos.length,
                (index) => pw.Text(
                  "${categorias[index]}: \$${gastos[index].toStringAsFixed(0)}",
                ),
              ),
              pw.Divider(),
              pw.Text(
                "Total gastos: \$${totalGastos.toStringAsFixed(0)}",
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
            ],
          );
        },
      ),
    );

    await Printing.layoutPdf(
      onLayout: (format) async => pdf.save(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F1F5),
      body: Column(
        children: [
          // ENCABEZADO
          Container(
            padding: const EdgeInsets.only(
                top: 40, left: 20, right: 20, bottom: 20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF75221E), Color(0xFFB87661)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Informe Financiero',
                  style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                IconButton(
                  onPressed: _exportPDF, // 🔹 Acción exportar PDF
                  icon: const Icon(Icons.picture_as_pdf, color: Colors.white),
                ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // CONTADOR DE ENTRADAS/SALIDAS
          const Text(
            '1.000',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Entradas y Salidas',
            style: TextStyle(fontSize: 12, color: Colors.black54),
          ),
          const SizedBox(height: 20),

          // GRÁFICA DE BARRAS
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: BarChart(
                BarChartData(
                  maxY: 1500000,
                  barGroups: List.generate(gastos.length, (index) {
                    return BarChartGroupData(
                      x: index,
                      barRods: [
                        BarChartRodData(
                          toY: gastos[index],
                          width: 20,
                          color: const Color(0xFF75221E),
                          borderRadius: BorderRadius.circular(6),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: 1500000,
                            color: const Color(0xFFEAEAEA),
                          ),
                        ),
                      ],
                    );
                  }),
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              categorias[value.toInt()],
                              style: const TextStyle(fontSize: 10),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        interval: 300000,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            '${(value ~/ 1000)}K',
                            style: const TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                    topTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(
                        sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: FlGridData(show: true),
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // TARJETA DE INFORME DETALLADO
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFA42A2A), Color(0xFF6D0F0F)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              onExpansionChanged: (expanded) =>
                  setState(() => showDetails = expanded),
              initiallyExpanded: showDetails,
              collapsedIconColor: Colors.white,
              iconColor: Colors.white,
              title: const Text(
                '100%  -  Uso actual de la gráfica',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold),
              ),
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  color: const Color(0xFFF7F1F5),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Insumos agrícolas:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('Fertilizantes: \$900.000'),
                      Text('Fungicidas: \$100.000'),
                      Text('Herbicidas: \$500.000'),
                      Text('Subtotal: \$1.530.000'),
                      SizedBox(height: 8),
                      Text('Mano de obra:',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                      Text('5 trabajadores:'),
                      Text('\$50.000/día por 20 días = \$5.000.000'),
                      SizedBox(height: 8),
                      Text('Transporte y logística: \$700.000'),
                      Text('Mantenimiento de equipos: \$400.000'),
                      Text('Servicios públicos: \$150.000'),
                      Text('Otros gastos administrativos: \$200.000'),
                      Divider(),
                      Text('Total gastos: \$7.680.000',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
