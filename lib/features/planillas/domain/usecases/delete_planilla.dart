import '../../../../core/usecases/usecase.dart';
import '../repositories/planillas_repository.dart';

class DeletePlanilla implements UseCase<void, String> {
  final PlanillasRepository repository;

  DeletePlanilla(this.repository);

  @override
  Future<void> call(String params) {
    return repository.deletePlanilla(params);
  }
}
