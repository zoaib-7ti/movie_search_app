import 'package:flutter/material.dart';
// ignore: unused_import
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart'; // Add this
import '../movie_provder.dart'; // Add this
import 'details_screen.dart';

class SearchScreen extends StatelessWidget {
  // 🔴 Now Stateless!
  final TextEditingController _searchController = TextEditingController();

  SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 🔴 LISTEN to provider
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movie Search'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Field
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search for movies...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    _searchController.clear();
                    // 🔴 CALL PROVIDER to clear
                    context.read<MovieProvider>().clearResults();
                  },
                ),
              ),
              onSubmitted: (_) => _performSearch(context),
            ),
              
            const SizedBox(height: 16),

            // Search Button
            Consumer<MovieProvider>( 
              
              // 🔴 Consumer rebuilds when notified
              builder: (context, provider, child) {
                return ElevatedButton(
                  
                  onPressed: provider.isLoading //if the provider is loading don't allow to click the button ie. null, disable the button, otherwise call the search function
                      ? null
                      : () => _performSearch(context), 
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
                    backgroundColor: Colors.deepPurple,
                  ),
                  child: provider.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('Search', style: TextStyle(fontSize: 18)),
                );
              },
            ),

            const SizedBox(height: 20),

            // Results
            Expanded(
              child: Consumer<MovieProvider>(
                // 🔴 Auto-updates!
                builder: (context, provider, child) {
                  // Show error
                  if (provider.errorMessage != null) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.error_outline,
                            size: 64,
                            color: Colors.red[300],
                          ),
                          const SizedBox(height: 16),
                          Text(
                            provider.errorMessage!,
                            style: const TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
                    );
                  }

                  // Show loading
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  // Show empty
                  if (provider.movies.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.movie, size: 64, color: Colors.grey[400]),
                          const SizedBox(height: 16),
                          Text(
                            'Search for your favorite movies',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[400],
                            ),
                          ),
                        ],
                      ),
                    );
                  }

                  // 🎉 SHOW MOVIES!
                  return ListView.builder(
                    itemCount: provider.movies.length,
                    itemBuilder: (context, index) {
                      final movie = provider.movies[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: movie.posterPath != null
                              ? Image.network(
                                  'https://image.tmdb.org/t/p/w500${movie.posterPath}',
                                  width: 50,
                                  height: 70,
                                  fit: BoxFit.cover,
                                )
                              : Container(
                                  width: 50,
                                  height: 70,
                                  color: Colors.grey[300],
                                  child: const Icon(Icons.movie),
                                ),
                          title: Text(movie.title),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(movie.releaseDate.split('-')[0]),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    size: 16,
                                    color: Colors.yellow,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '${movie.voteAverage.toStringAsFixed(1)}/10',
                                  ),
                                ],
                              ),
                            ],
                          ),
                          // In your ListTile onTap in search_screen.dart
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => DetailsScreen(
                                  movieId: movie.id,
                                  // 🔴 FIX: Pass the tmdbService
                                  tmdbService: context
                                      .read<MovieProvider>()
                                      .tmdbService, // Add this!
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _performSearch(BuildContext context) {
    final query = _searchController.text.trim();
    if (query.isNotEmpty) {
      // 🔴 FIX: This should work now
      context.read<MovieProvider>().searchMovies(query);
      // No 'await' needed here unless you want to do something after
    }
  }
}
