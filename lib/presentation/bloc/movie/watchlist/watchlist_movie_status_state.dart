import 'package:equatable/equatable.dart';

class WatchlistMovieStatusState extends Equatable {
  final bool isAddedToWatchlist;
  final String message;

  const WatchlistMovieStatusState({
    required this.isAddedToWatchlist,
    required this.message,
  });

  factory WatchlistMovieStatusState.initial() {
    return const WatchlistMovieStatusState(
      isAddedToWatchlist: false,
      message: '',
    );
  }

  WatchlistMovieStatusState copyWith({
    bool? isAddedToWatchlist,
    String? message,
  }) {
    return WatchlistMovieStatusState(
      isAddedToWatchlist: isAddedToWatchlist ?? this.isAddedToWatchlist,
      message: message ?? this.message,
    );
  }

  @override
  List<Object> get props => [isAddedToWatchlist, message];
}
