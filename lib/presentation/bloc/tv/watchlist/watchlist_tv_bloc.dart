import 'package:ditonton/domain/usecases/get_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistTvBloc extends Bloc<WatchlistTvEvent, WatchlistTvState> {
  final GetWatchlistTv getWatchlistTv;

  WatchlistTvBloc(this.getWatchlistTv) : super(WatchlistTvEmpty()) {
    on<OnFetchWatchlistTv>((event, emit) async {
      emit(WatchlistTvLoading());
      final result = await getWatchlistTv.execute();

      result.fold(
        (failure) {
          emit(WatchlistTvError(failure.message));
        },
        (tvs) {
          emit(WatchlistTvHasData(tvs));
        },
      );
    });
  }
}
