import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'core/theme/app_theme.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/planillas/data/datasources/planillas_local_data_source.dart';
import 'features/planillas/data/repositories/planillas_repository_impl.dart';
import 'features/planillas/domain/usecases/delete_planilla.dart';
import 'features/planillas/domain/usecases/get_planillas.dart';
import 'features/planillas/domain/usecases/save_planilla.dart';
import 'features/planillas/presentation/bloc/planillas_bloc.dart';
import 'features/planillas/presentation/bloc/planillas_event.dart';
import 'features/planillas/presentation/pages/home_page.dart';

class PlanillasApp extends StatelessWidget {
  const PlanillasApp({super.key});

  @override
  Widget build(BuildContext context) {
    final local = PlanillasLocalDataSourceImpl();
    final repo = PlanillasRepositoryImpl(local);
    final getPlanillas = GetPlanillas(repo);
    final savePlanilla = SavePlanilla(repo);
    final deletePlanilla = DeletePlanilla(repo);

    final bloc = PlanillasBloc(
      getPlanillas: getPlanillas,
      savePlanilla: savePlanilla,
      deletePlanilla: deletePlanilla,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      bloc.add(CargarPlanillas());
    });

    return MultiBlocProvider(
      providers: [
        BlocProvider<PlanillasBloc>.value(value: bloc),
      ],
      child: MaterialApp(
        title: 'Planillas Pro',
        debugShowCheckedModeBanner: false,
        theme: buildAppTheme(),
        home: const LoginPage(),
        routes: {
          LoginPage.routeName: (_) => const LoginPage(),
          HomePage.routeName: (_) => const HomePage(),
        },
      ),
    );
  }
}

