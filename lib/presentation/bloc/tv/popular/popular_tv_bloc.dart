import 'package:ditonton/domain/usecases/get_popular_tv.dart';
import 'package:ditonton/presentation/bloc/tv/popular/popular_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/popular/popular_tv_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PopularTvBloc extends Bloc<PopularTvEvent, PopularTvState> {
  final GetPopularTv getPopularTv;

  PopularTvBloc(this.getPopularTv) : super(PopularTvEmpty()) {
    on<OnFetchPopularTv>((event, emit) async {
      emit(PopularTvLoading());
      final result = await getPopularTv.execute();

      result.fold(
        (failure) {
          emit(PopularTvError(failure.message));
        },
        (data) {
          emit(PopularTvHasData(data));
        },
      );
    });
  }
}
