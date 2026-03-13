import 'package:equatable/equatable.dart';

enum TipoPlanilla { plomeria, electricidad }

class MaterialItem extends Equatable {
  final String id;
  final String nombre;
  final double precioUnitario;
  final String categoria;
  final String medida;
  final int cantidad;

  const MaterialItem({
    required this.id,
    required this.nombre,
    required this.precioUnitario,
    required this.categoria,
    required this.medida,
    required this.cantidad,
  });

  double get subtotal => precioUnitario * cantidad;

  MaterialItem copyWith({int? cantidad}) {
    return MaterialItem(
      id: id,
      nombre: nombre,
      precioUnitario: precioUnitario,
      categoria: categoria,
      medida: medida,
      cantidad: cantidad ?? this.cantidad,
    );
  }

  @override
  List<Object?> get props =>
      [id, nombre, precioUnitario, categoria, medida, cantidad];
}

class Planilla extends Equatable {
  final String id;
  final String nombreObra;
  final String cliente;
  final String direccion;
  final String telefono;
  final DateTime fecha;
  final TipoPlanilla tipo;
  final List<MaterialItem> materiales;
  final double manoDeObra;
  final int cantidadBanos;

  const Planilla({
    required this.id,
    required this.nombreObra,
    required this.cliente,
    required this.direccion,
    required this.telefono,
    required this.fecha,
    required this.tipo,
    required this.materiales,
    required this.manoDeObra,
    this.cantidadBanos = 1,
  });

  double get totalMateriales =>
      materiales.fold(0, (prev, m) => prev + m.subtotal);

  double get total => totalMateriales + manoDeObra;

  @override
  List<Object?> get props => [
        id,
        nombreObra,
        cliente,
        direccion,
        telefono,
        fecha,
        tipo,
        materiales,
        manoDeObra,
        cantidadBanos,
      ];
}
