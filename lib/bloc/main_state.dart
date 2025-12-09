import 'package:apiwrapper/helper/resource.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../product.dart';

part 'main_state.freezed.dart';

@freezed
class MainState with _$MainState {
  final Resource<List<Product>> products;

  MainState({required this.products});
}
