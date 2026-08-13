import 'package:equatable/equatable.dart';

class WatchlistTvStatusState extends Equatable {
  final bool isAddedToWatchlist;
  final String message;

  const WatchlistTvStatusState({
    required this.isAddedToWatchlist,
    required this.message,
  });

  factory WatchlistTvStatusState.initial() {
    return const WatchlistTvStatusState(
      isAddedToWatchlist: false,
      message: '',
    );
  }

  WatchlistTvStatusState copyWith({
    bool? isAddedToWatchlist,
    String? message,
  }) {
    return WatchlistTvStatusState(
      isAddedToWatchlist: isAddedToWatchlist ?? this.isAddedToWatchlist,
      message: message ?? this.message,
    );
  }

  @override
  List<Object> get props => [isAddedToWatchlist, message];
}
