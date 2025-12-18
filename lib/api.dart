import 'package:dio/dio.dart';
import 'package:flutter_application_1/model/product.dart';

class API {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    var response = await dio.get('https://fakestoreapi.com/products');

    List<Product> listProduct = [];

    if (response.statusCode == 200) {
      List data = response.data;

      // CHUYỂN JSON → PRODUCT MODEL
      listProduct = data.map((item) {
        // lấy rating từ API fakestore
        double rating = 0;
        try {
          rating = (item["rating"]["rate"] ?? 0).toDouble();
        } catch (_) {
          rating = 0;
        }

        return Product(
          id: item["id"],
          title: item["title"],
          description: item["description"],
          category: item["category"],
          image: item["image"],
          price: item["price"],
          rating: rating, // ⭐ NEW
        );
      }).toList();
    } else {
      print("Lỗi API");
    }

    return listProduct;
  }
}

var test_api = API();
