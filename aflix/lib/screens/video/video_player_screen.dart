import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../../models/movie.dart';

class VideoPlayerScreen extends StatefulWidget {
  final Movie movie;
  const VideoPlayerScreen({super.key, required this.movie});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late VideoPlayerController _controller;
  bool _showControls = true;
  double _volume = 0.5;
  String _quality = 'Auto';
  String _subtitle = 'Off';

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.movie.videoUrl))
      ..initialize().then((_) {
        setState(() {}); // Ensure the first frame is shown
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Video Layer
          Center(
            child: _controller.value.isInitialized
                ? AspectRatio(
                    aspectRatio: _controller.value.aspectRatio,
                    child: VideoPlayer(_controller),
                  )
                : const CircularProgressIndicator(),
          ),
          
          // 2. Gesture Detector for Volume & Brightness (Simulasi)
          GestureDetector(
             onTap: _toggleControls,
             onVerticalDragUpdate: (details) {
               // Geser kiri untuk Brightness, kanan untuk Volume
               final width = MediaQuery.of(context).size.width;
               if (details.globalPosition.dx > width / 2) {
                 // Kanan: Volume
                 setState(() {
                   _volume -= details.delta.dy / 100;
                   _volume = _volume.clamp(0.0, 1.0);
                   _controller.setVolume(_volume);
                 });
                 // Idealnya tampilkan Toast/Overlay untuk volume
                 ScaffoldMessenger.of(context).hideCurrentSnackBar();
                 ScaffoldMessenger.of(context).showSnackBar(
                   SnackBar(content: Text('Volume: ${(_volume * 100).toInt()}%'), duration: const Duration(milliseconds: 500)),
                 );
               } else {
                 // Kiri: Brightness (Simulasi pesan saja, karena brightness butuh setup platform-specific)
                 ScaffoldMessenger.of(context).hideCurrentSnackBar();
                 ScaffoldMessenger.of(context).showSnackBar(
                   const SnackBar(content: Text('Brightness diubah (Simulasi)'), duration: Duration(milliseconds: 500)),
                 );
               }
             },
             child: Container(
               color: Colors.transparent,
             ),
          ),

          // 3. Controls Overlay
          if (_showControls) ...[
            Container(color: Colors.black.withOpacity(0.5)),
            // Top Bar
            Positioned(
              top: 40,
              left: 10,
              right: 10,
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Text(
                      widget.movie.title,
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.settings, color: Colors.white),
                    onPressed: _showSettingsModal,
                  )
                ],
              ),
            ),
            // Center Play/Pause
            Center(
              child: IconButton(
                iconSize: 80,
                color: Colors.white,
                icon: Icon(
                  _controller.value.isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                ),
                onPressed: () {
                  setState(() {
                    _controller.value.isPlaying ? _controller.pause() : _controller.play();
                  });
                },
              ),
            ),
            // Bottom Progress Bar
            Positioned(
              bottom: 40,
              left: 20,
              right: 20,
              child: Column(
                children: [
                  VideoProgressIndicator(_controller, allowScrubbing: true, colors: VideoProgressColors(
                    playedColor: Theme.of(context).primaryColor,
                    bufferedColor: Colors.grey,
                    backgroundColor: Colors.white24,
                  )),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('0:00', style: TextStyle(color: Colors.white)),
                      Text('${_controller.value.duration.inMinutes}:${(_controller.value.duration.inSeconds % 60).toString().padLeft(2, '0')}', style: const TextStyle(color: Colors.white)),
                    ],
                  )
                ],
              ),
            )
          ]
        ],
      ),
    );
  }

  void _showSettingsModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      builder: (context) {
        return StatefulBuilder(builder: (context, setModalState) {
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Pengaturan Video', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const Divider(),
                ListTile(
                  leading: const Icon(Icons.high_quality),
                  title: const Text('Kualitas Video'),
                  trailing: Text(_quality, style: TextStyle(color: Theme.of(context).primaryColor)),
                  onTap: () {
                    setModalState(() => _quality = _quality == 'Auto' ? '1080p' : (_quality == '1080p' ? '720p' : 'Auto'));
                    setState((){});
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.subtitles),
                  title: const Text('Subtitle'),
                  trailing: Text(_subtitle, style: TextStyle(color: Theme.of(context).primaryColor)),
                  onTap: () {
                    setModalState(() => _subtitle = _subtitle == 'Off' ? 'Indonesia' : 'Off');
                    setState((){});
                  },
                ),
              ],
            ),
          );
        });
      }
    );
  }
}
