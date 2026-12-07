import './data/jokes_data.dart';
import './model/joke.dart';
import 'package:flutter/material.dart';

Color appColor = Colors.green[300] as Color;

void main() => runApp(MaterialApp(
      home: JokesList(),
    ));

class JokesList extends StatefulWidget {
  const JokesList({super.key});  

  @override
  State<JokesList> createState() => _JokesListState();
}

class _JokesListState extends State<JokesList> {
  int myFavorite = -1;

  List<FavoriteCard> getJokeData(){
  return jokesData.map((item) => FavoriteCard(onFavoriteClick: handleFavorite, joke: item, isFavorite: myFavorite == item.key,)).toList();
}

  void handleFavorite(int key){
    setState(() {
      myFavorite = (myFavorite == key) ? -1 : key;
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
      body: SingleChildScrollView(
        child: Column(
          children: [...getJokeData()],
        ),
      ),
    );
  }
}

class FavoriteCard extends StatefulWidget {
  final Joke joke;
  final ValueChanged<int> onFavoriteClick;
  final bool isFavorite;

  const FavoriteCard({
    super.key, required this.joke, required this.onFavoriteClick, required this.isFavorite
  });

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
 
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey),
        ),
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
                  widget.joke.title,
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10.0),
                Text(widget.joke.description)
              ],
            ),
          ),
          IconButton(
              onPressed: () => widget.onFavoriteClick(widget.joke.key),
              icon: Icon(
                widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: widget.isFavorite ? Colors.red : Colors.grey,
              ))
        ],
      ),
    );
  }
}
