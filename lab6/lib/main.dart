import 'package:flutter/material.dart';

void main() {
  runApp(const ResponsiveMovieApp());
}

class ResponsiveMovieApp extends StatelessWidget {
  const ResponsiveMovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lab 6 Responsive Movie UI',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.deepPurple,
        scaffoldBackgroundColor: const Color(0xfff7f5fb),
      ),
      home: const GenreScreen(),
    );
  }
}

class Movie {
  final String title;
  final int year;
  final List<String> genres;
  final String posterUrl;
  final double rating;

  const Movie({
    required this.title,
    required this.year,
    required this.genres,
    required this.posterUrl,
    required this.rating,
  });
}

const List<Movie> allMovies = [
  Movie(
    title: 'Shadow Mission',
    year: 2024,
    genres: ['Action', 'Thriller'],
    posterUrl: 'https://picsum.photos/seed/movie1/300/450',
    rating: 8.5,
  ),
  Movie(
    title: 'City of Dreams',
    year: 2021,
    genres: ['Drama', 'Romance'],
    posterUrl: 'https://picsum.photos/seed/movie2/300/450',
    rating: 8.1,
  ),
  Movie(
    title: 'Funny Weekend',
    year: 2020,
    genres: ['Comedy'],
    posterUrl: 'https://picsum.photos/seed/movie3/300/450',
    rating: 7.4,
  ),
  Movie(
    title: 'Galaxy Beyond',
    year: 2023,
    genres: ['Sci-Fi', 'Adventure'],
    posterUrl: 'https://picsum.photos/seed/movie4/300/450',
    rating: 8.9,
  ),
  Movie(
    title: 'The Last Clue',
    year: 2022,
    genres: ['Mystery', 'Thriller'],
    posterUrl: 'https://picsum.photos/seed/movie5/300/450',
    rating: 7.9,
  ),
  Movie(
    title: 'Love in Autumn',
    year: 2019,
    genres: ['Romance', 'Drama'],
    posterUrl: 'https://picsum.photos/seed/movie6/300/450',
    rating: 7.2,
  ),
];

class GenreScreen extends StatefulWidget {
  const GenreScreen({super.key});

  @override
  State<GenreScreen> createState() => _GenreScreenState();
}

class _GenreScreenState extends State<GenreScreen> {
  final TextEditingController _searchController = TextEditingController();

  String searchQuery = '';
  String selectedSort = 'A-Z';
  final Set<String> selectedGenres = {};

  final List<String> genres = const [
    'Action',
    'Drama',
    'Comedy',
    'Romance',
    'Sci-Fi',
    'Adventure',
    'Thriller',
    'Mystery',
  ];

