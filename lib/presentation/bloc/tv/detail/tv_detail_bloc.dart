import 'package:ditonton/domain/usecases/get_tv_detail.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_detail_event.dart';
import 'package:ditonton/presentation/bloc/tv/detail/tv_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TvDetailBloc extends Bloc<TvDetailEvent, TvDetailState> {
  final GetTvDetail getTvDetail;

  TvDetailBloc(this.getTvDetail) : super(TvDetailEmpty()) {
    on<OnFetchTvDetail>((event, emit) async {
      emit(TvDetailLoading());
      final result = await getTvDetail.execute(event.id);

      result.fold(
        (failure) {
          emit(TvDetailError(failure.message));
        },
        (tv) {
          emit(TvDetailHasData(tv));
        },
      );
    });
  }
}
