import 'package:ditonton/domain/usecases/get_top_rated_tv.dart';
import 'package:ditonton/presentation/bloc/tv/top_rated/top_rated_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/top_rated/top_rated_tv_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TopRatedTvBloc extends Bloc<TopRatedTvEvent, TopRatedTvState> {
  final GetTopRatedTv getTopRatedTv;

  TopRatedTvBloc(this.getTopRatedTv) : super(TopRatedTvEmpty()) {
    on<OnFetchTopRatedTv>((event, emit) async {
      emit(TopRatedTvLoading());
      final result = await getTopRatedTv.execute();

      result.fold(
        (failure) {
          emit(TopRatedTvError(failure.message));
        },
        (data) {
          emit(TopRatedTvHasData(data));
        },
      );
    });
  }
}
