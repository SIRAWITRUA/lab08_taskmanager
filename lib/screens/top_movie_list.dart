import 'dart:math';
import 'package:flutter/material.dart';
import '../models/task.dart';

class TopMoviesList extends StatefulWidget {
  const TopMoviesList({super.key});

  @override
  State<TopMoviesList> createState() => _TopMoviesListState();
}

class _TopMoviesListState extends State<TopMoviesList> {
  final List<Task> _movies = [
    Task.create(title: 'Inception', description: 'Christopher Nolan'),
    Task.create(title: 'Interstellar', description: 'Christopher Nolan'),
    Task.create(title: 'The Dark Knight', description: 'Christopher Nolan'),
    Task.create(title: 'Parasite', description: 'Bong Joon-ho'),
    Task.create(title: 'The Matrix', description: 'The Wachowskis'),
    Task.create(title: 'Avatar', description: 'James Cameron'),
    Task.create(title: 'Titanic', description: 'James Cameron'),
    Task.create(title: 'ironman', description: 'Jon Favreau'),
    Task.create(title: 'kungfu panda', description: 'Mark Osborne'),
    Task.create(title: 'The Avengers', description: 'Joss Whedon'),
  ];

  final Map<String, String> _posters = {
    'The Dark Knight': 'https://m.media-amazon.com/images/M/MV5BMTMxNTMwODM0NF5BMl5BanBnXkFtZTcwODAyMTk2Mw@@._V1_.jpg', 
    'Interstellar': 'https://m.media-amazon.com/images/S/pv-target-images/8f7cd92b0bb7ce2b0eae88ee539a52f23199c67131a8c15f0ecbc0d4e7194062.jpg', 
    'Inception': 'https://c.min.ms/t/d/member/c/15/15477/pagegallery/1490471638/21e3db24.jpg', 
    'Parasite': 'https://m.media-amazon.com/images/I/91kFYg4fX3L._AC_SL1500_.jpg',
    'The Matrix': 'https://m.media-amazon.com/images/I/51EG732BV3L.jpg',
    'Avatar': 'https://m.media-amazon.com/images/I/41kTVLeW1CL._AC_.jpg',
    'Titanic': 'https://upload.wikimedia.org/wikipedia/th/1/18/Titanic_%281997_film%29_poster.png',
    'ironman': 'https://m.media-amazon.com/images/I/71niXI3lxlL._AC_SY679_.jpg',
    'kungfu panda': 'https://m.media-amazon.com/images/I/51Zymoq7UnL._AC_.jpg',
    'The Avengers': 'https://m.media-amazon.com/images/I/81ExhpBEbHL._AC_SY679_.jpg',
  };

  @override
  void initState() {
    super.initState();
    _movies.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  void _toggleWatched(int index) {
    setState(() {
      _movies[index] =
          _movies[index].copyWith(isCompleted: !_movies[index].isCompleted);
    });
  }

  void _onReorder(int oldIndex, int newIndex) {
    setState(() {
      if (newIndex > oldIndex) newIndex--;
      final movie = _movies.removeAt(oldIndex);
      _movies.insert(newIndex, movie);
    });
  }

  @override
  Widget build(BuildContext context) {
    final visibleCount = min(_movies.length, 10);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ranking Top 10 Movies'),
        centerTitle: true,
      ),
      body: ReorderableListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: visibleCount,
        onReorder: _onReorder,
        buildDefaultDragHandles: false,  // ปิดการใช้งาน drag handle ปกติ

        itemBuilder: (context, index) {
          final movie = _movies[index];
          final rank = index + 1;

          return Card(
            /// ⭐ แก้ไข key ให้ถูกต้อง
            key: ValueKey(movie),

            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  // Ranking circle
                  CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.black,
                    child: Text(
                      '$rank',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Poster image (คอมเมนต์ไว้)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: Image.network(
                      _posters[movie.title] ??
                          'https://via.placeholder.com/40x60',
                      width: 40,
                      height: 60,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(width: 12),

                  // Movie info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movie.title,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            decoration: movie.isCompleted
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Director: ${movie.description}',
                          style: const TextStyle(color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),

                  // Watched icon
                  Icon(
                    movie.isCompleted
                        ? Icons.visibility
                        : Icons.visibility_off,
                    color:
                        movie.isCompleted ? Colors.green : Colors.grey,
                  ),
                  const SizedBox(width: 8),

                  // Drag handle
                  ReorderableDragStartListener(
                    index: index,
                    child: const Icon(Icons.drag_handle),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
