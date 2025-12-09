import 'package:apiwrapper/helper/resource.dart';
import 'package:apiwrapper/product.dart';
import 'package:dio/dio.dart';

class RemoteSource {
  final dio = Dio();

  Future<Response<dynamic>> loadProducts() async {
    return await dio.get('https://fakestoreapi.com/products');
  }
}
