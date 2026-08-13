import 'package:equatable/equatable.dart';

abstract class MovieRecommendationsEvent extends Equatable {
  const MovieRecommendationsEvent();

  @override
  List<Object> get props => [];
}

class OnFetchMovieRecommendations extends MovieRecommendationsEvent {
  final int id;

  const OnFetchMovieRecommendations(this.id);

  @override
  List<Object> get props => [id];
}
