import 'package:ditonton/domain/entities/tv.dart';
import 'package:equatable/equatable.dart';

abstract class TvRecommendationsState extends Equatable {
  const TvRecommendationsState();

  @override
  List<Object> get props => [];
}

class TvRecommendationsEmpty extends TvRecommendationsState {}

class TvRecommendationsLoading extends TvRecommendationsState {}

class TvRecommendationsError extends TvRecommendationsState {
  final String message;

  const TvRecommendationsError(this.message);

  @override
  List<Object> get props => [message];
}

class TvRecommendationsHasData extends TvRecommendationsState {
  final List<Tv> tvs;

  const TvRecommendationsHasData(this.tvs);

  @override
  List<Object> get props => [tvs];
}
