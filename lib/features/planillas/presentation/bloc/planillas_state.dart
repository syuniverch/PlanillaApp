import 'package:equatable/equatable.dart';

import '../../domain/entities/planilla.dart';

class PlanillasState extends Equatable {
  final bool cargando;
  final List<Planilla> planillas;

  const PlanillasState({
    required this.cargando,
    required this.planillas,
  });

  factory PlanillasState.initial() =>
      const PlanillasState(cargando: false, planillas: []);

  PlanillasState copyWith({
    bool? cargando,
    List<Planilla>? planillas,
  }) {
    return PlanillasState(
      cargando: cargando ?? this.cargando,
      planillas: planillas ?? this.planillas,
    );
  }

  @override
  List<Object?> get props => [cargando, planillas];
}

