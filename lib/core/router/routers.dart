import 'package:example_solier/feature/feed/presentation/home_screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter routers = GoRouter(
  routes: [GoRoute(path: '/', builder: (context, state) => const HomeScreen())],
);
