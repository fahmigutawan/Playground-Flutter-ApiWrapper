import 'package:apiwrapper/helper/resource.dart';
import 'package:dio/dio.dart';

Stream<Resource<T>> getResponse<T>({
  required Future<Response<dynamic>> Function() request,
  required T Function(dynamic data) dataConverter,
}) async* {
  yield Resource.loading();

  try {
    var res = await request();

    switch (res.statusCode) {
      // sukses
      case 200 || 201:
        var data = res.data;
        var dataConverted = dataConverter(data);
        yield Resource.success(dataConverted);
        break;

      default:
        yield Resource.error(res.statusMessage ?? "Error while fetching data");
        break;
    }
  } catch (error) {
    yield Resource.error(error.toString());
  }
}
