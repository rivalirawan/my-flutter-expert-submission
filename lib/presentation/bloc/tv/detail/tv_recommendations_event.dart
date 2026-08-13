import 'package:equatable/equatable.dart';

abstract class TvRecommendationsEvent extends Equatable {
  const TvRecommendationsEvent();

  @override
  List<Object> get props => [];
}

class OnFetchTvRecommendations extends TvRecommendationsEvent {
  final int id;

  const OnFetchTvRecommendations(this.id);

  @override
  List<Object> get props => [id];
}
