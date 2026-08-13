import 'package:equatable/equatable.dart';

abstract class NowPlayingMoviesEvent extends Equatable {
  const NowPlayingMoviesEvent();

  @override
  List<Object> get props => [];
}

class OnFetchNowPlayingMovies extends NowPlayingMoviesEvent {}