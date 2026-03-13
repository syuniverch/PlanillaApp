import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/delete_planilla.dart';
import '../../domain/usecases/get_planillas.dart';
import '../../domain/usecases/save_planilla.dart';
import 'planillas_event.dart';
import 'planillas_state.dart';

class PlanillasBloc extends Bloc<PlanillasEvent, PlanillasState> {
  final GetPlanillas getPlanillas;
  final SavePlanilla savePlanilla;
  final DeletePlanilla deletePlanilla;

  PlanillasBloc({
    required this.getPlanillas,
    required this.savePlanilla,
    required this.deletePlanilla,
  }) : super(PlanillasState.initial()) {
    on<CargarPlanillas>(_onCargar);
    on<GuardarPlanillaEvent>(_onGuardar);
    on<EliminarPlanillaEvent>(_onEliminar);
  }

  Future<void> _onCargar(
    CargarPlanillas event,
    Emitter<PlanillasState> emit,
  ) async {
    emit(state.copyWith(cargando: true));
    final result = await getPlanillas(NoParams());
    emit(state.copyWith(cargando: false, planillas: result));
  }

  Future<void> _onGuardar(
    GuardarPlanillaEvent event,
    Emitter<PlanillasState> emit,
  ) async {
    await savePlanilla(event.planilla);
    add(CargarPlanillas());
  }

  Future<void> _onEliminar(
    EliminarPlanillaEvent event,
    Emitter<PlanillasState> emit,
  ) async {
    await deletePlanilla(event.id);
    add(CargarPlanillas());
  }
}

