import 'movie.dart';
import 'profile.dart';

class DummyData {
  static List<UserProfile> getProfiles() {
    return [
      UserProfile(
        id: '1',
        name: 'Yonny',
        avatarUrl: 'https://cdn-icons-png.flaticon.com/512/3135/3135715.png',
        isKids: false,
      ),
      UserProfile(
        id: '2',
        name: 'Kids',
        avatarUrl: 'https://cdn-icons-png.flaticon.com/512/3135/3135823.png',
        isKids: true,
      ),
      UserProfile(
        id: '3',
        name: 'Guest',
        avatarUrl: 'https://cdn-icons-png.flaticon.com/512/3135/3135789.png',
        isKids: false,
      ),
    ];
  }

  static List<Movie> getMovies({bool isKids = false}) {
    List<Movie> allMovies = [
      Movie(
        id: 'm1',
        title: 'Cyberpunk Vision',
        thumbnailUrl: 'https://images.unsplash.com/photo-1531297484001-80022131f5a1?q=80&w=2020&auto=format&fit=crop',
        videoUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8', // Public HLS test stream
        description: 'Seorang hacker masuk ke dalam sistem rahasia dan menemukan konspirasi global.',
        genre: 'Sci-Fi / Action',
        rating: 4.8,
        year: '2025',
        cast: ['Neon Ryder', 'Alita Storm', 'Jack Mnemonic'],
      ),
      Movie(
        id: 'm2',
        title: 'Deep Ocean',
        thumbnailUrl: 'https://images.unsplash.com/photo-1518020382113-a7e8fc38eac9?q=80&w=2017&auto=format&fit=crop',
        videoUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8', 
        description: 'Tim penyelam menemukan misteri di dasar perairan Palung Mariana.',
        genre: 'Thriller / Mystery',
        rating: 4.5,
        year: '2023',
        cast: ['Anna Marie', 'Mark Waters'],
      ),
      Movie(
        id: 'm3',
        title: 'Comedy Kings',
        thumbnailUrl: 'https://images.unsplash.com/photo-1585647347384-2593bc35786b?q=80&w=2070&auto=format&fit=crop',
        videoUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
        description: 'Stand-up comedy spesial dari legenda komedi.',
        genre: 'Comedy',
        rating: 4.9,
        year: '2024',
        cast: ['John Jokester', 'Ali Hah'],
      ),
      Movie(
        id: 'm4',
        title: 'Kids Adventure: Magic Woods',
        thumbnailUrl: 'https://images.unsplash.com/photo-1502086223501-7ea6ecd79368?q=80&w=2038&auto=format&fit=crop',
        videoUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
        description: 'Petualangan animasi seru di hutan magis.',
        genre: 'Family / Animation',
        rating: 4.7,
        year: '2022',
        cast: ['Milo the Dog', 'Bella the Fox'],
      ),
      Movie(
        id: 'm5',
        title: 'Hero Squad',
        thumbnailUrl: 'https://images.unsplash.com/photo-1620336655055-088d06e36bf0?q=80&w=1974&auto=format&fit=crop',
        videoUrl: 'https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8',
        description: 'Sekelompok superhero bersatu.',
        genre: 'Action / Superhero',
        rating: 4.6,
        year: '2026',
        cast: ['Captain Bright', 'Thunderstrike'],
      ),
    ];

    if (isKids) {
      return allMovies.where((m) => m.genre.contains('Family') || m.genre.contains('Animation')).toList();
    }
    return allMovies;
  }
}
