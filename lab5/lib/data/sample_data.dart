import '../models/movie.dart';

final List<Movie> sampleMovies = [
  Movie(
    id: '1',
    title: 'Dune: Part Two',
    posterUrl:
    'https://images.unsplash.com/photo-1517499414974-3b42addf2d86?w=800',
    overview:
    'Paul Atreides unites with Chani and the Fremen while seeking revenge against the conspirators who destroyed his family.',
    genres: ['Sci-Fi', 'Adventure', 'Drama'],
    rating: 8.6,
    trailers: [
      Trailer(title: 'Official Trailer #1'),
      Trailer(title: 'IMAX Sneak Peek'),
    ],
  ),
  Movie(
    id: '2',
    title: 'Deadpool & Wolverine',
    posterUrl:
    'https://images.unsplash.com/photo-1448375240586-882707db888b?w=800',
    overview:
    'The multiverse gets messy when Wade Wilson teams up with Wolverine for a not-so-family-friendly mission.',
    genres: ['Action', 'Comedy'],
    rating: 8.3,
    trailers: [
      Trailer(title: 'Red Band Trailer'),
      Trailer(title: 'Behind the Scenes'),
    ],
  ),
  Movie(
    id: '3',
    title: 'Interstellar',
    posterUrl:
    'https://images.unsplash.com/photo-1446776811953-b23d57bd21aa?w=800',
    overview:
    'A group of explorers travel through a wormhole in space in an attempt to ensure humanity’s survival.',
    genres: ['Sci-Fi', 'Adventure'],
    rating: 8.7,
    trailers: [
      Trailer(title: 'Official Trailer'),
      Trailer(title: 'Space Exploration Featurette'),
    ],
  ),
];