  final List<String> sortOptions = const [
    'A-Z',
    'Z-A',
    'Year',
    'Rating',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Movie> getVisibleMovies() {
    List<Movie> visibleMovies = allMovies.where((movie) {
      final matchesSearch = movie.title
          .toLowerCase()
          .contains(searchQuery.toLowerCase());

      final matchesGenre = selectedGenres.isEmpty ||
          movie.genres.any((genre) => selectedGenres.contains(genre));

      return matchesSearch && matchesGenre;
    }).toList();

    switch (selectedSort) {
      case 'A-Z':
        visibleMovies.sort((a, b) => a.title.compareTo(b.title));
        break;
      case 'Z-A':
        visibleMovies.sort((a, b) => b.title.compareTo(a.title));
        break;
      case 'Year':
        visibleMovies.sort((a, b) => b.year.compareTo(a.year));
        break;
      case 'Rating':
        visibleMovies.sort((a, b) => b.rating.compareTo(a.rating));
        break;
    }

    return visibleMovies;
  }

  void clearFilters() {
    setState(() {
      searchQuery = '';
      selectedGenres.clear();
      selectedSort = 'A-Z';
      _searchController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isTabletOrWeb = screenWidth >= 800;

    final visibleMovies = getVisibleMovies();

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final horizontalPadding = constraints.maxWidth < 600 ? 16.0 : 32.0;

            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1100),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 18,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HeroHeading(
                        isTabletOrWeb: isTabletOrWeb,
                        movieCount: visibleMovies.length,
                      ),
                      const SizedBox(height: 18),

                      _SearchBar(
                        controller: _searchController,
                        onChanged: (value) {
                          setState(() {
                            searchQuery = value;
                          });
                        },
                      ),

                      const SizedBox(height: 18),

                      Row(
                        children: [
                          const Text(
                            'Genres',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(width: 8),
                          if (selectedGenres.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.deepPurple.shade100,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '${selectedGenres.length} selected',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.deepPurple.shade800,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: genres.map((genre) {
                          final isSelected = selectedGenres.contains(genre);

                          return FilterChip(
                            label: Text(genre),
                            selected: isSelected,
                            onSelected: (_) {
                              setState(() {
                                if (isSelected) {
                                  selectedGenres.remove(genre);
                                } else {
                                  selectedGenres.add(genre);
                                }
                              });
                            },
                          );
                        }).toList(),
                      ),

                      const SizedBox(height: 18),

                      _SortAndClearBar(
                        selectedSort: selectedSort,
                        sortOptions: sortOptions,
                        onSortChanged: (value) {
                          if (value == null) return;
                          setState(() {
                            selectedSort = value;
                          });
                        },
                        onClear: clearFilters,
                      ),

                      const SizedBox(height: 14),

                      Expanded(
                        child: _ResponsiveMovieList(
                          movies: visibleMovies,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _HeroHeading extends StatelessWidget {
  final bool isTabletOrWeb;
  final int movieCount;

  const _HeroHeading({
    required this.isTabletOrWeb,
    required this.movieCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTabletOrWeb ? 28 : 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.deepPurple.shade700,
            Colors.deepPurple.shade400,
          ],
        ),
        borderRadius: BorderRadius.circular(26),
      ),
      child: isTabletOrWeb
          ? Row(
        children: [
          const Expanded(
            child: _HeroText(),
          ),
          const SizedBox(width: 20),
          _MovieCountBadge(movieCount: movieCount),
        ],
      )
          : Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const _HeroText(),
          const SizedBox(height: 16),
          _MovieCountBadge(movieCount: movieCount),
        ],
      ),
    );
  }
}

class _HeroText extends StatelessWidget {
  const _HeroText();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Find a Movie',
          style: TextStyle(
            color: Colors.white,
            fontSize: 32,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'Search, filter by genre, and browse movies with a responsive layout.',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

class _MovieCountBadge extends StatelessWidget {
  final int movieCount;

  const _MovieCountBadge({
    required this.movieCount,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        '$movieCount movies found',
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'Search movie title...',
        prefixIcon: const Icon(Icons.search),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}

class _SortAndClearBar extends StatelessWidget {
  final String selectedSort;
  final List<String> sortOptions;
  final ValueChanged<String?> onSortChanged;
  final VoidCallback onClear;

  const _SortAndClearBar({
    required this.selectedSort,
    required this.sortOptions,
    required this.onSortChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 10,
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      children: [
        SizedBox(
          width: 180,
          child: DropdownButtonFormField<String>(
            value: selectedSort,
            decoration: InputDecoration(
              labelText: 'Sort by',
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
            items: sortOptions.map((option) {
              return DropdownMenuItem(
                value: option,
                child: Text(option),
              );
            }).toList(),
            onChanged: onSortChanged,
          ),
        ),
        TextButton.icon(
          onPressed: onClear,
          icon: const Icon(Icons.refresh),
          label: const Text('Clear filters'),
        ),
      ],
    );
  }
}

class _ResponsiveMovieList extends StatelessWidget {
  final List<Movie> movies;

  const _ResponsiveMovieList({
    required this.movies,
  });

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) {
      return const Center(
        child: Text(
          'No movies found.',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final isWideLayout = constraints.maxWidth >= 800;

        if (!isWideLayout) {
          return ListView.separated(
            itemCount: movies.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              return MovieCard(movie: movies[index]);
            },
          );
        }

        return GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 2.25,
          children: movies.map((movie) {
            return MovieCard(movie: movie);
          }).toList(),
        );
      },
    );
  }
}

class MovieCard extends StatelessWidget {
  final Movie movie;

  const MovieCard({
    super.key,
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isVerySmallCard = constraints.maxWidth < 360;
        final isLargeCard = constraints.maxWidth >= 500;

        if (isVerySmallCard) {
          return _VerticalMovieCard(movie: movie);
        }

        return _HorizontalMovieCard(
          movie: movie,
          posterWidth: isLargeCard ? 120 : 96,
          posterHeight: isLargeCard ? 160 : 135,
        );
      },
    );
  }
}

class _HorizontalMovieCard extends StatelessWidget {
  final Movie movie;
  final double posterWidth;
  final double posterHeight;

  const _HorizontalMovieCard({
    required this.movie,
    required this.posterWidth,
    required this.posterHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                movie.posterUrl,
                width: posterWidth,
                height: posterHeight,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: posterWidth,
                    height: posterHeight,
                    color: Colors.grey.shade300,
                    child: const Icon(Icons.movie),
                  );
                },
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: _MovieInfo(movie: movie),
            ),
          ],
        ),
      ),
    );
  }
}

class _VerticalMovieCard extends StatelessWidget {
  final Movie movie;

  const _VerticalMovieCard({
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                movie.posterUrl,
                width: double.infinity,
                height: 190,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 190,
                    color: Colors.grey.shade300,
                    child: const Center(
                      child: Icon(Icons.movie),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),
            _MovieInfo(movie: movie),
          ],
        ),
      ),
    );
  }
}

class _MovieInfo extends StatelessWidget {
  final Movie movie;

  const _MovieInfo({
    required this.movie,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          movie.title,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          '${movie.year}',
          style: TextStyle(
            color: Colors.grey.shade700,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            const Icon(
              Icons.star,
              size: 18,
              color: Colors.amber,
            ),
            const SizedBox(width: 4),
            Text(
              movie.rating.toStringAsFixed(1),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 6,
          runSpacing: 6,
          children: movie.genres.map((genre) {
            return Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                genre,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.deepPurple.shade700,
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}