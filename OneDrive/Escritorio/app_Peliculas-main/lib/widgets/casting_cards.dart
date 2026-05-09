import 'package:flutter/material.dart';
import 'package:peliculas_app/models/models.dart';
import 'package:peliculas_app/screens/details_screen.dart';

class CastingCards extends StatelessWidget {
  final List<Movie> movies;

  const CastingCards({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return Container(
        margin: const EdgeInsets.only(bottom: 30),
        width: double.infinity,
        height: 190,
        alignment: Alignment.center,
        child: const Text('No hay otras películas para mostrar'),
      );
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 30),
      width: double.infinity,
      height: 190,
      child: ListView.builder(
        itemCount: movies.length,
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, int index) => _CastCard(movie: movies[index]),
      ),
    );
  }
}

class _CastCard extends StatelessWidget {
  final Movie movie;

  const _CastCard({required this.movie});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          'detail',
          arguments: DetailArguments(
            movie: movie,
            heroTag: 'detail-related-${movie.id}',
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 10),
        width: 110,
        height: 170,
        child: Column(
          children: [
            Hero(
              tag: 'detail-related-${movie.id}',
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: FadeInImage(
                  placeholder: const AssetImage('assets/no-image.jpg'),
                  image: NetworkImage(movie.fullPosterImg),
                  width: 110,
                  height: 140,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              movie.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
