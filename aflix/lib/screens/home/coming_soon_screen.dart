import 'package:flutter/material.dart';
import '../../models/dummy_data.dart';
import '../../models/movie.dart';

class ComingSoonScreen extends StatelessWidget {
  const ComingSoonScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // using reverse data to simulate different list
    final upcomings = DummyData.getMovies().reversed.toList();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Segera Tayang', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        itemCount: upcomings.length,
        itemBuilder: (context, index) {
           final movie = upcomings[index];
           return Padding(
             padding: const EdgeInsets.only(bottom: 24.0),
             child: Column(
               crossAxisAlignment: CrossAxisAlignment.start,
               children: [
                 Container(
                   height: 200,
                   width: double.infinity,
                   decoration: BoxDecoration(
                     image: DecorationImage(
                       image: NetworkImage(movie.thumbnailUrl),
                       fit: BoxFit.cover,
                     ),
                   ),
                   child: Center(
                     child: IconButton(
                       iconSize: 64,
                       color: Colors.white.withOpacity(0.8),
                       icon: const Icon(Icons.play_circle_fill),
                       onPressed: () {},
                     ),
                   ),
                 ),
                 Padding(
                   padding: const EdgeInsets.all(16.0),
                   child: Row(
                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                     crossAxisAlignment: CrossAxisAlignment.start,
                     children: [
                       Expanded(
                         child: Column(
                           crossAxisAlignment: CrossAxisAlignment.start,
                           children: [
                             Text(movie.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                             const SizedBox(height: 8),
                             Text(movie.description, style: const TextStyle(color: Colors.grey)),
                             const SizedBox(height: 8),
                             Text(movie.genre, style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.w600)),
                           ],
                         ),
                       ),
                       Column(
                         children: [
                           IconButton(icon: const Icon(Icons.notifications_none), onPressed: (){}),
                           const Text('Ingatkan', style: TextStyle(fontSize: 12, color: Colors.grey))
                         ],
                       )
                     ],
                   ),
                 )
               ],
             ),
           );
        },
      ),
    );
  }
}
