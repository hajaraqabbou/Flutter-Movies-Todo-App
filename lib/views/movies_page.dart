import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/movie.dart';

class MoviesPage extends StatefulWidget {
  const MoviesPage({super.key});

  @override
  State<MoviesPage> createState() => _MoviesPageState();
}

class _MoviesPageState extends State<MoviesPage> {
  static const String apiKey = String.fromEnvironment('TMDB_API_KEY');

  late Future<List<Movie>> _movies;

  bool showGrid = true;
  int selectedIndex = 0;
  int currentPage = 1;
  int totalPages = 1;

  @override
  void initState() {
    super.initState();
    _movies = fetchMovies();
  }

  // Récupération des films
  Future<List<Movie>> fetchMovies() async {
    final url = Uri.parse(
      'https://api.themoviedb.org/3/movie/popular'
          '?api_key=$apiKey&language=fr-FR&page=$currentPage',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);

      totalPages = (jsonData['total_pages'] as int)
          .clamp(1, 500).toInt();

      final List<dynamic> data = jsonData['results'];

      return data.map((json) => Movie.fromJson(json)).toList();
    } else {
      throw Exception('Erreur API : ${response.statusCode}');
    }
  }
  void changePage(int page) {
    if (page < 1 || page > totalPages) return;

    setState(() {
      currentPage = page;
      selectedIndex = 0;
      _movies = fetchMovies();
    });
  }

  // Affichage de l'image
  Widget poster(Movie movie) {
    if (movie.posterPath.isEmpty) {
      return const Center(
        child: Icon(
          Icons.movie,
          size: 60,
          color: Color(0xFFF472B6),
        ),
      );
    }

    return Image.network(
      'https://image.tmdb.org/t/p/w500${movie.posterPath}',
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return const Center(
          child: Icon(
            Icons.broken_image,
            size: 60,
            color: Color(0xFFF472B6),
          ),
        );
      },
    );
  }

  // Carte d'un film
  Widget movieCard(Movie movie, {bool details = false}) {
    return Card(
      color: const Color(0xFF2D1B2C),
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      clipBehavior: Clip.antiAlias,

      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (details)
            AspectRatio(
              aspectRatio: 2 / 3,
              child: poster(movie),
            )
          else
            Expanded(child: poster(movie)),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              movie.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 16,
                color: Color(0xFFF9A8D4),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          if (details)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Text(
                movie.overview,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget pagination() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 6,
            runSpacing: 6,
            children: [
              IconButton(
                onPressed: currentPage > 1
                    ? () => changePage(currentPage - 1)
                    : null,
                icon: const Icon(Icons.chevron_left),
              ),

              for (
              int i = currentPage > 2 ? currentPage - 2 : 1;
              i <= totalPages && i <= currentPage + 2;
              i++
              )
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: currentPage == i
                        ? const Color(0xFFBE185D)
                        : const Color(0xFF2D1B2C),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(40, 40),
                    padding: const EdgeInsets.all(8),
                  ),
                  onPressed: () => changePage(i),
                  child: Text('$i'),
                ),

              IconButton(
                onPressed: currentPage < totalPages
                    ? () => changePage(currentPage + 1)
                    : null,
                icon: const Icon(Icons.chevron_right),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            'Page $currentPage / $totalPages',
            style: const TextStyle(
              color: Color(0xFFF9A8D4),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF180E19),

      appBar: AppBar(
        title: const Text('Discover Movies'),
        backgroundColor: const Color(0xFF9D174D),
        foregroundColor: Colors.white,
        centerTitle: true,

        actions: [
          IconButton(
            tooltip: showGrid
                ? 'Affichage individuel'
                : 'Affichage en grille',
            icon: Icon(
              showGrid
                  ? Icons.view_agenda
                  : Icons.grid_view,
            ),
            onPressed: () {
              setState(() {
                showGrid = !showGrid;
              });
            },
          ),
        ],
      ),

      body: FutureBuilder<List<Movie>>(
        future: _movies,
        builder: (context, snapshot) {

          // Chargement
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFFF472B6),
              ),
            );
          }

          // Gestion des erreurs
          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.wifi_off,
                    size: 65,
                    color: Color(0xFFF472B6),
                  ),

                  const SizedBox(height: 16),

                  Text('${snapshot.error}'),

                  const SizedBox(height: 16),

                  FilledButton(
                    onPressed: () {
                      setState(() {
                        selectedIndex = 0;
                        _movies = fetchMovies();
                      });
                    },
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          final movies = snapshot.data ?? [];

          if (movies.isEmpty) {
            return const Center(
              child: Text('Aucun film disponible'),
            );
          }

          // Affichage en grille

// Affichage en grille
          if (showGrid) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 24, 20, 5),
                  child: Text(
                    'Popular Movies',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFF9A8D4),
                    ),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Relax, discover and enjoy.',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                Expanded(
                  child: GridView.builder(
                    key: ValueKey(currentPage),
                    padding: const EdgeInsets.all(16),
                    gridDelegate:
                    const SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 240,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 15,
                      childAspectRatio: 0.60,
                    ),

                    itemCount: movies.length,

                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                            showGrid = false;
                          });
                        },
                        child: movieCard(movies[index]),
                      );
                    },
                  ),
                ),

                // Pagination
                pagination(),
              ],
            );
          }
          // Affichage individuel
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),

              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const Text(
                    'Select your movie',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFF9A8D4),
                    ),
                  ),

                  const SizedBox(height: 15),

                  DropdownButton<int>(
                    value: selectedIndex,
                    isExpanded: true,
                    dropdownColor: const Color(0xFF2D1B2C),

                    items: List.generate(
                      movies.length,
                          (index) => DropdownMenuItem(
                        value: index,
                        child: Text(
                          movies[index].title,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),

                    onChanged: (value) {
                      setState(() {
                        selectedIndex = value ?? 0;
                      });
                    },
                  ),

                  const SizedBox(height: 20),

                  movieCard(
                    movies[selectedIndex],
                    details: true,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}