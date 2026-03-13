import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdf/pdf.dart' as pdf;
import 'package:printing/printing.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/planilla.dart';
import '../bloc/planillas_bloc.dart';
import '../bloc/planillas_event.dart';
import '../bloc/planillas_state.dart';

class MisPlanillasPage extends StatelessWidget {
  const MisPlanillasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlanillasBloc, PlanillasState>(
      builder: (context, state) {
        if (state.cargando) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.planillas.isEmpty) {
          return const Center(child: Text('No hay planillas guardadas'));
        }

        return Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              const Text(
                'Mis Planillas',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: const [
                  Chip(label: Text('Todas')),
                  Chip(label: Text('Plomería')),
                  Chip(label: Text('Electricidad')),
                ],
              ),
              const SizedBox(height: 16),
              ...state.planillas.map(
                (p) => _PlanillaCard(planilla: p),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PlanillaCard extends StatelessWidget {
  final Planilla planilla;

  const _PlanillaCard({required this.planilla});

  @override
  Widget build(BuildContext context) {
    final colorTipo = planilla.tipo == TipoPlanilla.plomeria
        ? AppColors.primary
        : AppColors.accent;

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: colorTipo.withOpacity(0.15),
          child: Icon(
            planilla.tipo == TipoPlanilla.plomeria
                ? Icons.opacity
                : Icons.bolt,
            color: colorTipo,
          ),
        ),
        title: Text(planilla.nombreObra.isNotEmpty
            ? planilla.nombreObra
            : planilla.id),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${planilla.fecha.day}/${planilla.fecha.month}/${planilla.fecha.year}',
            ),
            Text(planilla.nombreObra),
            Text('${planilla.materiales.length} material(es)'),
          ],
        ),
        trailing: SizedBox(
          width: 150,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '\$${planilla.total.toStringAsFixed(2)}',
                textAlign: TextAlign.right,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: colorTipo.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Text(
                    planilla.tipo == TipoPlanilla.plomeria
                        ? 'Plomería'
                        : 'Electricidad',
                    style: TextStyle(
                      color: colorTipo,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 36,
                child: ElevatedButton.icon(
                  onPressed: () => _exportPdf(context, planilla),
                  icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                  label: const Text(
                    'VER PDF',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        onLongPress: () {
          showDialog<void>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Eliminar planilla'),
              content: const Text(
                '¿Seguro que deseas eliminar esta planilla? Esta acción no se puede deshacer.',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancelar'),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    context
                        .read<PlanillasBloc>()
                        .add(EliminarPlanillaEvent(planilla.id));
                  },
                  child: const Text(
                    'Eliminar',
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _exportPdf(BuildContext context, Planilla planilla) async {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _PlanillaPdfPage(planilla: planilla),
      ),
    );
  }
}

Future<Uint8List> _buildPlanillaPdf(
  pdf.PdfPageFormat format,
  Planilla planilla,
) async {
  final doc = pw.Document();

  doc.addPage(
    pw.MultiPage(
      pageTheme: pw.PageTheme(
        pageFormat: format,
        margin: const pw.EdgeInsets.symmetric(horizontal: 32, vertical: 24),
      ),
      build: (pw.Context ctx) => [
        pw.Container(
          padding: const pw.EdgeInsets.only(bottom: 12),
          decoration: const pw.BoxDecoration(
            border: pw.Border(
              bottom: pw.BorderSide(width: 1),
            ),
          ),
          child: pw.Row(
            mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
            crossAxisAlignment: pw.CrossAxisAlignment.center,
            children: [
              pw.Row(
                children: [
                  pw.Container(
                    width: 32,
                    height: 32,
                    decoration: pw.BoxDecoration(
                      color: pdf.PdfColors.blue700,
                      borderRadius: pw.BorderRadius.circular(8),
                    ),
                    alignment: pw.Alignment.center,
                    child: pw.Text(
                      'PP',
                      style: pw.TextStyle(
                        color: pdf.PdfColors.white,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                  pw.SizedBox(width: 8),
                  pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text(
                        'Planillas Pro',
                        style: pw.TextStyle(
                          fontSize: 18,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                      pw.Text(
                        'Plomería & Electricidad',
                        style: pw.TextStyle(
                          fontSize: 9,
                          color: pdf.PdfColors.grey600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.end,
                children: [
                  pw.Text(
                    planilla.tipo == TipoPlanilla.plomeria
                        ? 'Planilla de Plomería'
                        : 'Planilla de Electricidad',
                    style: pw.TextStyle(
                      fontSize: 11,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                  pw.Text(
                    '${planilla.fecha.day}/${planilla.fecha.month}/${planilla.fecha.year}',
                    style: pw.TextStyle(
                      fontSize: 9,
                      color: pdf.PdfColors.grey700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 8),
        pw.Text(
          'Datos de la Obra',
          style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 4),
        pw.Text('Nombre de la obra: ${planilla.nombreObra}'),
        pw.Text('Cliente: ${planilla.cliente}'),
        if (planilla.direccion.isNotEmpty)
          pw.Text('Dirección: ${planilla.direccion}'),
        if (planilla.telefono.isNotEmpty)
          pw.Text('Teléfono: ${planilla.telefono}'),
        pw.Text('Cantidad de baños: ${planilla.cantidadBanos}'),
        pw.SizedBox(height: 12),
        pw.Text(
          'Materiales',
          style: pw.TextStyle(fontSize: 13, fontWeight: pw.FontWeight.bold),
        ),
        pw.SizedBox(height: 4),
        pw.Table.fromTextArray(
          headerStyle: pw.TextStyle(
            fontWeight: pw.FontWeight.bold,
            fontSize: 10,
          ),
          headerDecoration: pw.BoxDecoration(
            color: pdf.PdfColors.grey300,
          ),
          cellAlignment: pw.Alignment.centerLeft,
          cellStyle: pw.TextStyle(fontSize: 9),
          headers: const ['Material / Medida', 'Cant.', 'Precio', 'Subtotal'],
          data: planilla.materiales
              .map(
                (m) => [
                  '${m.nombre} (${m.medida})',
                  m.cantidad.toString(),
                  '\$${m.precioUnitario.toStringAsFixed(2)}',
                  '\$${m.subtotal.toStringAsFixed(2)}',
                ],
              )
              .toList(),
        ),
        pw.SizedBox(height: 12),
        pw.Align(
          alignment: pw.Alignment.centerRight,
          child: pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.end,
            children: [
              pw.Text(
                  'Materiales: \$${planilla.totalMateriales.toStringAsFixed(2)}'),
              pw.Text(
                  'Mano de Obra: \$${planilla.manoDeObra.toStringAsFixed(2)}'),
              pw.Text(
                'TOTAL: \$${planilla.total.toStringAsFixed(2)}',
                style: pw.TextStyle(
                    fontSize: 16, fontWeight: pw.FontWeight.bold),
              ),
            ],
          ),
        ),
      ],
    ),
  );

  final bytes = await doc.save();
  return Uint8List.fromList(bytes);
}

class _PlanillaPdfPage extends StatelessWidget {
  final Planilla planilla;

  const _PlanillaPdfPage({required this.planilla});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vista previa'),
      ),
      body: PdfPreview(
        build: (format) => _buildPlanillaPdf(format, planilla),
        canChangePageFormat: false,
        canChangeOrientation: false,
        allowSharing: true,
        allowPrinting: true,
        pdfFileName: 'planilla_${planilla.nombreObra.isNotEmpty ? planilla.nombreObra : planilla.id}.pdf',
      ),
    );
  }
}

