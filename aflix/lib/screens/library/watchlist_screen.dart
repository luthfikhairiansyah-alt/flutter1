import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';
import '../video/video_player_screen.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final watchlist = context.watch<AppState>().watchlist;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Koleksi Saya', style: TextStyle(fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Daftar Saya'),
              Tab(text: 'Unduhan'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _buildList(context, watchlist, 'Belum ada film di Daftar Saya'),
            _buildList(context, context.watch<AppState>().downloads, 'Belum ada Unduhan'),
          ],
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context, List movies, String emptyMessage) {
    if (movies.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.inbox, size: 64, color: Colors.grey),
            const SizedBox(height: 16),
            Text(emptyMessage, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      );
    }

    return ListView.builder(
      itemCount: movies.length,
      itemBuilder: (context, index) {
        final movie = movies[index];
        return ListTile(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          leading: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.network(movie.thumbnailUrl, width: 100, fit: BoxFit.cover),
          ),
          title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold)),
          subtitle: const Text('Ketuk untuk memutar', style: TextStyle(color: Colors.grey)),
          trailing: const Icon(Icons.play_circle_fill, color: Colors.white, size: 32),
          onTap: () {
             Navigator.push(
               context,
               MaterialPageRoute(builder: (_) => VideoPlayerScreen(movie: movie)),
             );
          },
        );
      },
    );
  }
}
