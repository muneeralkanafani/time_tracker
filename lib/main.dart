import 'package:flutter/material.dart';
import 'package:localstorage/localstorage.dart';
import 'package:provider/provider.dart';

import 'features/time_tracker/data/datasources/time_tracker_local_datasource.dart';
import 'features/time_tracker/data/repositories/time_tracker_repository_impl.dart';
import 'features/time_tracker/domain/usecases/add_time_tracker.dart';
import 'features/time_tracker/domain/usecases/delete_time_tracker.dart';
import 'features/time_tracker/domain/usecases/get_time_trackers.dart';
import 'features/time_tracker/domain/usecases/update_time_tracker.dart';
import 'features/time_tracker/presentation/pages/home_screen.dart';
import 'features/time_tracker/presentation/pages/project_management_screen.dart';
import 'features/time_tracker/presentation/pages/task_management_screen.dart';
import 'features/time_tracker/presentation/providers/time_tracker_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initLocalStorage();
  final storage = localStorage;

  final localDataSource = TimeTrackerLocalDatasourceImpl(storage: storage);
  final repo = TimeTrackerRepositoryImpl(localDataSource: localDataSource);

  final getTimeTrackersUC = GetTimeTrackers(repo);
  final addTimeTrackerUC = AddTimeTracker(repo);
  final updateTimeTrackerUC = UpdateTimeTracker(repo);
  final deleteTimeTrackerUC = DeleteTimeTracker(repo);

  runApp(
    MyApp(
      getTimeTrackers: getTimeTrackersUC,
      addTimeTracker: addTimeTrackerUC,
      updateTimeTracker: updateTimeTrackerUC,
      deleteTimeTracker: deleteTimeTrackerUC,
    ),
  );
}

class MyApp extends StatelessWidget {
  final GetTimeTrackers getTimeTrackers;
  final AddTimeTracker addTimeTracker;
  final UpdateTimeTracker updateTimeTracker;
  final DeleteTimeTracker deleteTimeTracker;

  const MyApp({
    super.key,
    required this.getTimeTrackers,
    required this.addTimeTracker,
    required this.updateTimeTracker,
    required this.deleteTimeTracker,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create:
              (_) => TimeTrackerProvider(
                getTimeTrackersUC: getTimeTrackers,
                addTimeTrackerUC: addTimeTracker,
                updateTimeTrackerUC: updateTimeTracker,
                deleteTimeTrackerUC: deleteTimeTracker,
              ),
        ),
      ],
      child: MaterialApp(
        title: 'Expense Tracker',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => HomeScreen(),
          '/manage_projects': (context) => ProjectManagementScreen(),
          '/manage_tasks': (context) => TaskManagementScreen(),
        },
      ),
    );
  }
}
