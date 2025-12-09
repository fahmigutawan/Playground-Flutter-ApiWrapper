import 'package:apiwrapper/bloc/main_event.dart';
import 'package:apiwrapper/bloc/main_state.dart';
import 'package:apiwrapper/data/repository.dart';
import 'package:apiwrapper/helper/resource.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainBloc extends Bloc<MainEvent, MainState> {
  final repository = Repository();

  MainBloc() : super(MainState(products: Resource.loading())) {
    on<LoadProduct>((event, emit) async {
      await emit.forEach(
        repository.loadProducts(),
        onData: (data) {
          return state.copyWith(products: data);
        },
      );
    });
  }
}
