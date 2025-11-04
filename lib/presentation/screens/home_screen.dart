import 'package:flutter/material.dart';
import 'package:synq/data/models/song_lyrics.dart';
import 'package:synq/data/services/lrc_api_service.dart';
import 'package:synq/presentation/widgets/bottom_nav_bar.dart';
import 'package:synq/state/favourites.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SynqApp'), centerTitle: true),
      body: const _HomeBody(),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 0),
    );
  }
}

class _HomeBody extends StatefulWidget {
  const _HomeBody({super.key});

  @override
  State<_HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<_HomeBody> {
  final _api = LrcApiService();
  final _controller = TextEditingController();

  bool _loading = false;
  List<SongLyrics> _songs = [];

  Future<void> _searchSongs(String query) async {
    setState(() => _loading = true);
    final results = await _api.search(q: query);
    setState(() {
      _songs = results;
      _loading = false;
    });
  }

  void _toggleFavorite(SongLyrics song) {
    setState(() {
      Favorites.toggleFavorite(song);
    });
  }

  bool _isFavorite(SongLyrics song) {
    return Favorites.isFavorite(song);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              hintText: 'Search songs...',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            onSubmitted: _searchSongs,
          ),
          const SizedBox(height: 20),
          if (_loading)
            const Center(child: CircularProgressIndicator())
          else if (_songs.isEmpty)
            const Expanded(child: Center(child: Text('No results')))
          else
            Expanded(
              child: ListView.builder(
                itemCount: _songs.length,
                itemBuilder: (context, index) {
                  final song = _songs[index];
                  final isFav = _isFavorite(song);
                  return ListTile(
                    leading: const Icon(Icons.music_note),
                    title: Text(song.trackName),
                    subtitle: Text(song.artistName),
                    trailing: IconButton(
                      icon: Icon(
                        isFav ? Icons.favorite : Icons.favorite_border,
                        color: isFav ? Colors.red : null,
                      ),
                      onPressed: () => _toggleFavorite(song),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
