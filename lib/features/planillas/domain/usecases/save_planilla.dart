import '../../../../core/usecases/usecase.dart';
import '../entities/planilla.dart';
import '../repositories/planillas_repository.dart';

class SavePlanilla implements UseCase<void, Planilla> {
  final PlanillasRepository repository;

  SavePlanilla(this.repository);

  @override
  Future<void> call(Planilla params) {
    return repository.savePlanilla(params);
  }
}
