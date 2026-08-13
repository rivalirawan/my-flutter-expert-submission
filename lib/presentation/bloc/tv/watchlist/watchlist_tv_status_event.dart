import 'package:ditonton/domain/entities/tv_detail.dart';
import 'package:equatable/equatable.dart';

abstract class WatchlistTvStatusEvent extends Equatable {
  const WatchlistTvStatusEvent();

  @override
  List<Object> get props => [];
}

class OnLoadWatchlistTvStatus extends WatchlistTvStatusEvent {
  final int id;

  const OnLoadWatchlistTvStatus(this.id);

  @override
  List<Object> get props => [id];
}

class OnAddWatchlistTv extends WatchlistTvStatusEvent {
  final TvDetail tv;

  const OnAddWatchlistTv(this.tv);

  @override
  List<Object> get props => [tv];
}

class OnRemoveWatchlistTv extends WatchlistTvStatusEvent {
  final TvDetail tv;

  const OnRemoveWatchlistTv(this.tv);

  @override
  List<Object> get props => [tv];
}