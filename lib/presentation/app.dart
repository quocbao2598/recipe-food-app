import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../core/di/injection.dart';
import 'bloc/home/home_bloc.dart';
import 'bloc/search/search_bloc.dart';
import 'bloc/meal_detail/meal_detail_bloc.dart';
import 'bloc/favorites/favorites_bloc.dart';
import 'bloc/category/category_bloc.dart';
import 'pages/main_navigation.dart';
import 'pages/meal_detail/meal_detail_page.dart';
import 'pages/category/category_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<HomeBloc>(
          create: (context) => getIt<HomeBloc>()
            ..add(const HomeEvent.loadRandomMeal())
            ..add(const HomeEvent.loadCategories()),
        ),
        BlocProvider<SearchBloc>(
          create: (context) => getIt<SearchBloc>(),
        ),
        BlocProvider<MealDetailBloc>(
          create: (context) => getIt<MealDetailBloc>(),
        ),
        BlocProvider<FavoritesBloc>(
          create: (context) => getIt<FavoritesBloc>()
            ..add(const FavoritesEvent.loadFavorites()),
        ),
        BlocProvider<CategoryBloc>(
          create: (context) => getIt<CategoryBloc>(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Recipe App',
        theme: ThemeData(
          primarySwatch: Colors.orange,
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.orange,
            foregroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        routerConfig: _router,
      ),
    );
  }
}

final _router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const MainNavigation(),
    ),
    GoRoute(
      path: '/meal/:id',
      builder: (context, state) => MealDetailPage(
        mealId: state.pathParameters['id']!,
      ),
    ),
    GoRoute(
      path: '/category/:name',
      builder: (context, state) => CategoryPage(
        categoryName: state.pathParameters['name']!,
      ),
    ),
  ],
);
