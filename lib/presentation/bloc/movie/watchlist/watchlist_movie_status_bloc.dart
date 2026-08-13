import 'package:ditonton/domain/usecases/get_watchlist_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist.dart';
import 'package:ditonton/domain/usecases/save_watchlist.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movie_status_event.dart';
import 'package:ditonton/presentation/bloc/movie/watchlist/watchlist_movie_status_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistMovieStatusBloc
    extends Bloc<WatchlistMovieStatusEvent, WatchlistMovieStatusState> {
  final GetWatchListStatus getWatchListStatus;
  final SaveWatchlist saveWatchlist;
  final RemoveWatchlist removeWatchlist;

  WatchlistMovieStatusBloc({
    required this.getWatchListStatus,
    required this.saveWatchlist,
    required this.removeWatchlist,
  }) : super(WatchlistMovieStatusState.initial()) {
    on<OnLoadWatchlistMovieStatus>((event, emit) async {
      final result = await getWatchListStatus.execute(event.id);
      emit(state.copyWith(isAddedToWatchlist: result, message: ''));
    });

    on<OnAddWatchlistMovie>((event, emit) async {
      final result = await saveWatchlist.execute(event.movie);

      result.fold(
        (failure) {
          emit(state.copyWith(message: failure.message));
        },
        (successMessage) {
          emit(state.copyWith(
            isAddedToWatchlist: true,
            message: successMessage,
          ));
        },
      );
    });

    on<OnRemoveWatchlistMovie>((event, emit) async {
      final result = await removeWatchlist.execute(event.movie);

      result.fold(
        (failure) {
          emit(state.copyWith(message: failure.message));
        },
        (successMessage) {
          emit(state.copyWith(
            isAddedToWatchlist: false,
            message: successMessage,
          ));
        },
      );
    });
  }
}
