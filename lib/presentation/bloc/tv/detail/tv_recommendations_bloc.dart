import 'package:ditonton/domain/usecases/get_tv_recommendations.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_recommendations_event.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_recommendations_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvRecommendationsBloc
    extends Bloc<TvRecommendationsEvent, TvRecommendationsState> {
  final GetTvRecommendations getTvRecommendations;

  TvRecommendationsBloc(this.getTvRecommendations)
      : super(TvRecommendationsEmpty()) {
    on<OnFetchTvRecommendations>((event, emit) async {
      emit(TvRecommendationsLoading());
      final result = await getTvRecommendations.execute(event.id);

      result.fold(
        (failure) {
          emit(TvRecommendationsError(failure.message));
        },
        (tvs) {
          emit(TvRecommendationsHasData(tvs));
        },
      );
    });
  }
}
