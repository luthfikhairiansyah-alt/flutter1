import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:provider/provider.dart';
import '../../models/dummy_data.dart';
import '../../models/movie.dart';
import '../../providers/app_state.dart';
import '../video/video_player_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isKids = context.watch<AppState>().activeProfile?.isKids ?? false;
    final movies = DummyData.getMovies(isKids: isKids);
    
    if (movies.isEmpty) return const SizedBox();

    final heroMovies = movies.take(3).toList();
    final popularMovies = movies.reversed.toList();
    final newReleases = movies.where((m) => int.parse(m.year) >= 2024).toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.network(context.watch<AppState>().activeProfile?.avatarUrl ?? '', fit: BoxFit.cover),
        ),
        title: Text(
          'AFLIX',
          style: TextStyle(
            color: Theme.of(context).primaryColor,
            fontWeight: FontWeight.w900,
            letterSpacing: 2,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.cast),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeroCarousel(context, heroMovies),
            const SizedBox(height: 24),
            _buildHorizontalCategory(context, 'Populer Saat Ini', popularMovies),
            const SizedBox(height: 24),
            _buildHorizontalCategory(context, 'Baru Rilis', newReleases),
            const SizedBox(height: 100), // padding bottom
          ],
        ),
      ),
    );
  }

  Widget _buildHeroCarousel(BuildContext context, List<Movie> movies) {
    return CarouselSlider(
      options: CarouselOptions(
        height: 500.0,
        viewportFraction: 1.0,
        enlargeCenterPage: false,
        autoPlay: true,
      ),
      items: movies.map((movie) {
        return Builder(
          builder: (BuildContext context) {
            return Stack(
              fit: StackFit.expand,
              children: [
                Image.network(
                  movie.thumbnailUrl,
                  fit: BoxFit.cover,
                ),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Theme.of(context).scaffoldBackgroundColor,
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.5],
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Text(
                        movie.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${movie.year} • ${movie.genre} • ⭐ ${movie.rating}',
                        style: const TextStyle(color: Colors.white70),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => VideoPlayerScreen(movie: movie)),
                              );
                            },
                            icon: const Icon(Icons.play_arrow),
                            label: const Text('Putar'),
                          ),
                          const SizedBox(width: 16),
                          OutlinedButton.icon(
                            onPressed: () {
                              context.read<AppState>().toggleWatchlist(movie);
                            },
                            icon: Icon(
                              context.watch<AppState>().isInWatchlist(movie.id)
                                  ? Icons.check
                                  : Icons.add,
                              color: Colors.white,
                            ),
                            label: const Text('Daftar Saya', style: TextStyle(color: Colors.white)),
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.white),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                )
              ],
            );
          },
        );
      }).toList(),
    );
  }

  Widget _buildHorizontalCategory(BuildContext context, String title, List<Movie> movies) {
    if (movies.isEmpty) return const SizedBox();
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return GestureDetector(
                onTap: () {
                   Navigator.push(
                     context,
                     MaterialPageRoute(builder: (_) => VideoPlayerScreen(movie: movie)),
                   );
                },
                child: Container(
                  width: 110,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: DecorationImage(
                      image: NetworkImage(movie.thumbnailUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
