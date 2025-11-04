import 'package:flutter/material.dart';
import 'package:synq/state/favourites.dart';
import 'package:synq/presentation/widgets/bottom_nav_bar.dart';

class FavouriteScreen extends StatelessWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = Favorites.songs;

    return Scaffold(
      appBar: AppBar(title: const Text('Favourites')),
      bottomNavigationBar: const AppBottomNavBar(currentIndex: 1),
      body: favorites.isEmpty
          ? const Center(child: Text('No favourites yet.'))
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final song = favorites[index];
                return ListTile(
                  leading: const Icon(Icons.favorite, color: Colors.red),
                  title: Text(song.trackName),
                  subtitle: Text(song.artistName),
                );
              },
            ),
    );
  }
}
