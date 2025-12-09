import 'package:apiwrapper/data/remote_source.dart';
import 'package:apiwrapper/helper/get_resource.dart';
import 'package:apiwrapper/helper/resource.dart';

import '../product.dart';

class Repository {
  final remote = RemoteSource();

  Stream<Resource<List<Product>>> loadProducts() {
    return getResponse(
      request: () => remote.loadProducts(),
      dataConverter: (data) {
        return (data as List<dynamic>).map((e) => Product.fromJson(e)).toList();
      },
    );
  }
}
