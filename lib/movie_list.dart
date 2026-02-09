import 'package:flutter/material.dart';
import 'http_helper.dart';
import 'movie.dart';

class MovieList extends StatefulWidget {
  const MovieList({super.key});

  @override
  State<MovieList> createState() => _MovieListState();
}

class _MovieListState extends State<MovieList> {
  late HttpHelper helper;
  List<Movie>? movies;
  final String iconBase = 'https://image.tmdb.org/t/p/w92/';
  final String defaultImage = 'https://images.freeimages.com/images/large-previews/5eb/movie-clapboard-1184339.jpg';

  @override
  void initState() {
    helper = HttpHelper();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Movies'),
      ),
      body: FutureBuilder<List<Movie>>(
        future: helper.getUpcoming(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading data.'));
          }
          if (snapshot.hasData) {
            movies = snapshot.data;
            return ListView.builder(
              itemCount: movies!.length,
              itemBuilder: (context, position) {
                return Card(
                  color: Colors.white,
                  elevation: 2.0,
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(10),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage(
                        (movies![position].posterPath != null)
                            ? iconBase + movies![position].posterPath!
                            : defaultImage,
                      ),
                    ),
                    title: Text(
                      movies![position].title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Text('Released: ${movies![position].releaseDate} - Vote: ${movies![position].voteAverage}'),
                        const SizedBox(height: 5),
                        // ส่วนแสดงเรื่องย่อ (Overview)
                        Text(
                          movies![position].overview ?? '',
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                        ),
                      ],
                    ),
                    onTap: () {
                      // สามารถใส่โค้ดไปหน้า Detail ตรงนี้
                    },
                  ),
                );
              },
            );
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }
}