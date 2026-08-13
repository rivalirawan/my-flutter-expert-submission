import 'package:ditonton/domain/entities/movie_detail.dart';
import 'package:equatable/equatable.dart';

abstract class WatchlistMovieStatusEvent extends Equatable {
  const WatchlistMovieStatusEvent();

  @override
  List<Object> get props => [];
}

class OnLoadWatchlistMovieStatus extends WatchlistMovieStatusEvent {
  final int id;

  const OnLoadWatchlistMovieStatus(this.id);

  @override
  List<Object> get props => [id];
}

class OnAddWatchlistMovie extends WatchlistMovieStatusEvent {
  final MovieDetail movie;

  const OnAddWatchlistMovie(this.movie);

  @override
  List<Object> get props => [movie];
}

class OnRemoveWatchlistMovie extends WatchlistMovieStatusEvent {
  final MovieDetail movie;

  const OnRemoveWatchlistMovie(this.movie);

  @override
  List<Object> get props => [movie];
}
