import 'package:flutter/material.dart';

import 'lib/jokes.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(
  const MaterialApp(debugShowCheckedModeBanner: false, home: FavouritePage()),
);

class FavouritePage extends StatefulWidget {
  final List<Joke> jokes = const [];
  const FavouritePage({super.key});

  @override
  State<FavouritePage> createState() => _FavouritePageState();
}

class _FavouritePageState extends State<FavouritePage> {
  int? selectedIndex; // null = no favorite selected yet

  void onFavoriteClick(int index) {
    setState(() {
      selectedIndex = (selectedIndex == index) ? null : index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: appColor,
        title: const Text("Favorite Jokes"),
      ),
      body: ListView.builder(
        itemCount: jokes.length,
        itemBuilder: (context, index) {
          final joke = jokes[index];
          return FavoriteCard(
            title: joke.title,
            description: joke.description,
            isFavorite: selectedIndex == index,
            onFavoriteTap: () => onFavoriteClick(index),
          );
        },
      ),
    );
  }
}

class FavoriteCard extends StatelessWidget {
  final String title;
  final String description;
  final bool isFavorite;
  final VoidCallback onFavoriteTap;

  const FavoriteCard({
    super.key,
    required this.title,
    required this.description,
    required this.isFavorite,
    required this.onFavoriteTap,
  });

  IconData get heartIcon => isFavorite ? Icons.favorite : Icons.favorite_border;
  Color get heartColor => isFavorite ? Colors.red : Colors.grey;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(width: 0.5, color: Colors.grey)),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: appColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text(description),
              ],
            ),
          ),
          IconButton(
            onPressed: onFavoriteTap,
            icon: Icon(heartIcon, color: heartColor),
          ),
        ],
      ),
    );
  }
}
