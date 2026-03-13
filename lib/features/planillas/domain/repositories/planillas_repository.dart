import '../entities/planilla.dart';

abstract class PlanillasRepository {
  Future<List<Planilla>> getPlanillas();
  Future<void> savePlanilla(Planilla planilla);
  Future<void> deletePlanilla(String id);
}
