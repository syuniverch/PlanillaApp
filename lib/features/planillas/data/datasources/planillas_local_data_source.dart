import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/entities/planilla.dart';

const _kPlanillasKey = 'planillas_storage';

abstract class PlanillasLocalDataSource {
  Future<List<Planilla>> getPlanillas();
  Future<void> savePlanilla(Planilla planilla);
  Future<void> deletePlanilla(String id);
}

class PlanillasLocalDataSourceImpl implements PlanillasLocalDataSource {
  @override
  Future<List<Planilla>> getPlanillas() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kPlanillasKey);
    if (raw == null) return [];

    final list = (jsonDecode(raw) as List).cast<Map<String, dynamic>>();
    return list.map(_fromJson).toList();
  }

  @override
  Future<void> savePlanilla(Planilla planilla) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getPlanillas();
    final updated = [
      ...current.where((p) => p.id != planilla.id),
      planilla,
    ];

    await prefs.setString(
      _kPlanillasKey,
      jsonEncode(updated.map(_toJson).toList()),
    );
  }

  @override
  Future<void> deletePlanilla(String id) async {
    final prefs = await SharedPreferences.getInstance();
    final current = await getPlanillas();
    final updated = current.where((p) => p.id != id).toList();

    await prefs.setString(
      _kPlanillasKey,
      jsonEncode(updated.map(_toJson).toList()),
    );
  }

  Map<String, dynamic> _toJson(Planilla p) => {
        'id': p.id,
        'nombreObra': p.nombreObra,
        'cliente': p.cliente,
        'direccion': p.direccion,
        'telefono': p.telefono,
        'fecha': p.fecha.toIso8601String(),
        'tipo': p.tipo.index,
        'manoDeObra': p.manoDeObra,
        'cantidadBanos': p.cantidadBanos,
        'materiales': p.materiales
            .map(
              (m) => {
                'id': m.id,
                'nombre': m.nombre,
                'precioUnitario': m.precioUnitario,
                'categoria': m.categoria,
                'medida': m.medida,
                'cantidad': m.cantidad,
              },
            )
            .toList(),
      };

  Planilla _fromJson(Map<String, dynamic> json) => Planilla(
        id: json['id'] as String,
        nombreObra: json['nombreObra'] as String,
        cliente: json['cliente'] as String,
        direccion: json['direccion'] as String,
        telefono: json['telefono'] as String,
        fecha: DateTime.parse(json['fecha'] as String),
        tipo: TipoPlanilla.values[json['tipo'] as int],
        manoDeObra: (json['manoDeObra'] as num).toDouble(),
        cantidadBanos: (json['cantidadBanos'] as int?) ?? 1,
        materiales: (json['materiales'] as List)
            .map(
              (m) => MaterialItem(
                id: m['id'] as String,
                nombre: m['nombre'] as String,
                precioUnitario: (m['precioUnitario'] as num).toDouble(),
                categoria: m['categoria'] as String,
                medida: m['medida'] as String,
                cantidad: m['cantidad'] as int,
              ),
            )
            .toList(),
      );
}

