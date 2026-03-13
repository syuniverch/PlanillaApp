import '../../domain/entities/planilla.dart';
import '../../domain/repositories/planillas_repository.dart';
import '../datasources/planillas_local_data_source.dart';

class PlanillasRepositoryImpl implements PlanillasRepository {
  final PlanillasLocalDataSource local;

  PlanillasRepositoryImpl(this.local);

  @override
  Future<List<Planilla>> getPlanillas() {
    return local.getPlanillas();
  }

  @override
  Future<void> savePlanilla(Planilla planilla) {
    return local.savePlanilla(planilla);
  }

  @override
  Future<void> deletePlanilla(String id) {
    return local.deletePlanilla(id);
  }
}

