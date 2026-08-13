import 'package:ditonton/domain/usecases/get_on_the_air_tv.dart';
import 'package:ditonton/presentation/bloc/tv/on_the_air/on_the_air_tv_event.dart';
import 'package:ditonton/presentation/bloc/tv/on_the_air/on_the_air_tv_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnTheAirTvBloc extends Bloc<OnTheAirTvEvent, OnTheAirTvState> {
  final GetOnTheAirTv getOnTheAirTv;

  OnTheAirTvBloc(this.getOnTheAirTv) : super(OnTheAirTvEmpty()) {
    on<OnFetchOnTheAirTv>((event, emit) async {
      emit(OnTheAirTvLoading());
      final result = await getOnTheAirTv.execute();

      result.fold(
        (failure) {
          emit(OnTheAirTvError(failure.message));
        },
        (data) {
          emit(OnTheAirTvHasData(data));
        },
      );
    });
  }
}
