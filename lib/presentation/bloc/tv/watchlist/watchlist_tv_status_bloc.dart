import 'package:ditonton/domain/usecases/get_watchlist_tv_status.dart';
import 'package:ditonton/domain/usecases/remove_watchlist_tv.dart';
import 'package:ditonton/domain/usecases/save_watchlist_tv.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_status_event.dart';
import 'package:ditonton/presentation/bloc/tv/watchlist/watchlist_tv_status_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WatchlistTvStatusBloc
    extends Bloc<WatchlistTvStatusEvent, WatchlistTvStatusState> {
  final GetWatchlistTvStatus getWatchlistTvStatus;
  final SaveWatchlistTv saveWatchlistTv;
  final RemoveWatchlistTv removeWatchlistTv;

  WatchlistTvStatusBloc({
    required this.getWatchlistTvStatus,
    required this.saveWatchlistTv,
    required this.removeWatchlistTv,
  }) : super(WatchlistTvStatusState.initial()) {
    on<OnLoadWatchlistTvStatus>((event, emit) async {
      final result = await getWatchlistTvStatus.execute(event.id);
      emit(state.copyWith(isAddedToWatchlist: result, message: ''));
    });

    on<OnAddWatchlistTv>((event, emit) async {
      final result = await saveWatchlistTv.execute(event.tv);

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

    on<OnRemoveWatchlistTv>((event, emit) async {
      final result = await removeWatchlistTv.execute(event.tv);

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
