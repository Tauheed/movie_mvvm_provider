import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:movie_mvvm_provider/features/movie/repository/movie_repository.dart';
import '../../../constants/app_icons.dart';
import '../../../services/route/route_constants.dart';
import '../widgets/movies_widget.dart';

class MovieScreen extends StatelessWidget {
  const MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Popular Movies"),
        actions: [
          IconButton(
            onPressed: () {
              GoRouter.of(
                context,
              ).pushNamed(RouteConstants.favoritePath, extra: false);
            },
            icon: const Icon(
              AppIcons.favoriteIcon,
              color: Colors.red,
            ),
          ),
          IconButton(
            onPressed: () {
              MovieRepository().getMovieResponse();
            },
            icon: const Icon(
              AppIcons.darkMode,
            ),
          )
        ],
      ),
      body: ListView.builder(
        //controller: ,
        itemCount: 10,
        itemBuilder: (context, index) {
          return MoviesWidget(
            tappedMovie: () {
              GoRouter.of(
                context,
              ).pushNamed(RouteConstants.movieDetailPath, extra: false);
            },
          );
        },
      ),
    );
  }
}
