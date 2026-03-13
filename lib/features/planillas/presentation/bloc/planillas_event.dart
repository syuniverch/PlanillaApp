import 'package:equatable/equatable.dart';

import '../../domain/entities/planilla.dart';

abstract class PlanillasEvent extends Equatable {
  const PlanillasEvent();

  @override
  List<Object?> get props => [];
}

class CargarPlanillas extends PlanillasEvent {}

class GuardarPlanillaEvent extends PlanillasEvent {
  final Planilla planilla;

  const GuardarPlanillaEvent(this.planilla);

  @override
  List<Object?> get props => [planilla];
}

class EliminarPlanillaEvent extends PlanillasEvent {
  final String id;

  const EliminarPlanillaEvent(this.id);

  @override
  List<Object?> get props => [id];
}

