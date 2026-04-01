import 'package:flutter/material.dart';
import '../../models/dummy_data.dart';
import '../../models/movie.dart';
import '../video/video_player_screen.dart';
import 'package:provider/provider.dart';
import '../../providers/app_state.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final isKids = context.read<AppState>().activeProfile?.isKids ?? false;
    final allMovies = DummyData.getMovies(isKids: isKids);
    
    // Smart Search & Filtering
    final filteredMovies = _query.isEmpty
        ? []
        : allMovies.where((m) {
            final q = _query.toLowerCase();
            return m.title.toLowerCase().contains(q) ||
                   m.genre.toLowerCase().contains(q) ||
                   m.cast.any((c) => c.toLowerCase().contains(q));
          }).toList();

    return Scaffold(
      appBar: AppBar(
        title: TextField(
          autofocus: true,
          onChanged: (val) {
            setState(() {
              _query = val;
            });
          },
          decoration: const InputDecoration(
            hintText: 'Cari judul, aktor, genre...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.grey),
          ),
          style: const TextStyle(color: Colors.white, fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear, color: Colors.grey),
            onPressed: () {
               setState(() {
                 _query = '';
               });
            },
          )
        ],
      ),
      body: _query.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.search, size: 64, color: Colors.grey),
                  SizedBox(height: 16),
                  Text('Temukan film atau artis favorit Anda', style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          : ListView.builder(
              itemCount: filteredMovies.length,
              itemBuilder: (context, index) {
                final movie = filteredMovies[index];
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: Image.network(movie.thumbnailUrl, width: 100, fit: BoxFit.cover),
                  ),
                  title: Text(movie.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text(movie.genre, style: const TextStyle(color: Colors.grey)),
                  trailing: const Icon(Icons.play_circle_outline, color: Colors.white),
                  onTap: () {
                     Navigator.push(
                       context,
                       MaterialPageRoute(builder: (_) => VideoPlayerScreen(movie: movie)),
                     );
                  },
                );
              },
            ),
    );
  }
}
