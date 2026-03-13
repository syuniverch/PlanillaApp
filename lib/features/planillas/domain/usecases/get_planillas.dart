import '../../../../core/usecases/usecase.dart';
import '../entities/planilla.dart';
import '../repositories/planillas_repository.dart';

class GetPlanillas implements UseCase<List<Planilla>, NoParams> {
  final PlanillasRepository repository;

  GetPlanillas(this.repository);

  @override
  Future<List<Planilla>> call(NoParams params) {
    return repository.getPlanillas();
  }
}
